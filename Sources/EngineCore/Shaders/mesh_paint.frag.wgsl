// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: e2e98f23a6d34ccf
// glsl-fnv1a64: 1435de29f742ccf0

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
@group(2) @binding(12) 
var global_24: texture_2d<f32>;
var<private> global_25: vec2<f32>;
@group(2) @binding(9) 
var global_26: texture_2d<f32>;
var<private> global_27: vec4<f32>;
var<private> global_28: vec4<f32>;
var<private> global_29: bool;
var<private> global_30: vec4<f32>;
@group(2) @binding(10) 
var global_31: texture_2d<f32>;
var<private> global_32: vec4<f32>;
@group(2) @binding(13) 
var global_33: texture_2d<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec2<f32>;
var<private> global_36: vec4<f32>;
var<private> global_37: vec4<f32>;

fn function_() {
    var local: array<vec2<f32>, 3>;
    var local_1: array<vec2<f32>, 3>;
    var local_2: array<vec2<f32>, 3>;
    var local_3: array<vec2<f32>, 3>;
    var local_4: array<vec3<f32>, 6>;
    var local_5: array<vec3<f32>, 6>;
    var local_6: array<vec4<i32>, 6>;
    var local_7: array<vec4<i32>, 6>;
    var local_8: array<f32, 9>;
    var local_9: array<vec2<f32>, 3>;
    var local_10: array<vec2<f32>, 3>;
    var local_11: array<vec2<f32>, 3>;
    var local_12: array<vec2<f32>, 3>;
    var local_13: array<vec3<f32>, 6>;
    var local_14: array<vec3<f32>, 6>;
    var local_15: array<f32, 9>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec2<f32>, 3>;
    var local_18: array<vec2<f32>, 3>;
    var local_19: array<vec2<f32>, 3>;
    var local_20: array<vec3<f32>, 4>;
    var local_21: array<vec3<f32>, 4>;
    var phi_13133_: vec2<f32>;
    var phi_13134_: vec2<f32>;
    var phi_13135_: vec2<f32>;
    var phi_13136_: vec2<f32>;
    var phi_13137_: vec2<f32>;
    var phi_13138_: vec2<f32>;
    var phi_13139_: vec2<f32>;
    var phi_13140_: vec2<f32>;
    var phi_13141_: vec2<f32>;
    var phi_13142_: vec4<f32>;
    var phi_13143_: vec4<f32>;
    var phi_13144_: vec4<f32>;
    var phi_13315_: vec4<f32>;
    var phi_13293_: vec2<f32>;
    var phi_13266_: vec4<f32>;
    var phi_13246_: vec2<f32>;
    var phi_13221_: vec4<f32>;
    var phi_13202_: vec2<f32>;
    var phi_13183_: vec3<f32>;
    var phi_13163_: vec3<f32>;
    var phi_13145_: vec4<f32>;
    var phi_13148_: vec3<f32>;
    var phi_13146_: f32;
    var local_22: vec3<f32>;
    var phi_14183_: vec2<f32>;
    var phi_14109_: f32;
    var phi_13520_: vec3<f32>;
    var phi_13151_: vec3<f32>;
    var phi_13178_: vec3<f32>;
    var phi_13992_: vec4<f32>;
    var phi_13160_: vec3<f32>;
    var phi_13152_: vec3<f32>;
    var phi_13233_: vec2<f32>;
    var phi_13234_: vec3<f32>;
    var phi_13284_: vec3<f32>;
    var phi_13277_: vec2<f32>;
    var phi_13278_: vec3<f32>;
    var phi_13333_: vec3<f32>;
    var phi_13326_: vec2<f32>;
    var phi_13327_: vec3<f32>;
    var phi_13334_: vec3<f32>;
    var phi_13154_: vec2<f32>;
    var phi_13155_: vec3<f32>;
    var phi_13340_: vec3<f32>;
    var phi_13339_: vec3<f32>;
    var phi_13338_: vec3<f32>;
    var phi_13335_: f32;
    var phi_4062_: bool;
    var phi_13450_: vec3<f32>;
    var phi_13341_: i32;
    var phi_6662_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_13343_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6852_: bool;
    var phi_6859_: bool;
    var phi_6866_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_13360_: vec2<f32>;
    var phi_13358_: f32;
    var phi_13357_: f32;
    var phi_13356_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_13348_: f32;
    var phi_13345_: i32;
    var phi_13354_: f32;
    var phi_13351_: i32;
    var local_33: f32;
    var phi_13355_: f32;
    var phi_13359_: f32;
    var phi_13361_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_13372_: f32;
    var phi_7338_: bool;
    var phi_7345_: bool;
    var phi_7352_: bool;
    var local_38: f32;
    var phi_13390_: vec2<f32>;
    var phi_13388_: f32;
    var phi_13387_: f32;
    var phi_13386_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_13378_: f32;
    var phi_13375_: i32;
    var phi_13384_: f32;
    var phi_13381_: i32;
    var local_41: f32;
    var phi_13385_: f32;
    var phi_13389_: f32;
    var phi_13391_: f32;
    var phi_13417_: f32;
    var phi_13414_: vec3<f32>;
    var phi_13416_: f32;
    var phi_13413_: vec3<f32>;
    var phi_13419_: vec3<f32>;
    var phi_13418_: f32;
    var local_42: f32;
    var local_43: f32;
    var phi_13479_: f32;
    var phi_13478_: f32;
    var phi_13477_: f32;
    var phi_13476_: i32;
    var phi_13486_: f32;
    var phi_13494_: f32;
    var phi_13490_: f32;
    var phi_13485_: f32;
    var phi_13481_: i32;
    var phi_15167_: f32;
    var phi_7841_: bool;
    var phi_7849_: bool;
    var local_44: f32;
    var phi_15171_: f32;
    var phi_15179_: f32;
    var phi_15178_: f32;
    var phi_15176_: f32;
    var phi_15168_: f32;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_13480_: f32;
    var phi_13499_: f32;
    var phi_14303_: f32;
    var phi_14302_: f32;
    var phi_14250_: vec3<f32>;
    var phi_13832_: vec4<f32>;
    var phi_13936_: vec4<f32>;
    var phi_13937_: vec4<f32>;
    var phi_13938_: vec4<f32>;
    var phi_13939_: f32;
    var phi_13964_: vec4<f32>;
    var phi_13976_: vec4<f32>;
    var phi_13977_: vec4<f32>;
    var phi_13978_: vec4<f32>;
    var phi_14046_: f32;
    var phi_14405_: f32;
    var phi_14788_: vec3<f32>;
    var phi_14787_: i32;
    var local_49: vec3<f32>;
    var phi_14789_: vec3<f32>;
    var phi_14804_: f32;
    var phi_14801_: vec3<f32>;
    var phi_14798_: f32;
    var phi_14797_: f32;
    var phi_14796_: i32;
    var phi_15227_: f32;
    var phi_15224_: vec3<f32>;
    var phi_15225_: f32;
    var phi_15222_: vec3<f32>;
    var phi_15213_: f32;
    var phi_15208_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var local_56: vec3<f32>;
    var local_57: f32;
    var local_58: f32;
    var phi_14889_: f32;
    var phi_14870_: vec3<f32>;
    var phi_14861_: f32;
    var phi_14838_: bool;
    var phi_14909_: vec3<f32>;
    var phi_14910_: vec3<f32>;
    var phi_14938_: vec3<f32>;
    var phi_14939_: vec3<f32>;
    var phi_14935_: u32;
    var phi_8963_: bool;
    var phi_8970_: bool;
    var phi_8977_: bool;
    var phi_8984_: bool;
    var phi_15042_: vec2<f32>;
    var phi_15040_: f32;
    var phi_15039_: f32;
    var phi_15038_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_15030_: f32;
    var phi_15027_: i32;
    var phi_15036_: f32;
    var phi_15033_: i32;
    var local_61: f32;
    var phi_15037_: f32;
    var phi_15041_: f32;
    var phi_9056_: bool;
    var phi_15010_: i32;
    var phi_15009_: i32;
    var phi_15007_: f32;
    var phi_15026_: vec2<f32>;
    var phi_15024_: f32;
    var phi_15023_: f32;
    var phi_15022_: i32;
    var local_62: f32;
    var local_63: f32;
    var phi_15014_: f32;
    var phi_15011_: i32;
    var phi_15020_: f32;
    var phi_15017_: i32;
    var local_64: f32;
    var phi_15021_: f32;
    var phi_15025_: f32;
    var phi_15043_: f32;
    var phi_15122_: vec3<f32>;
    var phi_14937_: vec3<f32>;
    var phi_14076_: vec4<f32>;
    var phi_14090_: vec4<f32>;
    var phi_14091_: vec4<f32>;
    var phi_14092_: vec4<f32>;
    var phi_14259_: f32;
    var phi_14241_: f32;
    var phi_14287_: vec3<f32>;
    var phi_14286_: vec3<f32>;
    var phi_14291_: f32;
    var phi_14290_: f32;
    var phi_14419_: vec3<f32>;
    var phi_14323_: vec3<f32>;
    var phi_14322_: i32;
    var local_65: vec3<f32>;
    var phi_14326_: i32;
    var phi_14327_: i32;
    var phi_14333_: i32;
    var phi_14334_: i32;
    var phi_14377_: vec3<f32>;
    var phi_14365_: vec2<f32>;
    var phi_14341_: vec3<f32>;
    var phi_4620_: bool;
    var phi_14361_: f32;
    var phi_14360_: vec3<f32>;
    var phi_14359_: i32;
    var local_66: vec3<f32>;
    var local_67: f32;
    var phi_14362_: vec3<f32>;
    var phi_14386_: vec3<f32>;
    var phi_14439_: vec3<f32>;
    var phi_14434_: vec3<f32>;
    var phi_14432_: vec2<f32>;
    var phi_14430_: f32;
    var phi_14427_: vec3<f32>;
    var phi_14425_: vec3<f32>;
    var phi_14424_: f32;
    var phi_14423_: f32;
    var phi_14422_: i32;
    var phi_14444_: vec3<f32>;
    var phi_15193_: vec3<f32>;
    var phi_15199_: f32;
    var phi_15196_: vec3<f32>;
    var phi_15205_: vec3<f32>;
    var phi_15203_: vec3<f32>;
    var phi_15201_: vec2<f32>;
    var phi_15204_: vec3<f32>;
    var phi_15202_: vec3<f32>;
    var phi_15200_: vec2<f32>;
    var phi_15197_: f32;
    var phi_15194_: vec3<f32>;
    var phi_15190_: vec3<f32>;
    var phi_15185_: f32;
    var phi_15180_: f32;
    var local_68: f32;
    var local_69: f32;
    var local_70: f32;
    var local_71: vec3<f32>;
    var local_72: vec3<f32>;
    var local_73: vec3<f32>;
    var phi_14514_: vec3<f32>;
    var local_74: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var local_78: f32;
    var local_79: f32;
    var local_80: vec2<f32>;
    var local_81: vec3<f32>;
    var phi_14435_: vec3<f32>;
    var local_82: vec2<f32>;
    var local_83: vec3<f32>;
    var phi_14440_: vec3<f32>;
    var local_84: f32;
    var local_85: f32;
    var local_86: vec2<f32>;
    var phi_14515_: f32;
    var phi_14505_: vec3<f32>;
    var phi_14496_: vec3<f32>;
    var phi_14487_: f32;
    var phi_14479_: vec3<f32>;
    var phi_14472_: vec3<f32>;
    var phi_14465_: vec2<f32>;
    var phi_14464_: bool;
    var phi_14525_: vec3<f32>;
    var phi_14526_: vec3<f32>;
    var local_87: bool;
    var phi_14565_: vec3<f32>;
    var local_88: i32;
    var phi_14566_: vec3<f32>;
    var phi_14745_: vec3<f32>;
    var phi_14744_: vec3<f32>;
    var phi_14595_: u32;
    var phi_11609_: bool;
    var phi_11616_: bool;
    var phi_11623_: bool;
    var phi_11630_: bool;
    var phi_14631_: vec2<f32>;
    var phi_14629_: f32;
    var phi_14628_: f32;
    var phi_14627_: i32;
    var local_89: f32;
    var local_90: f32;
    var phi_14619_: f32;
    var phi_14616_: i32;
    var phi_14625_: f32;
    var phi_14622_: i32;
    var local_91: f32;
    var phi_14626_: f32;
    var phi_14630_: f32;
    var phi_11702_: bool;
    var phi_14599_: i32;
    var phi_14598_: i32;
    var phi_14596_: f32;
    var phi_14615_: vec2<f32>;
    var phi_14613_: f32;
    var phi_14612_: f32;
    var phi_14611_: i32;
    var local_92: f32;
    var local_93: f32;
    var phi_14603_: f32;
    var phi_14600_: i32;
    var phi_14609_: f32;
    var phi_14606_: i32;
    var local_94: f32;
    var phi_14610_: f32;
    var phi_14614_: f32;
    var phi_14632_: f32;
    var phi_14742_: vec3<f32>;
    var phi_14940_: vec3<f32>;
    var phi_14936_: vec3<f32>;
    var phi_15001_: f32;
    var phi_15004_: f32;
    var phi_15005_: vec3<f32>;
    var phi_15006_: vec2<f32>;
    var local_95: vec2<f32>;
    var local_96: f32;
    var local_97: f32;
    var local_98: f32;
    var local_99: f32;
    var local_100: f32;
    var local_101: f32;
    var local_102: vec3<f32>;
    var local_103: f32;
    var local_104: f32;
    var local_105: vec3<f32>;
    var local_106: vec3<f32>;
    var local_107: f32;
    var local_108: f32;
    var local_109: vec3<f32>;

    let _e276 = global_10.member_2;
    let _e278 = global_25;
    let _e282 = global_10.member_2[2u];
    let _e285 = global_10.member_3;
    let _e290 = global_10.member_3[2u];
    let _e292 = vec2<f32>((dot(_e276.xy, _e278) + _e282), (dot(_e285.xy, _e278) + _e290));
    let _e295 = global_10.member_7[0u];
    let _e296 = (_e295 > 0f);
    if _e296 {
        let _e299 = global_10.member_7[1u];
        let _e300 = global_14;
        let _e301 = global_15;
        let _e302 = global_16;
        let _e305 = global_11;
        let _e308 = normalize((transpose(mat3x3<f32>(_e300, _e301, _e302)) * normalize(_e305)));
        let _e311 = max((abs(_e308) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e312 = (_e311 * _e311);
        let _e320 = (_e312 / vec3(max(((_e312.x + _e312.y) + _e312.z), 0.00000001f)));
        let _e321 = global_13;
        let _e322 = (_e321 * _e295);
        let _e323 = dpdx(_e321);
        let _e324 = (_e323 * _e295);
        let _e325 = dpdy(_e321);
        let _e326 = (_e325 * _e295);
        let _e328 = global_10.member_7;
        let _e329 = _e328.zw;
        let _e332 = ((_e299 > 0.5f) && (_e299 < 1.5f));
        if _e332 {
            phi_13133_ = _e322.yz;
        } else {
            phi_13133_ = vec2<f32>(_e322.z, -(_e322.y));
        }
        let _e339 = phi_13133_;
        let _e340 = (_e339 + _e329);
        let _e341 = (_e299 > 1.5f);
        if _e341 {
            phi_13134_ = _e322.zx;
        } else {
            phi_13134_ = _e322.xz;
        }
        let _e345 = phi_13134_;
        let _e346 = (_e345 + _e329);
        if _e332 {
            phi_13135_ = _e322.yx;
        } else {
            phi_13135_ = vec2<f32>(_e322.x, -(_e322.y));
        }
        let _e353 = phi_13135_;
        let _e354 = (_e353 + _e329);
        if _e332 {
            phi_13136_ = _e324.yz;
        } else {
            phi_13136_ = vec2<f32>(_e324.z, -(_e324.y));
        }
        let _e361 = phi_13136_;
        if _e332 {
            phi_13137_ = _e326.yz;
        } else {
            phi_13137_ = vec2<f32>(_e326.z, -(_e326.y));
        }
        let _e368 = phi_13137_;
        let _e373 = vec4<f32>(_e361.x, _e361.y, _e368.x, _e368.y);
        if _e341 {
            phi_13138_ = _e324.zx;
        } else {
            phi_13138_ = _e324.xz;
        }
        let _e377 = phi_13138_;
        if _e341 {
            phi_13139_ = _e326.zx;
        } else {
            phi_13139_ = _e326.xz;
        }
        let _e381 = phi_13139_;
        let _e386 = vec4<f32>(_e377.x, _e377.y, _e381.x, _e381.y);
        if _e332 {
            phi_13140_ = _e324.yx;
        } else {
            phi_13140_ = vec2<f32>(_e324.x, -(_e324.y));
        }
        let _e393 = phi_13140_;
        if _e332 {
            phi_13141_ = _e326.yx;
        } else {
            phi_13141_ = vec2<f32>(_e326.x, -(_e326.y));
        }
        let _e400 = phi_13141_;
        let _e405 = vec4<f32>(_e393.x, _e393.y, _e400.x, _e400.y);
        phi_13142_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e320.x > 0f) {
            let _e410 = textureSampleGrad(global_26, global_7, _e340, _e373.xy, _e373.zw);
            phi_13142_ = (_e410 * _e320.x);
        }
        let _e413 = phi_13142_;
        phi_13143_ = _e413;
        if (_e320.y > 0f) {
            let _e418 = textureSampleGrad(global_26, global_7, _e346, _e386.xy, _e386.zw);
            phi_13143_ = (_e413 + (_e418 * _e320.y));
        }
        let _e422 = phi_13143_;
        phi_13144_ = _e422;
        if (_e320.z > 0f) {
            let _e427 = textureSampleGrad(global_26, global_7, _e354, _e405.xy, _e405.zw);
            phi_13144_ = (_e422 + (_e427 * _e320.z));
        }
        let _e431 = phi_13144_;
        phi_13315_ = _e405;
        phi_13293_ = _e354;
        phi_13266_ = _e386;
        phi_13246_ = _e346;
        phi_13221_ = _e373;
        phi_13202_ = _e340;
        phi_13183_ = _e320;
        phi_13163_ = _e308;
        phi_13145_ = _e431;
    } else {
        let _e432 = textureSample(global_26, global_7, _e292);
        phi_13315_ = vec4<f32>();
        phi_13293_ = vec2<f32>();
        phi_13266_ = vec4<f32>();
        phi_13246_ = vec2<f32>();
        phi_13221_ = vec4<f32>();
        phi_13202_ = vec2<f32>();
        phi_13183_ = vec3<f32>();
        phi_13163_ = vec3<f32>();
        phi_13145_ = _e432;
    }
    let _e434 = phi_13315_;
    let _e436 = phi_13293_;
    let _e438 = phi_13266_;
    let _e440 = phi_13246_;
    let _e442 = phi_13221_;
    let _e444 = phi_13202_;
    let _e446 = phi_13183_;
    let _e448 = phi_13163_;
    let _e450 = phi_13145_;
    let _e451 = global_27;
    let _e452 = _e451.xyz;
    let _e454 = global_10.member;
    let _e457 = _e450.xyz;
    let _e460 = global_27[3u];
    let _e463 = global_10.member[3u];
    let _e467 = global_28;
    let _e469 = (((_e452 * _e454.xyz) * _e457) * _e467.xyz);
    let _e471 = global_28[3u];
    let _e475 = global_10.member_1[0u];
    phi_13148_ = _e469;
    if (_e475 > 0.5f) {
        let _e477 = global_19;
        let _e480 = floor((_e477.xz * vec2<f32>(0.5f, 0.5f)));
        let _e484 = abs((_e480.x + _e480.y));
        phi_13148_ = (_e469 * select(0.75f, 1f, ((_e484 - (floor((_e484 / 2f)) * 2f)) < 0.5f)));
    }
    let _e493 = phi_13148_;
    let _e496 = global_10.member_3[3u];
    phi_14183_ = vec2<f32>(0f, 0f);
    phi_14109_ = 0f;
    phi_13520_ = _e493;
    if (_e496 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e501 = global_10.member_2[3u];
                let _e503 = vec4<f32>(_e501, _e496, 0f, 0f).xyy;
                let _e505 = floor((_e503 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e507 = (_e503 - (_e505 * 65536f));
                let _e509 = floor((_e507 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e511 = (_e507 - (_e509 * 256f));
                let _e523 = (_e505.y - 128f);
                let _e530 = (floor((_e523 * 0.03125f)) * 0.33333334f);
                let _e534 = global_11;
                let _e535 = normalize(_e534);
                let _e536 = global_12;
                let _e537 = _e536.xyz;
                let _e538 = dot(_e535, _e537);
                let _e544 = ((_e538 / max(length((_e537 - (_e535 * _e538))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e511.x, _e509.x, _e505.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_95 = (vec2<f32>(_e511.y, _e509.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e544) < -2f) {
                    phi_13146_ = 0f;
                    break;
                }
                let _e547 = global_13;
                let _e548 = (_e547 * (4f * exp2(((_e523 - (floor((_e523 / 32f)) * 32f)) * 0.33333334f))));
                let _e549 = floor(_e548);
                let _e550 = (_e548 - _e549);
                let _e554 = ((_e550 * _e550) * (vec3<f32>(3f, 3f, 3f) - (_e550 * 2f)));
                let _e556 = bitcast<vec3<u32>>(vec3<i32>(_e549));
                let _e565 = ((((_e556.x * 1597334677u) ^ (_e556.y * 3812015801u)) ^ (_e556.z * 2798796415u)) * 1597334677u);
                let _e574 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(1f, 0f, 0f))));
                let _e583 = ((((_e574.x * 1597334677u) ^ (_e574.y * 3812015801u)) ^ (_e574.z * 2798796415u)) * 1597334677u);
                let _e594 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(0f, 1f, 0f))));
                let _e603 = ((((_e594.x * 1597334677u) ^ (_e594.y * 3812015801u)) ^ (_e594.z * 2798796415u)) * 1597334677u);
                let _e612 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(1f, 1f, 0f))));
                let _e621 = ((((_e612.x * 1597334677u) ^ (_e612.y * 3812015801u)) ^ (_e612.z * 2798796415u)) * 1597334677u);
                let _e633 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(0f, 0f, 1f))));
                let _e642 = ((((_e633.x * 1597334677u) ^ (_e633.y * 3812015801u)) ^ (_e633.z * 2798796415u)) * 1597334677u);
                let _e651 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(1f, 0f, 1f))));
                let _e660 = ((((_e651.x * 1597334677u) ^ (_e651.y * 3812015801u)) ^ (_e651.z * 2798796415u)) * 1597334677u);
                let _e670 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(0f, 1f, 1f))));
                let _e679 = ((((_e670.x * 1597334677u) ^ (_e670.y * 3812015801u)) ^ (_e670.z * 2798796415u)) * 1597334677u);
                let _e688 = bitcast<vec3<u32>>(vec3<i32>((_e549 + vec3<f32>(1f, 1f, 1f))));
                let _e697 = ((((_e688.x * 1597334677u) ^ (_e688.y * 3812015801u)) ^ (_e688.z * 2798796415u)) * 1597334677u);
                let _e710 = ((_e548 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e711 = floor(_e710);
                let _e712 = (_e710 - _e711);
                let _e716 = ((_e712 * _e712) * (vec3<f32>(3f, 3f, 3f) - (_e712 * 2f)));
                let _e718 = bitcast<vec3<u32>>(vec3<i32>(_e711));
                let _e727 = ((((_e718.x * 1597334677u) ^ (_e718.y * 3812015801u)) ^ (_e718.z * 2798796415u)) * 1597334677u);
                let _e736 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 0f, 0f))));
                let _e745 = ((((_e736.x * 1597334677u) ^ (_e736.y * 3812015801u)) ^ (_e736.z * 2798796415u)) * 1597334677u);
                let _e756 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(0f, 1f, 0f))));
                let _e765 = ((((_e756.x * 1597334677u) ^ (_e756.y * 3812015801u)) ^ (_e756.z * 2798796415u)) * 1597334677u);
                let _e774 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 1f, 0f))));
                let _e783 = ((((_e774.x * 1597334677u) ^ (_e774.y * 3812015801u)) ^ (_e774.z * 2798796415u)) * 1597334677u);
                let _e795 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(0f, 0f, 1f))));
                let _e804 = ((((_e795.x * 1597334677u) ^ (_e795.y * 3812015801u)) ^ (_e795.z * 2798796415u)) * 1597334677u);
                let _e813 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 0f, 1f))));
                let _e822 = ((((_e813.x * 1597334677u) ^ (_e813.y * 3812015801u)) ^ (_e813.z * 2798796415u)) * 1597334677u);
                let _e832 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(0f, 1f, 1f))));
                let _e841 = ((((_e832.x * 1597334677u) ^ (_e832.y * 3812015801u)) ^ (_e832.z * 2798796415u)) * 1597334677u);
                let _e850 = bitcast<vec3<u32>>(vec3<i32>((_e711 + vec3<f32>(1f, 1f, 1f))));
                let _e859 = ((((_e850.x * 1597334677u) ^ (_e850.y * 3812015801u)) ^ (_e850.z * 2798796415u)) * 1597334677u);
                let _e872 = mix(0.45f, 0.05f, _e530);
                phi_13146_ = smoothstep(-(_e872), _e872, ((_e544 + -24.45f) + ((((mix(mix(mix((f32(((_e565 ^ (_e565 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e583 ^ (_e583 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e554.x), mix((f32(((_e603 ^ (_e603 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e621 ^ (_e621 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e554.x), _e554.y), mix(mix((f32(((_e642 ^ (_e642 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e660 ^ (_e660 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e554.x), mix((f32(((_e679 ^ (_e679 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e697 ^ (_e697 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e554.x), _e554.y), _e554.z) * 0.65f) + (mix(mix(mix((f32(((_e727 ^ (_e727 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e745 ^ (_e745 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), mix((f32(((_e765 ^ (_e765 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e783 ^ (_e783 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), _e716.y), mix(mix((f32(((_e804 ^ (_e804 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e822 ^ (_e822 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), mix((f32(((_e841 ^ (_e841 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e859 ^ (_e859 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e716.x), _e716.y), _e716.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e530))));
                break;
            }
        }
        let _e881 = phi_13146_;
        let _e883 = local_22;
        let _e4912 = local_95;
        phi_14183_ = _e4912;
        phi_14109_ = _e881;
        phi_13520_ = mix(_e493, ((_e452 * _e883) * mix(vec3<f32>(1f, 1f, 1f), (_e457 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e881));
    }
    let _e891 = phi_14183_;
    let _e893 = phi_14109_;
    let _e895 = phi_13520_;
    let _e896 = global_11;
    let _e897 = normalize(_e896);
    let _e900 = global_10.member_6[3u];
    let _e901 = (_e900 < -0.5f);
    phi_13992_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_13160_ = _e448;
    phi_13152_ = _e897;
    if _e901 {
        let _e902 = textureSample(global_24, global_7, _e278);
        let _e903 = global_12;
        let _e904 = _e903.xyz;
        let _e907 = (_e904 - (_e897 * dot(_e897, _e904)));
        phi_13151_ = _e897;
        if (dot(_e907, _e907) > 0.000000000001f) {
            let _e910 = normalize(_e907);
            let _e913 = global_12[3u];
            phi_13151_ = normalize((((_e910 * ((_e902.x * 2f) - 1f)) + ((cross(_e897, _e910) * select(1f, -1f, (_e913 < 0f))) * ((_e902.y * 2f) - 1f))) + (_e897 * ((_e902.z * 2f) - 1f))));
        }
        let _e933 = phi_13151_;
        phi_13178_ = _e448;
        if _e296 {
            let _e934 = global_14;
            let _e935 = global_15;
            let _e936 = global_16;
            phi_13178_ = normalize((transpose(mat3x3<f32>(_e934, _e935, _e936)) * _e933));
        }
        let _e942 = phi_13178_;
        phi_13992_ = _e902;
        phi_13160_ = _e942;
        phi_13152_ = _e933;
    }
    let _e944 = phi_13992_;
    let _e946 = phi_13160_;
    let _e948 = phi_13152_;
    let _e951 = global_10.member_6[1u];
    let _e952 = (_e951 > 0.5f);
    if (_e952 && _e296) {
        let _e956 = global_10.member_7[1u];
        let _e959 = ((_e956 > 0.5f) && (_e956 < 1.5f));
        let _e961 = sign((_e946 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_13284_ = vec3<f32>(0f, 0f, 0f);
        if (_e446.x > 0f) {
            let _e964 = vec3(_e959);
            let _e965 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e964);
            let _e966 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e964);
            let _e968 = vec3<f32>(_e961.x, 0f, 0f);
            let _e971 = textureSampleGrad(global_17, global_7, _e444, _e442.xy, _e442.zw);
            let _e974 = global_10.member_6[2u];
            if (_e974 > 0.5f) {
                if (_e974 > 1.5f) {
                    phi_13233_ = _e971.xw;
                } else {
                    phi_13233_ = _e971.xy;
                }
                let _e980 = phi_13233_;
                let _e982 = ((_e980 * 2f) - vec2<f32>(1f, 1f));
                phi_13234_ = vec3<f32>(_e982.x, _e982.y, sqrt(clamp((1f - dot(_e982, _e982)), 0f, 1f)));
            } else {
                phi_13234_ = ((_e971.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e994 = phi_13234_;
            let _e997 = global_10.member_4[2u];
            let _e999 = (_e994.xy * _e997);
            let _e1004 = vec3<f32>(_e999.x, _e994.y, _e994.z);
            let _e1014 = (vec3<f32>(dot(_e946, _e965), dot(_e946, _e966), dot(_e946, _e968)) + vec3<f32>(0f, 0f, 1f));
            let _e1015 = (vec3<f32>(_e1004.x, _e999.y, _e1004.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1021 = (((_e1014 * dot(_e1014, _e1015)) / vec3(_e1014.z)) - _e1015);
            phi_13284_ = ((((_e965 * _e1021.x) + (_e966 * _e1021.y)) + (_e968 * _e1021.z)) * _e446.x);
        }
        let _e1032 = phi_13284_;
        phi_13333_ = _e1032;
        if (_e446.y > 0f) {
            let _e1036 = vec3((_e956 > 1.5f));
            let _e1037 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1036);
            let _e1038 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1036);
            let _e1040 = vec3<f32>(0f, _e961.y, 0f);
            let _e1043 = textureSampleGrad(global_17, global_7, _e440, _e438.xy, _e438.zw);
            let _e1046 = global_10.member_6[2u];
            if (_e1046 > 0.5f) {
                if (_e1046 > 1.5f) {
                    phi_13277_ = _e1043.xw;
                } else {
                    phi_13277_ = _e1043.xy;
                }
                let _e1052 = phi_13277_;
                let _e1054 = ((_e1052 * 2f) - vec2<f32>(1f, 1f));
                phi_13278_ = vec3<f32>(_e1054.x, _e1054.y, sqrt(clamp((1f - dot(_e1054, _e1054)), 0f, 1f)));
            } else {
                phi_13278_ = ((_e1043.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1066 = phi_13278_;
            let _e1069 = global_10.member_4[2u];
            let _e1071 = (_e1066.xy * _e1069);
            let _e1076 = vec3<f32>(_e1071.x, _e1066.y, _e1066.z);
            let _e1086 = (vec3<f32>(dot(_e946, _e1037), dot(_e946, _e1038), dot(_e946, _e1040)) + vec3<f32>(0f, 0f, 1f));
            let _e1087 = (vec3<f32>(_e1076.x, _e1071.y, _e1076.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1093 = (((_e1086 * dot(_e1086, _e1087)) / vec3(_e1086.z)) - _e1087);
            phi_13333_ = (_e1032 + ((((_e1037 * _e1093.x) + (_e1038 * _e1093.y)) + (_e1040 * _e1093.z)) * _e446.y));
        }
        let _e1105 = phi_13333_;
        phi_13334_ = _e1105;
        if (_e446.z > 0f) {
            let _e1108 = vec3(_e959);
            let _e1109 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1108);
            let _e1110 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1108);
            let _e1112 = vec3<f32>(0f, 0f, _e961.z);
            let _e1115 = textureSampleGrad(global_17, global_7, _e436, _e434.xy, _e434.zw);
            let _e1118 = global_10.member_6[2u];
            if (_e1118 > 0.5f) {
                if (_e1118 > 1.5f) {
                    phi_13326_ = _e1115.xw;
                } else {
                    phi_13326_ = _e1115.xy;
                }
                let _e1124 = phi_13326_;
                let _e1126 = ((_e1124 * 2f) - vec2<f32>(1f, 1f));
                phi_13327_ = vec3<f32>(_e1126.x, _e1126.y, sqrt(clamp((1f - dot(_e1126, _e1126)), 0f, 1f)));
            } else {
                phi_13327_ = ((_e1115.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1138 = phi_13327_;
            let _e1141 = global_10.member_4[2u];
            let _e1143 = (_e1138.xy * _e1141);
            let _e1148 = vec3<f32>(_e1143.x, _e1138.y, _e1138.z);
            let _e1158 = (vec3<f32>(dot(_e946, _e1109), dot(_e946, _e1110), dot(_e946, _e1112)) + vec3<f32>(0f, 0f, 1f));
            let _e1159 = (vec3<f32>(_e1148.x, _e1143.y, _e1148.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1165 = (((_e1158 * dot(_e1158, _e1159)) / vec3(_e1158.z)) - _e1159);
            phi_13334_ = (_e1105 + ((((_e1109 * _e1165.x) + (_e1110 * _e1165.y)) + (_e1112 * _e1165.z)) * _e446.z));
        }
        let _e1177 = phi_13334_;
        let _e1178 = global_14;
        let _e1179 = global_15;
        let _e1180 = global_16;
        let _e1183 = cross(_e1178, _e1179);
        phi_13338_ = normalize(((mat3x3<f32>(cross(_e1179, _e1180), cross(_e1180, _e1178), _e1183) * _e1177) * select(1f, -1f, (dot(_e1183, _e1180) < 0f))));
    } else {
        phi_13339_ = _e948;
        if _e952 {
            let _e1191 = global_12;
            let _e1192 = _e1191.xyz;
            let _e1195 = (_e1192 - (_e948 * dot(_e948, _e1192)));
            phi_13340_ = _e948;
            if (dot(_e1195, _e1195) > 0.000000000001f) {
                let _e1198 = normalize(_e1195);
                let _e1201 = global_12[3u];
                let _e1205 = textureSample(global_17, global_7, _e292);
                let _e1208 = global_10.member_6[2u];
                if (_e1208 > 0.5f) {
                    if (_e1208 > 1.5f) {
                        phi_13154_ = _e1205.xw;
                    } else {
                        phi_13154_ = _e1205.xy;
                    }
                    let _e1214 = phi_13154_;
                    let _e1216 = ((_e1214 * 2f) - vec2<f32>(1f, 1f));
                    phi_13155_ = vec3<f32>(_e1216.x, _e1216.y, sqrt(clamp((1f - dot(_e1216, _e1216)), 0f, 1f)));
                } else {
                    phi_13155_ = ((_e1205.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1228 = phi_13155_;
                let _e1231 = global_10.member_4[2u];
                let _e1233 = (_e1228.xy * _e1231);
                phi_13340_ = normalize((((_e1198 * _e1233.x) + ((cross(_e948, _e1198) * select(1f, -1f, (_e1201 < 0f))) * _e1233.y)) + (_e948 * _e1228.z)));
            }
            let _e1244 = phi_13340_;
            phi_13339_ = _e1244;
        }
        let _e1246 = phi_13339_;
        phi_13338_ = _e1246;
    }
    let _e1248 = phi_13338_;
    let _e1251 = global_10.member_5[3u];
    let _e1252 = (_e1251 > 0.5f);
    if _e1252 {
        let _e1255 = global_10.member_1[2u];
        phi_13335_ = clamp(_e1255, 0f, 1f);
    } else {
        phi_13335_ = 0f;
    }
    let _e1258 = phi_13335_;
    phi_4062_ = _e1252;
    if _e1252 {
        let _e1259 = global_29;
        phi_4062_ = !(_e1259);
    }
    let _e1262 = phi_4062_;
    phi_13450_ = _e1248;
    if (_e1262 && (_e1258 <= 0f)) {
        phi_13450_ = -(_e1248);
    }
    let _e1267 = phi_13450_;
    let _e1269 = global.member_4;
    let _e1271 = normalize(_e1269.xyz);
    let _e1273 = global.member_6;
    let _e1274 = _e1273.xyz;
    let _e1275 = global_19;
    let _e1276 = (_e1274 - _e1275);
    let _e1277 = normalize(_e1276);
    let _e1279 = normalize((_e1271 + _e1277));
    let _e1280 = global_29;
    let _e1282 = (_e897 * select(-1f, 1f, _e1280));
    let _e1284 = global_30[0u];
    let _e1285 = (_e1284 > 0.5f);
    let _e1288 = global.member_5[3u];
    phi_14302_ = 1f;
    phi_14250_ = _e895;
    if ((_e1288 > 0.5f) && _e1285) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1294 = global.member_21[0u];
                let _e1295 = i32(_e1294);
                let _e1297 = global.member_20;
                let _e1302 = global.member_20[3u];
                let _e1303 = (dot(_e1297.xyz, _e1275) + _e1302);
                phi_13341_ = 0i;
                local_42 = _e1303;
                local_43 = _e1303;
                local_44 = _e1303;
                loop {
                    let _e1305 = phi_13341_;
                    local_23 = _e1305;
                    local_24 = _e1305;
                    local_25 = _e1305;
                    local_26 = _e1305;
                    local_27 = _e1305;
                    local_28 = _e1305;
                    local_29 = _e1305;
                    local_34 = _e1305;
                    local_35 = _e1305;
                    local_36 = _e1305;
                    let _e1307 = (_e1305 < (_e1295 - 1i));
                    phi_6662_ = _e1307;
                    if _e1307 {
                        let _e1310 = global.member_16[_e1305];
                        phi_6662_ = (_e1303 > _e1310);
                    }
                    let _e1313 = phi_6662_;
                    if _e1313 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_13341_ = (_e1305 + 1i);
                    }
                }
                let _e1317 = local_23;
                let _e1319 = global.member_16[_e1317];
                if (_e1303 > _e1319) {
                    phi_13419_ = vec3<f32>(1f, 1f, 1f);
                    phi_13418_ = 1f;
                    break;
                }
                let _e1321 = dot(_e1282, _e1271);
                let _e1325 = sqrt(max((1f - (_e1321 * _e1321)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1329 = global.member_25[2u];
                        let _e1330 = (_e1329 <= 0f);
                        local_30 = _e1329;
                        local_37 = _e1330;
                        local_38 = _e1329;
                        if _e1330 {
                            let _e1333 = global.member_22[2u];
                            phi_13343_ = _e1333;
                            break;
                        }
                        let _e1336 = global.member_14[0i];
                        let _e1339 = local_24;
                        let _e1341 = global.member_14[_e1339];
                        let _e1361 = global.member_25[3u];
                        phi_13343_ = max((_e1361 * (length(vec3<f32>(_e1341[0].x, _e1341[1].x, _e1341[2].x)) / length(vec3<f32>(_e1336[0].x, _e1336[1].x, _e1336[2].x)))), min(_e1361, 1f));
                        break;
                    }
                }
                let _e1366 = phi_13343_;
                let _e1369 = local_25;
                let _e1371 = global.member_18[_e1369];
                let _e1376 = (_e1275 + (_e1282 * (_e1371 * (1f + (_e1366 * _e1325)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1380 = local_26;
                        let _e1382 = global.member_14[_e1380];
                        let _e1387 = (_e1382 * vec4<f32>(_e1376.x, _e1376.y, _e1376.z, 1f));
                        let _e1389 = (_e1387.x < 0f);
                        phi_6852_ = _e1389;
                        if !(_e1389) {
                            phi_6852_ = (_e1387.x > 1f);
                        }
                        let _e1393 = phi_6852_;
                        phi_6859_ = _e1393;
                        if !(_e1393) {
                            phi_6859_ = (_e1387.y < 0f);
                        }
                        let _e1398 = phi_6859_;
                        phi_6866_ = _e1398;
                        if !(_e1398) {
                            phi_6866_ = (_e1387.y > 1f);
                        }
                        let _e1403 = phi_6866_;
                        if _e1403 {
                            phi_13361_ = 1f;
                            break;
                        }
                        let _e1405 = local_27;
                        let _e1409 = local_28;
                        let _e1415 = global.member_23;
                        let _e1416 = _e1415.xy;
                        let _e1417 = (vec2<f32>(f32((_e1405 & 1i)), f32((_e1409 >> bitcast<u32>(1i)))) * _e1416);
                        let _e1422 = local_29;
                        let _e1424 = global.member_19[_e1422];
                        let _e1425 = (min(_e1387.z, 1f) - _e1424);
                        let _e1428 = (_e1417 + (_e1387.xy * _e1416));
                        let _e1430 = global.member_22;
                        let _e1431 = _e1430.xy;
                        let _e1432 = (_e1431 * 0.5f);
                        let _e1433 = (_e1417 + _e1432);
                        let _e1435 = ((_e1417 + _e1416) - _e1432);
                        let _e1440 = vec4<f32>(_e1433.x, _e1433.y, _e1435.x, _e1435.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1443 = local_30;
                                let _e1444 = i32(_e1443);
                                if (_e1444 > 0i) {
                                    let _e1447 = global_3;
                                    let _e1451 = global.member_10[3u];
                                    let _e1459 = (fract((52.982918f * fract(dot((_e1447.xy + vec2((5.588238f * _e1451))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_13360_ = vec2<f32>(cos(_e1459), sin(_e1459));
                                    phi_13358_ = 0f;
                                    phi_13357_ = 0f;
                                    phi_13356_ = 0i;
                                    loop {
                                        let _e1466 = phi_13360_;
                                        let _e1468 = phi_13358_;
                                        let _e1470 = phi_13357_;
                                        let _e1472 = phi_13356_;
                                        local_31 = _e1470;
                                        local_32 = _e1468;
                                        if (_e1472 < _e1444) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1476 = ((f32(_e1472) + 0.5f) * (1f / f32(_e1444)));
                                            let _e1480 = (1f - (0.5f * _e1476));
                                            let _e1485 = clamp((_e1428 + ((_e1466 * sqrt(_e1476)) * (_e1431 * _e1366))), _e1440.xy, _e1440.zw);
                                            let _e1490 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1485.x, _e1485.y, _e1425).xy, _e1425);
                                            phi_13360_ = vec2<f32>(((_e1466.x * -0.7373688f) - (_e1466.y * 0.6754903f)), ((_e1466.x * 0.6754903f) + (_e1466.y * -0.7373688f)));
                                            phi_13358_ = (_e1468 + _e1480);
                                            phi_13357_ = (_e1470 + (_e1480 * _e1490));
                                            phi_13356_ = (_e1472 + 1i);
                                        }
                                    }
                                    let _e1505 = local_31;
                                    let _e1507 = local_32;
                                    phi_13359_ = (_e1505 / _e1507);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1512 = global.member_22[2u];
                                        let _e1513 = i32(_e1512);
                                        if (_e1513 <= 0i) {
                                            let _e1517 = clamp(_e1428, _e1440.xy, _e1440.zw);
                                            let _e1522 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1517.x, _e1517.y, _e1425).xy, _e1425);
                                            phi_13355_ = _e1522;
                                            break;
                                        }
                                        let _e1524 = ((_e1428 / _e1431) + vec2<f32>(0.5f, 0.5f));
                                        let _e1525 = floor(_e1524);
                                        let _e1526 = (_e1524 - _e1525);
                                        let _e1528 = (_e1513 == 1i);
                                        if _e1528 {
                                            let _e1529 = (_e1526 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1529);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1529);
                                            let _e1535 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1526) / _e1535) - vec2<f32>(1f, 1f));
                                            let _e1539 = local_18[1i];
                                            local_19[1i] = ((_e1526 / _e1539) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1543 = (_e1526 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1543);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1543);
                                            let _e1551 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1526 * 2f)) / _e1551) - vec2<f32>(2f, 2f));
                                            let _e1556 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1526) / _e1556);
                                            let _e1559 = local_18[2i];
                                            local_19[2i] = ((_e1526 / _e1559) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1564 = select(3i, 2i, _e1528);
                                        phi_13348_ = 0f;
                                        phi_13345_ = 0i;
                                        loop {
                                            let _e1566 = phi_13348_;
                                            let _e1568 = phi_13345_;
                                            local_33 = _e1566;
                                            if (_e1568 < _e1564) {
                                                phi_13354_ = _e1566;
                                                phi_13351_ = 0i;
                                                loop {
                                                    let _e1571 = phi_13354_;
                                                    let _e1573 = phi_13351_;
                                                    local_96 = _e1571;
                                                    if (_e1573 < _e1564) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1577 = local_19[_e1573][0u];
                                                        let _e1580 = local_19[_e1568][1u];
                                                        let _e1586 = clamp((_e1431 * ((_e1525 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1577, _e1580))), _e1440.xy, _e1440.zw);
                                                        let _e1589 = local_18[_e1573][0u];
                                                        let _e1592 = local_18[_e1568][1u];
                                                        let _e1598 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1586.x, _e1586.y, _e1425).xy, _e1425);
                                                        phi_13354_ = (_e1571 + ((_e1589 * _e1592) * _e1598));
                                                        phi_13351_ = (_e1573 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4959 = local_96;
                                                phi_13348_ = _e4959;
                                                phi_13345_ = (_e1568 + 1i);
                                            }
                                        }
                                        let _e1604 = local_33;
                                        phi_13355_ = (_e1604 * select(0.0069444445f, 0.0625f, _e1528));
                                        break;
                                    }
                                }
                                let _e1607 = phi_13355_;
                                phi_13359_ = _e1607;
                                break;
                            }
                        }
                        let _e1609 = phi_13359_;
                        phi_13361_ = _e1609;
                        break;
                    }
                }
                let _e1611 = phi_13361_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1613 = local_34;
                let _e1615 = local_20[_e1613];
                let _e1618 = local_35;
                let _e1620 = global.member_17[_e1618];
                phi_13416_ = _e1611;
                phi_13413_ = _e1615;
                if (_e1303 > _e1620) {
                    let _e1624 = ((_e1303 - _e1620) / (_e1319 - _e1620));
                    let _e1626 = local_36;
                    let _e1627 = (_e1626 + 1i);
                    if (_e1627 < _e1295) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1631 = local_37;
                                if _e1631 {
                                    let _e1634 = global.member_22[2u];
                                    phi_13372_ = _e1634;
                                    break;
                                }
                                let _e1637 = global.member_14[0i];
                                let _e1640 = global.member_14[_e1627];
                                let _e1660 = global.member_25[3u];
                                phi_13372_ = max((_e1660 * (length(vec3<f32>(_e1640[0].x, _e1640[1].x, _e1640[2].x)) / length(vec3<f32>(_e1637[0].x, _e1637[1].x, _e1637[2].x)))), min(_e1660, 1f));
                                break;
                            }
                        }
                        let _e1665 = phi_13372_;
                        let _e1668 = global.member_18[_e1627];
                        let _e1673 = (_e1275 + (_e1282 * (_e1668 * (1f + (_e1665 * _e1325)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1677 = global.member_14[_e1627];
                                let _e1682 = (_e1677 * vec4<f32>(_e1673.x, _e1673.y, _e1673.z, 1f));
                                let _e1684 = (_e1682.x < 0f);
                                phi_7338_ = _e1684;
                                if !(_e1684) {
                                    phi_7338_ = (_e1682.x > 1f);
                                }
                                let _e1688 = phi_7338_;
                                phi_7345_ = _e1688;
                                if !(_e1688) {
                                    phi_7345_ = (_e1682.y < 0f);
                                }
                                let _e1693 = phi_7345_;
                                phi_7352_ = _e1693;
                                if !(_e1693) {
                                    phi_7352_ = (_e1682.y > 1f);
                                }
                                let _e1698 = phi_7352_;
                                if _e1698 {
                                    phi_13391_ = 1f;
                                    break;
                                }
                                let _e1706 = global.member_23;
                                let _e1707 = _e1706.xy;
                                let _e1708 = (vec2<f32>(f32((_e1627 & 1i)), f32((_e1627 >> bitcast<u32>(1i)))) * _e1707);
                                let _e1713 = global.member_19[_e1627];
                                let _e1714 = (min(_e1682.z, 1f) - _e1713);
                                let _e1717 = (_e1708 + (_e1682.xy * _e1707));
                                let _e1719 = global.member_22;
                                let _e1720 = _e1719.xy;
                                let _e1721 = (_e1720 * 0.5f);
                                let _e1722 = (_e1708 + _e1721);
                                let _e1724 = ((_e1708 + _e1707) - _e1721);
                                let _e1729 = vec4<f32>(_e1722.x, _e1722.y, _e1724.x, _e1724.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1732 = local_38;
                                        let _e1733 = i32(_e1732);
                                        if (_e1733 > 0i) {
                                            let _e1736 = global_3;
                                            let _e1740 = global.member_10[3u];
                                            let _e1748 = (fract((52.982918f * fract(dot((_e1736.xy + vec2((5.588238f * _e1740))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_13390_ = vec2<f32>(cos(_e1748), sin(_e1748));
                                            phi_13388_ = 0f;
                                            phi_13387_ = 0f;
                                            phi_13386_ = 0i;
                                            loop {
                                                let _e1755 = phi_13390_;
                                                let _e1757 = phi_13388_;
                                                let _e1759 = phi_13387_;
                                                let _e1761 = phi_13386_;
                                                local_39 = _e1759;
                                                local_40 = _e1757;
                                                if (_e1761 < _e1733) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1765 = ((f32(_e1761) + 0.5f) * (1f / f32(_e1733)));
                                                    let _e1769 = (1f - (0.5f * _e1765));
                                                    let _e1774 = clamp((_e1717 + ((_e1755 * sqrt(_e1765)) * (_e1720 * _e1665))), _e1729.xy, _e1729.zw);
                                                    let _e1779 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1774.x, _e1774.y, _e1714).xy, _e1714);
                                                    phi_13390_ = vec2<f32>(((_e1755.x * -0.7373688f) - (_e1755.y * 0.6754903f)), ((_e1755.x * 0.6754903f) + (_e1755.y * -0.7373688f)));
                                                    phi_13388_ = (_e1757 + _e1769);
                                                    phi_13387_ = (_e1759 + (_e1769 * _e1779));
                                                    phi_13386_ = (_e1761 + 1i);
                                                }
                                            }
                                            let _e1794 = local_39;
                                            let _e1796 = local_40;
                                            phi_13389_ = (_e1794 / _e1796);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1801 = global.member_22[2u];
                                                let _e1802 = i32(_e1801);
                                                if (_e1802 <= 0i) {
                                                    let _e1806 = clamp(_e1717, _e1729.xy, _e1729.zw);
                                                    let _e1811 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1806.x, _e1806.y, _e1714).xy, _e1714);
                                                    phi_13385_ = _e1811;
                                                    break;
                                                }
                                                let _e1813 = ((_e1717 / _e1720) + vec2<f32>(0.5f, 0.5f));
                                                let _e1814 = floor(_e1813);
                                                let _e1815 = (_e1813 - _e1814);
                                                let _e1817 = (_e1802 == 1i);
                                                if _e1817 {
                                                    let _e1818 = (_e1815 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1818);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1818);
                                                    let _e1824 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1815) / _e1824) - vec2<f32>(1f, 1f));
                                                    let _e1828 = local_16[1i];
                                                    local_17[1i] = ((_e1815 / _e1828) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1832 = (_e1815 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1832);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1832);
                                                    let _e1840 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1815 * 2f)) / _e1840) - vec2<f32>(2f, 2f));
                                                    let _e1845 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1815) / _e1845);
                                                    let _e1848 = local_16[2i];
                                                    local_17[2i] = ((_e1815 / _e1848) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1853 = select(3i, 2i, _e1817);
                                                phi_13378_ = 0f;
                                                phi_13375_ = 0i;
                                                loop {
                                                    let _e1855 = phi_13378_;
                                                    let _e1857 = phi_13375_;
                                                    local_41 = _e1855;
                                                    if (_e1857 < _e1853) {
                                                        phi_13384_ = _e1855;
                                                        phi_13381_ = 0i;
                                                        loop {
                                                            let _e1860 = phi_13384_;
                                                            let _e1862 = phi_13381_;
                                                            local_97 = _e1860;
                                                            if (_e1862 < _e1853) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1866 = local_17[_e1862][0u];
                                                                let _e1869 = local_17[_e1857][1u];
                                                                let _e1875 = clamp((_e1720 * ((_e1814 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1866, _e1869))), _e1729.xy, _e1729.zw);
                                                                let _e1878 = local_16[_e1862][0u];
                                                                let _e1881 = local_16[_e1857][1u];
                                                                let _e1887 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1875.x, _e1875.y, _e1714).xy, _e1714);
                                                                phi_13384_ = (_e1860 + ((_e1878 * _e1881) * _e1887));
                                                                phi_13381_ = (_e1862 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4984 = local_97;
                                                        phi_13378_ = _e4984;
                                                        phi_13375_ = (_e1857 + 1i);
                                                    }
                                                }
                                                let _e1893 = local_41;
                                                phi_13385_ = (_e1893 * select(0.0069444445f, 0.0625f, _e1817));
                                                break;
                                            }
                                        }
                                        let _e1896 = phi_13385_;
                                        phi_13389_ = _e1896;
                                        break;
                                    }
                                }
                                let _e1898 = phi_13389_;
                                phi_13391_ = _e1898;
                                break;
                            }
                        }
                        let _e1900 = phi_13391_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1903 = local_21[_e1627];
                        phi_13417_ = mix(_e1611, _e1900, _e1624);
                        phi_13414_ = mix(_e1615, _e1903, vec3(_e1624));
                    } else {
                        phi_13417_ = mix(_e1611, 1f, _e1624);
                        phi_13414_ = _e1615;
                    }
                    let _e1908 = phi_13417_;
                    let _e1910 = phi_13414_;
                    phi_13416_ = _e1908;
                    phi_13413_ = _e1910;
                }
                let _e1912 = phi_13416_;
                let _e1914 = phi_13413_;
                let _e1917 = global.member_22[3u];
                phi_13419_ = select(vec3<f32>(1f, 1f, 1f), _e1914, vec3((_e1917 > 0.5f)));
                phi_13418_ = _e1912;
                break;
            }
        }
        let _e1922 = phi_13419_;
        let _e1924 = phi_13418_;
        phi_14303_ = _e1924;
        if (_e1924 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1928 = smoothstep(0f, 0.05f, dot(_e1267, _e1271));
                    let _e1931 = global.member_21[1u];
                    if ((_e1931 < 0.5f) || (_e1928 <= 0f)) {
                        phi_13499_ = 1f;
                        break;
                    }
                    let _e1937 = global.member_24[3u];
                    let _e1938 = i32(_e1937);
                    let _e1939 = global_3;
                    let _e1941 = vec2<i32>(_e1939.xy);
                    let _e1951 = i32(_e1931);
                    let _e1953 = local_42;
                    let _e1957 = local_43;
                    phi_13479_ = 0f;
                    phi_13478_ = 255f;
                    phi_13477_ = 0f;
                    phi_13476_ = -1i;
                    phi_13486_ = (0.1f * _e1957);
                    loop {
                        let _e1960 = phi_13479_;
                        let _e1962 = phi_13478_;
                        let _e1964 = phi_13477_;
                        let _e1966 = phi_13476_;
                        let _e1968 = phi_13486_;
                        local_45 = _e1964;
                        local_46 = _e1964;
                        local_47 = _e1960;
                        local_48 = _e1962;
                        if (_e1966 <= 1i) {
                            phi_13494_ = _e1964;
                            phi_13490_ = _e1960;
                            phi_13485_ = _e1968;
                            phi_13481_ = -1i;
                            phi_15167_ = _e1962;
                            loop {
                                let _e1971 = phi_13494_;
                                let _e1973 = phi_13490_;
                                let _e1975 = phi_13485_;
                                let _e1977 = phi_13481_;
                                let _e1979 = phi_15167_;
                                local_98 = _e1973;
                                local_99 = _e1979;
                                local_100 = _e1971;
                                local_101 = _e1975;
                                if (_e1977 <= 1i) {
                                    let _e1982 = ((_e1941 >> bitcast<vec2<u32>>(vec2(_e1938))) + vec2<i32>(_e1977, _e1966));
                                    let _e1984 = (_e1982.x < 0i);
                                    phi_7841_ = _e1984;
                                    if !(_e1984) {
                                        phi_7841_ = (_e1982.y < 0i);
                                    }
                                    let _e1989 = phi_7841_;
                                    phi_7849_ = _e1989;
                                    if !(_e1989) {
                                        phi_7849_ = (_e1982.x >= _e1951);
                                    }
                                    let _e1993 = phi_7849_;
                                    if _e1993 {
                                        phi_15179_ = _e1971;
                                        phi_15178_ = _e1973;
                                        phi_15176_ = _e1975;
                                        phi_15168_ = _e1979;
                                        continue;
                                    }
                                    let _e1998 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1941) / vec2(f32((1i << bitcast<u32>(_e1938))))) - vec2<f32>(_e1982)))), vec2<f32>(0f, 0f));
                                    let _e2001 = (_e1998.x * _e1998.y);
                                    let _e2007 = global_4.member[((_e1982.y * _e1951) + _e1982.x)];
                                    let _e2011 = local_44;
                                    let _e2013 = abs((bitcast<f32>((_e2007 & 4294967040u)) - _e2011));
                                    let _e2014 = (_e2013 < _e1975);
                                    phi_15171_ = _e1979;
                                    if _e2014 {
                                        phi_15171_ = f32((_e2007 & 255u));
                                    }
                                    let _e2018 = phi_15171_;
                                    let _e2019 = select(_e1975, _e2013, _e2014);
                                    if ((_e2001 <= 0f) || (_e2013 > ((0.005f * _e1953) + 0.001f))) {
                                        phi_15179_ = _e1971;
                                        phi_15178_ = _e1973;
                                        phi_15176_ = _e2019;
                                        phi_15168_ = _e2018;
                                        continue;
                                    }
                                    phi_15179_ = (_e1971 + _e2001);
                                    phi_15178_ = (_e1973 + (_e2001 * f32((_e2007 & 255u))));
                                    phi_15176_ = _e2019;
                                    phi_15168_ = _e2018;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2029 = phi_15179_;
                                    let _e2031 = phi_15178_;
                                    let _e2033 = phi_15176_;
                                    let _e2035 = phi_15168_;
                                    phi_13494_ = _e2029;
                                    phi_13490_ = _e2031;
                                    phi_13485_ = _e2033;
                                    phi_13481_ = (_e1977 + 1i);
                                    phi_15167_ = _e2035;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5002 = local_98;
                            phi_13479_ = _e5002;
                            let _e5005 = local_99;
                            phi_13478_ = _e5005;
                            let _e5008 = local_100;
                            phi_13477_ = _e5008;
                            phi_13476_ = (_e1966 + 1i);
                            let _e5012 = local_101;
                            phi_13486_ = _e5012;
                        }
                    }
                    let _e2039 = local_45;
                    if (_e2039 > 0f) {
                        let _e2042 = local_46;
                        let _e2045 = local_47;
                        phi_13480_ = (_e2045 / (255f * _e2042));
                    } else {
                        let _e2048 = local_48;
                        phi_13480_ = (_e2048 * 0.003921569f);
                    }
                    let _e2051 = phi_13480_;
                    phi_13499_ = mix(1f, _e2051, _e1928);
                    break;
                }
            }
            let _e2054 = phi_13499_;
            phi_14303_ = (_e1924 * _e2054);
        }
        let _e2057 = phi_14303_;
        phi_14302_ = _e2057;
        phi_14250_ = (_e895 * _e1922);
    }
    let _e2060 = phi_14302_;
    let _e2062 = phi_14250_;
    let _e2064 = global.member_5;
    let _e2068 = global.member_4[3u];
    let _e2069 = (_e2064.xyz * _e2068);
    let _e2070 = (_e900 > 0.5f);
    if _e2070 {
        phi_13939_ = 1f;
    } else {
        let _e2073 = global_10.member_4[3u];
        if _e296 {
            phi_13832_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e2078 = textureSampleGrad(global_24, global_7, _e444, _e442.xy, _e442.zw);
                phi_13832_ = (_e2078 * _e446.x);
            }
            let _e2081 = phi_13832_;
            phi_13936_ = _e2081;
            if (_e446.y > 0f) {
                let _e2086 = textureSampleGrad(global_24, global_7, _e440, _e438.xy, _e438.zw);
                phi_13936_ = (_e2081 + (_e2086 * _e446.y));
            }
            let _e2090 = phi_13936_;
            phi_13937_ = _e2090;
            if (_e446.z > 0f) {
                let _e2095 = textureSampleGrad(global_24, global_7, _e436, _e434.xy, _e434.zw);
                phi_13937_ = (_e2090 + (_e2095 * _e446.z));
            }
            let _e2099 = phi_13937_;
            phi_13938_ = _e2099;
        } else {
            let _e2100 = textureSample(global_24, global_7, _e292);
            phi_13938_ = _e2100;
        }
        let _e2102 = phi_13938_;
        phi_13939_ = (1f + (_e2073 * (_e2102.x - 1f)));
    }
    let _e2108 = phi_13939_;
    phi_14046_ = _e2108;
    if _e901 {
        let _e2111 = global_10.member_4[3u];
        if _e296 {
            phi_13964_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e2116 = textureSampleGrad(global_31, global_7, _e444, _e442.xy, _e442.zw);
                phi_13964_ = (_e2116 * _e446.x);
            }
            let _e2119 = phi_13964_;
            phi_13976_ = _e2119;
            if (_e446.y > 0f) {
                let _e2124 = textureSampleGrad(global_31, global_7, _e440, _e438.xy, _e438.zw);
                phi_13976_ = (_e2119 + (_e2124 * _e446.y));
            }
            let _e2128 = phi_13976_;
            phi_13977_ = _e2128;
            if (_e446.z > 0f) {
                let _e2133 = textureSampleGrad(global_31, global_7, _e436, _e434.xy, _e434.zw);
                phi_13977_ = (_e2128 + (_e2133 * _e446.z));
            }
            let _e2137 = phi_13977_;
            phi_13978_ = _e2137;
        } else {
            let _e2138 = textureSample(global_31, global_7, _e292);
            phi_13978_ = _e2138;
        }
        let _e2140 = phi_13978_;
        phi_14046_ = ((1f + (_e2111 * (_e2140.x - 1f))) * _e944.w);
    }
    let _e2148 = phi_14046_;
    let _e2150 = global_12[3u];
    let _e2151 = abs(_e2150);
    phi_14405_ = _e2148;
    if (_e2151 > 0f) {
        phi_14405_ = (_e2148 * min(_e2151, 1f));
    }
    let _e2156 = phi_14405_;
    if !(_e1252) {
        let _e2158 = dot(_e1267, _e1271);
        let _e2165 = global_10.member_1[3u];
        let _e2169 = global_10.member_1[2u];
        let _e2176 = global.member_29[0u];
        if (_e2176 > 0.5f) {
            let _e2179 = global.member_29;
            let _e2186 = ((_e2179.z * _e1267.x) - (_e2179.w * _e1267.z));
            let _e2190 = ((_e2179.w * _e1267.x) + (_e2179.z * _e1267.z));
            let _e2194 = (1.092548f * _e2186);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1267.y), (0.488603f * _e2190), (0.488603f * _e2186), (_e2194 * _e1267.y), ((1.092548f * _e1267.y) * _e2190), (0.315392f * (((3f * _e2190) * _e2190) - 1f)), (_e2194 * _e2190), (0.546274f * ((_e2186 * _e2186) - (_e1267.y * _e1267.y))));
            phi_14788_ = vec3<f32>(0f, 0f, 0f);
            phi_14787_ = 0i;
            loop {
                let _e2209 = phi_14788_;
                let _e2211 = phi_14787_;
                local_49 = _e2209;
                if (_e2211 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2215 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2211, 0i)), 0i);
                    let _e2218 = local_15[_e2211];
                    phi_14788_ = (_e2209 + (_e2215.xyz * _e2218));
                    phi_14787_ = (_e2211 + 1i);
                }
            }
            let _e2223 = local_49;
            let _e2227 = global.member_29[1u];
            phi_14789_ = (max(_e2223, vec3<f32>(0f, 0f, 0f)) * _e2227);
        } else {
            let _e2230 = global.member_9;
            let _e2233 = global.member_8;
            let _e2242 = global.member_8[3u];
            phi_14789_ = (mix(_e2230.xyz, _e2233.xyz, vec3(((_e1267.y * 0.5f) + 0.5f))) * _e2242);
        }
        let _e2245 = phi_14789_;
        let _e2251 = ((_e2062 * ((_e2245 * _e2156) + ((_e2069 * max(_e2158, 0f)) * _e2060))) + ((_e2069 * ((pow(max(dot(_e1267, _e1279), 0f), _e2165) * _e2169) * step(0f, _e2158))) * _e2060));
        switch bitcast<i32>(0u) {
            default: {
                let _e2255 = global.member_35[0u];
                if (_e2255 < 0.5f) {
                    phi_14889_ = 1f;
                    phi_14870_ = vec3<f32>(0f, 0f, 0f);
                    phi_14861_ = 1f;
                    phi_14838_ = false;
                    break;
                }
                let _e2257 = i32(_e2255);
                let _e2260 = global.member_35[1u];
                let _e2261 = i32(_e2260);
                let _e2262 = (_e2257 * _e2261);
                let _e2265 = global.member_35[3u];
                let _e2268 = global_3;
                let _e2274 = global.member_35[2u];
                let _e2278 = f32((1i << bitcast<u32>(i32(_e2274))));
                let _e2280 = (vec2<f32>(vec2<i32>(_e2268.xy)) / vec2(_e2278));
                let _e2282 = vec2<i32>(floor(_e2280));
                let _e2284 = (_e2280 - vec2<f32>(_e2282));
                let _e2285 = length(_e1276);
                let _e2288 = fwidth(_e2285);
                phi_14804_ = 0f;
                phi_14801_ = vec3<f32>(0f, 0f, 0f);
                phi_14798_ = 0f;
                phi_14797_ = 0f;
                phi_14796_ = 0i;
                loop {
                    let _e2293 = phi_14804_;
                    let _e2295 = phi_14801_;
                    let _e2297 = phi_14798_;
                    let _e2299 = phi_14797_;
                    let _e2301 = phi_14796_;
                    local_50 = _e2299;
                    local_51 = _e2299;
                    local_52 = _e2297;
                    local_53 = _e2299;
                    local_54 = _e2299;
                    local_55 = _e2299;
                    local_56 = _e2295;
                    local_57 = _e2293;
                    local_58 = _e2299;
                    if (_e2301 < 4i) {
                        let _e2306 = vec2<i32>((_e2301 & 1i), (_e2301 >> bitcast<u32>(1i)));
                        let _e2311 = min((_e2282 + _e2306), vec2<i32>((_e2257 - 1i), (_e2261 - 1i)));
                        let _e2315 = ((_e2311.y * _e2257) + _e2311.x);
                        let _e2318 = global_5.member[_e2315];
                        if (abs((bitcast<f32>((_e2318 & 4294967040u)) - _e2285)) > (((0.01f * _e2285) + 0.01f) + ((1.5f * _e2288) * _e2278))) {
                            phi_15225_ = _e2293;
                            phi_15222_ = _e2295;
                            phi_15213_ = _e2297;
                            phi_15208_ = _e2299;
                            continue;
                        }
                        let _e2326 = mix((vec2<f32>(1f, 1f) - _e2284), _e2284, vec2<f32>(_e2306));
                        let _e2330 = max((_e2326.x * _e2326.y), 0.01f);
                        phi_15227_ = _e2293;
                        phi_15224_ = _e2295;
                        if ((i32((_e2265 + 0.5f)) & 2i) != 0i) {
                            let _e2342 = global_5.member[((2i * _e2262) + _e2315)];
                            let _e2367 = global_5.member[((3i * _e2262) + _e2315)];
                            phi_15227_ = (_e2293 + (_e2330 * bitcast<f32>(_e2367)));
                            phi_15224_ = (_e2295 + ((vec3<f32>(f32((_e2342 & 511u)), f32(((_e2342 >> bitcast<u32>(9i)) & 511u)), f32(((_e2342 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2342 >> bitcast<u32>(27i))) - 24i)))) * _e2330));
                        }
                        let _e2372 = phi_15227_;
                        let _e2374 = phi_15224_;
                        phi_15225_ = _e2372;
                        phi_15222_ = _e2374;
                        phi_15213_ = (_e2297 + (_e2330 * f32((_e2318 & 255u))));
                        phi_15208_ = (_e2299 + _e2330);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2376 = phi_15225_;
                        let _e2378 = phi_15222_;
                        let _e2380 = phi_15213_;
                        let _e2382 = phi_15208_;
                        phi_14804_ = _e2376;
                        phi_14801_ = _e2378;
                        phi_14798_ = _e2380;
                        phi_14797_ = _e2382;
                        phi_14796_ = (_e2301 + 1i);
                    }
                }
                let _e2385 = local_50;
                if (_e2385 < 0.0001f) {
                    phi_14889_ = 1f;
                    phi_14870_ = vec3<f32>(0f, 0f, 0f);
                    phi_14861_ = 1f;
                    phi_14838_ = false;
                    break;
                }
                let _e2388 = local_51;
                let _e2391 = local_52;
                let _e2394 = local_53;
                let _e2396 = local_54;
                let _e2398 = local_55;
                let _e2401 = local_56;
                let _e2404 = local_57;
                let _e2406 = local_58;
                phi_14889_ = (_e2391 / (255f * _e2388));
                phi_14870_ = (_e2401 / vec3<f32>(_e2394, _e2396, _e2398));
                phi_14861_ = (_e2404 / _e2406);
                phi_14838_ = true;
                break;
            }
        }
        let _e2409 = phi_14889_;
        let _e2411 = phi_14870_;
        let _e2413 = phi_14861_;
        let _e2415 = phi_14838_;
        phi_14938_ = _e2251;
        if _e2415 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2419 = global.member_35[3u];
                    let _e2421 = i32((_e2419 + 0.5f));
                    if ((_e2421 & 1i) != 0i) {
                        phi_14909_ = max(vec3(_e2409), (((((((_e2062 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e2409) + ((_e2062 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e2409) + ((_e2062 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e2409));
                    } else {
                        phi_14909_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e2438 = phi_14909_;
                    let _e2439 = (_e2245 * _e2438);
                    if ((_e2421 & 2i) == 0i) {
                        phi_14910_ = _e2439;
                        break;
                    }
                    let _e2446 = global.member_36[1u];
                    phi_14910_ = mix(_e2439, (_e2411 + (_e2439 * _e2413)), vec3(_e2446));
                    break;
                }
            }
            let _e2450 = phi_14910_;
            phi_14938_ = (_e2251 + ((_e2062 * (_e2450 - _e2245)) * _e2156));
        }
        let _e2456 = phi_14938_;
        let _e2459 = global.member_13[3u];
        phi_14937_ = _e2456;
        if (_e2459 > 0.5f) {
            let _e2462 = global.member_11;
            let _e2467 = global.member_11[3u];
            let _e2469 = global_3;
            let _e2470 = _e2469.xy;
            let _e2472 = global.member_12;
            let _e2477 = global.member_13;
            let _e2480 = clamp(floor((_e2470 * _e2472.xy)), vec2<f32>(0f, 0f), (_e2477.xy - vec2<f32>(1f, 1f)));
            let _e2485 = global.member_12[2u];
            let _e2489 = global.member_12[3u];
            let _e2494 = global.member_13[2u];
            let _e2499 = global.member_13[1u];
            let _e2505 = global.member_13[0u];
            let _e2509 = u32(((((clamp(floor(((log2(max((dot(_e2462.xyz, _e1275) + _e2467), 0.000001f)) * _e2485) + _e2489)), 0f, (_e2494 - 1f)) * _e2499) + _e2480.y) * _e2505) + _e2480.x));
            let _e2516 = global_22.member[(_e2509 >> bitcast<u32>(2i))][(_e2509 & 3u)];
            let _e2517 = (_e2516 & 65535u);
            phi_14939_ = _e2456;
            phi_14935_ = _e2517;
            loop {
                let _e2521 = phi_14939_;
                let _e2523 = phi_14935_;
                local_105 = _e2521;
                if (_e2523 < (_e2517 + (_e2516 >> bitcast<u32>(16i)))) {
                    let _e2526 = (_e2523 / 3u);
                    let _e2533 = global_23.member[(_e2526 >> bitcast<u32>(2i))][(_e2526 & 3u)];
                    let _e2539 = ((_e2533 >> bitcast<u32>(((_e2523 - (_e2526 * 3u)) * 10u))) & 1023u);
                    let _e2542 = global_18.member[_e2539];
                    let _e2544 = (_e2542.xyz - _e1275);
                    let _e2545 = dot(_e2544, _e2544);
                    let _e2547 = (_e2545 * _e2542.w);
                    let _e2550 = clamp((1f - (_e2547 * _e2547)), 0f, 1f);
                    let _e2553 = (_e2544 * inverseSqrt(max(_e2545, 0.00000001f)));
                    let _e2556 = global_20.member[_e2539];
                    let _e2559 = global_21.member[_e2539];
                    let _e2567 = clamp(((dot(-(_e2553), _e2559.xyz) * _e2556.w) + _e2559.w), 0f, 1f);
                    let _e2574 = (_e2556.xyz * ((((_e2550 * _e2550) * _e2567) * _e2567) / max(_e2545, 0.0001f)));
                    phi_15122_ = _e2574;
                    if _e1285 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2578 = global.member_21[2u];
                                let _e2579 = u32(_e2578);
                                if (_e2539 < _e2579) {
                                    let _e2583 = global.member_26[_e2539];
                                    let _e2586 = global.member_15[_e2539];
                                    let _e2595 = (_e2583.z * max((_e2586 * vec4<f32>(_e1275.x, _e1275.y, _e1275.z, 1f)).w, 0f));
                                    let _e2598 = global.member_25[0u];
                                    let _e2604 = global.member_25[1u];
                                    let _e2607 = ((_e1275 + (_e1282 * (_e2595 * _e2598))) + (_e2553 * (_e2595 * _e2604)));
                                    let _e2612 = (_e2586 * vec4<f32>(_e2607.x, _e2607.y, _e2607.z, 1f));
                                    if (_e2612.w <= 0f) {
                                        phi_15043_ = 1f;
                                        break;
                                    }
                                    let _e2617 = (_e2612.xyz / vec3(_e2612.w));
                                    let _e2619 = (_e2617.x < 0f);
                                    phi_8963_ = _e2619;
                                    if !(_e2619) {
                                        phi_8963_ = (_e2617.x > 1f);
                                    }
                                    let _e2623 = phi_8963_;
                                    phi_8970_ = _e2623;
                                    if !(_e2623) {
                                        phi_8970_ = (_e2617.y < 0f);
                                    }
                                    let _e2628 = phi_8970_;
                                    phi_8977_ = _e2628;
                                    if !(_e2628) {
                                        phi_8977_ = (_e2617.y > 1f);
                                    }
                                    let _e2633 = phi_8977_;
                                    phi_8984_ = _e2633;
                                    if !(_e2633) {
                                        phi_8984_ = (_e2617.z > 1f);
                                    }
                                    let _e2638 = phi_8984_;
                                    if _e2638 {
                                        phi_15043_ = 1f;
                                        break;
                                    }
                                    let _e2641 = _e2583.xy;
                                    let _e2643 = global.member_23;
                                    let _e2644 = _e2643.zw;
                                    let _e2647 = global.member_25[3u];
                                    let _e2649 = (_e2641 + (_e2617.xy * _e2644));
                                    let _e2651 = global.member_22;
                                    let _e2652 = _e2651.xy;
                                    let _e2653 = (_e2652 * 0.5f);
                                    let _e2654 = (_e2641 + _e2653);
                                    let _e2656 = ((_e2641 + _e2644) - _e2653);
                                    let _e2661 = vec4<f32>(_e2654.x, _e2654.y, _e2656.x, _e2656.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2665 = global.member_25[2u];
                                            let _e2666 = i32(_e2665);
                                            if (_e2666 > 0i) {
                                                let _e2671 = global.member_10[3u];
                                                let _e2679 = (fract((52.982918f * fract(dot((_e2470 + vec2((5.588238f * _e2671))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_15042_ = vec2<f32>(cos(_e2679), sin(_e2679));
                                                phi_15040_ = 0f;
                                                phi_15039_ = 0f;
                                                phi_15038_ = 0i;
                                                loop {
                                                    let _e2686 = phi_15042_;
                                                    let _e2688 = phi_15040_;
                                                    let _e2690 = phi_15039_;
                                                    let _e2692 = phi_15038_;
                                                    local_59 = _e2690;
                                                    local_60 = _e2688;
                                                    if (_e2692 < _e2666) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2696 = ((f32(_e2692) + 0.5f) * (1f / f32(_e2666)));
                                                        let _e2700 = (1f - (0.5f * _e2696));
                                                        let _e2705 = clamp((_e2649 + ((_e2686 * sqrt(_e2696)) * (_e2652 * _e2647))), _e2661.xy, _e2661.zw);
                                                        let _e2710 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2705.x, _e2705.y, _e2617.z).xy, _e2617.z);
                                                        phi_15042_ = vec2<f32>(((_e2686.x * -0.7373688f) - (_e2686.y * 0.6754903f)), ((_e2686.x * 0.6754903f) + (_e2686.y * -0.7373688f)));
                                                        phi_15040_ = (_e2688 + _e2700);
                                                        phi_15039_ = (_e2690 + (_e2700 * _e2710));
                                                        phi_15038_ = (_e2692 + 1i);
                                                    }
                                                }
                                                let _e2725 = local_59;
                                                let _e2727 = local_60;
                                                phi_15041_ = (_e2725 / _e2727);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2732 = global.member_22[2u];
                                                    let _e2733 = i32(_e2732);
                                                    if (_e2733 <= 0i) {
                                                        let _e2737 = clamp(_e2649, _e2661.xy, _e2661.zw);
                                                        let _e2742 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2737.x, _e2737.y, _e2617.z).xy, _e2617.z);
                                                        phi_15037_ = _e2742;
                                                        break;
                                                    }
                                                    let _e2744 = ((_e2649 / _e2652) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2745 = floor(_e2744);
                                                    let _e2746 = (_e2744 - _e2745);
                                                    let _e2748 = (_e2733 == 1i);
                                                    if _e2748 {
                                                        let _e2749 = (_e2746 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2749);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2749);
                                                        let _e2755 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2746) / _e2755) - vec2<f32>(1f, 1f));
                                                        let _e2759 = local_11[1i];
                                                        local_12[1i] = ((_e2746 / _e2759) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2763 = (_e2746 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2763);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2763);
                                                        let _e2771 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2746 * 2f)) / _e2771) - vec2<f32>(2f, 2f));
                                                        let _e2776 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2746) / _e2776);
                                                        let _e2779 = local_11[2i];
                                                        local_12[2i] = ((_e2746 / _e2779) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2784 = select(3i, 2i, _e2748);
                                                    phi_15030_ = 0f;
                                                    phi_15027_ = 0i;
                                                    loop {
                                                        let _e2786 = phi_15030_;
                                                        let _e2788 = phi_15027_;
                                                        local_61 = _e2786;
                                                        if (_e2788 < _e2784) {
                                                            phi_15036_ = _e2786;
                                                            phi_15033_ = 0i;
                                                            loop {
                                                                let _e2791 = phi_15036_;
                                                                let _e2793 = phi_15033_;
                                                                local_103 = _e2791;
                                                                if (_e2793 < _e2784) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2797 = local_12[_e2793][0u];
                                                                    let _e2800 = local_12[_e2788][1u];
                                                                    let _e2806 = clamp((_e2652 * ((_e2745 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2797, _e2800))), _e2661.xy, _e2661.zw);
                                                                    let _e2809 = local_11[_e2793][0u];
                                                                    let _e2812 = local_11[_e2788][1u];
                                                                    let _e2818 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2806.x, _e2806.y, _e2617.z).xy, _e2617.z);
                                                                    phi_15036_ = (_e2791 + ((_e2809 * _e2812) * _e2818));
                                                                    phi_15033_ = (_e2793 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5093 = local_103;
                                                            phi_15030_ = _e5093;
                                                            phi_15027_ = (_e2788 + 1i);
                                                        }
                                                    }
                                                    let _e2824 = local_61;
                                                    phi_15037_ = (_e2824 * select(0.0069444445f, 0.0625f, _e2748));
                                                    break;
                                                }
                                            }
                                            let _e2827 = phi_15037_;
                                            phi_15041_ = _e2827;
                                            break;
                                        }
                                    }
                                    let _e2829 = phi_15041_;
                                    phi_15043_ = _e2829;
                                    break;
                                }
                                let _e2830 = (_e2539 - _e2579);
                                let _e2833 = global.member_21[3u];
                                if (_e2830 >= u32(_e2833)) {
                                    phi_15043_ = 1f;
                                    break;
                                }
                                let _e2838 = global.member_27[_e2830];
                                let _e2841 = global.member_28[_e2830];
                                let _e2843 = _e2838.xyz;
                                let _e2846 = (_e2838.w * length((_e1275 - _e2843)));
                                let _e2849 = global.member_25[0u];
                                let _e2855 = global.member_25[1u];
                                let _e2859 = (((_e1275 + (_e1282 * (_e2846 * _e2849))) + (_e2553 * (_e2846 * _e2855))) - _e2843);
                                let _e2860 = abs(_e2859);
                                let _e2863 = (_e2860.x >= _e2860.y);
                                phi_9056_ = _e2863;
                                if _e2863 {
                                    phi_9056_ = (_e2860.x >= _e2860.z);
                                }
                                let _e2867 = phi_9056_;
                                if _e2867 {
                                    phi_15009_ = select(1i, 0i, (_e2859.x > 0f));
                                    phi_15007_ = _e2860.x;
                                } else {
                                    let _e2872 = (_e2860.y >= _e2860.z);
                                    if _e2872 {
                                        phi_15010_ = select(3i, 2i, (_e2859.y > 0f));
                                    } else {
                                        phi_15010_ = select(5i, 4i, (_e2859.z > 0f));
                                    }
                                    let _e2880 = phi_15010_;
                                    phi_15009_ = _e2880;
                                    phi_15007_ = select(_e2860.z, _e2860.y, _e2872);
                                }
                                let _e2883 = phi_15009_;
                                let _e2885 = phi_15007_;
                                if (_e2885 <= 0f) {
                                    phi_15043_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2888 = local_13[_e2883];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2891 = local_14[_e2883];
                                let _e2896 = global.member_24[2u];
                                let _e2899 = (vec2<f32>(dot(_e2859, _e2888), dot(_e2859, _e2891)) / vec2((_e2885 * _e2896)));
                                let _e2903 = (_e2841.z + (_e2841.w / _e2885));
                                if (_e2903 > 1f) {
                                    phi_15043_ = 1f;
                                    break;
                                }
                                let _e2918 = global.member_24;
                                let _e2919 = _e2918.xy;
                                let _e2921 = (_e2841.xy + (vec2<f32>(f32((_e2883 - (i32(floor((f32(_e2883) / f32(3i)))) * 3i))), f32((_e2883 / 3i))) * _e2919));
                                let _e2931 = global.member_25[3u];
                                let _e2933 = (_e2921 + (vec2<f32>((0.5f + (0.5f * _e2899.x)), (0.5f - (0.5f * _e2899.y))) * _e2919));
                                let _e2935 = global.member_22;
                                let _e2936 = _e2935.xy;
                                let _e2937 = (_e2936 * 0.5f);
                                let _e2938 = (_e2921 + _e2937);
                                let _e2940 = ((_e2921 + _e2919) - _e2937);
                                let _e2945 = vec4<f32>(_e2938.x, _e2938.y, _e2940.x, _e2940.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2949 = global.member_25[2u];
                                        let _e2950 = i32(_e2949);
                                        if (_e2950 > 0i) {
                                            let _e2955 = global.member_10[3u];
                                            let _e2963 = (fract((52.982918f * fract(dot((_e2470 + vec2((5.588238f * _e2955))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_15026_ = vec2<f32>(cos(_e2963), sin(_e2963));
                                            phi_15024_ = 0f;
                                            phi_15023_ = 0f;
                                            phi_15022_ = 0i;
                                            loop {
                                                let _e2970 = phi_15026_;
                                                let _e2972 = phi_15024_;
                                                let _e2974 = phi_15023_;
                                                let _e2976 = phi_15022_;
                                                local_62 = _e2974;
                                                local_63 = _e2972;
                                                if (_e2976 < _e2950) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2980 = ((f32(_e2976) + 0.5f) * (1f / f32(_e2950)));
                                                    let _e2984 = (1f - (0.5f * _e2980));
                                                    let _e2989 = clamp((_e2933 + ((_e2970 * sqrt(_e2980)) * (_e2936 * _e2931))), _e2945.xy, _e2945.zw);
                                                    let _e2994 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2989.x, _e2989.y, _e2903).xy, _e2903);
                                                    phi_15026_ = vec2<f32>(((_e2970.x * -0.7373688f) - (_e2970.y * 0.6754903f)), ((_e2970.x * 0.6754903f) + (_e2970.y * -0.7373688f)));
                                                    phi_15024_ = (_e2972 + _e2984);
                                                    phi_15023_ = (_e2974 + (_e2984 * _e2994));
                                                    phi_15022_ = (_e2976 + 1i);
                                                }
                                            }
                                            let _e3009 = local_62;
                                            let _e3011 = local_63;
                                            phi_15025_ = (_e3009 / _e3011);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3016 = global.member_22[2u];
                                                let _e3017 = i32(_e3016);
                                                if (_e3017 <= 0i) {
                                                    let _e3021 = clamp(_e2933, _e2945.xy, _e2945.zw);
                                                    let _e3026 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3021.x, _e3021.y, _e2903).xy, _e2903);
                                                    phi_15021_ = _e3026;
                                                    break;
                                                }
                                                let _e3028 = ((_e2933 / _e2936) + vec2<f32>(0.5f, 0.5f));
                                                let _e3029 = floor(_e3028);
                                                let _e3030 = (_e3028 - _e3029);
                                                let _e3032 = (_e3017 == 1i);
                                                if _e3032 {
                                                    let _e3033 = (_e3030 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e3033);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e3033);
                                                    let _e3039 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e3030) / _e3039) - vec2<f32>(1f, 1f));
                                                    let _e3043 = local_9[1i];
                                                    local_10[1i] = ((_e3030 / _e3043) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3047 = (_e3030 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e3047);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e3047);
                                                    let _e3055 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e3030 * 2f)) / _e3055) - vec2<f32>(2f, 2f));
                                                    let _e3060 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e3030) / _e3060);
                                                    let _e3063 = local_9[2i];
                                                    local_10[2i] = ((_e3030 / _e3063) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3068 = select(3i, 2i, _e3032);
                                                phi_15014_ = 0f;
                                                phi_15011_ = 0i;
                                                loop {
                                                    let _e3070 = phi_15014_;
                                                    let _e3072 = phi_15011_;
                                                    local_64 = _e3070;
                                                    if (_e3072 < _e3068) {
                                                        phi_15020_ = _e3070;
                                                        phi_15017_ = 0i;
                                                        loop {
                                                            let _e3075 = phi_15020_;
                                                            let _e3077 = phi_15017_;
                                                            local_104 = _e3075;
                                                            if (_e3077 < _e3068) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3081 = local_10[_e3077][0u];
                                                                let _e3084 = local_10[_e3072][1u];
                                                                let _e3090 = clamp((_e2936 * ((_e3029 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3081, _e3084))), _e2945.xy, _e2945.zw);
                                                                let _e3093 = local_9[_e3077][0u];
                                                                let _e3096 = local_9[_e3072][1u];
                                                                let _e3102 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3090.x, _e3090.y, _e2903).xy, _e2903);
                                                                phi_15020_ = (_e3075 + ((_e3093 * _e3096) * _e3102));
                                                                phi_15017_ = (_e3077 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5112 = local_104;
                                                        phi_15014_ = _e5112;
                                                        phi_15011_ = (_e3072 + 1i);
                                                    }
                                                }
                                                let _e3108 = local_64;
                                                phi_15021_ = (_e3108 * select(0.0069444445f, 0.0625f, _e3032));
                                                break;
                                            }
                                        }
                                        let _e3111 = phi_15021_;
                                        phi_15025_ = _e3111;
                                        break;
                                    }
                                }
                                let _e3113 = phi_15025_;
                                phi_15043_ = _e3113;
                                break;
                            }
                        }
                        let _e3115 = phi_15043_;
                        phi_15122_ = (_e2574 * _e3115);
                    }
                    let _e3118 = phi_15122_;
                    let _e3119 = dot(_e1267, _e2553);
                    local_102 = (_e2521 + (((_e2062 * max(_e3119, 0f)) * _e3118) + (_e3118 * ((pow(max(dot(_e1267, normalize((_e2553 + _e1277))), 0f), _e2165) * _e2169) * step(0f, _e3119)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5079 = local_102;
                    phi_14939_ = _e5079;
                    phi_14935_ = (_e2523 + bitcast<u32>(1i));
                }
            }
            let _e5123 = local_105;
            phi_14937_ = _e5123;
        }
        let _e3137 = phi_14937_;
        phi_14936_ = _e3137;
    } else {
        if _e296 {
            phi_14076_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e3142 = textureSampleGrad(global_31, global_7, _e444, _e442.xy, _e442.zw);
                phi_14076_ = (_e3142 * _e446.x);
            }
            let _e3145 = phi_14076_;
            phi_14090_ = _e3145;
            if (_e446.y > 0f) {
                let _e3150 = textureSampleGrad(global_31, global_7, _e440, _e438.xy, _e438.zw);
                phi_14090_ = (_e3145 + (_e3150 * _e446.y));
            }
            let _e3154 = phi_14090_;
            phi_14091_ = _e3154;
            if (_e446.z > 0f) {
                let _e3159 = textureSampleGrad(global_31, global_7, _e436, _e434.xy, _e434.zw);
                phi_14091_ = (_e3154 + (_e3159 * _e446.z));
            }
            let _e3163 = phi_14091_;
            phi_14092_ = _e3163;
        } else {
            let _e3164 = textureSample(global_31, global_7, _e292);
            phi_14092_ = _e3164;
        }
        let _e3166 = phi_14092_;
        let _e3169 = global_10.member_4[0u];
        let _e3173 = global_32[1u];
        let _e3175 = clamp(((_e3169 * _e3166.z) * _e3173), 0f, 1f);
        let _e3178 = global_10.member_4[1u];
        let _e3182 = global_32[0u];
        let _e3184 = clamp(((_e3178 * _e3166.y) * _e3182), 0.045f, 1f);
        phi_14259_ = _e3175;
        phi_14241_ = _e3184;
        if (_e893 > 0f) {
            phi_14259_ = mix(_e3175, _e891.y, _e893);
            phi_14241_ = mix(_e3184, max(_e891.x, 0.045f), _e893);
        }
        let _e3192 = phi_14259_;
        let _e3194 = phi_14241_;
        let _e3195 = (_e3194 * _e3194);
        let _e3197 = (_e2062 * (1f - _e3192));
        let _e3199 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2062, vec3(_e3192));
        let _e3200 = (_e1258 > 0f);
        phi_14286_ = _e1267;
        if _e3200 {
            let _e3201 = dpdx(_e1275);
            let _e3202 = dpdy(_e1275);
            let _e3203 = cross(_e3201, _e3202);
            phi_14287_ = _e1267;
            if (dot(_e3203, _e3203) > 0.00000000000000000001f) {
                phi_14287_ = normalize(((normalize(_e3203) * select(1f, -1f, (dot(_e3203, _e1277) < 0f))) + (_e1267 - _e897)));
            }
            let _e3215 = phi_14287_;
            phi_14286_ = _e3215;
        }
        let _e3217 = phi_14286_;
        let _e3219 = max(dot(_e3217, _e1277), 0.0001f);
        let _e3222 = dot(_e3217, _e1271);
        let _e3223 = clamp(_e3222, 0f, 1f);
        let _e3225 = clamp(dot(_e3217, _e1279), 0f, 1f);
        let _e3227 = clamp(dot(_e1277, _e1279), 0f, 1f);
        phi_14291_ = _e3219;
        phi_14290_ = _e3227;
        if _e3200 {
            phi_14291_ = max(_e3219, 0.5f);
            phi_14290_ = max(_e3227, 0.5f);
        }
        let _e3231 = phi_14291_;
        let _e3233 = phi_14290_;
        let _e3236 = (vec3<f32>(1f, 1f, 1f) - _e3199);
        let _e3238 = (_e3199 + (_e3236 * pow((1f - _e3233), 5f)));
        let _e3239 = (_e3195 * _e3195);
        let _e3241 = (_e3239 - 1f);
        let _e3243 = (((_e3225 * _e3225) * _e3241) + 1f);
        let _e3248 = (1f - _e3239);
        let _e3251 = sqrt((((_e3231 * _e3231) * _e3248) + _e3239));
        let _e3270 = ((((((vec3<f32>(1f, 1f, 1f) - _e3238) * _e3197) * clamp(dot(_e1267, _e1271), 0f, 1f)) + (((_e3238 * ((_e3239 / ((3.1415927f * _e3243) * _e3243)) * (0.5f / max(((_e3223 * _e3251) + (_e3231 * sqrt((((_e3223 * _e3223) * _e3248) + _e3239)))), 0.00001f)))) * 3.1415927f) * _e3223)) * _e2069) * _e2060);
        phi_14419_ = _e3270;
        if _e3200 {
            phi_14419_ = (_e3270 + (((((_e3197 * _e2069) * _e2060) * _e1258) * clamp(-(_e3222), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1277), _e1271), 0f, 1f), 3f)))));
        }
        let _e3286 = phi_14419_;
        let _e3289 = global.member_29[0u];
        if (_e3289 > 0.5f) {
            let _e3295 = textureSample(global_8, global_9, (((vec2<f32>(_e3231, _e3194) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3298 = global.member_29;
            let _e3305 = ((_e3298.z * _e1267.x) - (_e3298.w * _e1267.z));
            let _e3309 = ((_e3298.w * _e1267.x) + (_e3298.z * _e1267.z));
            let _e3313 = (1.092548f * _e3305);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1267.y), (0.488603f * _e3309), (0.488603f * _e3305), (_e3313 * _e1267.y), ((1.092548f * _e1267.y) * _e3309), (0.315392f * (((3f * _e3309) * _e3309) - 1f)), (_e3313 * _e3309), (0.546274f * ((_e3305 * _e3305) - (_e1267.y * _e1267.y))));
            phi_14323_ = vec3<f32>(0f, 0f, 0f);
            phi_14322_ = 0i;
            loop {
                let _e3328 = phi_14323_;
                let _e3330 = phi_14322_;
                local_65 = _e3328;
                if (_e3330 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3334 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e3330, 0i)), 0i);
                    let _e3337 = local_8[_e3330];
                    phi_14323_ = (_e3328 + (_e3334.xyz * _e3337));
                    phi_14322_ = (_e3330 + 1i);
                }
            }
            let _e3342 = local_65;
            let _e3346 = global.member_29[1u];
            let _e3349 = reflect(-(_e1277), _e3217);
            let _e3366 = vec2<f32>(((atan2(((_e3298.z * _e3349.x) - (_e3298.w * _e3349.z)), -(((_e3298.w * _e3349.x) + (_e3298.z * _e3349.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3349.y, -1f, 1f)) * 0.31830987f));
            let _e3367 = (_e3194 * 5f);
            let _e3369 = min(i32(_e3367), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3371 = local_6[_e3369];
            let _e3375 = ((_e3366 * vec2<f32>(_e3371.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3376 = floor(_e3375);
            let _e3377 = (_e3375 - _e3376);
            let _e3379 = i32(_e3376.x);
            let _e3381 = i32(_e3376.y);
            phi_14326_ = _e3379;
            if (_e3379 < 0i) {
                phi_14326_ = (_e3379 + _e3371.z);
            }
            let _e3386 = phi_14326_;
            phi_14327_ = _e3386;
            if (_e3386 >= _e3371.z) {
                phi_14327_ = (_e3386 - _e3371.z);
            }
            let _e3391 = phi_14327_;
            let _e3392 = (_e3391 + 1i);
            let _e3394 = select(_e3392, 0i, (_e3392 == _e3371.z));
            let _e3398 = min((_e3381 + 1i), (_e3371.w - 1i));
            let _e3399 = max(_e3381, 0i);
            let _e3400 = _e3371.xy;
            let _e3403 = textureLoad(global_6, (_e3400 + vec2<i32>(_e3391, _e3399)), 0i);
            let _e3407 = textureLoad(global_6, (_e3400 + vec2<i32>(_e3394, _e3399)), 0i);
            let _e3411 = textureLoad(global_6, (_e3400 + vec2<i32>(_e3391, _e3398)), 0i);
            let _e3415 = textureLoad(global_6, (_e3400 + vec2<i32>(_e3394, _e3398)), 0i);
            let _e3418 = vec3(_e3377.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3426 = local_7[(_e3369 + 1i)];
            let _e3430 = ((_e3366 * vec2<f32>(_e3426.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3431 = floor(_e3430);
            let _e3432 = (_e3430 - _e3431);
            let _e3434 = i32(_e3431.x);
            let _e3436 = i32(_e3431.y);
            phi_14333_ = _e3434;
            if (_e3434 < 0i) {
                phi_14333_ = (_e3434 + _e3426.z);
            }
            let _e3441 = phi_14333_;
            phi_14334_ = _e3441;
            if (_e3441 >= _e3426.z) {
                phi_14334_ = (_e3441 - _e3426.z);
            }
            let _e3446 = phi_14334_;
            let _e3447 = (_e3446 + 1i);
            let _e3449 = select(_e3447, 0i, (_e3447 == _e3426.z));
            let _e3453 = min((_e3436 + 1i), (_e3426.w - 1i));
            let _e3454 = max(_e3436, 0i);
            let _e3455 = _e3426.xy;
            let _e3458 = textureLoad(global_6, (_e3455 + vec2<i32>(_e3446, _e3454)), 0i);
            let _e3462 = textureLoad(global_6, (_e3455 + vec2<i32>(_e3449, _e3454)), 0i);
            let _e3466 = textureLoad(global_6, (_e3455 + vec2<i32>(_e3446, _e3453)), 0i);
            let _e3470 = textureLoad(global_6, (_e3455 + vec2<i32>(_e3449, _e3453)), 0i);
            let _e3473 = vec3(_e3432.x);
            phi_14377_ = (max(_e3342, vec3<f32>(0f, 0f, 0f)) * _e3346);
            phi_14365_ = _e3295.xy;
            phi_14341_ = (mix(mix(mix(_e3403.xyz, _e3407.xyz, _e3418), mix(_e3411.xyz, _e3415.xyz, _e3418), vec3(_e3377.y)), mix(mix(_e3458.xyz, _e3462.xyz, _e3473), mix(_e3466.xyz, _e3470.xyz, _e3473), vec3(_e3432.y)), vec3((_e3367 - f32(_e3369)))) * _e3346);
        } else {
            let _e3485 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3194) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3498 = global.member_9;
            let _e3499 = _e3498.xyz;
            let _e3501 = global.member_8;
            let _e3502 = _e3501.xyz;
            let _e3510 = global.member_8[3u];
            let _e3511 = (mix(_e3499, _e3502, vec3(((_e1267.y * 0.5f) + 0.5f))) * _e3510);
            phi_14377_ = _e3511;
            phi_14365_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3485.x * _e3485.x), exp2((-9.28f * _e3231))) * _e3485.x) + _e3485.y)) + _e3485.zw);
            phi_14341_ = mix((mix(_e3499, _e3502, vec3(((reflect(-(_e1277), _e3217).y * 0.5f) + 0.5f))) * _e3510), _e3511, vec3(_e3194));
        }
        let _e3523 = phi_14377_;
        let _e3525 = phi_14365_;
        let _e3527 = phi_14341_;
        phi_4620_ = _e2070;
        if _e2070 {
            let _e3530 = global.member_33[2u];
            phi_4620_ = (_e3530 > 0.5f);
        }
        let _e3533 = phi_4620_;
        phi_14386_ = _e3527;
        if _e3533 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3536 = global.member_31;
                    let _e3537 = _e3536.xyz;
                    let _e3540 = global.member_33[0u];
                    let _e3545 = global.member_31[3u];
                    let _e3554 = global.member_32[1u];
                    let _e3560 = global.member_32[0u];
                    let _e3563 = (((_e3560 * (1f - smoothstep((_e3540 * 0.5f), _e3540, abs((dot(_e3537, _e1275) - _e3545))))) * smoothstep(0.5f, 0.9f, dot(_e1282, _e3537))) * (1f - smoothstep((_e3554 * 0.5f), _e3554, _e3194)));
                    if (_e3563 <= 0f) {
                        phi_14362_ = _e3527;
                        break;
                    }
                    let _e3570 = global.member_32[3u];
                    let _e3572 = (_e1275 + ((_e1267 - (_e3537 * dot(_e1267, _e3537))) * _e3570));
                    let _e3574 = global.member_30;
                    let _e3579 = (_e3574 * vec4<f32>(_e3572.x, _e3572.y, _e3572.z, 1f));
                    let _e3591 = global.member_32[2u];
                    phi_14361_ = 0f;
                    phi_14360_ = vec3<f32>(0f, 0f, 0f);
                    phi_14359_ = 0i;
                    loop {
                        let _e3594 = phi_14361_;
                        let _e3596 = phi_14360_;
                        let _e3598 = phi_14359_;
                        local_66 = _e3596;
                        local_67 = _e3594;
                        if (_e3598 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3600 = f32(_e3598);
                            let _e3605 = (_e3600 * 2.3999631f);
                            let _e3609 = global.member_33[1u];
                            let _e3614 = ((((vec2<f32>(_e3579.x, -(_e3579.y)) / vec2(_e3579.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3605) * _e3609), sin(_e3605)) * (sqrt(((_e3600 + 0.5f) * 0.083333336f)) * (_e3591 * _e3194))));
                            let _e3616 = min(_e3614, (vec2<f32>(1f, 1f) - _e3614));
                            let _e3620 = smoothstep(0f, 0.04f, min(_e3616.x, _e3616.y));
                            let _e3622 = textureSampleLevel(global_24, global_7, clamp(_e3614, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3623 = _e3622.xyz;
                            phi_14361_ = (_e3594 + (_e3622.w * _e3620));
                            phi_14360_ = (_e3596 + ((_e3623 / (vec3<f32>(1f, 1f, 1f) - min(_e3623, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3620));
                            phi_14359_ = (_e3598 + 1i);
                        }
                    }
                    let _e3634 = local_66;
                    let _e3637 = local_67;
                    phi_14362_ = mix(_e3527, ((_e3634 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3527 * (1f - (_e3637 * 0.083333336f)))), vec3(_e3563));
                    break;
                }
            }
            let _e3645 = phi_14362_;
            phi_14386_ = _e3645;
        }
        let _e3647 = phi_14386_;
        let _e3652 = ((_e3199 * _e3525.x) + vec3(_e3525.y));
        let _e3654 = ((vec3<f32>(1f, 1f, 1f) - _e3652) * _e3197);
        let _e3659 = (_e3286 + (((_e3654 * _e3523) + (_e3652 * _e3647)) * _e2156));
        switch bitcast<i32>(0u) {
            default: {
                let _e3663 = global.member_35[0u];
                if (_e3663 < 0.5f) {
                    phi_14515_ = 1f;
                    phi_14505_ = vec3<f32>(0f, 1f, 0f);
                    phi_14496_ = vec3<f32>(0f, 0f, 0f);
                    phi_14487_ = 1f;
                    phi_14479_ = vec3<f32>(0f, 0f, 0f);
                    phi_14472_ = vec3<f32>(0f, 0f, 0f);
                    phi_14465_ = vec2<f32>(0f, 0f);
                    phi_14464_ = false;
                    break;
                }
                let _e3665 = i32(_e3663);
                let _e3668 = global.member_35[1u];
                let _e3669 = i32(_e3668);
                let _e3670 = (_e3665 * _e3669);
                let _e3673 = global.member_35[3u];
                let _e3675 = i32((_e3673 + 0.5f));
                let _e3676 = global_3;
                let _e3682 = global.member_35[2u];
                let _e3686 = f32((1i << bitcast<u32>(i32(_e3682))));
                let _e3688 = (vec2<f32>(vec2<i32>(_e3676.xy)) / vec2(_e3686));
                let _e3690 = vec2<i32>(floor(_e3688));
                let _e3692 = (_e3688 - vec2<f32>(_e3690));
                let _e3693 = length(_e1276);
                let _e3696 = fwidth(_e3693);
                phi_14439_ = vec3<f32>(0f, 0f, 0f);
                phi_14434_ = vec3<f32>(0f, 0f, 0f);
                phi_14432_ = vec2<f32>(0f, 0f);
                phi_14430_ = 0f;
                phi_14427_ = vec3<f32>(0f, 0f, 0f);
                phi_14425_ = vec3<f32>(0f, 0f, 0f);
                phi_14424_ = 0f;
                phi_14423_ = 0f;
                phi_14422_ = 0i;
                loop {
                    let _e3701 = phi_14439_;
                    let _e3703 = phi_14434_;
                    let _e3705 = phi_14432_;
                    let _e3707 = phi_14430_;
                    let _e3709 = phi_14427_;
                    let _e3711 = phi_14425_;
                    let _e3713 = phi_14424_;
                    let _e3715 = phi_14423_;
                    let _e3717 = phi_14422_;
                    local_68 = _e3715;
                    local_69 = _e3715;
                    local_70 = _e3713;
                    local_71 = _e3711;
                    local_72 = _e3711;
                    local_73 = _e3711;
                    local_74 = _e3715;
                    local_75 = _e3715;
                    local_76 = _e3715;
                    local_77 = _e3709;
                    local_78 = _e3707;
                    local_79 = _e3715;
                    local_80 = _e3705;
                    local_81 = _e3703;
                    local_82 = _e3705;
                    local_83 = _e3701;
                    local_84 = _e3715;
                    local_85 = _e3715;
                    local_86 = _e3705;
                    if (_e3717 < 4i) {
                        let _e3722 = vec2<i32>((_e3717 & 1i), (_e3717 >> bitcast<u32>(1i)));
                        let _e3727 = min((_e3690 + _e3722), vec2<i32>((_e3665 - 1i), (_e3669 - 1i)));
                        let _e3731 = ((_e3727.y * _e3665) + _e3727.x);
                        let _e3734 = global_5.member[_e3731];
                        if (abs((bitcast<f32>((_e3734 & 4294967040u)) - _e3693)) > (((0.01f * _e3693) + 0.01f) + ((1.5f * _e3696) * _e3686))) {
                            phi_15204_ = _e3701;
                            phi_15202_ = _e3703;
                            phi_15200_ = _e3705;
                            phi_15197_ = _e3707;
                            phi_15194_ = _e3709;
                            phi_15190_ = _e3711;
                            phi_15185_ = _e3713;
                            phi_15180_ = _e3715;
                            continue;
                        }
                        let _e3742 = mix((vec2<f32>(1f, 1f) - _e3692), _e3692, vec2<f32>(_e3722));
                        let _e3746 = max((_e3742.x * _e3742.y), 0.01f);
                        phi_15193_ = _e3711;
                        if ((_e3675 & 1i) != 0i) {
                            let _e3757 = global_5.member[(_e3670 + _e3731)];
                            let _e3758 = unpack2x16snorm(_e3757);
                            let _e3764 = ((1f - abs(_e3758.x)) - abs(_e3758.y));
                            let _e3765 = vec3<f32>(_e3758.x, _e3758.y, _e3764);
                            phi_14444_ = _e3765;
                            if (_e3764 < 0f) {
                                let _e3775 = ((vec2<f32>(1f, 1f) - abs(_e3765.yx)) * vec2<f32>(select(-1f, 1f, (_e3758.x >= 0f)), select(-1f, 1f, (_e3758.y >= 0f))));
                                let _e3780 = vec3<f32>(_e3775.x, _e3765.y, _e3765.z);
                                phi_14444_ = vec3<f32>(_e3780.x, _e3775.y, _e3780.z);
                            }
                            let _e3787 = phi_14444_;
                            phi_15193_ = (_e3711 + (normalize(_e3787) * _e3746));
                        }
                        let _e3792 = phi_15193_;
                        phi_15199_ = _e3707;
                        phi_15196_ = _e3709;
                        if ((_e3675 & 2i) != 0i) {
                            let _e3799 = global_5.member[((2i * _e3670) + _e3731)];
                            let _e3824 = global_5.member[((3i * _e3670) + _e3731)];
                            phi_15199_ = (_e3707 + (_e3746 * bitcast<f32>(_e3824)));
                            phi_15196_ = (_e3709 + ((vec3<f32>(f32((_e3799 & 511u)), f32(((_e3799 >> bitcast<u32>(9i)) & 511u)), f32(((_e3799 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3799 >> bitcast<u32>(27i))) - 24i)))) * _e3746));
                        }
                        let _e3829 = phi_15199_;
                        let _e3831 = phi_15196_;
                        phi_15205_ = _e3701;
                        phi_15203_ = _e3703;
                        phi_15201_ = _e3705;
                        if ((_e3675 & 4i) != 0i) {
                            let _e3838 = global_5.member[((5i * _e3670) + _e3731)];
                            let _e3839 = unpack2x16float(_e3838);
                            let _e3846 = global_5.member[((4i * _e3670) + _e3731)];
                            let _e3873 = global_5.member[((6i * _e3670) + _e3731)];
                            phi_15205_ = (_e3701 + ((vec3<f32>(f32((_e3873 & 511u)), f32(((_e3873 >> bitcast<u32>(9i)) & 511u)), f32(((_e3873 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3873 >> bitcast<u32>(27i))) - 24i)))) * (_e3746 * _e3839.y)));
                            phi_15203_ = (_e3703 + ((vec3<f32>(f32((_e3846 & 511u)), f32(((_e3846 >> bitcast<u32>(9i)) & 511u)), f32(((_e3846 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3846 >> bitcast<u32>(27i))) - 24i)))) * (_e3746 * _e3839.x)));
                            phi_15201_ = (_e3705 + (_e3839 * _e3746));
                        }
                        let _e3897 = phi_15205_;
                        let _e3899 = phi_15203_;
                        let _e3901 = phi_15201_;
                        phi_15204_ = _e3897;
                        phi_15202_ = _e3899;
                        phi_15200_ = _e3901;
                        phi_15197_ = _e3829;
                        phi_15194_ = _e3831;
                        phi_15190_ = _e3792;
                        phi_15185_ = (_e3713 + (_e3746 * f32((_e3734 & 255u))));
                        phi_15180_ = (_e3715 + _e3746);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3903 = phi_15204_;
                        let _e3905 = phi_15202_;
                        let _e3907 = phi_15200_;
                        let _e3909 = phi_15197_;
                        let _e3911 = phi_15194_;
                        let _e3913 = phi_15190_;
                        let _e3915 = phi_15185_;
                        let _e3917 = phi_15180_;
                        phi_14439_ = _e3903;
                        phi_14434_ = _e3905;
                        phi_14432_ = _e3907;
                        phi_14430_ = _e3909;
                        phi_14427_ = _e3911;
                        phi_14425_ = _e3913;
                        phi_14424_ = _e3915;
                        phi_14423_ = _e3917;
                        phi_14422_ = (_e3717 + 1i);
                    }
                }
                let _e3920 = local_68;
                if (_e3920 < 0.0001f) {
                    phi_14515_ = 1f;
                    phi_14505_ = vec3<f32>(0f, 1f, 0f);
                    phi_14496_ = vec3<f32>(0f, 0f, 0f);
                    phi_14487_ = 1f;
                    phi_14479_ = vec3<f32>(0f, 0f, 0f);
                    phi_14472_ = vec3<f32>(0f, 0f, 0f);
                    phi_14465_ = vec2<f32>(0f, 0f);
                    phi_14464_ = false;
                    break;
                }
                let _e3923 = local_69;
                let _e3926 = local_70;
                let _e3929 = local_71;
                let _e3931 = local_72;
                phi_14514_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e3929, _e3931) > 0.00000001f) {
                    let _e3935 = local_73;
                    phi_14514_ = normalize(_e3935);
                }
                let _e3938 = phi_14514_;
                let _e3940 = local_74;
                let _e3942 = local_75;
                let _e3944 = local_76;
                let _e3947 = local_77;
                let _e3950 = local_78;
                let _e3952 = local_79;
                let _e3955 = local_80;
                if (_e3955.x > 0.00001f) {
                    let _e3960 = local_81;
                    phi_14435_ = (_e3960 / vec3(_e3955.x));
                } else {
                    phi_14435_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3963 = phi_14435_;
                let _e3965 = local_82;
                if (_e3965.y > 0.00001f) {
                    let _e3970 = local_83;
                    phi_14440_ = (_e3970 / vec3(_e3965.y));
                } else {
                    phi_14440_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3973 = phi_14440_;
                let _e3975 = local_84;
                let _e3977 = local_85;
                let _e3980 = local_86;
                phi_14515_ = (_e3926 / (255f * _e3923));
                phi_14505_ = _e3938;
                phi_14496_ = (_e3947 / vec3<f32>(_e3940, _e3942, _e3944));
                phi_14487_ = (_e3950 / _e3952);
                phi_14479_ = _e3963;
                phi_14472_ = _e3973;
                phi_14465_ = (_e3980 / vec2<f32>(_e3975, _e3977));
                phi_14464_ = true;
                break;
            }
        }
        let _e3983 = phi_14515_;
        let _e3985 = phi_14505_;
        let _e3987 = phi_14496_;
        let _e3989 = phi_14487_;
        let _e3991 = phi_14479_;
        let _e3993 = phi_14472_;
        let _e3995 = phi_14465_;
        let _e3997 = phi_14464_;
        phi_14745_ = _e3659;
        if _e3997 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4001 = global.member_35[3u];
                    let _e4003 = i32((_e4001 + 0.5f));
                    let _e4005 = ((_e4003 & 1i) != 0i);
                    local_87 = _e4005;
                    local_88 = _e4003;
                    if _e4005 {
                        phi_14525_ = max(vec3(_e3983), (((((((_e3197 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3983) + ((_e3197 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3983) + ((_e3197 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3983));
                    } else {
                        phi_14525_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4020 = phi_14525_;
                    let _e4021 = (_e3523 * _e4020);
                    if ((_e4003 & 2i) == 0i) {
                        phi_14526_ = _e4021;
                        break;
                    }
                    let _e4028 = global.member_36[1u];
                    phi_14526_ = mix(_e4021, (_e3987 + (_e4021 * _e3989)), vec3(_e4028));
                    break;
                }
            }
            let _e4032 = phi_14526_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4037 = local_87;
                    phi_14565_ = _e3647;
                    if _e4037 {
                        let _e4040 = sqrt(clamp((1f - _e3983), 0f, 1f));
                        phi_14565_ = (_e3647 * smoothstep(((_e4040 - 0.2f) - _e3194), _e4040, dot(_e3985, reflect(-(_e1277), _e3217))));
                    }
                    let _e4047 = phi_14565_;
                    let _e4049 = local_88;
                    if ((_e4049 & 4i) == 0i) {
                        phi_14566_ = _e4047;
                        break;
                    }
                    let _e4054 = global.member_36[3u];
                    let _e4055 = max(_e4054, 0.01f);
                    let _e4058 = clamp((_e3194 / (0.5f * _e4055)), 0f, 1f);
                    let _e4070 = global.member_36[2u];
                    phi_14566_ = mix(_e4047, mix(_e3991, _e3993, vec3(_e4058)), vec3(clamp(((mix(_e3995.x, _e3995.y, _e4058) * (1f - smoothstep((0.6f * _e4055), _e4055, _e3194))) * _e4070), 0f, 1f)));
                    break;
                }
            }
            let _e4076 = phi_14566_;
            phi_14745_ = (_e3659 + (((_e3654 * (_e4032 - _e3523)) + (_e3652 * (_e4076 - _e3647))) * _e2156));
        }
        let _e4085 = phi_14745_;
        let _e4088 = global.member_13[3u];
        phi_14940_ = _e4085;
        if (_e4088 > 0.5f) {
            let _e4091 = global.member_11;
            let _e4096 = global.member_11[3u];
            let _e4098 = global_3;
            let _e4099 = _e4098.xy;
            let _e4101 = global.member_12;
            let _e4106 = global.member_13;
            let _e4109 = clamp(floor((_e4099 * _e4101.xy)), vec2<f32>(0f, 0f), (_e4106.xy - vec2<f32>(1f, 1f)));
            let _e4114 = global.member_12[2u];
            let _e4118 = global.member_12[3u];
            let _e4123 = global.member_13[2u];
            let _e4128 = global.member_13[1u];
            let _e4134 = global.member_13[0u];
            let _e4138 = u32(((((clamp(floor(((log2(max((dot(_e4091.xyz, _e1275) + _e4096), 0.000001f)) * _e4114) + _e4118)), 0f, (_e4123 - 1f)) * _e4128) + _e4109.y) * _e4134) + _e4109.x));
            let _e4145 = global_22.member[(_e4138 >> bitcast<u32>(2i))][(_e4138 & 3u)];
            let _e4146 = (_e4145 & 65535u);
            phi_14744_ = _e4085;
            phi_14595_ = _e4146;
            loop {
                let _e4150 = phi_14744_;
                let _e4152 = phi_14595_;
                local_109 = _e4150;
                if (_e4152 < (_e4146 + (_e4145 >> bitcast<u32>(16i)))) {
                    let _e4155 = (_e4152 / 3u);
                    let _e4162 = global_23.member[(_e4155 >> bitcast<u32>(2i))][(_e4155 & 3u)];
                    let _e4168 = ((_e4162 >> bitcast<u32>(((_e4152 - (_e4155 * 3u)) * 10u))) & 1023u);
                    let _e4171 = global_18.member[_e4168];
                    let _e4173 = (_e4171.xyz - _e1275);
                    let _e4174 = dot(_e4173, _e4173);
                    let _e4176 = (_e4174 * _e4171.w);
                    let _e4179 = clamp((1f - (_e4176 * _e4176)), 0f, 1f);
                    let _e4182 = (_e4173 * inverseSqrt(max(_e4174, 0.00000001f)));
                    let _e4185 = global_20.member[_e4168];
                    let _e4188 = global_21.member[_e4168];
                    let _e4196 = clamp(((dot(-(_e4182), _e4188.xyz) * _e4185.w) + _e4188.w), 0f, 1f);
                    let _e4203 = (_e4185.xyz * ((((_e4179 * _e4179) * _e4196) * _e4196) / max(_e4174, 0.0001f)));
                    phi_14742_ = _e4203;
                    if _e1285 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4207 = global.member_21[2u];
                                let _e4208 = u32(_e4207);
                                if (_e4168 < _e4208) {
                                    let _e4212 = global.member_26[_e4168];
                                    let _e4215 = global.member_15[_e4168];
                                    let _e4224 = (_e4212.z * max((_e4215 * vec4<f32>(_e1275.x, _e1275.y, _e1275.z, 1f)).w, 0f));
                                    let _e4227 = global.member_25[0u];
                                    let _e4233 = global.member_25[1u];
                                    let _e4236 = ((_e1275 + (_e1282 * (_e4224 * _e4227))) + (_e4182 * (_e4224 * _e4233)));
                                    let _e4241 = (_e4215 * vec4<f32>(_e4236.x, _e4236.y, _e4236.z, 1f));
                                    if (_e4241.w <= 0f) {
                                        phi_14632_ = 1f;
                                        break;
                                    }
                                    let _e4246 = (_e4241.xyz / vec3(_e4241.w));
                                    let _e4248 = (_e4246.x < 0f);
                                    phi_11609_ = _e4248;
                                    if !(_e4248) {
                                        phi_11609_ = (_e4246.x > 1f);
                                    }
                                    let _e4252 = phi_11609_;
                                    phi_11616_ = _e4252;
                                    if !(_e4252) {
                                        phi_11616_ = (_e4246.y < 0f);
                                    }
                                    let _e4257 = phi_11616_;
                                    phi_11623_ = _e4257;
                                    if !(_e4257) {
                                        phi_11623_ = (_e4246.y > 1f);
                                    }
                                    let _e4262 = phi_11623_;
                                    phi_11630_ = _e4262;
                                    if !(_e4262) {
                                        phi_11630_ = (_e4246.z > 1f);
                                    }
                                    let _e4267 = phi_11630_;
                                    if _e4267 {
                                        phi_14632_ = 1f;
                                        break;
                                    }
                                    let _e4270 = _e4212.xy;
                                    let _e4272 = global.member_23;
                                    let _e4273 = _e4272.zw;
                                    let _e4276 = global.member_25[3u];
                                    let _e4278 = (_e4270 + (_e4246.xy * _e4273));
                                    let _e4280 = global.member_22;
                                    let _e4281 = _e4280.xy;
                                    let _e4282 = (_e4281 * 0.5f);
                                    let _e4283 = (_e4270 + _e4282);
                                    let _e4285 = ((_e4270 + _e4273) - _e4282);
                                    let _e4290 = vec4<f32>(_e4283.x, _e4283.y, _e4285.x, _e4285.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4294 = global.member_25[2u];
                                            let _e4295 = i32(_e4294);
                                            if (_e4295 > 0i) {
                                                let _e4300 = global.member_10[3u];
                                                let _e4308 = (fract((52.982918f * fract(dot((_e4099 + vec2((5.588238f * _e4300))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_14631_ = vec2<f32>(cos(_e4308), sin(_e4308));
                                                phi_14629_ = 0f;
                                                phi_14628_ = 0f;
                                                phi_14627_ = 0i;
                                                loop {
                                                    let _e4315 = phi_14631_;
                                                    let _e4317 = phi_14629_;
                                                    let _e4319 = phi_14628_;
                                                    let _e4321 = phi_14627_;
                                                    local_89 = _e4319;
                                                    local_90 = _e4317;
                                                    if (_e4321 < _e4295) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4325 = ((f32(_e4321) + 0.5f) * (1f / f32(_e4295)));
                                                        let _e4329 = (1f - (0.5f * _e4325));
                                                        let _e4334 = clamp((_e4278 + ((_e4315 * sqrt(_e4325)) * (_e4281 * _e4276))), _e4290.xy, _e4290.zw);
                                                        let _e4339 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4334.x, _e4334.y, _e4246.z).xy, _e4246.z);
                                                        phi_14631_ = vec2<f32>(((_e4315.x * -0.7373688f) - (_e4315.y * 0.6754903f)), ((_e4315.x * 0.6754903f) + (_e4315.y * -0.7373688f)));
                                                        phi_14629_ = (_e4317 + _e4329);
                                                        phi_14628_ = (_e4319 + (_e4329 * _e4339));
                                                        phi_14627_ = (_e4321 + 1i);
                                                    }
                                                }
                                                let _e4354 = local_89;
                                                let _e4356 = local_90;
                                                phi_14630_ = (_e4354 / _e4356);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4361 = global.member_22[2u];
                                                    let _e4362 = i32(_e4361);
                                                    if (_e4362 <= 0i) {
                                                        let _e4366 = clamp(_e4278, _e4290.xy, _e4290.zw);
                                                        let _e4371 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4366.x, _e4366.y, _e4246.z).xy, _e4246.z);
                                                        phi_14626_ = _e4371;
                                                        break;
                                                    }
                                                    let _e4373 = ((_e4278 / _e4281) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4374 = floor(_e4373);
                                                    let _e4375 = (_e4373 - _e4374);
                                                    let _e4377 = (_e4362 == 1i);
                                                    if _e4377 {
                                                        let _e4378 = (_e4375 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e4378);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e4378);
                                                        let _e4384 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e4375) / _e4384) - vec2<f32>(1f, 1f));
                                                        let _e4388 = local_2[1i];
                                                        local_3[1i] = ((_e4375 / _e4388) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4392 = (_e4375 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e4392);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e4392);
                                                        let _e4400 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e4375 * 2f)) / _e4400) - vec2<f32>(2f, 2f));
                                                        let _e4405 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e4375) / _e4405);
                                                        let _e4408 = local_2[2i];
                                                        local_3[2i] = ((_e4375 / _e4408) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4413 = select(3i, 2i, _e4377);
                                                    phi_14619_ = 0f;
                                                    phi_14616_ = 0i;
                                                    loop {
                                                        let _e4415 = phi_14619_;
                                                        let _e4417 = phi_14616_;
                                                        local_91 = _e4415;
                                                        if (_e4417 < _e4413) {
                                                            phi_14625_ = _e4415;
                                                            phi_14622_ = 0i;
                                                            loop {
                                                                let _e4420 = phi_14625_;
                                                                let _e4422 = phi_14622_;
                                                                local_107 = _e4420;
                                                                if (_e4422 < _e4413) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4426 = local_3[_e4422][0u];
                                                                    let _e4429 = local_3[_e4417][1u];
                                                                    let _e4435 = clamp((_e4281 * ((_e4374 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4426, _e4429))), _e4290.xy, _e4290.zw);
                                                                    let _e4438 = local_2[_e4422][0u];
                                                                    let _e4441 = local_2[_e4417][1u];
                                                                    let _e4447 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4435.x, _e4435.y, _e4246.z).xy, _e4246.z);
                                                                    phi_14625_ = (_e4420 + ((_e4438 * _e4441) * _e4447));
                                                                    phi_14622_ = (_e4422 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5230 = local_107;
                                                            phi_14619_ = _e5230;
                                                            phi_14616_ = (_e4417 + 1i);
                                                        }
                                                    }
                                                    let _e4453 = local_91;
                                                    phi_14626_ = (_e4453 * select(0.0069444445f, 0.0625f, _e4377));
                                                    break;
                                                }
                                            }
                                            let _e4456 = phi_14626_;
                                            phi_14630_ = _e4456;
                                            break;
                                        }
                                    }
                                    let _e4458 = phi_14630_;
                                    phi_14632_ = _e4458;
                                    break;
                                }
                                let _e4459 = (_e4168 - _e4208);
                                let _e4462 = global.member_21[3u];
                                if (_e4459 >= u32(_e4462)) {
                                    phi_14632_ = 1f;
                                    break;
                                }
                                let _e4467 = global.member_27[_e4459];
                                let _e4470 = global.member_28[_e4459];
                                let _e4472 = _e4467.xyz;
                                let _e4475 = (_e4467.w * length((_e1275 - _e4472)));
                                let _e4478 = global.member_25[0u];
                                let _e4484 = global.member_25[1u];
                                let _e4488 = (((_e1275 + (_e1282 * (_e4475 * _e4478))) + (_e4182 * (_e4475 * _e4484))) - _e4472);
                                let _e4489 = abs(_e4488);
                                let _e4492 = (_e4489.x >= _e4489.y);
                                phi_11702_ = _e4492;
                                if _e4492 {
                                    phi_11702_ = (_e4489.x >= _e4489.z);
                                }
                                let _e4496 = phi_11702_;
                                if _e4496 {
                                    phi_14598_ = select(1i, 0i, (_e4488.x > 0f));
                                    phi_14596_ = _e4489.x;
                                } else {
                                    let _e4501 = (_e4489.y >= _e4489.z);
                                    if _e4501 {
                                        phi_14599_ = select(3i, 2i, (_e4488.y > 0f));
                                    } else {
                                        phi_14599_ = select(5i, 4i, (_e4488.z > 0f));
                                    }
                                    let _e4509 = phi_14599_;
                                    phi_14598_ = _e4509;
                                    phi_14596_ = select(_e4489.z, _e4489.y, _e4501);
                                }
                                let _e4512 = phi_14598_;
                                let _e4514 = phi_14596_;
                                if (_e4514 <= 0f) {
                                    phi_14632_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4517 = local_4[_e4512];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4520 = local_5[_e4512];
                                let _e4525 = global.member_24[2u];
                                let _e4528 = (vec2<f32>(dot(_e4488, _e4517), dot(_e4488, _e4520)) / vec2((_e4514 * _e4525)));
                                let _e4532 = (_e4470.z + (_e4470.w / _e4514));
                                if (_e4532 > 1f) {
                                    phi_14632_ = 1f;
                                    break;
                                }
                                let _e4547 = global.member_24;
                                let _e4548 = _e4547.xy;
                                let _e4550 = (_e4470.xy + (vec2<f32>(f32((_e4512 - (i32(floor((f32(_e4512) / f32(3i)))) * 3i))), f32((_e4512 / 3i))) * _e4548));
                                let _e4560 = global.member_25[3u];
                                let _e4562 = (_e4550 + (vec2<f32>((0.5f + (0.5f * _e4528.x)), (0.5f - (0.5f * _e4528.y))) * _e4548));
                                let _e4564 = global.member_22;
                                let _e4565 = _e4564.xy;
                                let _e4566 = (_e4565 * 0.5f);
                                let _e4567 = (_e4550 + _e4566);
                                let _e4569 = ((_e4550 + _e4548) - _e4566);
                                let _e4574 = vec4<f32>(_e4567.x, _e4567.y, _e4569.x, _e4569.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4578 = global.member_25[2u];
                                        let _e4579 = i32(_e4578);
                                        if (_e4579 > 0i) {
                                            let _e4584 = global.member_10[3u];
                                            let _e4592 = (fract((52.982918f * fract(dot((_e4099 + vec2((5.588238f * _e4584))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_14615_ = vec2<f32>(cos(_e4592), sin(_e4592));
                                            phi_14613_ = 0f;
                                            phi_14612_ = 0f;
                                            phi_14611_ = 0i;
                                            loop {
                                                let _e4599 = phi_14615_;
                                                let _e4601 = phi_14613_;
                                                let _e4603 = phi_14612_;
                                                let _e4605 = phi_14611_;
                                                local_92 = _e4603;
                                                local_93 = _e4601;
                                                if (_e4605 < _e4579) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4609 = ((f32(_e4605) + 0.5f) * (1f / f32(_e4579)));
                                                    let _e4613 = (1f - (0.5f * _e4609));
                                                    let _e4618 = clamp((_e4562 + ((_e4599 * sqrt(_e4609)) * (_e4565 * _e4560))), _e4574.xy, _e4574.zw);
                                                    let _e4623 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4618.x, _e4618.y, _e4532).xy, _e4532);
                                                    phi_14615_ = vec2<f32>(((_e4599.x * -0.7373688f) - (_e4599.y * 0.6754903f)), ((_e4599.x * 0.6754903f) + (_e4599.y * -0.7373688f)));
                                                    phi_14613_ = (_e4601 + _e4613);
                                                    phi_14612_ = (_e4603 + (_e4613 * _e4623));
                                                    phi_14611_ = (_e4605 + 1i);
                                                }
                                            }
                                            let _e4638 = local_92;
                                            let _e4640 = local_93;
                                            phi_14614_ = (_e4638 / _e4640);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4645 = global.member_22[2u];
                                                let _e4646 = i32(_e4645);
                                                if (_e4646 <= 0i) {
                                                    let _e4650 = clamp(_e4562, _e4574.xy, _e4574.zw);
                                                    let _e4655 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4650.x, _e4650.y, _e4532).xy, _e4532);
                                                    phi_14610_ = _e4655;
                                                    break;
                                                }
                                                let _e4657 = ((_e4562 / _e4565) + vec2<f32>(0.5f, 0.5f));
                                                let _e4658 = floor(_e4657);
                                                let _e4659 = (_e4657 - _e4658);
                                                let _e4661 = (_e4646 == 1i);
                                                if _e4661 {
                                                    let _e4662 = (_e4659 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e4662);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e4662);
                                                    let _e4668 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e4659) / _e4668) - vec2<f32>(1f, 1f));
                                                    let _e4672 = local[1i];
                                                    local_1[1i] = ((_e4659 / _e4672) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4676 = (_e4659 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4676);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4676);
                                                    let _e4684 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e4659 * 2f)) / _e4684) - vec2<f32>(2f, 2f));
                                                    let _e4689 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e4659) / _e4689);
                                                    let _e4692 = local[2i];
                                                    local_1[2i] = ((_e4659 / _e4692) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4697 = select(3i, 2i, _e4661);
                                                phi_14603_ = 0f;
                                                phi_14600_ = 0i;
                                                loop {
                                                    let _e4699 = phi_14603_;
                                                    let _e4701 = phi_14600_;
                                                    local_94 = _e4699;
                                                    if (_e4701 < _e4697) {
                                                        phi_14609_ = _e4699;
                                                        phi_14606_ = 0i;
                                                        loop {
                                                            let _e4704 = phi_14609_;
                                                            let _e4706 = phi_14606_;
                                                            local_108 = _e4704;
                                                            if (_e4706 < _e4697) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4710 = local_1[_e4706][0u];
                                                                let _e4713 = local_1[_e4701][1u];
                                                                let _e4719 = clamp((_e4565 * ((_e4658 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4710, _e4713))), _e4574.xy, _e4574.zw);
                                                                let _e4722 = local[_e4706][0u];
                                                                let _e4725 = local[_e4701][1u];
                                                                let _e4731 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4719.x, _e4719.y, _e4532).xy, _e4532);
                                                                phi_14609_ = (_e4704 + ((_e4722 * _e4725) * _e4731));
                                                                phi_14606_ = (_e4706 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5249 = local_108;
                                                        phi_14603_ = _e5249;
                                                        phi_14600_ = (_e4701 + 1i);
                                                    }
                                                }
                                                let _e4737 = local_94;
                                                phi_14610_ = (_e4737 * select(0.0069444445f, 0.0625f, _e4661));
                                                break;
                                            }
                                        }
                                        let _e4740 = phi_14610_;
                                        phi_14614_ = _e4740;
                                        break;
                                    }
                                }
                                let _e4742 = phi_14614_;
                                phi_14632_ = _e4742;
                                break;
                            }
                        }
                        let _e4744 = phi_14632_;
                        phi_14742_ = (_e4203 * _e4744);
                    }
                    let _e4747 = phi_14742_;
                    let _e4749 = normalize((_e4182 + _e1277));
                    let _e4751 = clamp(dot(_e1267, _e4182), 0f, 1f);
                    let _e4753 = clamp(dot(_e1267, _e4749), 0f, 1f);
                    let _e4759 = (_e3199 + (_e3236 * pow((1f - clamp(dot(_e1277, _e4749), 0f, 1f)), 5f)));
                    let _e4762 = (((_e4753 * _e4753) * _e3241) + 1f);
                    local_106 = (_e4150 + (((((vec3<f32>(1f, 1f, 1f) - _e4759) * _e3197) + ((_e4759 * ((_e3239 / ((3.1415927f * _e4762) * _e4762)) * (0.5f / max(((_e4751 * _e3251) + (_e3231 * sqrt((((_e4751 * _e4751) * _e3248) + _e3239)))), 0.00001f)))) * 3.1415927f)) * _e4751) * _e4747));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5216 = local_106;
                    phi_14744_ = _e5216;
                    phi_14595_ = (_e4152 + bitcast<u32>(1i));
                }
            }
            let _e5260 = local_109;
            phi_14940_ = _e5260;
        }
        let _e4787 = phi_14940_;
        phi_14936_ = _e4787;
    }
    let _e4789 = phi_14936_;
    let _e4792 = global_10.member_1[1u];
    let _e4796 = global_10.member_5;
    let _e4798 = textureSample(global_33, global_7, _e292);
    let _e4801 = global_30;
    let _e4806 = global_32[2u];
    let _e4810 = -(length(_e1276));
    let _e4813 = global.member_7[3u];
    let _e4819 = global.member_9[3u];
    phi_15004_ = (1f - exp((_e4810 * _e4813)));
    if (_e4819 != 0f) {
        let _e4823 = (_e4819 * (_e1275 - _e1274).y);
        if (abs(_e4823) < 0.0001f) {
            phi_15001_ = (1f - (0.5f * _e4823));
        } else {
            phi_15001_ = ((1f - exp(min(-(_e4823), 60f))) / _e4823);
        }
        let _e4834 = phi_15001_;
        let _e4838 = global.member_6[1u];
        let _e4841 = global.member_6[3u];
        phi_15004_ = (1f - exp(((_e4810 * (_e4813 * exp(min((-(_e4819) * (_e4838 - _e4841)), 30f)))) * _e4834)));
    }
    let _e4852 = phi_15004_;
    let _e4854 = global.member_7;
    let _e4857 = mix((mix(_e4789, _e2062, vec3(_e4792)) + (((_e4796.xyz * _e4798.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4801.yzw)) * _e4806)), _e4854.xyz, vec3(_e4852));
    let _e4860 = global.member_33[3u];
    phi_15005_ = _e4857;
    if (_e4860 > 0.5f) {
        phi_15005_ = (_e4857 / (vec3<f32>(1f, 1f, 1f) + _e4857));
    }
    let _e4865 = phi_15005_;
    global_34 = vec4<f32>(_e4865.x, _e4865.y, _e4865.z, (((_e460 * _e463) * _e450.w) * _e471));
    let _e4870 = global_36;
    let _e4871 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4871.w <= 0f) {
                phi_15006_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_15006_ = (((_e4871.xy / vec2(_e4871.w)) - (_e4870.xy / vec2(_e4870.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4885 = phi_15006_;
    global_35 = _e4885;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @location(9) param_10: vec4<f32>, @builtin(front_facing) param_11: bool, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_11 = param_1;
    global_12 = param_2;
    global_13 = param_3;
    global_14 = param_4;
    global_15 = param_5;
    global_16 = param_6;
    global_19 = param_7;
    global_25 = param_8;
    global_27 = param_9;
    global_28 = param_10;
    global_29 = param_11;
    global_30 = param_12;
    global_32 = param_13;
    global_36 = param_14;
    global_37 = param_15;
    function_();
    let _e34 = global_34;
    let _e35 = global_35;
    return FragmentOutput(_e34, _e35);
}
