// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: b4e4bb21da95d9f9
// glsl-fnv1a64: 627f5b11fb0fb02b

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
var<private> global_28: bool;
var<private> global_29: vec4<f32>;
@group(2) @binding(10) 
var global_30: texture_2d<f32>;
@group(2) @binding(13) 
var global_31: texture_2d<f32>;
var<private> global_32: vec4<f32>;
var<private> global_33: vec2<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec4<f32>;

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
    var phi_13128_: vec2<f32>;
    var phi_13129_: vec2<f32>;
    var phi_13130_: vec2<f32>;
    var phi_13131_: vec2<f32>;
    var phi_13132_: vec2<f32>;
    var phi_13133_: vec2<f32>;
    var phi_13134_: vec2<f32>;
    var phi_13135_: vec2<f32>;
    var phi_13136_: vec2<f32>;
    var phi_13137_: vec4<f32>;
    var phi_13138_: vec4<f32>;
    var phi_13139_: vec4<f32>;
    var phi_13310_: vec4<f32>;
    var phi_13288_: vec2<f32>;
    var phi_13261_: vec4<f32>;
    var phi_13241_: vec2<f32>;
    var phi_13216_: vec4<f32>;
    var phi_13197_: vec2<f32>;
    var phi_13178_: vec3<f32>;
    var phi_13158_: vec3<f32>;
    var phi_13140_: vec4<f32>;
    var phi_13143_: vec3<f32>;
    var phi_13141_: f32;
    var local_22: vec3<f32>;
    var phi_14178_: vec2<f32>;
    var phi_14104_: f32;
    var phi_13515_: vec3<f32>;
    var phi_13146_: vec3<f32>;
    var phi_13173_: vec3<f32>;
    var phi_13987_: vec4<f32>;
    var phi_13155_: vec3<f32>;
    var phi_13147_: vec3<f32>;
    var phi_13228_: vec2<f32>;
    var phi_13229_: vec3<f32>;
    var phi_13279_: vec3<f32>;
    var phi_13272_: vec2<f32>;
    var phi_13273_: vec3<f32>;
    var phi_13328_: vec3<f32>;
    var phi_13321_: vec2<f32>;
    var phi_13322_: vec3<f32>;
    var phi_13329_: vec3<f32>;
    var phi_13149_: vec2<f32>;
    var phi_13150_: vec3<f32>;
    var phi_13335_: vec3<f32>;
    var phi_13334_: vec3<f32>;
    var phi_13333_: vec3<f32>;
    var phi_13330_: f32;
    var phi_4066_: bool;
    var phi_13445_: vec3<f32>;
    var phi_13336_: i32;
    var phi_6656_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_13338_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6846_: bool;
    var phi_6853_: bool;
    var phi_6860_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_13355_: vec2<f32>;
    var phi_13353_: f32;
    var phi_13352_: f32;
    var phi_13351_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_13343_: f32;
    var phi_13340_: i32;
    var phi_13349_: f32;
    var phi_13346_: i32;
    var local_33: f32;
    var phi_13350_: f32;
    var phi_13354_: f32;
    var phi_13356_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_13367_: f32;
    var phi_7332_: bool;
    var phi_7339_: bool;
    var phi_7346_: bool;
    var local_38: f32;
    var phi_13385_: vec2<f32>;
    var phi_13383_: f32;
    var phi_13382_: f32;
    var phi_13381_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_13373_: f32;
    var phi_13370_: i32;
    var phi_13379_: f32;
    var phi_13376_: i32;
    var local_41: f32;
    var phi_13380_: f32;
    var phi_13384_: f32;
    var phi_13386_: f32;
    var phi_13412_: f32;
    var phi_13409_: vec3<f32>;
    var phi_13411_: f32;
    var phi_13408_: vec3<f32>;
    var phi_13414_: vec3<f32>;
    var phi_13413_: f32;
    var local_42: f32;
    var local_43: f32;
    var phi_13474_: f32;
    var phi_13473_: f32;
    var phi_13472_: f32;
    var phi_13471_: i32;
    var phi_13481_: f32;
    var phi_13489_: f32;
    var phi_13485_: f32;
    var phi_13480_: f32;
    var phi_13476_: i32;
    var phi_15314_: f32;
    var phi_7835_: bool;
    var phi_7843_: bool;
    var local_44: f32;
    var phi_15318_: f32;
    var phi_15326_: f32;
    var phi_15325_: f32;
    var phi_15323_: f32;
    var phi_15315_: f32;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_13475_: f32;
    var phi_13494_: f32;
    var phi_14298_: f32;
    var phi_14297_: f32;
    var phi_14245_: vec3<f32>;
    var phi_13827_: vec4<f32>;
    var phi_13931_: vec4<f32>;
    var phi_13932_: vec4<f32>;
    var phi_13933_: vec4<f32>;
    var phi_13934_: f32;
    var phi_13959_: vec4<f32>;
    var phi_13971_: vec4<f32>;
    var phi_13972_: vec4<f32>;
    var phi_13973_: vec4<f32>;
    var phi_14041_: f32;
    var phi_14400_: f32;
    var phi_14783_: vec3<f32>;
    var phi_14782_: i32;
    var local_49: vec3<f32>;
    var phi_14784_: vec3<f32>;
    var phi_14799_: f32;
    var phi_14796_: vec3<f32>;
    var phi_14793_: f32;
    var phi_14792_: f32;
    var phi_14791_: i32;
    var phi_15374_: f32;
    var phi_15371_: vec3<f32>;
    var phi_15372_: f32;
    var phi_15369_: vec3<f32>;
    var phi_15360_: f32;
    var phi_15355_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var local_56: vec3<f32>;
    var local_57: f32;
    var local_58: f32;
    var phi_14884_: f32;
    var phi_14865_: vec3<f32>;
    var phi_14856_: f32;
    var phi_14833_: bool;
    var phi_14904_: vec3<f32>;
    var phi_14905_: vec3<f32>;
    var phi_14933_: vec3<f32>;
    var phi_14934_: vec3<f32>;
    var phi_14930_: u32;
    var phi_8957_: bool;
    var phi_8964_: bool;
    var phi_8971_: bool;
    var phi_8978_: bool;
    var phi_15189_: vec2<f32>;
    var phi_15187_: f32;
    var phi_15186_: f32;
    var phi_15185_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_15177_: f32;
    var phi_15174_: i32;
    var phi_15183_: f32;
    var phi_15180_: i32;
    var local_61: f32;
    var phi_15184_: f32;
    var phi_15188_: f32;
    var phi_9050_: bool;
    var phi_15157_: i32;
    var phi_15156_: i32;
    var phi_15154_: f32;
    var phi_15173_: vec2<f32>;
    var phi_15171_: f32;
    var phi_15170_: f32;
    var phi_15169_: i32;
    var local_62: f32;
    var local_63: f32;
    var phi_15161_: f32;
    var phi_15158_: i32;
    var phi_15167_: f32;
    var phi_15164_: i32;
    var local_64: f32;
    var phi_15168_: f32;
    var phi_15172_: f32;
    var phi_15190_: f32;
    var phi_15269_: vec3<f32>;
    var phi_14932_: vec3<f32>;
    var phi_14071_: vec4<f32>;
    var phi_14085_: vec4<f32>;
    var phi_14086_: vec4<f32>;
    var phi_14087_: vec4<f32>;
    var phi_14254_: f32;
    var phi_14236_: f32;
    var phi_14282_: vec3<f32>;
    var phi_14281_: vec3<f32>;
    var phi_14286_: f32;
    var phi_14285_: f32;
    var phi_14414_: vec3<f32>;
    var phi_14318_: vec3<f32>;
    var phi_14317_: i32;
    var local_65: vec3<f32>;
    var phi_14321_: i32;
    var phi_14322_: i32;
    var phi_14328_: i32;
    var phi_14329_: i32;
    var phi_14372_: vec3<f32>;
    var phi_14360_: vec2<f32>;
    var phi_14336_: vec3<f32>;
    var phi_4617_: bool;
    var phi_14356_: f32;
    var phi_14355_: vec3<f32>;
    var phi_14354_: i32;
    var local_66: vec3<f32>;
    var local_67: f32;
    var phi_14357_: vec3<f32>;
    var phi_14381_: vec3<f32>;
    var phi_14434_: vec3<f32>;
    var phi_14429_: vec3<f32>;
    var phi_14427_: vec2<f32>;
    var phi_14425_: f32;
    var phi_14422_: vec3<f32>;
    var phi_14420_: vec3<f32>;
    var phi_14419_: f32;
    var phi_14418_: f32;
    var phi_14417_: i32;
    var phi_14439_: vec3<f32>;
    var phi_15340_: vec3<f32>;
    var phi_15346_: f32;
    var phi_15343_: vec3<f32>;
    var phi_15352_: vec3<f32>;
    var phi_15350_: vec3<f32>;
    var phi_15348_: vec2<f32>;
    var phi_15351_: vec3<f32>;
    var phi_15349_: vec3<f32>;
    var phi_15347_: vec2<f32>;
    var phi_15344_: f32;
    var phi_15341_: vec3<f32>;
    var phi_15337_: vec3<f32>;
    var phi_15332_: f32;
    var phi_15327_: f32;
    var local_68: f32;
    var local_69: f32;
    var local_70: f32;
    var local_71: vec3<f32>;
    var local_72: vec3<f32>;
    var local_73: vec3<f32>;
    var phi_14509_: vec3<f32>;
    var local_74: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var local_78: f32;
    var local_79: f32;
    var local_80: vec2<f32>;
    var local_81: vec3<f32>;
    var phi_14430_: vec3<f32>;
    var local_82: vec2<f32>;
    var local_83: vec3<f32>;
    var phi_14435_: vec3<f32>;
    var local_84: f32;
    var local_85: f32;
    var local_86: vec2<f32>;
    var phi_14510_: f32;
    var phi_14500_: vec3<f32>;
    var phi_14491_: vec3<f32>;
    var phi_14482_: f32;
    var phi_14474_: vec3<f32>;
    var phi_14467_: vec3<f32>;
    var phi_14460_: vec2<f32>;
    var phi_14459_: bool;
    var phi_14520_: vec3<f32>;
    var phi_14521_: vec3<f32>;
    var local_87: bool;
    var phi_14560_: vec3<f32>;
    var local_88: i32;
    var phi_14561_: vec3<f32>;
    var phi_14740_: vec3<f32>;
    var phi_14739_: vec3<f32>;
    var phi_14590_: u32;
    var phi_11603_: bool;
    var phi_11610_: bool;
    var phi_11617_: bool;
    var phi_11624_: bool;
    var phi_14626_: vec2<f32>;
    var phi_14624_: f32;
    var phi_14623_: f32;
    var phi_14622_: i32;
    var local_89: f32;
    var local_90: f32;
    var phi_14614_: f32;
    var phi_14611_: i32;
    var phi_14620_: f32;
    var phi_14617_: i32;
    var local_91: f32;
    var phi_14621_: f32;
    var phi_14625_: f32;
    var phi_11696_: bool;
    var phi_14594_: i32;
    var phi_14593_: i32;
    var phi_14591_: f32;
    var phi_14610_: vec2<f32>;
    var phi_14608_: f32;
    var phi_14607_: f32;
    var phi_14606_: i32;
    var local_92: f32;
    var local_93: f32;
    var phi_14598_: f32;
    var phi_14595_: i32;
    var phi_14604_: f32;
    var phi_14601_: i32;
    var local_94: f32;
    var phi_14605_: f32;
    var phi_14609_: f32;
    var phi_14627_: f32;
    var phi_14737_: vec3<f32>;
    var phi_14935_: vec3<f32>;
    var phi_14931_: vec3<f32>;
    var phi_14996_: f32;
    var phi_14999_: f32;
    var phi_15000_: vec3<f32>;
    var phi_15153_: vec2<f32>;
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

    let _e274 = global_10.member_2;
    let _e276 = global_25;
    let _e280 = global_10.member_2[2u];
    let _e283 = global_10.member_3;
    let _e288 = global_10.member_3[2u];
    let _e290 = vec2<f32>((dot(_e274.xy, _e276) + _e280), (dot(_e283.xy, _e276) + _e288));
    let _e293 = global_10.member_7[0u];
    let _e294 = (_e293 > 0f);
    if _e294 {
        let _e297 = global_10.member_7[1u];
        let _e298 = global_14;
        let _e299 = global_15;
        let _e300 = global_16;
        let _e303 = global_11;
        let _e306 = normalize((transpose(mat3x3<f32>(_e298, _e299, _e300)) * normalize(_e303)));
        let _e309 = max((abs(_e306) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e310 = (_e309 * _e309);
        let _e318 = (_e310 / vec3(max(((_e310.x + _e310.y) + _e310.z), 0.00000001f)));
        let _e319 = global_13;
        let _e320 = (_e319 * _e293);
        let _e321 = dpdx(_e319);
        let _e322 = (_e321 * _e293);
        let _e323 = dpdy(_e319);
        let _e324 = (_e323 * _e293);
        let _e326 = global_10.member_7;
        let _e327 = _e326.zw;
        let _e330 = ((_e297 > 0.5f) && (_e297 < 1.5f));
        if _e330 {
            phi_13128_ = _e320.yz;
        } else {
            phi_13128_ = vec2<f32>(_e320.z, -(_e320.y));
        }
        let _e337 = phi_13128_;
        let _e338 = (_e337 + _e327);
        let _e339 = (_e297 > 1.5f);
        if _e339 {
            phi_13129_ = _e320.zx;
        } else {
            phi_13129_ = _e320.xz;
        }
        let _e343 = phi_13129_;
        let _e344 = (_e343 + _e327);
        if _e330 {
            phi_13130_ = _e320.yx;
        } else {
            phi_13130_ = vec2<f32>(_e320.x, -(_e320.y));
        }
        let _e351 = phi_13130_;
        let _e352 = (_e351 + _e327);
        if _e330 {
            phi_13131_ = _e322.yz;
        } else {
            phi_13131_ = vec2<f32>(_e322.z, -(_e322.y));
        }
        let _e359 = phi_13131_;
        if _e330 {
            phi_13132_ = _e324.yz;
        } else {
            phi_13132_ = vec2<f32>(_e324.z, -(_e324.y));
        }
        let _e366 = phi_13132_;
        let _e371 = vec4<f32>(_e359.x, _e359.y, _e366.x, _e366.y);
        if _e339 {
            phi_13133_ = _e322.zx;
        } else {
            phi_13133_ = _e322.xz;
        }
        let _e375 = phi_13133_;
        if _e339 {
            phi_13134_ = _e324.zx;
        } else {
            phi_13134_ = _e324.xz;
        }
        let _e379 = phi_13134_;
        let _e384 = vec4<f32>(_e375.x, _e375.y, _e379.x, _e379.y);
        if _e330 {
            phi_13135_ = _e322.yx;
        } else {
            phi_13135_ = vec2<f32>(_e322.x, -(_e322.y));
        }
        let _e391 = phi_13135_;
        if _e330 {
            phi_13136_ = _e324.yx;
        } else {
            phi_13136_ = vec2<f32>(_e324.x, -(_e324.y));
        }
        let _e398 = phi_13136_;
        let _e403 = vec4<f32>(_e391.x, _e391.y, _e398.x, _e398.y);
        phi_13137_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e318.x > 0f) {
            let _e408 = textureSampleGrad(global_26, global_7, _e338, _e371.xy, _e371.zw);
            phi_13137_ = (_e408 * _e318.x);
        }
        let _e411 = phi_13137_;
        phi_13138_ = _e411;
        if (_e318.y > 0f) {
            let _e416 = textureSampleGrad(global_26, global_7, _e344, _e384.xy, _e384.zw);
            phi_13138_ = (_e411 + (_e416 * _e318.y));
        }
        let _e420 = phi_13138_;
        phi_13139_ = _e420;
        if (_e318.z > 0f) {
            let _e425 = textureSampleGrad(global_26, global_7, _e352, _e403.xy, _e403.zw);
            phi_13139_ = (_e420 + (_e425 * _e318.z));
        }
        let _e429 = phi_13139_;
        phi_13310_ = _e403;
        phi_13288_ = _e352;
        phi_13261_ = _e384;
        phi_13241_ = _e344;
        phi_13216_ = _e371;
        phi_13197_ = _e338;
        phi_13178_ = _e318;
        phi_13158_ = _e306;
        phi_13140_ = _e429;
    } else {
        let _e430 = textureSample(global_26, global_7, _e290);
        phi_13310_ = vec4<f32>();
        phi_13288_ = vec2<f32>();
        phi_13261_ = vec4<f32>();
        phi_13241_ = vec2<f32>();
        phi_13216_ = vec4<f32>();
        phi_13197_ = vec2<f32>();
        phi_13178_ = vec3<f32>();
        phi_13158_ = vec3<f32>();
        phi_13140_ = _e430;
    }
    let _e432 = phi_13310_;
    let _e434 = phi_13288_;
    let _e436 = phi_13261_;
    let _e438 = phi_13241_;
    let _e440 = phi_13216_;
    let _e442 = phi_13197_;
    let _e444 = phi_13178_;
    let _e446 = phi_13158_;
    let _e448 = phi_13140_;
    let _e449 = global_27;
    let _e450 = _e449.xyz;
    let _e452 = global_10.member;
    let _e455 = _e448.xyz;
    let _e456 = ((_e450 * _e452.xyz) * _e455);
    let _e459 = global_10.member[3u];
    let _e464 = global_10.member_6[0u];
    if ((_e459 * _e448.w) < _e464) {
        discard;
    }
    let _e467 = global_27[3u];
    let _e470 = global_10.member_1[0u];
    phi_13143_ = _e456;
    if (_e470 > 0.5f) {
        let _e472 = global_19;
        let _e475 = floor((_e472.xz * vec2<f32>(0.5f, 0.5f)));
        let _e479 = abs((_e475.x + _e475.y));
        phi_13143_ = (_e456 * select(0.75f, 1f, ((_e479 - (floor((_e479 / 2f)) * 2f)) < 0.5f)));
    }
    let _e488 = phi_13143_;
    let _e491 = global_10.member_3[3u];
    phi_14178_ = vec2<f32>(0f, 0f);
    phi_14104_ = 0f;
    phi_13515_ = _e488;
    if (_e491 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e496 = global_10.member_2[3u];
                let _e498 = vec4<f32>(_e496, _e491, 0f, 0f).xyy;
                let _e500 = floor((_e498 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e502 = (_e498 - (_e500 * 65536f));
                let _e504 = floor((_e502 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e506 = (_e502 - (_e504 * 256f));
                let _e518 = (_e500.y - 128f);
                let _e525 = (floor((_e518 * 0.03125f)) * 0.33333334f);
                let _e529 = global_11;
                let _e530 = normalize(_e529);
                let _e531 = global_12;
                let _e532 = _e531.xyz;
                let _e533 = dot(_e530, _e532);
                let _e539 = ((_e533 / max(length((_e532 - (_e530 * _e533))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e506.x, _e504.x, _e500.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_95 = (vec2<f32>(_e506.y, _e504.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e539) < -2f) {
                    phi_13141_ = 0f;
                    break;
                }
                let _e542 = global_13;
                let _e543 = (_e542 * (4f * exp2(((_e518 - (floor((_e518 / 32f)) * 32f)) * 0.33333334f))));
                let _e544 = floor(_e543);
                let _e545 = (_e543 - _e544);
                let _e549 = ((_e545 * _e545) * (vec3<f32>(3f, 3f, 3f) - (_e545 * 2f)));
                let _e551 = bitcast<vec3<u32>>(vec3<i32>(_e544));
                let _e560 = ((((_e551.x * 1597334677u) ^ (_e551.y * 3812015801u)) ^ (_e551.z * 2798796415u)) * 1597334677u);
                let _e569 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(1f, 0f, 0f))));
                let _e578 = ((((_e569.x * 1597334677u) ^ (_e569.y * 3812015801u)) ^ (_e569.z * 2798796415u)) * 1597334677u);
                let _e589 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(0f, 1f, 0f))));
                let _e598 = ((((_e589.x * 1597334677u) ^ (_e589.y * 3812015801u)) ^ (_e589.z * 2798796415u)) * 1597334677u);
                let _e607 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(1f, 1f, 0f))));
                let _e616 = ((((_e607.x * 1597334677u) ^ (_e607.y * 3812015801u)) ^ (_e607.z * 2798796415u)) * 1597334677u);
                let _e628 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(0f, 0f, 1f))));
                let _e637 = ((((_e628.x * 1597334677u) ^ (_e628.y * 3812015801u)) ^ (_e628.z * 2798796415u)) * 1597334677u);
                let _e646 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(1f, 0f, 1f))));
                let _e655 = ((((_e646.x * 1597334677u) ^ (_e646.y * 3812015801u)) ^ (_e646.z * 2798796415u)) * 1597334677u);
                let _e665 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(0f, 1f, 1f))));
                let _e674 = ((((_e665.x * 1597334677u) ^ (_e665.y * 3812015801u)) ^ (_e665.z * 2798796415u)) * 1597334677u);
                let _e683 = bitcast<vec3<u32>>(vec3<i32>((_e544 + vec3<f32>(1f, 1f, 1f))));
                let _e692 = ((((_e683.x * 1597334677u) ^ (_e683.y * 3812015801u)) ^ (_e683.z * 2798796415u)) * 1597334677u);
                let _e705 = ((_e543 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e706 = floor(_e705);
                let _e707 = (_e705 - _e706);
                let _e711 = ((_e707 * _e707) * (vec3<f32>(3f, 3f, 3f) - (_e707 * 2f)));
                let _e713 = bitcast<vec3<u32>>(vec3<i32>(_e706));
                let _e722 = ((((_e713.x * 1597334677u) ^ (_e713.y * 3812015801u)) ^ (_e713.z * 2798796415u)) * 1597334677u);
                let _e731 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(1f, 0f, 0f))));
                let _e740 = ((((_e731.x * 1597334677u) ^ (_e731.y * 3812015801u)) ^ (_e731.z * 2798796415u)) * 1597334677u);
                let _e751 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(0f, 1f, 0f))));
                let _e760 = ((((_e751.x * 1597334677u) ^ (_e751.y * 3812015801u)) ^ (_e751.z * 2798796415u)) * 1597334677u);
                let _e769 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(1f, 1f, 0f))));
                let _e778 = ((((_e769.x * 1597334677u) ^ (_e769.y * 3812015801u)) ^ (_e769.z * 2798796415u)) * 1597334677u);
                let _e790 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(0f, 0f, 1f))));
                let _e799 = ((((_e790.x * 1597334677u) ^ (_e790.y * 3812015801u)) ^ (_e790.z * 2798796415u)) * 1597334677u);
                let _e808 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(1f, 0f, 1f))));
                let _e817 = ((((_e808.x * 1597334677u) ^ (_e808.y * 3812015801u)) ^ (_e808.z * 2798796415u)) * 1597334677u);
                let _e827 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(0f, 1f, 1f))));
                let _e836 = ((((_e827.x * 1597334677u) ^ (_e827.y * 3812015801u)) ^ (_e827.z * 2798796415u)) * 1597334677u);
                let _e845 = bitcast<vec3<u32>>(vec3<i32>((_e706 + vec3<f32>(1f, 1f, 1f))));
                let _e854 = ((((_e845.x * 1597334677u) ^ (_e845.y * 3812015801u)) ^ (_e845.z * 2798796415u)) * 1597334677u);
                let _e867 = mix(0.45f, 0.05f, _e525);
                phi_13141_ = smoothstep(-(_e867), _e867, ((_e539 + -24.45f) + ((((mix(mix(mix((f32(((_e560 ^ (_e560 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e578 ^ (_e578 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e549.x), mix((f32(((_e598 ^ (_e598 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e616 ^ (_e616 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e549.x), _e549.y), mix(mix((f32(((_e637 ^ (_e637 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e655 ^ (_e655 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e549.x), mix((f32(((_e674 ^ (_e674 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e692 ^ (_e692 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e549.x), _e549.y), _e549.z) * 0.65f) + (mix(mix(mix((f32(((_e722 ^ (_e722 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e740 ^ (_e740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e711.x), mix((f32(((_e760 ^ (_e760 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e778 ^ (_e778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e711.x), _e711.y), mix(mix((f32(((_e799 ^ (_e799 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e817 ^ (_e817 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e711.x), mix((f32(((_e836 ^ (_e836 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e854 ^ (_e854 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e711.x), _e711.y), _e711.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e525))));
                break;
            }
        }
        let _e876 = phi_13141_;
        let _e878 = local_22;
        let _e4898 = local_95;
        phi_14178_ = _e4898;
        phi_14104_ = _e876;
        phi_13515_ = mix(_e488, ((_e450 * _e878) * mix(vec3<f32>(1f, 1f, 1f), (_e455 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e876));
    }
    let _e886 = phi_14178_;
    let _e888 = phi_14104_;
    let _e890 = phi_13515_;
    let _e891 = global_11;
    let _e892 = normalize(_e891);
    let _e895 = global_10.member_6[3u];
    let _e896 = (_e895 < -0.5f);
    phi_13987_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_13155_ = _e446;
    phi_13147_ = _e892;
    if _e896 {
        let _e897 = textureSample(global_24, global_7, _e276);
        let _e898 = global_12;
        let _e899 = _e898.xyz;
        let _e902 = (_e899 - (_e892 * dot(_e892, _e899)));
        phi_13146_ = _e892;
        if (dot(_e902, _e902) > 0.000000000001f) {
            let _e905 = normalize(_e902);
            let _e908 = global_12[3u];
            phi_13146_ = normalize((((_e905 * ((_e897.x * 2f) - 1f)) + ((cross(_e892, _e905) * select(1f, -1f, (_e908 < 0f))) * ((_e897.y * 2f) - 1f))) + (_e892 * ((_e897.z * 2f) - 1f))));
        }
        let _e928 = phi_13146_;
        phi_13173_ = _e446;
        if _e294 {
            let _e929 = global_14;
            let _e930 = global_15;
            let _e931 = global_16;
            phi_13173_ = normalize((transpose(mat3x3<f32>(_e929, _e930, _e931)) * _e928));
        }
        let _e937 = phi_13173_;
        phi_13987_ = _e897;
        phi_13155_ = _e937;
        phi_13147_ = _e928;
    }
    let _e939 = phi_13987_;
    let _e941 = phi_13155_;
    let _e943 = phi_13147_;
    let _e946 = global_10.member_6[1u];
    let _e947 = (_e946 > 0.5f);
    if (_e947 && _e294) {
        let _e951 = global_10.member_7[1u];
        let _e954 = ((_e951 > 0.5f) && (_e951 < 1.5f));
        let _e956 = sign((_e941 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_13279_ = vec3<f32>(0f, 0f, 0f);
        if (_e444.x > 0f) {
            let _e959 = vec3(_e954);
            let _e960 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e959);
            let _e961 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e959);
            let _e963 = vec3<f32>(_e956.x, 0f, 0f);
            let _e966 = textureSampleGrad(global_17, global_7, _e442, _e440.xy, _e440.zw);
            let _e969 = global_10.member_6[2u];
            if (_e969 > 0.5f) {
                if (_e969 > 1.5f) {
                    phi_13228_ = _e966.xw;
                } else {
                    phi_13228_ = _e966.xy;
                }
                let _e975 = phi_13228_;
                let _e977 = ((_e975 * 2f) - vec2<f32>(1f, 1f));
                phi_13229_ = vec3<f32>(_e977.x, _e977.y, sqrt(clamp((1f - dot(_e977, _e977)), 0f, 1f)));
            } else {
                phi_13229_ = ((_e966.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e989 = phi_13229_;
            let _e992 = global_10.member_4[2u];
            let _e994 = (_e989.xy * _e992);
            let _e999 = vec3<f32>(_e994.x, _e989.y, _e989.z);
            let _e1009 = (vec3<f32>(dot(_e941, _e960), dot(_e941, _e961), dot(_e941, _e963)) + vec3<f32>(0f, 0f, 1f));
            let _e1010 = (vec3<f32>(_e999.x, _e994.y, _e999.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1016 = (((_e1009 * dot(_e1009, _e1010)) / vec3(_e1009.z)) - _e1010);
            phi_13279_ = ((((_e960 * _e1016.x) + (_e961 * _e1016.y)) + (_e963 * _e1016.z)) * _e444.x);
        }
        let _e1027 = phi_13279_;
        phi_13328_ = _e1027;
        if (_e444.y > 0f) {
            let _e1031 = vec3((_e951 > 1.5f));
            let _e1032 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1031);
            let _e1033 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1031);
            let _e1035 = vec3<f32>(0f, _e956.y, 0f);
            let _e1038 = textureSampleGrad(global_17, global_7, _e438, _e436.xy, _e436.zw);
            let _e1041 = global_10.member_6[2u];
            if (_e1041 > 0.5f) {
                if (_e1041 > 1.5f) {
                    phi_13272_ = _e1038.xw;
                } else {
                    phi_13272_ = _e1038.xy;
                }
                let _e1047 = phi_13272_;
                let _e1049 = ((_e1047 * 2f) - vec2<f32>(1f, 1f));
                phi_13273_ = vec3<f32>(_e1049.x, _e1049.y, sqrt(clamp((1f - dot(_e1049, _e1049)), 0f, 1f)));
            } else {
                phi_13273_ = ((_e1038.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1061 = phi_13273_;
            let _e1064 = global_10.member_4[2u];
            let _e1066 = (_e1061.xy * _e1064);
            let _e1071 = vec3<f32>(_e1066.x, _e1061.y, _e1061.z);
            let _e1081 = (vec3<f32>(dot(_e941, _e1032), dot(_e941, _e1033), dot(_e941, _e1035)) + vec3<f32>(0f, 0f, 1f));
            let _e1082 = (vec3<f32>(_e1071.x, _e1066.y, _e1071.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1088 = (((_e1081 * dot(_e1081, _e1082)) / vec3(_e1081.z)) - _e1082);
            phi_13328_ = (_e1027 + ((((_e1032 * _e1088.x) + (_e1033 * _e1088.y)) + (_e1035 * _e1088.z)) * _e444.y));
        }
        let _e1100 = phi_13328_;
        phi_13329_ = _e1100;
        if (_e444.z > 0f) {
            let _e1103 = vec3(_e954);
            let _e1104 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1103);
            let _e1105 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1103);
            let _e1107 = vec3<f32>(0f, 0f, _e956.z);
            let _e1110 = textureSampleGrad(global_17, global_7, _e434, _e432.xy, _e432.zw);
            let _e1113 = global_10.member_6[2u];
            if (_e1113 > 0.5f) {
                if (_e1113 > 1.5f) {
                    phi_13321_ = _e1110.xw;
                } else {
                    phi_13321_ = _e1110.xy;
                }
                let _e1119 = phi_13321_;
                let _e1121 = ((_e1119 * 2f) - vec2<f32>(1f, 1f));
                phi_13322_ = vec3<f32>(_e1121.x, _e1121.y, sqrt(clamp((1f - dot(_e1121, _e1121)), 0f, 1f)));
            } else {
                phi_13322_ = ((_e1110.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1133 = phi_13322_;
            let _e1136 = global_10.member_4[2u];
            let _e1138 = (_e1133.xy * _e1136);
            let _e1143 = vec3<f32>(_e1138.x, _e1133.y, _e1133.z);
            let _e1153 = (vec3<f32>(dot(_e941, _e1104), dot(_e941, _e1105), dot(_e941, _e1107)) + vec3<f32>(0f, 0f, 1f));
            let _e1154 = (vec3<f32>(_e1143.x, _e1138.y, _e1143.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1160 = (((_e1153 * dot(_e1153, _e1154)) / vec3(_e1153.z)) - _e1154);
            phi_13329_ = (_e1100 + ((((_e1104 * _e1160.x) + (_e1105 * _e1160.y)) + (_e1107 * _e1160.z)) * _e444.z));
        }
        let _e1172 = phi_13329_;
        let _e1173 = global_14;
        let _e1174 = global_15;
        let _e1175 = global_16;
        let _e1178 = cross(_e1173, _e1174);
        phi_13333_ = normalize(((mat3x3<f32>(cross(_e1174, _e1175), cross(_e1175, _e1173), _e1178) * _e1172) * select(1f, -1f, (dot(_e1178, _e1175) < 0f))));
    } else {
        phi_13334_ = _e943;
        if _e947 {
            let _e1186 = global_12;
            let _e1187 = _e1186.xyz;
            let _e1190 = (_e1187 - (_e943 * dot(_e943, _e1187)));
            phi_13335_ = _e943;
            if (dot(_e1190, _e1190) > 0.000000000001f) {
                let _e1193 = normalize(_e1190);
                let _e1196 = global_12[3u];
                let _e1200 = textureSample(global_17, global_7, _e290);
                let _e1203 = global_10.member_6[2u];
                if (_e1203 > 0.5f) {
                    if (_e1203 > 1.5f) {
                        phi_13149_ = _e1200.xw;
                    } else {
                        phi_13149_ = _e1200.xy;
                    }
                    let _e1209 = phi_13149_;
                    let _e1211 = ((_e1209 * 2f) - vec2<f32>(1f, 1f));
                    phi_13150_ = vec3<f32>(_e1211.x, _e1211.y, sqrt(clamp((1f - dot(_e1211, _e1211)), 0f, 1f)));
                } else {
                    phi_13150_ = ((_e1200.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1223 = phi_13150_;
                let _e1226 = global_10.member_4[2u];
                let _e1228 = (_e1223.xy * _e1226);
                phi_13335_ = normalize((((_e1193 * _e1228.x) + ((cross(_e943, _e1193) * select(1f, -1f, (_e1196 < 0f))) * _e1228.y)) + (_e943 * _e1223.z)));
            }
            let _e1239 = phi_13335_;
            phi_13334_ = _e1239;
        }
        let _e1241 = phi_13334_;
        phi_13333_ = _e1241;
    }
    let _e1243 = phi_13333_;
    let _e1246 = global_10.member_5[3u];
    let _e1247 = (_e1246 > 0.5f);
    if _e1247 {
        let _e1250 = global_10.member_1[2u];
        phi_13330_ = clamp(_e1250, 0f, 1f);
    } else {
        phi_13330_ = 0f;
    }
    let _e1253 = phi_13330_;
    phi_4066_ = _e1247;
    if _e1247 {
        let _e1254 = global_28;
        phi_4066_ = !(_e1254);
    }
    let _e1257 = phi_4066_;
    phi_13445_ = _e1243;
    if (_e1257 && (_e1253 <= 0f)) {
        phi_13445_ = -(_e1243);
    }
    let _e1262 = phi_13445_;
    let _e1264 = global.member_4;
    let _e1266 = normalize(_e1264.xyz);
    let _e1268 = global.member_6;
    let _e1269 = _e1268.xyz;
    let _e1270 = global_19;
    let _e1271 = (_e1269 - _e1270);
    let _e1272 = normalize(_e1271);
    let _e1274 = normalize((_e1266 + _e1272));
    let _e1275 = global_28;
    let _e1277 = (_e892 * select(-1f, 1f, _e1275));
    let _e1279 = global_29[0u];
    let _e1280 = (_e1279 > 0.5f);
    let _e1283 = global.member_5[3u];
    phi_14297_ = 1f;
    phi_14245_ = _e890;
    if ((_e1283 > 0.5f) && _e1280) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1289 = global.member_21[0u];
                let _e1290 = i32(_e1289);
                let _e1292 = global.member_20;
                let _e1297 = global.member_20[3u];
                let _e1298 = (dot(_e1292.xyz, _e1270) + _e1297);
                phi_13336_ = 0i;
                local_42 = _e1298;
                local_43 = _e1298;
                local_44 = _e1298;
                loop {
                    let _e1300 = phi_13336_;
                    local_23 = _e1300;
                    local_24 = _e1300;
                    local_25 = _e1300;
                    local_26 = _e1300;
                    local_27 = _e1300;
                    local_28 = _e1300;
                    local_29 = _e1300;
                    local_34 = _e1300;
                    local_35 = _e1300;
                    local_36 = _e1300;
                    let _e1302 = (_e1300 < (_e1290 - 1i));
                    phi_6656_ = _e1302;
                    if _e1302 {
                        let _e1305 = global.member_16[_e1300];
                        phi_6656_ = (_e1298 > _e1305);
                    }
                    let _e1308 = phi_6656_;
                    if _e1308 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_13336_ = (_e1300 + 1i);
                    }
                }
                let _e1312 = local_23;
                let _e1314 = global.member_16[_e1312];
                if (_e1298 > _e1314) {
                    phi_13414_ = vec3<f32>(1f, 1f, 1f);
                    phi_13413_ = 1f;
                    break;
                }
                let _e1316 = dot(_e1277, _e1266);
                let _e1320 = sqrt(max((1f - (_e1316 * _e1316)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1324 = global.member_25[2u];
                        let _e1325 = (_e1324 <= 0f);
                        local_30 = _e1324;
                        local_37 = _e1325;
                        local_38 = _e1324;
                        if _e1325 {
                            let _e1328 = global.member_22[2u];
                            phi_13338_ = _e1328;
                            break;
                        }
                        let _e1331 = global.member_14[0i];
                        let _e1334 = local_24;
                        let _e1336 = global.member_14[_e1334];
                        let _e1356 = global.member_25[3u];
                        phi_13338_ = max((_e1356 * (length(vec3<f32>(_e1336[0].x, _e1336[1].x, _e1336[2].x)) / length(vec3<f32>(_e1331[0].x, _e1331[1].x, _e1331[2].x)))), min(_e1356, 1f));
                        break;
                    }
                }
                let _e1361 = phi_13338_;
                let _e1364 = local_25;
                let _e1366 = global.member_18[_e1364];
                let _e1371 = (_e1270 + (_e1277 * (_e1366 * (1f + (_e1361 * _e1320)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1375 = local_26;
                        let _e1377 = global.member_14[_e1375];
                        let _e1382 = (_e1377 * vec4<f32>(_e1371.x, _e1371.y, _e1371.z, 1f));
                        let _e1384 = (_e1382.x < 0f);
                        phi_6846_ = _e1384;
                        if !(_e1384) {
                            phi_6846_ = (_e1382.x > 1f);
                        }
                        let _e1388 = phi_6846_;
                        phi_6853_ = _e1388;
                        if !(_e1388) {
                            phi_6853_ = (_e1382.y < 0f);
                        }
                        let _e1393 = phi_6853_;
                        phi_6860_ = _e1393;
                        if !(_e1393) {
                            phi_6860_ = (_e1382.y > 1f);
                        }
                        let _e1398 = phi_6860_;
                        if _e1398 {
                            phi_13356_ = 1f;
                            break;
                        }
                        let _e1400 = local_27;
                        let _e1404 = local_28;
                        let _e1410 = global.member_23;
                        let _e1411 = _e1410.xy;
                        let _e1412 = (vec2<f32>(f32((_e1400 & 1i)), f32((_e1404 >> bitcast<u32>(1i)))) * _e1411);
                        let _e1417 = local_29;
                        let _e1419 = global.member_19[_e1417];
                        let _e1420 = (min(_e1382.z, 1f) - _e1419);
                        let _e1423 = (_e1412 + (_e1382.xy * _e1411));
                        let _e1425 = global.member_22;
                        let _e1426 = _e1425.xy;
                        let _e1427 = (_e1426 * 0.5f);
                        let _e1428 = (_e1412 + _e1427);
                        let _e1430 = ((_e1412 + _e1411) - _e1427);
                        let _e1435 = vec4<f32>(_e1428.x, _e1428.y, _e1430.x, _e1430.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1438 = local_30;
                                let _e1439 = i32(_e1438);
                                if (_e1439 > 0i) {
                                    let _e1442 = global_3;
                                    let _e1446 = global.member_10[3u];
                                    let _e1454 = (fract((52.982918f * fract(dot((_e1442.xy + vec2((5.588238f * _e1446))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_13355_ = vec2<f32>(cos(_e1454), sin(_e1454));
                                    phi_13353_ = 0f;
                                    phi_13352_ = 0f;
                                    phi_13351_ = 0i;
                                    loop {
                                        let _e1461 = phi_13355_;
                                        let _e1463 = phi_13353_;
                                        let _e1465 = phi_13352_;
                                        let _e1467 = phi_13351_;
                                        local_31 = _e1465;
                                        local_32 = _e1463;
                                        if (_e1467 < _e1439) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1471 = ((f32(_e1467) + 0.5f) * (1f / f32(_e1439)));
                                            let _e1475 = (1f - (0.5f * _e1471));
                                            let _e1480 = clamp((_e1423 + ((_e1461 * sqrt(_e1471)) * (_e1426 * _e1361))), _e1435.xy, _e1435.zw);
                                            let _e1485 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1480.x, _e1480.y, _e1420).xy, _e1420);
                                            phi_13355_ = vec2<f32>(((_e1461.x * -0.7373688f) - (_e1461.y * 0.6754903f)), ((_e1461.x * 0.6754903f) + (_e1461.y * -0.7373688f)));
                                            phi_13353_ = (_e1463 + _e1475);
                                            phi_13352_ = (_e1465 + (_e1475 * _e1485));
                                            phi_13351_ = (_e1467 + 1i);
                                        }
                                    }
                                    let _e1500 = local_31;
                                    let _e1502 = local_32;
                                    phi_13354_ = (_e1500 / _e1502);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1507 = global.member_22[2u];
                                        let _e1508 = i32(_e1507);
                                        if (_e1508 <= 0i) {
                                            let _e1512 = clamp(_e1423, _e1435.xy, _e1435.zw);
                                            let _e1517 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1512.x, _e1512.y, _e1420).xy, _e1420);
                                            phi_13350_ = _e1517;
                                            break;
                                        }
                                        let _e1519 = ((_e1423 / _e1426) + vec2<f32>(0.5f, 0.5f));
                                        let _e1520 = floor(_e1519);
                                        let _e1521 = (_e1519 - _e1520);
                                        let _e1523 = (_e1508 == 1i);
                                        if _e1523 {
                                            let _e1524 = (_e1521 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1524);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1524);
                                            let _e1530 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1521) / _e1530) - vec2<f32>(1f, 1f));
                                            let _e1534 = local_18[1i];
                                            local_19[1i] = ((_e1521 / _e1534) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1538 = (_e1521 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1538);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1538);
                                            let _e1546 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1521 * 2f)) / _e1546) - vec2<f32>(2f, 2f));
                                            let _e1551 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1521) / _e1551);
                                            let _e1554 = local_18[2i];
                                            local_19[2i] = ((_e1521 / _e1554) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1559 = select(3i, 2i, _e1523);
                                        phi_13343_ = 0f;
                                        phi_13340_ = 0i;
                                        loop {
                                            let _e1561 = phi_13343_;
                                            let _e1563 = phi_13340_;
                                            local_33 = _e1561;
                                            if (_e1563 < _e1559) {
                                                phi_13349_ = _e1561;
                                                phi_13346_ = 0i;
                                                loop {
                                                    let _e1566 = phi_13349_;
                                                    let _e1568 = phi_13346_;
                                                    local_96 = _e1566;
                                                    if (_e1568 < _e1559) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1572 = local_19[_e1568][0u];
                                                        let _e1575 = local_19[_e1563][1u];
                                                        let _e1581 = clamp((_e1426 * ((_e1520 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1572, _e1575))), _e1435.xy, _e1435.zw);
                                                        let _e1584 = local_18[_e1568][0u];
                                                        let _e1587 = local_18[_e1563][1u];
                                                        let _e1593 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1581.x, _e1581.y, _e1420).xy, _e1420);
                                                        phi_13349_ = (_e1566 + ((_e1584 * _e1587) * _e1593));
                                                        phi_13346_ = (_e1568 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4945 = local_96;
                                                phi_13343_ = _e4945;
                                                phi_13340_ = (_e1563 + 1i);
                                            }
                                        }
                                        let _e1599 = local_33;
                                        phi_13350_ = (_e1599 * select(0.0069444445f, 0.0625f, _e1523));
                                        break;
                                    }
                                }
                                let _e1602 = phi_13350_;
                                phi_13354_ = _e1602;
                                break;
                            }
                        }
                        let _e1604 = phi_13354_;
                        phi_13356_ = _e1604;
                        break;
                    }
                }
                let _e1606 = phi_13356_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1608 = local_34;
                let _e1610 = local_20[_e1608];
                let _e1613 = local_35;
                let _e1615 = global.member_17[_e1613];
                phi_13411_ = _e1606;
                phi_13408_ = _e1610;
                if (_e1298 > _e1615) {
                    let _e1619 = ((_e1298 - _e1615) / (_e1314 - _e1615));
                    let _e1621 = local_36;
                    let _e1622 = (_e1621 + 1i);
                    if (_e1622 < _e1290) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1626 = local_37;
                                if _e1626 {
                                    let _e1629 = global.member_22[2u];
                                    phi_13367_ = _e1629;
                                    break;
                                }
                                let _e1632 = global.member_14[0i];
                                let _e1635 = global.member_14[_e1622];
                                let _e1655 = global.member_25[3u];
                                phi_13367_ = max((_e1655 * (length(vec3<f32>(_e1635[0].x, _e1635[1].x, _e1635[2].x)) / length(vec3<f32>(_e1632[0].x, _e1632[1].x, _e1632[2].x)))), min(_e1655, 1f));
                                break;
                            }
                        }
                        let _e1660 = phi_13367_;
                        let _e1663 = global.member_18[_e1622];
                        let _e1668 = (_e1270 + (_e1277 * (_e1663 * (1f + (_e1660 * _e1320)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1672 = global.member_14[_e1622];
                                let _e1677 = (_e1672 * vec4<f32>(_e1668.x, _e1668.y, _e1668.z, 1f));
                                let _e1679 = (_e1677.x < 0f);
                                phi_7332_ = _e1679;
                                if !(_e1679) {
                                    phi_7332_ = (_e1677.x > 1f);
                                }
                                let _e1683 = phi_7332_;
                                phi_7339_ = _e1683;
                                if !(_e1683) {
                                    phi_7339_ = (_e1677.y < 0f);
                                }
                                let _e1688 = phi_7339_;
                                phi_7346_ = _e1688;
                                if !(_e1688) {
                                    phi_7346_ = (_e1677.y > 1f);
                                }
                                let _e1693 = phi_7346_;
                                if _e1693 {
                                    phi_13386_ = 1f;
                                    break;
                                }
                                let _e1701 = global.member_23;
                                let _e1702 = _e1701.xy;
                                let _e1703 = (vec2<f32>(f32((_e1622 & 1i)), f32((_e1622 >> bitcast<u32>(1i)))) * _e1702);
                                let _e1708 = global.member_19[_e1622];
                                let _e1709 = (min(_e1677.z, 1f) - _e1708);
                                let _e1712 = (_e1703 + (_e1677.xy * _e1702));
                                let _e1714 = global.member_22;
                                let _e1715 = _e1714.xy;
                                let _e1716 = (_e1715 * 0.5f);
                                let _e1717 = (_e1703 + _e1716);
                                let _e1719 = ((_e1703 + _e1702) - _e1716);
                                let _e1724 = vec4<f32>(_e1717.x, _e1717.y, _e1719.x, _e1719.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1727 = local_38;
                                        let _e1728 = i32(_e1727);
                                        if (_e1728 > 0i) {
                                            let _e1731 = global_3;
                                            let _e1735 = global.member_10[3u];
                                            let _e1743 = (fract((52.982918f * fract(dot((_e1731.xy + vec2((5.588238f * _e1735))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_13385_ = vec2<f32>(cos(_e1743), sin(_e1743));
                                            phi_13383_ = 0f;
                                            phi_13382_ = 0f;
                                            phi_13381_ = 0i;
                                            loop {
                                                let _e1750 = phi_13385_;
                                                let _e1752 = phi_13383_;
                                                let _e1754 = phi_13382_;
                                                let _e1756 = phi_13381_;
                                                local_39 = _e1754;
                                                local_40 = _e1752;
                                                if (_e1756 < _e1728) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1760 = ((f32(_e1756) + 0.5f) * (1f / f32(_e1728)));
                                                    let _e1764 = (1f - (0.5f * _e1760));
                                                    let _e1769 = clamp((_e1712 + ((_e1750 * sqrt(_e1760)) * (_e1715 * _e1660))), _e1724.xy, _e1724.zw);
                                                    let _e1774 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1769.x, _e1769.y, _e1709).xy, _e1709);
                                                    phi_13385_ = vec2<f32>(((_e1750.x * -0.7373688f) - (_e1750.y * 0.6754903f)), ((_e1750.x * 0.6754903f) + (_e1750.y * -0.7373688f)));
                                                    phi_13383_ = (_e1752 + _e1764);
                                                    phi_13382_ = (_e1754 + (_e1764 * _e1774));
                                                    phi_13381_ = (_e1756 + 1i);
                                                }
                                            }
                                            let _e1789 = local_39;
                                            let _e1791 = local_40;
                                            phi_13384_ = (_e1789 / _e1791);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1796 = global.member_22[2u];
                                                let _e1797 = i32(_e1796);
                                                if (_e1797 <= 0i) {
                                                    let _e1801 = clamp(_e1712, _e1724.xy, _e1724.zw);
                                                    let _e1806 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1801.x, _e1801.y, _e1709).xy, _e1709);
                                                    phi_13380_ = _e1806;
                                                    break;
                                                }
                                                let _e1808 = ((_e1712 / _e1715) + vec2<f32>(0.5f, 0.5f));
                                                let _e1809 = floor(_e1808);
                                                let _e1810 = (_e1808 - _e1809);
                                                let _e1812 = (_e1797 == 1i);
                                                if _e1812 {
                                                    let _e1813 = (_e1810 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1813);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1813);
                                                    let _e1819 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1810) / _e1819) - vec2<f32>(1f, 1f));
                                                    let _e1823 = local_16[1i];
                                                    local_17[1i] = ((_e1810 / _e1823) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1827 = (_e1810 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1827);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1827);
                                                    let _e1835 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1810 * 2f)) / _e1835) - vec2<f32>(2f, 2f));
                                                    let _e1840 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1810) / _e1840);
                                                    let _e1843 = local_16[2i];
                                                    local_17[2i] = ((_e1810 / _e1843) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1848 = select(3i, 2i, _e1812);
                                                phi_13373_ = 0f;
                                                phi_13370_ = 0i;
                                                loop {
                                                    let _e1850 = phi_13373_;
                                                    let _e1852 = phi_13370_;
                                                    local_41 = _e1850;
                                                    if (_e1852 < _e1848) {
                                                        phi_13379_ = _e1850;
                                                        phi_13376_ = 0i;
                                                        loop {
                                                            let _e1855 = phi_13379_;
                                                            let _e1857 = phi_13376_;
                                                            local_97 = _e1855;
                                                            if (_e1857 < _e1848) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1861 = local_17[_e1857][0u];
                                                                let _e1864 = local_17[_e1852][1u];
                                                                let _e1870 = clamp((_e1715 * ((_e1809 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1861, _e1864))), _e1724.xy, _e1724.zw);
                                                                let _e1873 = local_16[_e1857][0u];
                                                                let _e1876 = local_16[_e1852][1u];
                                                                let _e1882 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1870.x, _e1870.y, _e1709).xy, _e1709);
                                                                phi_13379_ = (_e1855 + ((_e1873 * _e1876) * _e1882));
                                                                phi_13376_ = (_e1857 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4970 = local_97;
                                                        phi_13373_ = _e4970;
                                                        phi_13370_ = (_e1852 + 1i);
                                                    }
                                                }
                                                let _e1888 = local_41;
                                                phi_13380_ = (_e1888 * select(0.0069444445f, 0.0625f, _e1812));
                                                break;
                                            }
                                        }
                                        let _e1891 = phi_13380_;
                                        phi_13384_ = _e1891;
                                        break;
                                    }
                                }
                                let _e1893 = phi_13384_;
                                phi_13386_ = _e1893;
                                break;
                            }
                        }
                        let _e1895 = phi_13386_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1898 = local_21[_e1622];
                        phi_13412_ = mix(_e1606, _e1895, _e1619);
                        phi_13409_ = mix(_e1610, _e1898, vec3(_e1619));
                    } else {
                        phi_13412_ = mix(_e1606, 1f, _e1619);
                        phi_13409_ = _e1610;
                    }
                    let _e1903 = phi_13412_;
                    let _e1905 = phi_13409_;
                    phi_13411_ = _e1903;
                    phi_13408_ = _e1905;
                }
                let _e1907 = phi_13411_;
                let _e1909 = phi_13408_;
                let _e1912 = global.member_22[3u];
                phi_13414_ = select(vec3<f32>(1f, 1f, 1f), _e1909, vec3((_e1912 > 0.5f)));
                phi_13413_ = _e1907;
                break;
            }
        }
        let _e1917 = phi_13414_;
        let _e1919 = phi_13413_;
        phi_14298_ = _e1919;
        if (_e1919 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1923 = smoothstep(0f, 0.05f, dot(_e1262, _e1266));
                    let _e1926 = global.member_21[1u];
                    if ((_e1926 < 0.5f) || (_e1923 <= 0f)) {
                        phi_13494_ = 1f;
                        break;
                    }
                    let _e1932 = global.member_24[3u];
                    let _e1933 = i32(_e1932);
                    let _e1934 = global_3;
                    let _e1936 = vec2<i32>(_e1934.xy);
                    let _e1946 = i32(_e1926);
                    let _e1948 = local_42;
                    let _e1952 = local_43;
                    phi_13474_ = 0f;
                    phi_13473_ = 255f;
                    phi_13472_ = 0f;
                    phi_13471_ = -1i;
                    phi_13481_ = (0.1f * _e1952);
                    loop {
                        let _e1955 = phi_13474_;
                        let _e1957 = phi_13473_;
                        let _e1959 = phi_13472_;
                        let _e1961 = phi_13471_;
                        let _e1963 = phi_13481_;
                        local_45 = _e1959;
                        local_46 = _e1959;
                        local_47 = _e1955;
                        local_48 = _e1957;
                        if (_e1961 <= 1i) {
                            phi_13489_ = _e1959;
                            phi_13485_ = _e1955;
                            phi_13480_ = _e1963;
                            phi_13476_ = -1i;
                            phi_15314_ = _e1957;
                            loop {
                                let _e1966 = phi_13489_;
                                let _e1968 = phi_13485_;
                                let _e1970 = phi_13480_;
                                let _e1972 = phi_13476_;
                                let _e1974 = phi_15314_;
                                local_98 = _e1968;
                                local_99 = _e1974;
                                local_100 = _e1966;
                                local_101 = _e1970;
                                if (_e1972 <= 1i) {
                                    let _e1977 = ((_e1936 >> bitcast<vec2<u32>>(vec2(_e1933))) + vec2<i32>(_e1972, _e1961));
                                    let _e1979 = (_e1977.x < 0i);
                                    phi_7835_ = _e1979;
                                    if !(_e1979) {
                                        phi_7835_ = (_e1977.y < 0i);
                                    }
                                    let _e1984 = phi_7835_;
                                    phi_7843_ = _e1984;
                                    if !(_e1984) {
                                        phi_7843_ = (_e1977.x >= _e1946);
                                    }
                                    let _e1988 = phi_7843_;
                                    if _e1988 {
                                        phi_15326_ = _e1966;
                                        phi_15325_ = _e1968;
                                        phi_15323_ = _e1970;
                                        phi_15315_ = _e1974;
                                        continue;
                                    }
                                    let _e1993 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1936) / vec2(f32((1i << bitcast<u32>(_e1933))))) - vec2<f32>(_e1977)))), vec2<f32>(0f, 0f));
                                    let _e1996 = (_e1993.x * _e1993.y);
                                    let _e2002 = global_4.member[((_e1977.y * _e1946) + _e1977.x)];
                                    let _e2006 = local_44;
                                    let _e2008 = abs((bitcast<f32>((_e2002 & 4294967040u)) - _e2006));
                                    let _e2009 = (_e2008 < _e1970);
                                    phi_15318_ = _e1974;
                                    if _e2009 {
                                        phi_15318_ = f32((_e2002 & 255u));
                                    }
                                    let _e2013 = phi_15318_;
                                    let _e2014 = select(_e1970, _e2008, _e2009);
                                    if ((_e1996 <= 0f) || (_e2008 > ((0.005f * _e1948) + 0.001f))) {
                                        phi_15326_ = _e1966;
                                        phi_15325_ = _e1968;
                                        phi_15323_ = _e2014;
                                        phi_15315_ = _e2013;
                                        continue;
                                    }
                                    phi_15326_ = (_e1966 + _e1996);
                                    phi_15325_ = (_e1968 + (_e1996 * f32((_e2002 & 255u))));
                                    phi_15323_ = _e2014;
                                    phi_15315_ = _e2013;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2024 = phi_15326_;
                                    let _e2026 = phi_15325_;
                                    let _e2028 = phi_15323_;
                                    let _e2030 = phi_15315_;
                                    phi_13489_ = _e2024;
                                    phi_13485_ = _e2026;
                                    phi_13480_ = _e2028;
                                    phi_13476_ = (_e1972 + 1i);
                                    phi_15314_ = _e2030;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4988 = local_98;
                            phi_13474_ = _e4988;
                            let _e4991 = local_99;
                            phi_13473_ = _e4991;
                            let _e4994 = local_100;
                            phi_13472_ = _e4994;
                            phi_13471_ = (_e1961 + 1i);
                            let _e4998 = local_101;
                            phi_13481_ = _e4998;
                        }
                    }
                    let _e2034 = local_45;
                    if (_e2034 > 0f) {
                        let _e2037 = local_46;
                        let _e2040 = local_47;
                        phi_13475_ = (_e2040 / (255f * _e2037));
                    } else {
                        let _e2043 = local_48;
                        phi_13475_ = (_e2043 * 0.003921569f);
                    }
                    let _e2046 = phi_13475_;
                    phi_13494_ = mix(1f, _e2046, _e1923);
                    break;
                }
            }
            let _e2049 = phi_13494_;
            phi_14298_ = (_e1919 * _e2049);
        }
        let _e2052 = phi_14298_;
        phi_14297_ = _e2052;
        phi_14245_ = (_e890 * _e1917);
    }
    let _e2055 = phi_14297_;
    let _e2057 = phi_14245_;
    let _e2059 = global.member_5;
    let _e2063 = global.member_4[3u];
    let _e2064 = (_e2059.xyz * _e2063);
    let _e2065 = (_e895 > 0.5f);
    if _e2065 {
        phi_13934_ = 1f;
    } else {
        let _e2068 = global_10.member_4[3u];
        if _e294 {
            phi_13827_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e2073 = textureSampleGrad(global_24, global_7, _e442, _e440.xy, _e440.zw);
                phi_13827_ = (_e2073 * _e444.x);
            }
            let _e2076 = phi_13827_;
            phi_13931_ = _e2076;
            if (_e444.y > 0f) {
                let _e2081 = textureSampleGrad(global_24, global_7, _e438, _e436.xy, _e436.zw);
                phi_13931_ = (_e2076 + (_e2081 * _e444.y));
            }
            let _e2085 = phi_13931_;
            phi_13932_ = _e2085;
            if (_e444.z > 0f) {
                let _e2090 = textureSampleGrad(global_24, global_7, _e434, _e432.xy, _e432.zw);
                phi_13932_ = (_e2085 + (_e2090 * _e444.z));
            }
            let _e2094 = phi_13932_;
            phi_13933_ = _e2094;
        } else {
            let _e2095 = textureSample(global_24, global_7, _e290);
            phi_13933_ = _e2095;
        }
        let _e2097 = phi_13933_;
        phi_13934_ = (1f + (_e2068 * (_e2097.x - 1f)));
    }
    let _e2103 = phi_13934_;
    phi_14041_ = _e2103;
    if _e896 {
        let _e2106 = global_10.member_4[3u];
        if _e294 {
            phi_13959_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e2111 = textureSampleGrad(global_30, global_7, _e442, _e440.xy, _e440.zw);
                phi_13959_ = (_e2111 * _e444.x);
            }
            let _e2114 = phi_13959_;
            phi_13971_ = _e2114;
            if (_e444.y > 0f) {
                let _e2119 = textureSampleGrad(global_30, global_7, _e438, _e436.xy, _e436.zw);
                phi_13971_ = (_e2114 + (_e2119 * _e444.y));
            }
            let _e2123 = phi_13971_;
            phi_13972_ = _e2123;
            if (_e444.z > 0f) {
                let _e2128 = textureSampleGrad(global_30, global_7, _e434, _e432.xy, _e432.zw);
                phi_13972_ = (_e2123 + (_e2128 * _e444.z));
            }
            let _e2132 = phi_13972_;
            phi_13973_ = _e2132;
        } else {
            let _e2133 = textureSample(global_30, global_7, _e290);
            phi_13973_ = _e2133;
        }
        let _e2135 = phi_13973_;
        phi_14041_ = ((1f + (_e2106 * (_e2135.x - 1f))) * _e939.w);
    }
    let _e2143 = phi_14041_;
    let _e2145 = global_12[3u];
    let _e2146 = abs(_e2145);
    phi_14400_ = _e2143;
    if (_e2146 > 0f) {
        phi_14400_ = (_e2143 * min(_e2146, 1f));
    }
    let _e2151 = phi_14400_;
    if !(_e1247) {
        let _e2153 = dot(_e1262, _e1266);
        let _e2160 = global_10.member_1[3u];
        let _e2164 = global_10.member_1[2u];
        let _e2171 = global.member_29[0u];
        if (_e2171 > 0.5f) {
            let _e2174 = global.member_29;
            let _e2181 = ((_e2174.z * _e1262.x) - (_e2174.w * _e1262.z));
            let _e2185 = ((_e2174.w * _e1262.x) + (_e2174.z * _e1262.z));
            let _e2189 = (1.092548f * _e2181);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1262.y), (0.488603f * _e2185), (0.488603f * _e2181), (_e2189 * _e1262.y), ((1.092548f * _e1262.y) * _e2185), (0.315392f * (((3f * _e2185) * _e2185) - 1f)), (_e2189 * _e2185), (0.546274f * ((_e2181 * _e2181) - (_e1262.y * _e1262.y))));
            phi_14783_ = vec3<f32>(0f, 0f, 0f);
            phi_14782_ = 0i;
            loop {
                let _e2204 = phi_14783_;
                let _e2206 = phi_14782_;
                local_49 = _e2204;
                if (_e2206 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2210 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2206, 0i)), 0i);
                    let _e2213 = local_15[_e2206];
                    phi_14783_ = (_e2204 + (_e2210.xyz * _e2213));
                    phi_14782_ = (_e2206 + 1i);
                }
            }
            let _e2218 = local_49;
            let _e2222 = global.member_29[1u];
            phi_14784_ = (max(_e2218, vec3<f32>(0f, 0f, 0f)) * _e2222);
        } else {
            let _e2225 = global.member_9;
            let _e2228 = global.member_8;
            let _e2237 = global.member_8[3u];
            phi_14784_ = (mix(_e2225.xyz, _e2228.xyz, vec3(((_e1262.y * 0.5f) + 0.5f))) * _e2237);
        }
        let _e2240 = phi_14784_;
        let _e2246 = ((_e2057 * ((_e2240 * _e2151) + ((_e2064 * max(_e2153, 0f)) * _e2055))) + ((_e2064 * ((pow(max(dot(_e1262, _e1274), 0f), _e2160) * _e2164) * step(0f, _e2153))) * _e2055));
        switch bitcast<i32>(0u) {
            default: {
                let _e2250 = global.member_35[0u];
                if (_e2250 < 0.5f) {
                    phi_14884_ = 1f;
                    phi_14865_ = vec3<f32>(0f, 0f, 0f);
                    phi_14856_ = 1f;
                    phi_14833_ = false;
                    break;
                }
                let _e2252 = i32(_e2250);
                let _e2255 = global.member_35[1u];
                let _e2256 = i32(_e2255);
                let _e2257 = (_e2252 * _e2256);
                let _e2260 = global.member_35[3u];
                let _e2263 = global_3;
                let _e2269 = global.member_35[2u];
                let _e2273 = f32((1i << bitcast<u32>(i32(_e2269))));
                let _e2275 = (vec2<f32>(vec2<i32>(_e2263.xy)) / vec2(_e2273));
                let _e2277 = vec2<i32>(floor(_e2275));
                let _e2279 = (_e2275 - vec2<f32>(_e2277));
                let _e2280 = length(_e1271);
                let _e2283 = fwidth(_e2280);
                phi_14799_ = 0f;
                phi_14796_ = vec3<f32>(0f, 0f, 0f);
                phi_14793_ = 0f;
                phi_14792_ = 0f;
                phi_14791_ = 0i;
                loop {
                    let _e2288 = phi_14799_;
                    let _e2290 = phi_14796_;
                    let _e2292 = phi_14793_;
                    let _e2294 = phi_14792_;
                    let _e2296 = phi_14791_;
                    local_50 = _e2294;
                    local_51 = _e2294;
                    local_52 = _e2292;
                    local_53 = _e2294;
                    local_54 = _e2294;
                    local_55 = _e2294;
                    local_56 = _e2290;
                    local_57 = _e2288;
                    local_58 = _e2294;
                    if (_e2296 < 4i) {
                        let _e2301 = vec2<i32>((_e2296 & 1i), (_e2296 >> bitcast<u32>(1i)));
                        let _e2306 = min((_e2277 + _e2301), vec2<i32>((_e2252 - 1i), (_e2256 - 1i)));
                        let _e2310 = ((_e2306.y * _e2252) + _e2306.x);
                        let _e2313 = global_5.member[_e2310];
                        if (abs((bitcast<f32>((_e2313 & 4294967040u)) - _e2280)) > (((0.01f * _e2280) + 0.01f) + ((1.5f * _e2283) * _e2273))) {
                            phi_15372_ = _e2288;
                            phi_15369_ = _e2290;
                            phi_15360_ = _e2292;
                            phi_15355_ = _e2294;
                            continue;
                        }
                        let _e2321 = mix((vec2<f32>(1f, 1f) - _e2279), _e2279, vec2<f32>(_e2301));
                        let _e2325 = max((_e2321.x * _e2321.y), 0.01f);
                        phi_15374_ = _e2288;
                        phi_15371_ = _e2290;
                        if ((i32((_e2260 + 0.5f)) & 2i) != 0i) {
                            let _e2337 = global_5.member[((2i * _e2257) + _e2310)];
                            let _e2362 = global_5.member[((3i * _e2257) + _e2310)];
                            phi_15374_ = (_e2288 + (_e2325 * bitcast<f32>(_e2362)));
                            phi_15371_ = (_e2290 + ((vec3<f32>(f32((_e2337 & 511u)), f32(((_e2337 >> bitcast<u32>(9i)) & 511u)), f32(((_e2337 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2337 >> bitcast<u32>(27i))) - 24i)))) * _e2325));
                        }
                        let _e2367 = phi_15374_;
                        let _e2369 = phi_15371_;
                        phi_15372_ = _e2367;
                        phi_15369_ = _e2369;
                        phi_15360_ = (_e2292 + (_e2325 * f32((_e2313 & 255u))));
                        phi_15355_ = (_e2294 + _e2325);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2371 = phi_15372_;
                        let _e2373 = phi_15369_;
                        let _e2375 = phi_15360_;
                        let _e2377 = phi_15355_;
                        phi_14799_ = _e2371;
                        phi_14796_ = _e2373;
                        phi_14793_ = _e2375;
                        phi_14792_ = _e2377;
                        phi_14791_ = (_e2296 + 1i);
                    }
                }
                let _e2380 = local_50;
                if (_e2380 < 0.0001f) {
                    phi_14884_ = 1f;
                    phi_14865_ = vec3<f32>(0f, 0f, 0f);
                    phi_14856_ = 1f;
                    phi_14833_ = false;
                    break;
                }
                let _e2383 = local_51;
                let _e2386 = local_52;
                let _e2389 = local_53;
                let _e2391 = local_54;
                let _e2393 = local_55;
                let _e2396 = local_56;
                let _e2399 = local_57;
                let _e2401 = local_58;
                phi_14884_ = (_e2386 / (255f * _e2383));
                phi_14865_ = (_e2396 / vec3<f32>(_e2389, _e2391, _e2393));
                phi_14856_ = (_e2399 / _e2401);
                phi_14833_ = true;
                break;
            }
        }
        let _e2404 = phi_14884_;
        let _e2406 = phi_14865_;
        let _e2408 = phi_14856_;
        let _e2410 = phi_14833_;
        phi_14933_ = _e2246;
        if _e2410 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2414 = global.member_35[3u];
                    let _e2416 = i32((_e2414 + 0.5f));
                    if ((_e2416 & 1i) != 0i) {
                        phi_14904_ = max(vec3(_e2404), (((((((_e2057 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e2404) + ((_e2057 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e2404) + ((_e2057 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e2404));
                    } else {
                        phi_14904_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e2433 = phi_14904_;
                    let _e2434 = (_e2240 * _e2433);
                    if ((_e2416 & 2i) == 0i) {
                        phi_14905_ = _e2434;
                        break;
                    }
                    let _e2441 = global.member_36[1u];
                    phi_14905_ = mix(_e2434, (_e2406 + (_e2434 * _e2408)), vec3(_e2441));
                    break;
                }
            }
            let _e2445 = phi_14905_;
            phi_14933_ = (_e2246 + ((_e2057 * (_e2445 - _e2240)) * _e2151));
        }
        let _e2451 = phi_14933_;
        let _e2454 = global.member_13[3u];
        phi_14932_ = _e2451;
        if (_e2454 > 0.5f) {
            let _e2457 = global.member_11;
            let _e2462 = global.member_11[3u];
            let _e2464 = global_3;
            let _e2465 = _e2464.xy;
            let _e2467 = global.member_12;
            let _e2472 = global.member_13;
            let _e2475 = clamp(floor((_e2465 * _e2467.xy)), vec2<f32>(0f, 0f), (_e2472.xy - vec2<f32>(1f, 1f)));
            let _e2480 = global.member_12[2u];
            let _e2484 = global.member_12[3u];
            let _e2489 = global.member_13[2u];
            let _e2494 = global.member_13[1u];
            let _e2500 = global.member_13[0u];
            let _e2504 = u32(((((clamp(floor(((log2(max((dot(_e2457.xyz, _e1270) + _e2462), 0.000001f)) * _e2480) + _e2484)), 0f, (_e2489 - 1f)) * _e2494) + _e2475.y) * _e2500) + _e2475.x));
            let _e2511 = global_22.member[(_e2504 >> bitcast<u32>(2i))][(_e2504 & 3u)];
            let _e2512 = (_e2511 & 65535u);
            phi_14934_ = _e2451;
            phi_14930_ = _e2512;
            loop {
                let _e2516 = phi_14934_;
                let _e2518 = phi_14930_;
                local_105 = _e2516;
                if (_e2518 < (_e2512 + (_e2511 >> bitcast<u32>(16i)))) {
                    let _e2521 = (_e2518 / 3u);
                    let _e2528 = global_23.member[(_e2521 >> bitcast<u32>(2i))][(_e2521 & 3u)];
                    let _e2534 = ((_e2528 >> bitcast<u32>(((_e2518 - (_e2521 * 3u)) * 10u))) & 1023u);
                    let _e2537 = global_18.member[_e2534];
                    let _e2539 = (_e2537.xyz - _e1270);
                    let _e2540 = dot(_e2539, _e2539);
                    let _e2542 = (_e2540 * _e2537.w);
                    let _e2545 = clamp((1f - (_e2542 * _e2542)), 0f, 1f);
                    let _e2548 = (_e2539 * inverseSqrt(max(_e2540, 0.00000001f)));
                    let _e2551 = global_20.member[_e2534];
                    let _e2554 = global_21.member[_e2534];
                    let _e2562 = clamp(((dot(-(_e2548), _e2554.xyz) * _e2551.w) + _e2554.w), 0f, 1f);
                    let _e2569 = (_e2551.xyz * ((((_e2545 * _e2545) * _e2562) * _e2562) / max(_e2540, 0.0001f)));
                    phi_15269_ = _e2569;
                    if _e1280 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2573 = global.member_21[2u];
                                let _e2574 = u32(_e2573);
                                if (_e2534 < _e2574) {
                                    let _e2578 = global.member_26[_e2534];
                                    let _e2581 = global.member_15[_e2534];
                                    let _e2590 = (_e2578.z * max((_e2581 * vec4<f32>(_e1270.x, _e1270.y, _e1270.z, 1f)).w, 0f));
                                    let _e2593 = global.member_25[0u];
                                    let _e2599 = global.member_25[1u];
                                    let _e2602 = ((_e1270 + (_e1277 * (_e2590 * _e2593))) + (_e2548 * (_e2590 * _e2599)));
                                    let _e2607 = (_e2581 * vec4<f32>(_e2602.x, _e2602.y, _e2602.z, 1f));
                                    if (_e2607.w <= 0f) {
                                        phi_15190_ = 1f;
                                        break;
                                    }
                                    let _e2612 = (_e2607.xyz / vec3(_e2607.w));
                                    let _e2614 = (_e2612.x < 0f);
                                    phi_8957_ = _e2614;
                                    if !(_e2614) {
                                        phi_8957_ = (_e2612.x > 1f);
                                    }
                                    let _e2618 = phi_8957_;
                                    phi_8964_ = _e2618;
                                    if !(_e2618) {
                                        phi_8964_ = (_e2612.y < 0f);
                                    }
                                    let _e2623 = phi_8964_;
                                    phi_8971_ = _e2623;
                                    if !(_e2623) {
                                        phi_8971_ = (_e2612.y > 1f);
                                    }
                                    let _e2628 = phi_8971_;
                                    phi_8978_ = _e2628;
                                    if !(_e2628) {
                                        phi_8978_ = (_e2612.z > 1f);
                                    }
                                    let _e2633 = phi_8978_;
                                    if _e2633 {
                                        phi_15190_ = 1f;
                                        break;
                                    }
                                    let _e2636 = _e2578.xy;
                                    let _e2638 = global.member_23;
                                    let _e2639 = _e2638.zw;
                                    let _e2642 = global.member_25[3u];
                                    let _e2644 = (_e2636 + (_e2612.xy * _e2639));
                                    let _e2646 = global.member_22;
                                    let _e2647 = _e2646.xy;
                                    let _e2648 = (_e2647 * 0.5f);
                                    let _e2649 = (_e2636 + _e2648);
                                    let _e2651 = ((_e2636 + _e2639) - _e2648);
                                    let _e2656 = vec4<f32>(_e2649.x, _e2649.y, _e2651.x, _e2651.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2660 = global.member_25[2u];
                                            let _e2661 = i32(_e2660);
                                            if (_e2661 > 0i) {
                                                let _e2666 = global.member_10[3u];
                                                let _e2674 = (fract((52.982918f * fract(dot((_e2465 + vec2((5.588238f * _e2666))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_15189_ = vec2<f32>(cos(_e2674), sin(_e2674));
                                                phi_15187_ = 0f;
                                                phi_15186_ = 0f;
                                                phi_15185_ = 0i;
                                                loop {
                                                    let _e2681 = phi_15189_;
                                                    let _e2683 = phi_15187_;
                                                    let _e2685 = phi_15186_;
                                                    let _e2687 = phi_15185_;
                                                    local_59 = _e2685;
                                                    local_60 = _e2683;
                                                    if (_e2687 < _e2661) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2691 = ((f32(_e2687) + 0.5f) * (1f / f32(_e2661)));
                                                        let _e2695 = (1f - (0.5f * _e2691));
                                                        let _e2700 = clamp((_e2644 + ((_e2681 * sqrt(_e2691)) * (_e2647 * _e2642))), _e2656.xy, _e2656.zw);
                                                        let _e2705 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2700.x, _e2700.y, _e2612.z).xy, _e2612.z);
                                                        phi_15189_ = vec2<f32>(((_e2681.x * -0.7373688f) - (_e2681.y * 0.6754903f)), ((_e2681.x * 0.6754903f) + (_e2681.y * -0.7373688f)));
                                                        phi_15187_ = (_e2683 + _e2695);
                                                        phi_15186_ = (_e2685 + (_e2695 * _e2705));
                                                        phi_15185_ = (_e2687 + 1i);
                                                    }
                                                }
                                                let _e2720 = local_59;
                                                let _e2722 = local_60;
                                                phi_15188_ = (_e2720 / _e2722);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2727 = global.member_22[2u];
                                                    let _e2728 = i32(_e2727);
                                                    if (_e2728 <= 0i) {
                                                        let _e2732 = clamp(_e2644, _e2656.xy, _e2656.zw);
                                                        let _e2737 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2732.x, _e2732.y, _e2612.z).xy, _e2612.z);
                                                        phi_15184_ = _e2737;
                                                        break;
                                                    }
                                                    let _e2739 = ((_e2644 / _e2647) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2740 = floor(_e2739);
                                                    let _e2741 = (_e2739 - _e2740);
                                                    let _e2743 = (_e2728 == 1i);
                                                    if _e2743 {
                                                        let _e2744 = (_e2741 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2744);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2744);
                                                        let _e2750 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2741) / _e2750) - vec2<f32>(1f, 1f));
                                                        let _e2754 = local_11[1i];
                                                        local_12[1i] = ((_e2741 / _e2754) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2758 = (_e2741 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2758);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2758);
                                                        let _e2766 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2741 * 2f)) / _e2766) - vec2<f32>(2f, 2f));
                                                        let _e2771 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2741) / _e2771);
                                                        let _e2774 = local_11[2i];
                                                        local_12[2i] = ((_e2741 / _e2774) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2779 = select(3i, 2i, _e2743);
                                                    phi_15177_ = 0f;
                                                    phi_15174_ = 0i;
                                                    loop {
                                                        let _e2781 = phi_15177_;
                                                        let _e2783 = phi_15174_;
                                                        local_61 = _e2781;
                                                        if (_e2783 < _e2779) {
                                                            phi_15183_ = _e2781;
                                                            phi_15180_ = 0i;
                                                            loop {
                                                                let _e2786 = phi_15183_;
                                                                let _e2788 = phi_15180_;
                                                                local_103 = _e2786;
                                                                if (_e2788 < _e2779) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2792 = local_12[_e2788][0u];
                                                                    let _e2795 = local_12[_e2783][1u];
                                                                    let _e2801 = clamp((_e2647 * ((_e2740 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2792, _e2795))), _e2656.xy, _e2656.zw);
                                                                    let _e2804 = local_11[_e2788][0u];
                                                                    let _e2807 = local_11[_e2783][1u];
                                                                    let _e2813 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2801.x, _e2801.y, _e2612.z).xy, _e2612.z);
                                                                    phi_15183_ = (_e2786 + ((_e2804 * _e2807) * _e2813));
                                                                    phi_15180_ = (_e2788 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5079 = local_103;
                                                            phi_15177_ = _e5079;
                                                            phi_15174_ = (_e2783 + 1i);
                                                        }
                                                    }
                                                    let _e2819 = local_61;
                                                    phi_15184_ = (_e2819 * select(0.0069444445f, 0.0625f, _e2743));
                                                    break;
                                                }
                                            }
                                            let _e2822 = phi_15184_;
                                            phi_15188_ = _e2822;
                                            break;
                                        }
                                    }
                                    let _e2824 = phi_15188_;
                                    phi_15190_ = _e2824;
                                    break;
                                }
                                let _e2825 = (_e2534 - _e2574);
                                let _e2828 = global.member_21[3u];
                                if (_e2825 >= u32(_e2828)) {
                                    phi_15190_ = 1f;
                                    break;
                                }
                                let _e2833 = global.member_27[_e2825];
                                let _e2836 = global.member_28[_e2825];
                                let _e2838 = _e2833.xyz;
                                let _e2841 = (_e2833.w * length((_e1270 - _e2838)));
                                let _e2844 = global.member_25[0u];
                                let _e2850 = global.member_25[1u];
                                let _e2854 = (((_e1270 + (_e1277 * (_e2841 * _e2844))) + (_e2548 * (_e2841 * _e2850))) - _e2838);
                                let _e2855 = abs(_e2854);
                                let _e2858 = (_e2855.x >= _e2855.y);
                                phi_9050_ = _e2858;
                                if _e2858 {
                                    phi_9050_ = (_e2855.x >= _e2855.z);
                                }
                                let _e2862 = phi_9050_;
                                if _e2862 {
                                    phi_15156_ = select(1i, 0i, (_e2854.x > 0f));
                                    phi_15154_ = _e2855.x;
                                } else {
                                    let _e2867 = (_e2855.y >= _e2855.z);
                                    if _e2867 {
                                        phi_15157_ = select(3i, 2i, (_e2854.y > 0f));
                                    } else {
                                        phi_15157_ = select(5i, 4i, (_e2854.z > 0f));
                                    }
                                    let _e2875 = phi_15157_;
                                    phi_15156_ = _e2875;
                                    phi_15154_ = select(_e2855.z, _e2855.y, _e2867);
                                }
                                let _e2878 = phi_15156_;
                                let _e2880 = phi_15154_;
                                if (_e2880 <= 0f) {
                                    phi_15190_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2883 = local_13[_e2878];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2886 = local_14[_e2878];
                                let _e2891 = global.member_24[2u];
                                let _e2894 = (vec2<f32>(dot(_e2854, _e2883), dot(_e2854, _e2886)) / vec2((_e2880 * _e2891)));
                                let _e2898 = (_e2836.z + (_e2836.w / _e2880));
                                if (_e2898 > 1f) {
                                    phi_15190_ = 1f;
                                    break;
                                }
                                let _e2913 = global.member_24;
                                let _e2914 = _e2913.xy;
                                let _e2916 = (_e2836.xy + (vec2<f32>(f32((_e2878 - (i32(floor((f32(_e2878) / f32(3i)))) * 3i))), f32((_e2878 / 3i))) * _e2914));
                                let _e2926 = global.member_25[3u];
                                let _e2928 = (_e2916 + (vec2<f32>((0.5f + (0.5f * _e2894.x)), (0.5f - (0.5f * _e2894.y))) * _e2914));
                                let _e2930 = global.member_22;
                                let _e2931 = _e2930.xy;
                                let _e2932 = (_e2931 * 0.5f);
                                let _e2933 = (_e2916 + _e2932);
                                let _e2935 = ((_e2916 + _e2914) - _e2932);
                                let _e2940 = vec4<f32>(_e2933.x, _e2933.y, _e2935.x, _e2935.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2944 = global.member_25[2u];
                                        let _e2945 = i32(_e2944);
                                        if (_e2945 > 0i) {
                                            let _e2950 = global.member_10[3u];
                                            let _e2958 = (fract((52.982918f * fract(dot((_e2465 + vec2((5.588238f * _e2950))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_15173_ = vec2<f32>(cos(_e2958), sin(_e2958));
                                            phi_15171_ = 0f;
                                            phi_15170_ = 0f;
                                            phi_15169_ = 0i;
                                            loop {
                                                let _e2965 = phi_15173_;
                                                let _e2967 = phi_15171_;
                                                let _e2969 = phi_15170_;
                                                let _e2971 = phi_15169_;
                                                local_62 = _e2969;
                                                local_63 = _e2967;
                                                if (_e2971 < _e2945) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2975 = ((f32(_e2971) + 0.5f) * (1f / f32(_e2945)));
                                                    let _e2979 = (1f - (0.5f * _e2975));
                                                    let _e2984 = clamp((_e2928 + ((_e2965 * sqrt(_e2975)) * (_e2931 * _e2926))), _e2940.xy, _e2940.zw);
                                                    let _e2989 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2984.x, _e2984.y, _e2898).xy, _e2898);
                                                    phi_15173_ = vec2<f32>(((_e2965.x * -0.7373688f) - (_e2965.y * 0.6754903f)), ((_e2965.x * 0.6754903f) + (_e2965.y * -0.7373688f)));
                                                    phi_15171_ = (_e2967 + _e2979);
                                                    phi_15170_ = (_e2969 + (_e2979 * _e2989));
                                                    phi_15169_ = (_e2971 + 1i);
                                                }
                                            }
                                            let _e3004 = local_62;
                                            let _e3006 = local_63;
                                            phi_15172_ = (_e3004 / _e3006);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3011 = global.member_22[2u];
                                                let _e3012 = i32(_e3011);
                                                if (_e3012 <= 0i) {
                                                    let _e3016 = clamp(_e2928, _e2940.xy, _e2940.zw);
                                                    let _e3021 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3016.x, _e3016.y, _e2898).xy, _e2898);
                                                    phi_15168_ = _e3021;
                                                    break;
                                                }
                                                let _e3023 = ((_e2928 / _e2931) + vec2<f32>(0.5f, 0.5f));
                                                let _e3024 = floor(_e3023);
                                                let _e3025 = (_e3023 - _e3024);
                                                let _e3027 = (_e3012 == 1i);
                                                if _e3027 {
                                                    let _e3028 = (_e3025 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e3028);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e3028);
                                                    let _e3034 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e3025) / _e3034) - vec2<f32>(1f, 1f));
                                                    let _e3038 = local_9[1i];
                                                    local_10[1i] = ((_e3025 / _e3038) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3042 = (_e3025 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e3042);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e3042);
                                                    let _e3050 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e3025 * 2f)) / _e3050) - vec2<f32>(2f, 2f));
                                                    let _e3055 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e3025) / _e3055);
                                                    let _e3058 = local_9[2i];
                                                    local_10[2i] = ((_e3025 / _e3058) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3063 = select(3i, 2i, _e3027);
                                                phi_15161_ = 0f;
                                                phi_15158_ = 0i;
                                                loop {
                                                    let _e3065 = phi_15161_;
                                                    let _e3067 = phi_15158_;
                                                    local_64 = _e3065;
                                                    if (_e3067 < _e3063) {
                                                        phi_15167_ = _e3065;
                                                        phi_15164_ = 0i;
                                                        loop {
                                                            let _e3070 = phi_15167_;
                                                            let _e3072 = phi_15164_;
                                                            local_104 = _e3070;
                                                            if (_e3072 < _e3063) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3076 = local_10[_e3072][0u];
                                                                let _e3079 = local_10[_e3067][1u];
                                                                let _e3085 = clamp((_e2931 * ((_e3024 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3076, _e3079))), _e2940.xy, _e2940.zw);
                                                                let _e3088 = local_9[_e3072][0u];
                                                                let _e3091 = local_9[_e3067][1u];
                                                                let _e3097 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3085.x, _e3085.y, _e2898).xy, _e2898);
                                                                phi_15167_ = (_e3070 + ((_e3088 * _e3091) * _e3097));
                                                                phi_15164_ = (_e3072 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5098 = local_104;
                                                        phi_15161_ = _e5098;
                                                        phi_15158_ = (_e3067 + 1i);
                                                    }
                                                }
                                                let _e3103 = local_64;
                                                phi_15168_ = (_e3103 * select(0.0069444445f, 0.0625f, _e3027));
                                                break;
                                            }
                                        }
                                        let _e3106 = phi_15168_;
                                        phi_15172_ = _e3106;
                                        break;
                                    }
                                }
                                let _e3108 = phi_15172_;
                                phi_15190_ = _e3108;
                                break;
                            }
                        }
                        let _e3110 = phi_15190_;
                        phi_15269_ = (_e2569 * _e3110);
                    }
                    let _e3113 = phi_15269_;
                    let _e3114 = dot(_e1262, _e2548);
                    local_102 = (_e2516 + (((_e2057 * max(_e3114, 0f)) * _e3113) + (_e3113 * ((pow(max(dot(_e1262, normalize((_e2548 + _e1272))), 0f), _e2160) * _e2164) * step(0f, _e3114)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5065 = local_102;
                    phi_14934_ = _e5065;
                    phi_14930_ = (_e2518 + bitcast<u32>(1i));
                }
            }
            let _e5109 = local_105;
            phi_14932_ = _e5109;
        }
        let _e3132 = phi_14932_;
        phi_14931_ = _e3132;
    } else {
        if _e294 {
            phi_14071_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e3137 = textureSampleGrad(global_30, global_7, _e442, _e440.xy, _e440.zw);
                phi_14071_ = (_e3137 * _e444.x);
            }
            let _e3140 = phi_14071_;
            phi_14085_ = _e3140;
            if (_e444.y > 0f) {
                let _e3145 = textureSampleGrad(global_30, global_7, _e438, _e436.xy, _e436.zw);
                phi_14085_ = (_e3140 + (_e3145 * _e444.y));
            }
            let _e3149 = phi_14085_;
            phi_14086_ = _e3149;
            if (_e444.z > 0f) {
                let _e3154 = textureSampleGrad(global_30, global_7, _e434, _e432.xy, _e432.zw);
                phi_14086_ = (_e3149 + (_e3154 * _e444.z));
            }
            let _e3158 = phi_14086_;
            phi_14087_ = _e3158;
        } else {
            let _e3159 = textureSample(global_30, global_7, _e290);
            phi_14087_ = _e3159;
        }
        let _e3161 = phi_14087_;
        let _e3164 = global_10.member_4[0u];
        let _e3167 = clamp((_e3164 * _e3161.z), 0f, 1f);
        let _e3170 = global_10.member_4[1u];
        let _e3173 = clamp((_e3170 * _e3161.y), 0.045f, 1f);
        phi_14254_ = _e3167;
        phi_14236_ = _e3173;
        if (_e888 > 0f) {
            phi_14254_ = mix(_e3167, _e886.y, _e888);
            phi_14236_ = mix(_e3173, max(_e886.x, 0.045f), _e888);
        }
        let _e3181 = phi_14254_;
        let _e3183 = phi_14236_;
        let _e3184 = (_e3183 * _e3183);
        let _e3186 = (_e2057 * (1f - _e3181));
        let _e3188 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2057, vec3(_e3181));
        let _e3189 = (_e1253 > 0f);
        phi_14281_ = _e1262;
        if _e3189 {
            let _e3190 = dpdx(_e1270);
            let _e3191 = dpdy(_e1270);
            let _e3192 = cross(_e3190, _e3191);
            phi_14282_ = _e1262;
            if (dot(_e3192, _e3192) > 0.00000000000000000001f) {
                phi_14282_ = normalize(((normalize(_e3192) * select(1f, -1f, (dot(_e3192, _e1272) < 0f))) + (_e1262 - _e892)));
            }
            let _e3204 = phi_14282_;
            phi_14281_ = _e3204;
        }
        let _e3206 = phi_14281_;
        let _e3208 = max(dot(_e3206, _e1272), 0.0001f);
        let _e3211 = dot(_e3206, _e1266);
        let _e3212 = clamp(_e3211, 0f, 1f);
        let _e3214 = clamp(dot(_e3206, _e1274), 0f, 1f);
        let _e3216 = clamp(dot(_e1272, _e1274), 0f, 1f);
        phi_14286_ = _e3208;
        phi_14285_ = _e3216;
        if _e3189 {
            phi_14286_ = max(_e3208, 0.5f);
            phi_14285_ = max(_e3216, 0.5f);
        }
        let _e3220 = phi_14286_;
        let _e3222 = phi_14285_;
        let _e3225 = (vec3<f32>(1f, 1f, 1f) - _e3188);
        let _e3227 = (_e3188 + (_e3225 * pow((1f - _e3222), 5f)));
        let _e3228 = (_e3184 * _e3184);
        let _e3230 = (_e3228 - 1f);
        let _e3232 = (((_e3214 * _e3214) * _e3230) + 1f);
        let _e3237 = (1f - _e3228);
        let _e3240 = sqrt((((_e3220 * _e3220) * _e3237) + _e3228));
        let _e3259 = ((((((vec3<f32>(1f, 1f, 1f) - _e3227) * _e3186) * clamp(dot(_e1262, _e1266), 0f, 1f)) + (((_e3227 * ((_e3228 / ((3.1415927f * _e3232) * _e3232)) * (0.5f / max(((_e3212 * _e3240) + (_e3220 * sqrt((((_e3212 * _e3212) * _e3237) + _e3228)))), 0.00001f)))) * 3.1415927f) * _e3212)) * _e2064) * _e2055);
        phi_14414_ = _e3259;
        if _e3189 {
            phi_14414_ = (_e3259 + (((((_e3186 * _e2064) * _e2055) * _e1253) * clamp(-(_e3211), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1272), _e1266), 0f, 1f), 3f)))));
        }
        let _e3275 = phi_14414_;
        let _e3278 = global.member_29[0u];
        if (_e3278 > 0.5f) {
            let _e3284 = textureSample(global_8, global_9, (((vec2<f32>(_e3220, _e3183) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3287 = global.member_29;
            let _e3294 = ((_e3287.z * _e1262.x) - (_e3287.w * _e1262.z));
            let _e3298 = ((_e3287.w * _e1262.x) + (_e3287.z * _e1262.z));
            let _e3302 = (1.092548f * _e3294);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1262.y), (0.488603f * _e3298), (0.488603f * _e3294), (_e3302 * _e1262.y), ((1.092548f * _e1262.y) * _e3298), (0.315392f * (((3f * _e3298) * _e3298) - 1f)), (_e3302 * _e3298), (0.546274f * ((_e3294 * _e3294) - (_e1262.y * _e1262.y))));
            phi_14318_ = vec3<f32>(0f, 0f, 0f);
            phi_14317_ = 0i;
            loop {
                let _e3317 = phi_14318_;
                let _e3319 = phi_14317_;
                local_65 = _e3317;
                if (_e3319 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3323 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e3319, 0i)), 0i);
                    let _e3326 = local_8[_e3319];
                    phi_14318_ = (_e3317 + (_e3323.xyz * _e3326));
                    phi_14317_ = (_e3319 + 1i);
                }
            }
            let _e3331 = local_65;
            let _e3335 = global.member_29[1u];
            let _e3338 = reflect(-(_e1272), _e3206);
            let _e3355 = vec2<f32>(((atan2(((_e3287.z * _e3338.x) - (_e3287.w * _e3338.z)), -(((_e3287.w * _e3338.x) + (_e3287.z * _e3338.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3338.y, -1f, 1f)) * 0.31830987f));
            let _e3356 = (_e3183 * 5f);
            let _e3358 = min(i32(_e3356), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3360 = local_6[_e3358];
            let _e3364 = ((_e3355 * vec2<f32>(_e3360.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3365 = floor(_e3364);
            let _e3366 = (_e3364 - _e3365);
            let _e3368 = i32(_e3365.x);
            let _e3370 = i32(_e3365.y);
            phi_14321_ = _e3368;
            if (_e3368 < 0i) {
                phi_14321_ = (_e3368 + _e3360.z);
            }
            let _e3375 = phi_14321_;
            phi_14322_ = _e3375;
            if (_e3375 >= _e3360.z) {
                phi_14322_ = (_e3375 - _e3360.z);
            }
            let _e3380 = phi_14322_;
            let _e3381 = (_e3380 + 1i);
            let _e3383 = select(_e3381, 0i, (_e3381 == _e3360.z));
            let _e3387 = min((_e3370 + 1i), (_e3360.w - 1i));
            let _e3388 = max(_e3370, 0i);
            let _e3389 = _e3360.xy;
            let _e3392 = textureLoad(global_6, (_e3389 + vec2<i32>(_e3380, _e3388)), 0i);
            let _e3396 = textureLoad(global_6, (_e3389 + vec2<i32>(_e3383, _e3388)), 0i);
            let _e3400 = textureLoad(global_6, (_e3389 + vec2<i32>(_e3380, _e3387)), 0i);
            let _e3404 = textureLoad(global_6, (_e3389 + vec2<i32>(_e3383, _e3387)), 0i);
            let _e3407 = vec3(_e3366.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3415 = local_7[(_e3358 + 1i)];
            let _e3419 = ((_e3355 * vec2<f32>(_e3415.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3420 = floor(_e3419);
            let _e3421 = (_e3419 - _e3420);
            let _e3423 = i32(_e3420.x);
            let _e3425 = i32(_e3420.y);
            phi_14328_ = _e3423;
            if (_e3423 < 0i) {
                phi_14328_ = (_e3423 + _e3415.z);
            }
            let _e3430 = phi_14328_;
            phi_14329_ = _e3430;
            if (_e3430 >= _e3415.z) {
                phi_14329_ = (_e3430 - _e3415.z);
            }
            let _e3435 = phi_14329_;
            let _e3436 = (_e3435 + 1i);
            let _e3438 = select(_e3436, 0i, (_e3436 == _e3415.z));
            let _e3442 = min((_e3425 + 1i), (_e3415.w - 1i));
            let _e3443 = max(_e3425, 0i);
            let _e3444 = _e3415.xy;
            let _e3447 = textureLoad(global_6, (_e3444 + vec2<i32>(_e3435, _e3443)), 0i);
            let _e3451 = textureLoad(global_6, (_e3444 + vec2<i32>(_e3438, _e3443)), 0i);
            let _e3455 = textureLoad(global_6, (_e3444 + vec2<i32>(_e3435, _e3442)), 0i);
            let _e3459 = textureLoad(global_6, (_e3444 + vec2<i32>(_e3438, _e3442)), 0i);
            let _e3462 = vec3(_e3421.x);
            phi_14372_ = (max(_e3331, vec3<f32>(0f, 0f, 0f)) * _e3335);
            phi_14360_ = _e3284.xy;
            phi_14336_ = (mix(mix(mix(_e3392.xyz, _e3396.xyz, _e3407), mix(_e3400.xyz, _e3404.xyz, _e3407), vec3(_e3366.y)), mix(mix(_e3447.xyz, _e3451.xyz, _e3462), mix(_e3455.xyz, _e3459.xyz, _e3462), vec3(_e3421.y)), vec3((_e3356 - f32(_e3358)))) * _e3335);
        } else {
            let _e3474 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3183) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3487 = global.member_9;
            let _e3488 = _e3487.xyz;
            let _e3490 = global.member_8;
            let _e3491 = _e3490.xyz;
            let _e3499 = global.member_8[3u];
            let _e3500 = (mix(_e3488, _e3491, vec3(((_e1262.y * 0.5f) + 0.5f))) * _e3499);
            phi_14372_ = _e3500;
            phi_14360_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3474.x * _e3474.x), exp2((-9.28f * _e3220))) * _e3474.x) + _e3474.y)) + _e3474.zw);
            phi_14336_ = mix((mix(_e3488, _e3491, vec3(((reflect(-(_e1272), _e3206).y * 0.5f) + 0.5f))) * _e3499), _e3500, vec3(_e3183));
        }
        let _e3512 = phi_14372_;
        let _e3514 = phi_14360_;
        let _e3516 = phi_14336_;
        phi_4617_ = _e2065;
        if _e2065 {
            let _e3519 = global.member_33[2u];
            phi_4617_ = (_e3519 > 0.5f);
        }
        let _e3522 = phi_4617_;
        phi_14381_ = _e3516;
        if _e3522 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3525 = global.member_31;
                    let _e3526 = _e3525.xyz;
                    let _e3529 = global.member_33[0u];
                    let _e3534 = global.member_31[3u];
                    let _e3543 = global.member_32[1u];
                    let _e3549 = global.member_32[0u];
                    let _e3552 = (((_e3549 * (1f - smoothstep((_e3529 * 0.5f), _e3529, abs((dot(_e3526, _e1270) - _e3534))))) * smoothstep(0.5f, 0.9f, dot(_e1277, _e3526))) * (1f - smoothstep((_e3543 * 0.5f), _e3543, _e3183)));
                    if (_e3552 <= 0f) {
                        phi_14357_ = _e3516;
                        break;
                    }
                    let _e3559 = global.member_32[3u];
                    let _e3561 = (_e1270 + ((_e1262 - (_e3526 * dot(_e1262, _e3526))) * _e3559));
                    let _e3563 = global.member_30;
                    let _e3568 = (_e3563 * vec4<f32>(_e3561.x, _e3561.y, _e3561.z, 1f));
                    let _e3580 = global.member_32[2u];
                    phi_14356_ = 0f;
                    phi_14355_ = vec3<f32>(0f, 0f, 0f);
                    phi_14354_ = 0i;
                    loop {
                        let _e3583 = phi_14356_;
                        let _e3585 = phi_14355_;
                        let _e3587 = phi_14354_;
                        local_66 = _e3585;
                        local_67 = _e3583;
                        if (_e3587 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3589 = f32(_e3587);
                            let _e3594 = (_e3589 * 2.3999631f);
                            let _e3598 = global.member_33[1u];
                            let _e3603 = ((((vec2<f32>(_e3568.x, -(_e3568.y)) / vec2(_e3568.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3594) * _e3598), sin(_e3594)) * (sqrt(((_e3589 + 0.5f) * 0.083333336f)) * (_e3580 * _e3183))));
                            let _e3605 = min(_e3603, (vec2<f32>(1f, 1f) - _e3603));
                            let _e3609 = smoothstep(0f, 0.04f, min(_e3605.x, _e3605.y));
                            let _e3611 = textureSampleLevel(global_24, global_7, clamp(_e3603, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3612 = _e3611.xyz;
                            phi_14356_ = (_e3583 + (_e3611.w * _e3609));
                            phi_14355_ = (_e3585 + ((_e3612 / (vec3<f32>(1f, 1f, 1f) - min(_e3612, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3609));
                            phi_14354_ = (_e3587 + 1i);
                        }
                    }
                    let _e3623 = local_66;
                    let _e3626 = local_67;
                    phi_14357_ = mix(_e3516, ((_e3623 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3516 * (1f - (_e3626 * 0.083333336f)))), vec3(_e3552));
                    break;
                }
            }
            let _e3634 = phi_14357_;
            phi_14381_ = _e3634;
        }
        let _e3636 = phi_14381_;
        let _e3641 = ((_e3188 * _e3514.x) + vec3(_e3514.y));
        let _e3643 = ((vec3<f32>(1f, 1f, 1f) - _e3641) * _e3186);
        let _e3648 = (_e3275 + (((_e3643 * _e3512) + (_e3641 * _e3636)) * _e2151));
        switch bitcast<i32>(0u) {
            default: {
                let _e3652 = global.member_35[0u];
                if (_e3652 < 0.5f) {
                    phi_14510_ = 1f;
                    phi_14500_ = vec3<f32>(0f, 1f, 0f);
                    phi_14491_ = vec3<f32>(0f, 0f, 0f);
                    phi_14482_ = 1f;
                    phi_14474_ = vec3<f32>(0f, 0f, 0f);
                    phi_14467_ = vec3<f32>(0f, 0f, 0f);
                    phi_14460_ = vec2<f32>(0f, 0f);
                    phi_14459_ = false;
                    break;
                }
                let _e3654 = i32(_e3652);
                let _e3657 = global.member_35[1u];
                let _e3658 = i32(_e3657);
                let _e3659 = (_e3654 * _e3658);
                let _e3662 = global.member_35[3u];
                let _e3664 = i32((_e3662 + 0.5f));
                let _e3665 = global_3;
                let _e3671 = global.member_35[2u];
                let _e3675 = f32((1i << bitcast<u32>(i32(_e3671))));
                let _e3677 = (vec2<f32>(vec2<i32>(_e3665.xy)) / vec2(_e3675));
                let _e3679 = vec2<i32>(floor(_e3677));
                let _e3681 = (_e3677 - vec2<f32>(_e3679));
                let _e3682 = length(_e1271);
                let _e3685 = fwidth(_e3682);
                phi_14434_ = vec3<f32>(0f, 0f, 0f);
                phi_14429_ = vec3<f32>(0f, 0f, 0f);
                phi_14427_ = vec2<f32>(0f, 0f);
                phi_14425_ = 0f;
                phi_14422_ = vec3<f32>(0f, 0f, 0f);
                phi_14420_ = vec3<f32>(0f, 0f, 0f);
                phi_14419_ = 0f;
                phi_14418_ = 0f;
                phi_14417_ = 0i;
                loop {
                    let _e3690 = phi_14434_;
                    let _e3692 = phi_14429_;
                    let _e3694 = phi_14427_;
                    let _e3696 = phi_14425_;
                    let _e3698 = phi_14422_;
                    let _e3700 = phi_14420_;
                    let _e3702 = phi_14419_;
                    let _e3704 = phi_14418_;
                    let _e3706 = phi_14417_;
                    local_68 = _e3704;
                    local_69 = _e3704;
                    local_70 = _e3702;
                    local_71 = _e3700;
                    local_72 = _e3700;
                    local_73 = _e3700;
                    local_74 = _e3704;
                    local_75 = _e3704;
                    local_76 = _e3704;
                    local_77 = _e3698;
                    local_78 = _e3696;
                    local_79 = _e3704;
                    local_80 = _e3694;
                    local_81 = _e3692;
                    local_82 = _e3694;
                    local_83 = _e3690;
                    local_84 = _e3704;
                    local_85 = _e3704;
                    local_86 = _e3694;
                    if (_e3706 < 4i) {
                        let _e3711 = vec2<i32>((_e3706 & 1i), (_e3706 >> bitcast<u32>(1i)));
                        let _e3716 = min((_e3679 + _e3711), vec2<i32>((_e3654 - 1i), (_e3658 - 1i)));
                        let _e3720 = ((_e3716.y * _e3654) + _e3716.x);
                        let _e3723 = global_5.member[_e3720];
                        if (abs((bitcast<f32>((_e3723 & 4294967040u)) - _e3682)) > (((0.01f * _e3682) + 0.01f) + ((1.5f * _e3685) * _e3675))) {
                            phi_15351_ = _e3690;
                            phi_15349_ = _e3692;
                            phi_15347_ = _e3694;
                            phi_15344_ = _e3696;
                            phi_15341_ = _e3698;
                            phi_15337_ = _e3700;
                            phi_15332_ = _e3702;
                            phi_15327_ = _e3704;
                            continue;
                        }
                        let _e3731 = mix((vec2<f32>(1f, 1f) - _e3681), _e3681, vec2<f32>(_e3711));
                        let _e3735 = max((_e3731.x * _e3731.y), 0.01f);
                        phi_15340_ = _e3700;
                        if ((_e3664 & 1i) != 0i) {
                            let _e3746 = global_5.member[(_e3659 + _e3720)];
                            let _e3747 = unpack2x16snorm(_e3746);
                            let _e3753 = ((1f - abs(_e3747.x)) - abs(_e3747.y));
                            let _e3754 = vec3<f32>(_e3747.x, _e3747.y, _e3753);
                            phi_14439_ = _e3754;
                            if (_e3753 < 0f) {
                                let _e3764 = ((vec2<f32>(1f, 1f) - abs(_e3754.yx)) * vec2<f32>(select(-1f, 1f, (_e3747.x >= 0f)), select(-1f, 1f, (_e3747.y >= 0f))));
                                let _e3769 = vec3<f32>(_e3764.x, _e3754.y, _e3754.z);
                                phi_14439_ = vec3<f32>(_e3769.x, _e3764.y, _e3769.z);
                            }
                            let _e3776 = phi_14439_;
                            phi_15340_ = (_e3700 + (normalize(_e3776) * _e3735));
                        }
                        let _e3781 = phi_15340_;
                        phi_15346_ = _e3696;
                        phi_15343_ = _e3698;
                        if ((_e3664 & 2i) != 0i) {
                            let _e3788 = global_5.member[((2i * _e3659) + _e3720)];
                            let _e3813 = global_5.member[((3i * _e3659) + _e3720)];
                            phi_15346_ = (_e3696 + (_e3735 * bitcast<f32>(_e3813)));
                            phi_15343_ = (_e3698 + ((vec3<f32>(f32((_e3788 & 511u)), f32(((_e3788 >> bitcast<u32>(9i)) & 511u)), f32(((_e3788 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3788 >> bitcast<u32>(27i))) - 24i)))) * _e3735));
                        }
                        let _e3818 = phi_15346_;
                        let _e3820 = phi_15343_;
                        phi_15352_ = _e3690;
                        phi_15350_ = _e3692;
                        phi_15348_ = _e3694;
                        if ((_e3664 & 4i) != 0i) {
                            let _e3827 = global_5.member[((5i * _e3659) + _e3720)];
                            let _e3828 = unpack2x16float(_e3827);
                            let _e3835 = global_5.member[((4i * _e3659) + _e3720)];
                            let _e3862 = global_5.member[((6i * _e3659) + _e3720)];
                            phi_15352_ = (_e3690 + ((vec3<f32>(f32((_e3862 & 511u)), f32(((_e3862 >> bitcast<u32>(9i)) & 511u)), f32(((_e3862 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3862 >> bitcast<u32>(27i))) - 24i)))) * (_e3735 * _e3828.y)));
                            phi_15350_ = (_e3692 + ((vec3<f32>(f32((_e3835 & 511u)), f32(((_e3835 >> bitcast<u32>(9i)) & 511u)), f32(((_e3835 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3835 >> bitcast<u32>(27i))) - 24i)))) * (_e3735 * _e3828.x)));
                            phi_15348_ = (_e3694 + (_e3828 * _e3735));
                        }
                        let _e3886 = phi_15352_;
                        let _e3888 = phi_15350_;
                        let _e3890 = phi_15348_;
                        phi_15351_ = _e3886;
                        phi_15349_ = _e3888;
                        phi_15347_ = _e3890;
                        phi_15344_ = _e3818;
                        phi_15341_ = _e3820;
                        phi_15337_ = _e3781;
                        phi_15332_ = (_e3702 + (_e3735 * f32((_e3723 & 255u))));
                        phi_15327_ = (_e3704 + _e3735);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3892 = phi_15351_;
                        let _e3894 = phi_15349_;
                        let _e3896 = phi_15347_;
                        let _e3898 = phi_15344_;
                        let _e3900 = phi_15341_;
                        let _e3902 = phi_15337_;
                        let _e3904 = phi_15332_;
                        let _e3906 = phi_15327_;
                        phi_14434_ = _e3892;
                        phi_14429_ = _e3894;
                        phi_14427_ = _e3896;
                        phi_14425_ = _e3898;
                        phi_14422_ = _e3900;
                        phi_14420_ = _e3902;
                        phi_14419_ = _e3904;
                        phi_14418_ = _e3906;
                        phi_14417_ = (_e3706 + 1i);
                    }
                }
                let _e3909 = local_68;
                if (_e3909 < 0.0001f) {
                    phi_14510_ = 1f;
                    phi_14500_ = vec3<f32>(0f, 1f, 0f);
                    phi_14491_ = vec3<f32>(0f, 0f, 0f);
                    phi_14482_ = 1f;
                    phi_14474_ = vec3<f32>(0f, 0f, 0f);
                    phi_14467_ = vec3<f32>(0f, 0f, 0f);
                    phi_14460_ = vec2<f32>(0f, 0f);
                    phi_14459_ = false;
                    break;
                }
                let _e3912 = local_69;
                let _e3915 = local_70;
                let _e3918 = local_71;
                let _e3920 = local_72;
                phi_14509_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e3918, _e3920) > 0.00000001f) {
                    let _e3924 = local_73;
                    phi_14509_ = normalize(_e3924);
                }
                let _e3927 = phi_14509_;
                let _e3929 = local_74;
                let _e3931 = local_75;
                let _e3933 = local_76;
                let _e3936 = local_77;
                let _e3939 = local_78;
                let _e3941 = local_79;
                let _e3944 = local_80;
                if (_e3944.x > 0.00001f) {
                    let _e3949 = local_81;
                    phi_14430_ = (_e3949 / vec3(_e3944.x));
                } else {
                    phi_14430_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3952 = phi_14430_;
                let _e3954 = local_82;
                if (_e3954.y > 0.00001f) {
                    let _e3959 = local_83;
                    phi_14435_ = (_e3959 / vec3(_e3954.y));
                } else {
                    phi_14435_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3962 = phi_14435_;
                let _e3964 = local_84;
                let _e3966 = local_85;
                let _e3969 = local_86;
                phi_14510_ = (_e3915 / (255f * _e3912));
                phi_14500_ = _e3927;
                phi_14491_ = (_e3936 / vec3<f32>(_e3929, _e3931, _e3933));
                phi_14482_ = (_e3939 / _e3941);
                phi_14474_ = _e3952;
                phi_14467_ = _e3962;
                phi_14460_ = (_e3969 / vec2<f32>(_e3964, _e3966));
                phi_14459_ = true;
                break;
            }
        }
        let _e3972 = phi_14510_;
        let _e3974 = phi_14500_;
        let _e3976 = phi_14491_;
        let _e3978 = phi_14482_;
        let _e3980 = phi_14474_;
        let _e3982 = phi_14467_;
        let _e3984 = phi_14460_;
        let _e3986 = phi_14459_;
        phi_14740_ = _e3648;
        if _e3986 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3990 = global.member_35[3u];
                    let _e3992 = i32((_e3990 + 0.5f));
                    let _e3994 = ((_e3992 & 1i) != 0i);
                    local_87 = _e3994;
                    local_88 = _e3992;
                    if _e3994 {
                        phi_14520_ = max(vec3(_e3972), (((((((_e3186 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3972) + ((_e3186 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3972) + ((_e3186 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3972));
                    } else {
                        phi_14520_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4009 = phi_14520_;
                    let _e4010 = (_e3512 * _e4009);
                    if ((_e3992 & 2i) == 0i) {
                        phi_14521_ = _e4010;
                        break;
                    }
                    let _e4017 = global.member_36[1u];
                    phi_14521_ = mix(_e4010, (_e3976 + (_e4010 * _e3978)), vec3(_e4017));
                    break;
                }
            }
            let _e4021 = phi_14521_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4026 = local_87;
                    phi_14560_ = _e3636;
                    if _e4026 {
                        let _e4029 = sqrt(clamp((1f - _e3972), 0f, 1f));
                        phi_14560_ = (_e3636 * smoothstep(((_e4029 - 0.2f) - _e3183), _e4029, dot(_e3974, reflect(-(_e1272), _e3206))));
                    }
                    let _e4036 = phi_14560_;
                    let _e4038 = local_88;
                    if ((_e4038 & 4i) == 0i) {
                        phi_14561_ = _e4036;
                        break;
                    }
                    let _e4043 = global.member_36[3u];
                    let _e4044 = max(_e4043, 0.01f);
                    let _e4047 = clamp((_e3183 / (0.5f * _e4044)), 0f, 1f);
                    let _e4059 = global.member_36[2u];
                    phi_14561_ = mix(_e4036, mix(_e3980, _e3982, vec3(_e4047)), vec3(clamp(((mix(_e3984.x, _e3984.y, _e4047) * (1f - smoothstep((0.6f * _e4044), _e4044, _e3183))) * _e4059), 0f, 1f)));
                    break;
                }
            }
            let _e4065 = phi_14561_;
            phi_14740_ = (_e3648 + (((_e3643 * (_e4021 - _e3512)) + (_e3641 * (_e4065 - _e3636))) * _e2151));
        }
        let _e4074 = phi_14740_;
        let _e4077 = global.member_13[3u];
        phi_14935_ = _e4074;
        if (_e4077 > 0.5f) {
            let _e4080 = global.member_11;
            let _e4085 = global.member_11[3u];
            let _e4087 = global_3;
            let _e4088 = _e4087.xy;
            let _e4090 = global.member_12;
            let _e4095 = global.member_13;
            let _e4098 = clamp(floor((_e4088 * _e4090.xy)), vec2<f32>(0f, 0f), (_e4095.xy - vec2<f32>(1f, 1f)));
            let _e4103 = global.member_12[2u];
            let _e4107 = global.member_12[3u];
            let _e4112 = global.member_13[2u];
            let _e4117 = global.member_13[1u];
            let _e4123 = global.member_13[0u];
            let _e4127 = u32(((((clamp(floor(((log2(max((dot(_e4080.xyz, _e1270) + _e4085), 0.000001f)) * _e4103) + _e4107)), 0f, (_e4112 - 1f)) * _e4117) + _e4098.y) * _e4123) + _e4098.x));
            let _e4134 = global_22.member[(_e4127 >> bitcast<u32>(2i))][(_e4127 & 3u)];
            let _e4135 = (_e4134 & 65535u);
            phi_14739_ = _e4074;
            phi_14590_ = _e4135;
            loop {
                let _e4139 = phi_14739_;
                let _e4141 = phi_14590_;
                local_109 = _e4139;
                if (_e4141 < (_e4135 + (_e4134 >> bitcast<u32>(16i)))) {
                    let _e4144 = (_e4141 / 3u);
                    let _e4151 = global_23.member[(_e4144 >> bitcast<u32>(2i))][(_e4144 & 3u)];
                    let _e4157 = ((_e4151 >> bitcast<u32>(((_e4141 - (_e4144 * 3u)) * 10u))) & 1023u);
                    let _e4160 = global_18.member[_e4157];
                    let _e4162 = (_e4160.xyz - _e1270);
                    let _e4163 = dot(_e4162, _e4162);
                    let _e4165 = (_e4163 * _e4160.w);
                    let _e4168 = clamp((1f - (_e4165 * _e4165)), 0f, 1f);
                    let _e4171 = (_e4162 * inverseSqrt(max(_e4163, 0.00000001f)));
                    let _e4174 = global_20.member[_e4157];
                    let _e4177 = global_21.member[_e4157];
                    let _e4185 = clamp(((dot(-(_e4171), _e4177.xyz) * _e4174.w) + _e4177.w), 0f, 1f);
                    let _e4192 = (_e4174.xyz * ((((_e4168 * _e4168) * _e4185) * _e4185) / max(_e4163, 0.0001f)));
                    phi_14737_ = _e4192;
                    if _e1280 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4196 = global.member_21[2u];
                                let _e4197 = u32(_e4196);
                                if (_e4157 < _e4197) {
                                    let _e4201 = global.member_26[_e4157];
                                    let _e4204 = global.member_15[_e4157];
                                    let _e4213 = (_e4201.z * max((_e4204 * vec4<f32>(_e1270.x, _e1270.y, _e1270.z, 1f)).w, 0f));
                                    let _e4216 = global.member_25[0u];
                                    let _e4222 = global.member_25[1u];
                                    let _e4225 = ((_e1270 + (_e1277 * (_e4213 * _e4216))) + (_e4171 * (_e4213 * _e4222)));
                                    let _e4230 = (_e4204 * vec4<f32>(_e4225.x, _e4225.y, _e4225.z, 1f));
                                    if (_e4230.w <= 0f) {
                                        phi_14627_ = 1f;
                                        break;
                                    }
                                    let _e4235 = (_e4230.xyz / vec3(_e4230.w));
                                    let _e4237 = (_e4235.x < 0f);
                                    phi_11603_ = _e4237;
                                    if !(_e4237) {
                                        phi_11603_ = (_e4235.x > 1f);
                                    }
                                    let _e4241 = phi_11603_;
                                    phi_11610_ = _e4241;
                                    if !(_e4241) {
                                        phi_11610_ = (_e4235.y < 0f);
                                    }
                                    let _e4246 = phi_11610_;
                                    phi_11617_ = _e4246;
                                    if !(_e4246) {
                                        phi_11617_ = (_e4235.y > 1f);
                                    }
                                    let _e4251 = phi_11617_;
                                    phi_11624_ = _e4251;
                                    if !(_e4251) {
                                        phi_11624_ = (_e4235.z > 1f);
                                    }
                                    let _e4256 = phi_11624_;
                                    if _e4256 {
                                        phi_14627_ = 1f;
                                        break;
                                    }
                                    let _e4259 = _e4201.xy;
                                    let _e4261 = global.member_23;
                                    let _e4262 = _e4261.zw;
                                    let _e4265 = global.member_25[3u];
                                    let _e4267 = (_e4259 + (_e4235.xy * _e4262));
                                    let _e4269 = global.member_22;
                                    let _e4270 = _e4269.xy;
                                    let _e4271 = (_e4270 * 0.5f);
                                    let _e4272 = (_e4259 + _e4271);
                                    let _e4274 = ((_e4259 + _e4262) - _e4271);
                                    let _e4279 = vec4<f32>(_e4272.x, _e4272.y, _e4274.x, _e4274.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4283 = global.member_25[2u];
                                            let _e4284 = i32(_e4283);
                                            if (_e4284 > 0i) {
                                                let _e4289 = global.member_10[3u];
                                                let _e4297 = (fract((52.982918f * fract(dot((_e4088 + vec2((5.588238f * _e4289))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_14626_ = vec2<f32>(cos(_e4297), sin(_e4297));
                                                phi_14624_ = 0f;
                                                phi_14623_ = 0f;
                                                phi_14622_ = 0i;
                                                loop {
                                                    let _e4304 = phi_14626_;
                                                    let _e4306 = phi_14624_;
                                                    let _e4308 = phi_14623_;
                                                    let _e4310 = phi_14622_;
                                                    local_89 = _e4308;
                                                    local_90 = _e4306;
                                                    if (_e4310 < _e4284) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4314 = ((f32(_e4310) + 0.5f) * (1f / f32(_e4284)));
                                                        let _e4318 = (1f - (0.5f * _e4314));
                                                        let _e4323 = clamp((_e4267 + ((_e4304 * sqrt(_e4314)) * (_e4270 * _e4265))), _e4279.xy, _e4279.zw);
                                                        let _e4328 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4323.x, _e4323.y, _e4235.z).xy, _e4235.z);
                                                        phi_14626_ = vec2<f32>(((_e4304.x * -0.7373688f) - (_e4304.y * 0.6754903f)), ((_e4304.x * 0.6754903f) + (_e4304.y * -0.7373688f)));
                                                        phi_14624_ = (_e4306 + _e4318);
                                                        phi_14623_ = (_e4308 + (_e4318 * _e4328));
                                                        phi_14622_ = (_e4310 + 1i);
                                                    }
                                                }
                                                let _e4343 = local_89;
                                                let _e4345 = local_90;
                                                phi_14625_ = (_e4343 / _e4345);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4350 = global.member_22[2u];
                                                    let _e4351 = i32(_e4350);
                                                    if (_e4351 <= 0i) {
                                                        let _e4355 = clamp(_e4267, _e4279.xy, _e4279.zw);
                                                        let _e4360 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4355.x, _e4355.y, _e4235.z).xy, _e4235.z);
                                                        phi_14621_ = _e4360;
                                                        break;
                                                    }
                                                    let _e4362 = ((_e4267 / _e4270) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4363 = floor(_e4362);
                                                    let _e4364 = (_e4362 - _e4363);
                                                    let _e4366 = (_e4351 == 1i);
                                                    if _e4366 {
                                                        let _e4367 = (_e4364 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e4367);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e4367);
                                                        let _e4373 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e4364) / _e4373) - vec2<f32>(1f, 1f));
                                                        let _e4377 = local_2[1i];
                                                        local_3[1i] = ((_e4364 / _e4377) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4381 = (_e4364 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e4381);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e4381);
                                                        let _e4389 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e4364 * 2f)) / _e4389) - vec2<f32>(2f, 2f));
                                                        let _e4394 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e4364) / _e4394);
                                                        let _e4397 = local_2[2i];
                                                        local_3[2i] = ((_e4364 / _e4397) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4402 = select(3i, 2i, _e4366);
                                                    phi_14614_ = 0f;
                                                    phi_14611_ = 0i;
                                                    loop {
                                                        let _e4404 = phi_14614_;
                                                        let _e4406 = phi_14611_;
                                                        local_91 = _e4404;
                                                        if (_e4406 < _e4402) {
                                                            phi_14620_ = _e4404;
                                                            phi_14617_ = 0i;
                                                            loop {
                                                                let _e4409 = phi_14620_;
                                                                let _e4411 = phi_14617_;
                                                                local_107 = _e4409;
                                                                if (_e4411 < _e4402) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4415 = local_3[_e4411][0u];
                                                                    let _e4418 = local_3[_e4406][1u];
                                                                    let _e4424 = clamp((_e4270 * ((_e4363 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4415, _e4418))), _e4279.xy, _e4279.zw);
                                                                    let _e4427 = local_2[_e4411][0u];
                                                                    let _e4430 = local_2[_e4406][1u];
                                                                    let _e4436 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4424.x, _e4424.y, _e4235.z).xy, _e4235.z);
                                                                    phi_14620_ = (_e4409 + ((_e4427 * _e4430) * _e4436));
                                                                    phi_14617_ = (_e4411 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5216 = local_107;
                                                            phi_14614_ = _e5216;
                                                            phi_14611_ = (_e4406 + 1i);
                                                        }
                                                    }
                                                    let _e4442 = local_91;
                                                    phi_14621_ = (_e4442 * select(0.0069444445f, 0.0625f, _e4366));
                                                    break;
                                                }
                                            }
                                            let _e4445 = phi_14621_;
                                            phi_14625_ = _e4445;
                                            break;
                                        }
                                    }
                                    let _e4447 = phi_14625_;
                                    phi_14627_ = _e4447;
                                    break;
                                }
                                let _e4448 = (_e4157 - _e4197);
                                let _e4451 = global.member_21[3u];
                                if (_e4448 >= u32(_e4451)) {
                                    phi_14627_ = 1f;
                                    break;
                                }
                                let _e4456 = global.member_27[_e4448];
                                let _e4459 = global.member_28[_e4448];
                                let _e4461 = _e4456.xyz;
                                let _e4464 = (_e4456.w * length((_e1270 - _e4461)));
                                let _e4467 = global.member_25[0u];
                                let _e4473 = global.member_25[1u];
                                let _e4477 = (((_e1270 + (_e1277 * (_e4464 * _e4467))) + (_e4171 * (_e4464 * _e4473))) - _e4461);
                                let _e4478 = abs(_e4477);
                                let _e4481 = (_e4478.x >= _e4478.y);
                                phi_11696_ = _e4481;
                                if _e4481 {
                                    phi_11696_ = (_e4478.x >= _e4478.z);
                                }
                                let _e4485 = phi_11696_;
                                if _e4485 {
                                    phi_14593_ = select(1i, 0i, (_e4477.x > 0f));
                                    phi_14591_ = _e4478.x;
                                } else {
                                    let _e4490 = (_e4478.y >= _e4478.z);
                                    if _e4490 {
                                        phi_14594_ = select(3i, 2i, (_e4477.y > 0f));
                                    } else {
                                        phi_14594_ = select(5i, 4i, (_e4477.z > 0f));
                                    }
                                    let _e4498 = phi_14594_;
                                    phi_14593_ = _e4498;
                                    phi_14591_ = select(_e4478.z, _e4478.y, _e4490);
                                }
                                let _e4501 = phi_14593_;
                                let _e4503 = phi_14591_;
                                if (_e4503 <= 0f) {
                                    phi_14627_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4506 = local_4[_e4501];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4509 = local_5[_e4501];
                                let _e4514 = global.member_24[2u];
                                let _e4517 = (vec2<f32>(dot(_e4477, _e4506), dot(_e4477, _e4509)) / vec2((_e4503 * _e4514)));
                                let _e4521 = (_e4459.z + (_e4459.w / _e4503));
                                if (_e4521 > 1f) {
                                    phi_14627_ = 1f;
                                    break;
                                }
                                let _e4536 = global.member_24;
                                let _e4537 = _e4536.xy;
                                let _e4539 = (_e4459.xy + (vec2<f32>(f32((_e4501 - (i32(floor((f32(_e4501) / f32(3i)))) * 3i))), f32((_e4501 / 3i))) * _e4537));
                                let _e4549 = global.member_25[3u];
                                let _e4551 = (_e4539 + (vec2<f32>((0.5f + (0.5f * _e4517.x)), (0.5f - (0.5f * _e4517.y))) * _e4537));
                                let _e4553 = global.member_22;
                                let _e4554 = _e4553.xy;
                                let _e4555 = (_e4554 * 0.5f);
                                let _e4556 = (_e4539 + _e4555);
                                let _e4558 = ((_e4539 + _e4537) - _e4555);
                                let _e4563 = vec4<f32>(_e4556.x, _e4556.y, _e4558.x, _e4558.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4567 = global.member_25[2u];
                                        let _e4568 = i32(_e4567);
                                        if (_e4568 > 0i) {
                                            let _e4573 = global.member_10[3u];
                                            let _e4581 = (fract((52.982918f * fract(dot((_e4088 + vec2((5.588238f * _e4573))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_14610_ = vec2<f32>(cos(_e4581), sin(_e4581));
                                            phi_14608_ = 0f;
                                            phi_14607_ = 0f;
                                            phi_14606_ = 0i;
                                            loop {
                                                let _e4588 = phi_14610_;
                                                let _e4590 = phi_14608_;
                                                let _e4592 = phi_14607_;
                                                let _e4594 = phi_14606_;
                                                local_92 = _e4592;
                                                local_93 = _e4590;
                                                if (_e4594 < _e4568) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4598 = ((f32(_e4594) + 0.5f) * (1f / f32(_e4568)));
                                                    let _e4602 = (1f - (0.5f * _e4598));
                                                    let _e4607 = clamp((_e4551 + ((_e4588 * sqrt(_e4598)) * (_e4554 * _e4549))), _e4563.xy, _e4563.zw);
                                                    let _e4612 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4607.x, _e4607.y, _e4521).xy, _e4521);
                                                    phi_14610_ = vec2<f32>(((_e4588.x * -0.7373688f) - (_e4588.y * 0.6754903f)), ((_e4588.x * 0.6754903f) + (_e4588.y * -0.7373688f)));
                                                    phi_14608_ = (_e4590 + _e4602);
                                                    phi_14607_ = (_e4592 + (_e4602 * _e4612));
                                                    phi_14606_ = (_e4594 + 1i);
                                                }
                                            }
                                            let _e4627 = local_92;
                                            let _e4629 = local_93;
                                            phi_14609_ = (_e4627 / _e4629);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4634 = global.member_22[2u];
                                                let _e4635 = i32(_e4634);
                                                if (_e4635 <= 0i) {
                                                    let _e4639 = clamp(_e4551, _e4563.xy, _e4563.zw);
                                                    let _e4644 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4639.x, _e4639.y, _e4521).xy, _e4521);
                                                    phi_14605_ = _e4644;
                                                    break;
                                                }
                                                let _e4646 = ((_e4551 / _e4554) + vec2<f32>(0.5f, 0.5f));
                                                let _e4647 = floor(_e4646);
                                                let _e4648 = (_e4646 - _e4647);
                                                let _e4650 = (_e4635 == 1i);
                                                if _e4650 {
                                                    let _e4651 = (_e4648 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e4651);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e4651);
                                                    let _e4657 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e4648) / _e4657) - vec2<f32>(1f, 1f));
                                                    let _e4661 = local[1i];
                                                    local_1[1i] = ((_e4648 / _e4661) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4665 = (_e4648 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4665);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4665);
                                                    let _e4673 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e4648 * 2f)) / _e4673) - vec2<f32>(2f, 2f));
                                                    let _e4678 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e4648) / _e4678);
                                                    let _e4681 = local[2i];
                                                    local_1[2i] = ((_e4648 / _e4681) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4686 = select(3i, 2i, _e4650);
                                                phi_14598_ = 0f;
                                                phi_14595_ = 0i;
                                                loop {
                                                    let _e4688 = phi_14598_;
                                                    let _e4690 = phi_14595_;
                                                    local_94 = _e4688;
                                                    if (_e4690 < _e4686) {
                                                        phi_14604_ = _e4688;
                                                        phi_14601_ = 0i;
                                                        loop {
                                                            let _e4693 = phi_14604_;
                                                            let _e4695 = phi_14601_;
                                                            local_108 = _e4693;
                                                            if (_e4695 < _e4686) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4699 = local_1[_e4695][0u];
                                                                let _e4702 = local_1[_e4690][1u];
                                                                let _e4708 = clamp((_e4554 * ((_e4647 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4699, _e4702))), _e4563.xy, _e4563.zw);
                                                                let _e4711 = local[_e4695][0u];
                                                                let _e4714 = local[_e4690][1u];
                                                                let _e4720 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4708.x, _e4708.y, _e4521).xy, _e4521);
                                                                phi_14604_ = (_e4693 + ((_e4711 * _e4714) * _e4720));
                                                                phi_14601_ = (_e4695 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5235 = local_108;
                                                        phi_14598_ = _e5235;
                                                        phi_14595_ = (_e4690 + 1i);
                                                    }
                                                }
                                                let _e4726 = local_94;
                                                phi_14605_ = (_e4726 * select(0.0069444445f, 0.0625f, _e4650));
                                                break;
                                            }
                                        }
                                        let _e4729 = phi_14605_;
                                        phi_14609_ = _e4729;
                                        break;
                                    }
                                }
                                let _e4731 = phi_14609_;
                                phi_14627_ = _e4731;
                                break;
                            }
                        }
                        let _e4733 = phi_14627_;
                        phi_14737_ = (_e4192 * _e4733);
                    }
                    let _e4736 = phi_14737_;
                    let _e4738 = normalize((_e4171 + _e1272));
                    let _e4740 = clamp(dot(_e1262, _e4171), 0f, 1f);
                    let _e4742 = clamp(dot(_e1262, _e4738), 0f, 1f);
                    let _e4748 = (_e3188 + (_e3225 * pow((1f - clamp(dot(_e1272, _e4738), 0f, 1f)), 5f)));
                    let _e4751 = (((_e4742 * _e4742) * _e3230) + 1f);
                    local_106 = (_e4139 + (((((vec3<f32>(1f, 1f, 1f) - _e4748) * _e3186) + ((_e4748 * ((_e3228 / ((3.1415927f * _e4751) * _e4751)) * (0.5f / max(((_e4740 * _e3240) + (_e3220 * sqrt((((_e4740 * _e4740) * _e3237) + _e3228)))), 0.00001f)))) * 3.1415927f)) * _e4740) * _e4736));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5202 = local_106;
                    phi_14739_ = _e5202;
                    phi_14590_ = (_e4141 + bitcast<u32>(1i));
                }
            }
            let _e5246 = local_109;
            phi_14935_ = _e5246;
        }
        let _e4776 = phi_14935_;
        phi_14931_ = _e4776;
    }
    let _e4778 = phi_14931_;
    let _e4781 = global_10.member_1[1u];
    let _e4785 = global_10.member_5;
    let _e4787 = textureSample(global_31, global_7, _e290);
    let _e4790 = global_29;
    let _e4796 = -(length(_e1271));
    let _e4799 = global.member_7[3u];
    let _e4805 = global.member_9[3u];
    phi_14999_ = (1f - exp((_e4796 * _e4799)));
    if (_e4805 != 0f) {
        let _e4809 = (_e4805 * (_e1270 - _e1269).y);
        if (abs(_e4809) < 0.0001f) {
            phi_14996_ = (1f - (0.5f * _e4809));
        } else {
            phi_14996_ = ((1f - exp(min(-(_e4809), 60f))) / _e4809);
        }
        let _e4820 = phi_14996_;
        let _e4824 = global.member_6[1u];
        let _e4827 = global.member_6[3u];
        phi_14999_ = (1f - exp(((_e4796 * (_e4799 * exp(min((-(_e4805) * (_e4824 - _e4827)), 30f)))) * _e4820)));
    }
    let _e4838 = phi_14999_;
    let _e4840 = global.member_7;
    let _e4843 = mix((mix(_e4778, _e2057, vec3(_e4781)) + ((_e4785.xyz * _e4787.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4790.yzw))), _e4840.xyz, vec3(_e4838));
    let _e4846 = global.member_33[3u];
    phi_15000_ = _e4843;
    if (_e4846 > 0.5f) {
        phi_15000_ = (_e4843 / (vec3<f32>(1f, 1f, 1f) + _e4843));
    }
    let _e4851 = phi_15000_;
    global_32 = vec4<f32>(_e4851.x, _e4851.y, _e4851.z, _e467);
    let _e4856 = global_34;
    let _e4857 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4857.w <= 0f) {
                phi_15153_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_15153_ = (((_e4857.xy / vec2(_e4857.w)) - (_e4856.xy / vec2(_e4856.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4871 = phi_15153_;
    global_33 = _e4871;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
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
    global_34 = param_12;
    global_35 = param_13;
    function_();
    let _e30 = global_32;
    let _e31 = global_33;
    return FragmentOutput(_e30, _e31);
}
