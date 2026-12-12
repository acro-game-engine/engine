// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: ba820f8d0f9bcf96
// glsl-fnv1a64: 10e7c9d13b14d0cb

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
    var phi_13147_: vec2<f32>;
    var phi_13148_: vec2<f32>;
    var phi_13149_: vec2<f32>;
    var phi_13150_: vec2<f32>;
    var phi_13151_: vec2<f32>;
    var phi_13152_: vec2<f32>;
    var phi_13153_: vec2<f32>;
    var phi_13154_: vec2<f32>;
    var phi_13155_: vec2<f32>;
    var phi_13156_: vec4<f32>;
    var phi_13157_: vec4<f32>;
    var phi_13158_: vec4<f32>;
    var phi_13329_: vec4<f32>;
    var phi_13307_: vec2<f32>;
    var phi_13280_: vec4<f32>;
    var phi_13260_: vec2<f32>;
    var phi_13235_: vec4<f32>;
    var phi_13216_: vec2<f32>;
    var phi_13197_: vec3<f32>;
    var phi_13177_: vec3<f32>;
    var phi_13159_: vec4<f32>;
    var phi_13162_: vec3<f32>;
    var phi_13160_: f32;
    var local_22: vec3<f32>;
    var phi_14197_: vec2<f32>;
    var phi_14123_: f32;
    var phi_13534_: vec3<f32>;
    var phi_13165_: vec3<f32>;
    var phi_13192_: vec3<f32>;
    var phi_14006_: vec4<f32>;
    var phi_13174_: vec3<f32>;
    var phi_13166_: vec3<f32>;
    var phi_13247_: vec2<f32>;
    var phi_13248_: vec3<f32>;
    var phi_13298_: vec3<f32>;
    var phi_13291_: vec2<f32>;
    var phi_13292_: vec3<f32>;
    var phi_13347_: vec3<f32>;
    var phi_13340_: vec2<f32>;
    var phi_13341_: vec3<f32>;
    var phi_13348_: vec3<f32>;
    var phi_13168_: vec2<f32>;
    var phi_13169_: vec3<f32>;
    var phi_13354_: vec3<f32>;
    var phi_13353_: vec3<f32>;
    var phi_13352_: vec3<f32>;
    var phi_13349_: f32;
    var phi_4075_: bool;
    var phi_13464_: vec3<f32>;
    var phi_13355_: i32;
    var phi_6675_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_13357_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6865_: bool;
    var phi_6872_: bool;
    var phi_6879_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_13374_: vec2<f32>;
    var phi_13372_: f32;
    var phi_13371_: f32;
    var phi_13370_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_13362_: f32;
    var phi_13359_: i32;
    var phi_13368_: f32;
    var phi_13365_: i32;
    var local_33: f32;
    var phi_13369_: f32;
    var phi_13373_: f32;
    var phi_13375_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_13386_: f32;
    var phi_7351_: bool;
    var phi_7358_: bool;
    var phi_7365_: bool;
    var local_38: f32;
    var phi_13404_: vec2<f32>;
    var phi_13402_: f32;
    var phi_13401_: f32;
    var phi_13400_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_13392_: f32;
    var phi_13389_: i32;
    var phi_13398_: f32;
    var phi_13395_: i32;
    var local_41: f32;
    var phi_13399_: f32;
    var phi_13403_: f32;
    var phi_13405_: f32;
    var phi_13431_: f32;
    var phi_13428_: vec3<f32>;
    var phi_13430_: f32;
    var phi_13427_: vec3<f32>;
    var phi_13433_: vec3<f32>;
    var phi_13432_: f32;
    var local_42: f32;
    var local_43: f32;
    var phi_13493_: f32;
    var phi_13492_: f32;
    var phi_13491_: f32;
    var phi_13490_: i32;
    var phi_13500_: f32;
    var phi_13508_: f32;
    var phi_13504_: f32;
    var phi_13499_: f32;
    var phi_13495_: i32;
    var phi_15333_: f32;
    var phi_7854_: bool;
    var phi_7862_: bool;
    var local_44: f32;
    var phi_15337_: f32;
    var phi_15345_: f32;
    var phi_15344_: f32;
    var phi_15342_: f32;
    var phi_15334_: f32;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_13494_: f32;
    var phi_13513_: f32;
    var phi_14317_: f32;
    var phi_14316_: f32;
    var phi_14264_: vec3<f32>;
    var phi_13846_: vec4<f32>;
    var phi_13950_: vec4<f32>;
    var phi_13951_: vec4<f32>;
    var phi_13952_: vec4<f32>;
    var phi_13953_: f32;
    var phi_13978_: vec4<f32>;
    var phi_13990_: vec4<f32>;
    var phi_13991_: vec4<f32>;
    var phi_13992_: vec4<f32>;
    var phi_14060_: f32;
    var phi_14419_: f32;
    var phi_14802_: vec3<f32>;
    var phi_14801_: i32;
    var local_49: vec3<f32>;
    var phi_14803_: vec3<f32>;
    var phi_14818_: f32;
    var phi_14815_: vec3<f32>;
    var phi_14812_: f32;
    var phi_14811_: f32;
    var phi_14810_: i32;
    var phi_15393_: f32;
    var phi_15390_: vec3<f32>;
    var phi_15391_: f32;
    var phi_15388_: vec3<f32>;
    var phi_15379_: f32;
    var phi_15374_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var local_56: vec3<f32>;
    var local_57: f32;
    var local_58: f32;
    var phi_14903_: f32;
    var phi_14884_: vec3<f32>;
    var phi_14875_: f32;
    var phi_14852_: bool;
    var phi_14923_: vec3<f32>;
    var phi_14924_: vec3<f32>;
    var phi_14952_: vec3<f32>;
    var phi_14953_: vec3<f32>;
    var phi_14949_: u32;
    var phi_8976_: bool;
    var phi_8983_: bool;
    var phi_8990_: bool;
    var phi_8997_: bool;
    var phi_15208_: vec2<f32>;
    var phi_15206_: f32;
    var phi_15205_: f32;
    var phi_15204_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_15196_: f32;
    var phi_15193_: i32;
    var phi_15202_: f32;
    var phi_15199_: i32;
    var local_61: f32;
    var phi_15203_: f32;
    var phi_15207_: f32;
    var phi_9069_: bool;
    var phi_15176_: i32;
    var phi_15175_: i32;
    var phi_15173_: f32;
    var phi_15192_: vec2<f32>;
    var phi_15190_: f32;
    var phi_15189_: f32;
    var phi_15188_: i32;
    var local_62: f32;
    var local_63: f32;
    var phi_15180_: f32;
    var phi_15177_: i32;
    var phi_15186_: f32;
    var phi_15183_: i32;
    var local_64: f32;
    var phi_15187_: f32;
    var phi_15191_: f32;
    var phi_15209_: f32;
    var phi_15288_: vec3<f32>;
    var phi_14951_: vec3<f32>;
    var phi_14090_: vec4<f32>;
    var phi_14104_: vec4<f32>;
    var phi_14105_: vec4<f32>;
    var phi_14106_: vec4<f32>;
    var phi_14273_: f32;
    var phi_14255_: f32;
    var phi_14301_: vec3<f32>;
    var phi_14300_: vec3<f32>;
    var phi_14305_: f32;
    var phi_14304_: f32;
    var phi_14433_: vec3<f32>;
    var phi_14337_: vec3<f32>;
    var phi_14336_: i32;
    var local_65: vec3<f32>;
    var phi_14340_: i32;
    var phi_14341_: i32;
    var phi_14347_: i32;
    var phi_14348_: i32;
    var phi_14391_: vec3<f32>;
    var phi_14379_: vec2<f32>;
    var phi_14355_: vec3<f32>;
    var phi_4633_: bool;
    var phi_14375_: f32;
    var phi_14374_: vec3<f32>;
    var phi_14373_: i32;
    var local_66: vec3<f32>;
    var local_67: f32;
    var phi_14376_: vec3<f32>;
    var phi_14400_: vec3<f32>;
    var phi_14453_: vec3<f32>;
    var phi_14448_: vec3<f32>;
    var phi_14446_: vec2<f32>;
    var phi_14444_: f32;
    var phi_14441_: vec3<f32>;
    var phi_14439_: vec3<f32>;
    var phi_14438_: f32;
    var phi_14437_: f32;
    var phi_14436_: i32;
    var phi_14458_: vec3<f32>;
    var phi_15359_: vec3<f32>;
    var phi_15365_: f32;
    var phi_15362_: vec3<f32>;
    var phi_15371_: vec3<f32>;
    var phi_15369_: vec3<f32>;
    var phi_15367_: vec2<f32>;
    var phi_15370_: vec3<f32>;
    var phi_15368_: vec3<f32>;
    var phi_15366_: vec2<f32>;
    var phi_15363_: f32;
    var phi_15360_: vec3<f32>;
    var phi_15356_: vec3<f32>;
    var phi_15351_: f32;
    var phi_15346_: f32;
    var local_68: f32;
    var local_69: f32;
    var local_70: f32;
    var local_71: vec3<f32>;
    var local_72: vec3<f32>;
    var local_73: vec3<f32>;
    var phi_14528_: vec3<f32>;
    var local_74: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var local_78: f32;
    var local_79: f32;
    var local_80: vec2<f32>;
    var local_81: vec3<f32>;
    var phi_14449_: vec3<f32>;
    var local_82: vec2<f32>;
    var local_83: vec3<f32>;
    var phi_14454_: vec3<f32>;
    var local_84: f32;
    var local_85: f32;
    var local_86: vec2<f32>;
    var phi_14529_: f32;
    var phi_14519_: vec3<f32>;
    var phi_14510_: vec3<f32>;
    var phi_14501_: f32;
    var phi_14493_: vec3<f32>;
    var phi_14486_: vec3<f32>;
    var phi_14479_: vec2<f32>;
    var phi_14478_: bool;
    var phi_14539_: vec3<f32>;
    var phi_14540_: vec3<f32>;
    var local_87: bool;
    var phi_14579_: vec3<f32>;
    var local_88: i32;
    var phi_14580_: vec3<f32>;
    var phi_14759_: vec3<f32>;
    var phi_14758_: vec3<f32>;
    var phi_14609_: u32;
    var phi_11622_: bool;
    var phi_11629_: bool;
    var phi_11636_: bool;
    var phi_11643_: bool;
    var phi_14645_: vec2<f32>;
    var phi_14643_: f32;
    var phi_14642_: f32;
    var phi_14641_: i32;
    var local_89: f32;
    var local_90: f32;
    var phi_14633_: f32;
    var phi_14630_: i32;
    var phi_14639_: f32;
    var phi_14636_: i32;
    var local_91: f32;
    var phi_14640_: f32;
    var phi_14644_: f32;
    var phi_11715_: bool;
    var phi_14613_: i32;
    var phi_14612_: i32;
    var phi_14610_: f32;
    var phi_14629_: vec2<f32>;
    var phi_14627_: f32;
    var phi_14626_: f32;
    var phi_14625_: i32;
    var local_92: f32;
    var local_93: f32;
    var phi_14617_: f32;
    var phi_14614_: i32;
    var phi_14623_: f32;
    var phi_14620_: i32;
    var local_94: f32;
    var phi_14624_: f32;
    var phi_14628_: f32;
    var phi_14646_: f32;
    var phi_14756_: vec3<f32>;
    var phi_14954_: vec3<f32>;
    var phi_14950_: vec3<f32>;
    var phi_15015_: f32;
    var phi_15018_: f32;
    var phi_15019_: vec3<f32>;
    var phi_15172_: vec2<f32>;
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
            phi_13147_ = _e322.yz;
        } else {
            phi_13147_ = vec2<f32>(_e322.z, -(_e322.y));
        }
        let _e339 = phi_13147_;
        let _e340 = (_e339 + _e329);
        let _e341 = (_e299 > 1.5f);
        if _e341 {
            phi_13148_ = _e322.zx;
        } else {
            phi_13148_ = _e322.xz;
        }
        let _e345 = phi_13148_;
        let _e346 = (_e345 + _e329);
        if _e332 {
            phi_13149_ = _e322.yx;
        } else {
            phi_13149_ = vec2<f32>(_e322.x, -(_e322.y));
        }
        let _e353 = phi_13149_;
        let _e354 = (_e353 + _e329);
        if _e332 {
            phi_13150_ = _e324.yz;
        } else {
            phi_13150_ = vec2<f32>(_e324.z, -(_e324.y));
        }
        let _e361 = phi_13150_;
        if _e332 {
            phi_13151_ = _e326.yz;
        } else {
            phi_13151_ = vec2<f32>(_e326.z, -(_e326.y));
        }
        let _e368 = phi_13151_;
        let _e373 = vec4<f32>(_e361.x, _e361.y, _e368.x, _e368.y);
        if _e341 {
            phi_13152_ = _e324.zx;
        } else {
            phi_13152_ = _e324.xz;
        }
        let _e377 = phi_13152_;
        if _e341 {
            phi_13153_ = _e326.zx;
        } else {
            phi_13153_ = _e326.xz;
        }
        let _e381 = phi_13153_;
        let _e386 = vec4<f32>(_e377.x, _e377.y, _e381.x, _e381.y);
        if _e332 {
            phi_13154_ = _e324.yx;
        } else {
            phi_13154_ = vec2<f32>(_e324.x, -(_e324.y));
        }
        let _e393 = phi_13154_;
        if _e332 {
            phi_13155_ = _e326.yx;
        } else {
            phi_13155_ = vec2<f32>(_e326.x, -(_e326.y));
        }
        let _e400 = phi_13155_;
        let _e405 = vec4<f32>(_e393.x, _e393.y, _e400.x, _e400.y);
        phi_13156_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e320.x > 0f) {
            let _e410 = textureSampleGrad(global_26, global_7, _e340, _e373.xy, _e373.zw);
            phi_13156_ = (_e410 * _e320.x);
        }
        let _e413 = phi_13156_;
        phi_13157_ = _e413;
        if (_e320.y > 0f) {
            let _e418 = textureSampleGrad(global_26, global_7, _e346, _e386.xy, _e386.zw);
            phi_13157_ = (_e413 + (_e418 * _e320.y));
        }
        let _e422 = phi_13157_;
        phi_13158_ = _e422;
        if (_e320.z > 0f) {
            let _e427 = textureSampleGrad(global_26, global_7, _e354, _e405.xy, _e405.zw);
            phi_13158_ = (_e422 + (_e427 * _e320.z));
        }
        let _e431 = phi_13158_;
        phi_13329_ = _e405;
        phi_13307_ = _e354;
        phi_13280_ = _e386;
        phi_13260_ = _e346;
        phi_13235_ = _e373;
        phi_13216_ = _e340;
        phi_13197_ = _e320;
        phi_13177_ = _e308;
        phi_13159_ = _e431;
    } else {
        let _e432 = textureSample(global_26, global_7, _e292);
        phi_13329_ = vec4<f32>();
        phi_13307_ = vec2<f32>();
        phi_13280_ = vec4<f32>();
        phi_13260_ = vec2<f32>();
        phi_13235_ = vec4<f32>();
        phi_13216_ = vec2<f32>();
        phi_13197_ = vec3<f32>();
        phi_13177_ = vec3<f32>();
        phi_13159_ = _e432;
    }
    let _e434 = phi_13329_;
    let _e436 = phi_13307_;
    let _e438 = phi_13280_;
    let _e440 = phi_13260_;
    let _e442 = phi_13235_;
    let _e444 = phi_13216_;
    let _e446 = phi_13197_;
    let _e448 = phi_13177_;
    let _e450 = phi_13159_;
    let _e451 = global_27;
    let _e452 = _e451.xyz;
    let _e454 = global_10.member;
    let _e457 = _e450.xyz;
    let _e461 = global_10.member[3u];
    let _e466 = global_10.member_6[0u];
    if ((_e461 * _e450.w) < _e466) {
        discard;
    }
    let _e469 = global_27[3u];
    let _e470 = global_28;
    let _e472 = (((_e452 * _e454.xyz) * _e457) * _e470.xyz);
    let _e474 = global_28[3u];
    let _e478 = global_10.member_1[0u];
    phi_13162_ = _e472;
    if (_e478 > 0.5f) {
        let _e480 = global_19;
        let _e483 = floor((_e480.xz * vec2<f32>(0.5f, 0.5f)));
        let _e487 = abs((_e483.x + _e483.y));
        phi_13162_ = (_e472 * select(0.75f, 1f, ((_e487 - (floor((_e487 / 2f)) * 2f)) < 0.5f)));
    }
    let _e496 = phi_13162_;
    let _e499 = global_10.member_3[3u];
    phi_14197_ = vec2<f32>(0f, 0f);
    phi_14123_ = 0f;
    phi_13534_ = _e496;
    if (_e499 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e504 = global_10.member_2[3u];
                let _e506 = vec4<f32>(_e504, _e499, 0f, 0f).xyy;
                let _e508 = floor((_e506 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e510 = (_e506 - (_e508 * 65536f));
                let _e512 = floor((_e510 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e514 = (_e510 - (_e512 * 256f));
                let _e526 = (_e508.y - 128f);
                let _e533 = (floor((_e526 * 0.03125f)) * 0.33333334f);
                let _e537 = global_11;
                let _e538 = normalize(_e537);
                let _e539 = global_12;
                let _e540 = _e539.xyz;
                let _e541 = dot(_e538, _e540);
                let _e547 = ((_e541 / max(length((_e540 - (_e538 * _e541))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e514.x, _e512.x, _e508.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_95 = (vec2<f32>(_e514.y, _e512.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e547) < -2f) {
                    phi_13160_ = 0f;
                    break;
                }
                let _e550 = global_13;
                let _e551 = (_e550 * (4f * exp2(((_e526 - (floor((_e526 / 32f)) * 32f)) * 0.33333334f))));
                let _e552 = floor(_e551);
                let _e553 = (_e551 - _e552);
                let _e557 = ((_e553 * _e553) * (vec3<f32>(3f, 3f, 3f) - (_e553 * 2f)));
                let _e559 = bitcast<vec3<u32>>(vec3<i32>(_e552));
                let _e568 = ((((_e559.x * 1597334677u) ^ (_e559.y * 3812015801u)) ^ (_e559.z * 2798796415u)) * 1597334677u);
                let _e577 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(1f, 0f, 0f))));
                let _e586 = ((((_e577.x * 1597334677u) ^ (_e577.y * 3812015801u)) ^ (_e577.z * 2798796415u)) * 1597334677u);
                let _e597 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(0f, 1f, 0f))));
                let _e606 = ((((_e597.x * 1597334677u) ^ (_e597.y * 3812015801u)) ^ (_e597.z * 2798796415u)) * 1597334677u);
                let _e615 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(1f, 1f, 0f))));
                let _e624 = ((((_e615.x * 1597334677u) ^ (_e615.y * 3812015801u)) ^ (_e615.z * 2798796415u)) * 1597334677u);
                let _e636 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(0f, 0f, 1f))));
                let _e645 = ((((_e636.x * 1597334677u) ^ (_e636.y * 3812015801u)) ^ (_e636.z * 2798796415u)) * 1597334677u);
                let _e654 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(1f, 0f, 1f))));
                let _e663 = ((((_e654.x * 1597334677u) ^ (_e654.y * 3812015801u)) ^ (_e654.z * 2798796415u)) * 1597334677u);
                let _e673 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(0f, 1f, 1f))));
                let _e682 = ((((_e673.x * 1597334677u) ^ (_e673.y * 3812015801u)) ^ (_e673.z * 2798796415u)) * 1597334677u);
                let _e691 = bitcast<vec3<u32>>(vec3<i32>((_e552 + vec3<f32>(1f, 1f, 1f))));
                let _e700 = ((((_e691.x * 1597334677u) ^ (_e691.y * 3812015801u)) ^ (_e691.z * 2798796415u)) * 1597334677u);
                let _e713 = ((_e551 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e714 = floor(_e713);
                let _e715 = (_e713 - _e714);
                let _e719 = ((_e715 * _e715) * (vec3<f32>(3f, 3f, 3f) - (_e715 * 2f)));
                let _e721 = bitcast<vec3<u32>>(vec3<i32>(_e714));
                let _e730 = ((((_e721.x * 1597334677u) ^ (_e721.y * 3812015801u)) ^ (_e721.z * 2798796415u)) * 1597334677u);
                let _e739 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(1f, 0f, 0f))));
                let _e748 = ((((_e739.x * 1597334677u) ^ (_e739.y * 3812015801u)) ^ (_e739.z * 2798796415u)) * 1597334677u);
                let _e759 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(0f, 1f, 0f))));
                let _e768 = ((((_e759.x * 1597334677u) ^ (_e759.y * 3812015801u)) ^ (_e759.z * 2798796415u)) * 1597334677u);
                let _e777 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(1f, 1f, 0f))));
                let _e786 = ((((_e777.x * 1597334677u) ^ (_e777.y * 3812015801u)) ^ (_e777.z * 2798796415u)) * 1597334677u);
                let _e798 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(0f, 0f, 1f))));
                let _e807 = ((((_e798.x * 1597334677u) ^ (_e798.y * 3812015801u)) ^ (_e798.z * 2798796415u)) * 1597334677u);
                let _e816 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(1f, 0f, 1f))));
                let _e825 = ((((_e816.x * 1597334677u) ^ (_e816.y * 3812015801u)) ^ (_e816.z * 2798796415u)) * 1597334677u);
                let _e835 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(0f, 1f, 1f))));
                let _e844 = ((((_e835.x * 1597334677u) ^ (_e835.y * 3812015801u)) ^ (_e835.z * 2798796415u)) * 1597334677u);
                let _e853 = bitcast<vec3<u32>>(vec3<i32>((_e714 + vec3<f32>(1f, 1f, 1f))));
                let _e862 = ((((_e853.x * 1597334677u) ^ (_e853.y * 3812015801u)) ^ (_e853.z * 2798796415u)) * 1597334677u);
                let _e875 = mix(0.45f, 0.05f, _e533);
                phi_13160_ = smoothstep(-(_e875), _e875, ((_e547 + -24.45f) + ((((mix(mix(mix((f32(((_e568 ^ (_e568 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e586 ^ (_e586 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e557.x), mix((f32(((_e606 ^ (_e606 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e624 ^ (_e624 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e557.x), _e557.y), mix(mix((f32(((_e645 ^ (_e645 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e663 ^ (_e663 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e557.x), mix((f32(((_e682 ^ (_e682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e700 ^ (_e700 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e557.x), _e557.y), _e557.z) * 0.65f) + (mix(mix(mix((f32(((_e730 ^ (_e730 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e748 ^ (_e748 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e719.x), mix((f32(((_e768 ^ (_e768 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e786 ^ (_e786 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e719.x), _e719.y), mix(mix((f32(((_e807 ^ (_e807 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e825 ^ (_e825 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e719.x), mix((f32(((_e844 ^ (_e844 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e862 ^ (_e862 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e719.x), _e719.y), _e719.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e533))));
                break;
            }
        }
        let _e884 = phi_13160_;
        let _e886 = local_22;
        let _e4915 = local_95;
        phi_14197_ = _e4915;
        phi_14123_ = _e884;
        phi_13534_ = mix(_e496, ((_e452 * _e886) * mix(vec3<f32>(1f, 1f, 1f), (_e457 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e884));
    }
    let _e894 = phi_14197_;
    let _e896 = phi_14123_;
    let _e898 = phi_13534_;
    let _e899 = global_11;
    let _e900 = normalize(_e899);
    let _e903 = global_10.member_6[3u];
    let _e904 = (_e903 < -0.5f);
    phi_14006_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_13174_ = _e448;
    phi_13166_ = _e900;
    if _e904 {
        let _e905 = textureSample(global_24, global_7, _e278);
        let _e906 = global_12;
        let _e907 = _e906.xyz;
        let _e910 = (_e907 - (_e900 * dot(_e900, _e907)));
        phi_13165_ = _e900;
        if (dot(_e910, _e910) > 0.000000000001f) {
            let _e913 = normalize(_e910);
            let _e916 = global_12[3u];
            phi_13165_ = normalize((((_e913 * ((_e905.x * 2f) - 1f)) + ((cross(_e900, _e913) * select(1f, -1f, (_e916 < 0f))) * ((_e905.y * 2f) - 1f))) + (_e900 * ((_e905.z * 2f) - 1f))));
        }
        let _e936 = phi_13165_;
        phi_13192_ = _e448;
        if _e296 {
            let _e937 = global_14;
            let _e938 = global_15;
            let _e939 = global_16;
            phi_13192_ = normalize((transpose(mat3x3<f32>(_e937, _e938, _e939)) * _e936));
        }
        let _e945 = phi_13192_;
        phi_14006_ = _e905;
        phi_13174_ = _e945;
        phi_13166_ = _e936;
    }
    let _e947 = phi_14006_;
    let _e949 = phi_13174_;
    let _e951 = phi_13166_;
    let _e954 = global_10.member_6[1u];
    let _e955 = (_e954 > 0.5f);
    if (_e955 && _e296) {
        let _e959 = global_10.member_7[1u];
        let _e962 = ((_e959 > 0.5f) && (_e959 < 1.5f));
        let _e964 = sign((_e949 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_13298_ = vec3<f32>(0f, 0f, 0f);
        if (_e446.x > 0f) {
            let _e967 = vec3(_e962);
            let _e968 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e967);
            let _e969 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e967);
            let _e971 = vec3<f32>(_e964.x, 0f, 0f);
            let _e974 = textureSampleGrad(global_17, global_7, _e444, _e442.xy, _e442.zw);
            let _e977 = global_10.member_6[2u];
            if (_e977 > 0.5f) {
                if (_e977 > 1.5f) {
                    phi_13247_ = _e974.xw;
                } else {
                    phi_13247_ = _e974.xy;
                }
                let _e983 = phi_13247_;
                let _e985 = ((_e983 * 2f) - vec2<f32>(1f, 1f));
                phi_13248_ = vec3<f32>(_e985.x, _e985.y, sqrt(clamp((1f - dot(_e985, _e985)), 0f, 1f)));
            } else {
                phi_13248_ = ((_e974.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e997 = phi_13248_;
            let _e1000 = global_10.member_4[2u];
            let _e1002 = (_e997.xy * _e1000);
            let _e1007 = vec3<f32>(_e1002.x, _e997.y, _e997.z);
            let _e1017 = (vec3<f32>(dot(_e949, _e968), dot(_e949, _e969), dot(_e949, _e971)) + vec3<f32>(0f, 0f, 1f));
            let _e1018 = (vec3<f32>(_e1007.x, _e1002.y, _e1007.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1024 = (((_e1017 * dot(_e1017, _e1018)) / vec3(_e1017.z)) - _e1018);
            phi_13298_ = ((((_e968 * _e1024.x) + (_e969 * _e1024.y)) + (_e971 * _e1024.z)) * _e446.x);
        }
        let _e1035 = phi_13298_;
        phi_13347_ = _e1035;
        if (_e446.y > 0f) {
            let _e1039 = vec3((_e959 > 1.5f));
            let _e1040 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1039);
            let _e1041 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1039);
            let _e1043 = vec3<f32>(0f, _e964.y, 0f);
            let _e1046 = textureSampleGrad(global_17, global_7, _e440, _e438.xy, _e438.zw);
            let _e1049 = global_10.member_6[2u];
            if (_e1049 > 0.5f) {
                if (_e1049 > 1.5f) {
                    phi_13291_ = _e1046.xw;
                } else {
                    phi_13291_ = _e1046.xy;
                }
                let _e1055 = phi_13291_;
                let _e1057 = ((_e1055 * 2f) - vec2<f32>(1f, 1f));
                phi_13292_ = vec3<f32>(_e1057.x, _e1057.y, sqrt(clamp((1f - dot(_e1057, _e1057)), 0f, 1f)));
            } else {
                phi_13292_ = ((_e1046.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1069 = phi_13292_;
            let _e1072 = global_10.member_4[2u];
            let _e1074 = (_e1069.xy * _e1072);
            let _e1079 = vec3<f32>(_e1074.x, _e1069.y, _e1069.z);
            let _e1089 = (vec3<f32>(dot(_e949, _e1040), dot(_e949, _e1041), dot(_e949, _e1043)) + vec3<f32>(0f, 0f, 1f));
            let _e1090 = (vec3<f32>(_e1079.x, _e1074.y, _e1079.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1096 = (((_e1089 * dot(_e1089, _e1090)) / vec3(_e1089.z)) - _e1090);
            phi_13347_ = (_e1035 + ((((_e1040 * _e1096.x) + (_e1041 * _e1096.y)) + (_e1043 * _e1096.z)) * _e446.y));
        }
        let _e1108 = phi_13347_;
        phi_13348_ = _e1108;
        if (_e446.z > 0f) {
            let _e1111 = vec3(_e962);
            let _e1112 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1111);
            let _e1113 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1111);
            let _e1115 = vec3<f32>(0f, 0f, _e964.z);
            let _e1118 = textureSampleGrad(global_17, global_7, _e436, _e434.xy, _e434.zw);
            let _e1121 = global_10.member_6[2u];
            if (_e1121 > 0.5f) {
                if (_e1121 > 1.5f) {
                    phi_13340_ = _e1118.xw;
                } else {
                    phi_13340_ = _e1118.xy;
                }
                let _e1127 = phi_13340_;
                let _e1129 = ((_e1127 * 2f) - vec2<f32>(1f, 1f));
                phi_13341_ = vec3<f32>(_e1129.x, _e1129.y, sqrt(clamp((1f - dot(_e1129, _e1129)), 0f, 1f)));
            } else {
                phi_13341_ = ((_e1118.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1141 = phi_13341_;
            let _e1144 = global_10.member_4[2u];
            let _e1146 = (_e1141.xy * _e1144);
            let _e1151 = vec3<f32>(_e1146.x, _e1141.y, _e1141.z);
            let _e1161 = (vec3<f32>(dot(_e949, _e1112), dot(_e949, _e1113), dot(_e949, _e1115)) + vec3<f32>(0f, 0f, 1f));
            let _e1162 = (vec3<f32>(_e1151.x, _e1146.y, _e1151.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1168 = (((_e1161 * dot(_e1161, _e1162)) / vec3(_e1161.z)) - _e1162);
            phi_13348_ = (_e1108 + ((((_e1112 * _e1168.x) + (_e1113 * _e1168.y)) + (_e1115 * _e1168.z)) * _e446.z));
        }
        let _e1180 = phi_13348_;
        let _e1181 = global_14;
        let _e1182 = global_15;
        let _e1183 = global_16;
        let _e1186 = cross(_e1181, _e1182);
        phi_13352_ = normalize(((mat3x3<f32>(cross(_e1182, _e1183), cross(_e1183, _e1181), _e1186) * _e1180) * select(1f, -1f, (dot(_e1186, _e1183) < 0f))));
    } else {
        phi_13353_ = _e951;
        if _e955 {
            let _e1194 = global_12;
            let _e1195 = _e1194.xyz;
            let _e1198 = (_e1195 - (_e951 * dot(_e951, _e1195)));
            phi_13354_ = _e951;
            if (dot(_e1198, _e1198) > 0.000000000001f) {
                let _e1201 = normalize(_e1198);
                let _e1204 = global_12[3u];
                let _e1208 = textureSample(global_17, global_7, _e292);
                let _e1211 = global_10.member_6[2u];
                if (_e1211 > 0.5f) {
                    if (_e1211 > 1.5f) {
                        phi_13168_ = _e1208.xw;
                    } else {
                        phi_13168_ = _e1208.xy;
                    }
                    let _e1217 = phi_13168_;
                    let _e1219 = ((_e1217 * 2f) - vec2<f32>(1f, 1f));
                    phi_13169_ = vec3<f32>(_e1219.x, _e1219.y, sqrt(clamp((1f - dot(_e1219, _e1219)), 0f, 1f)));
                } else {
                    phi_13169_ = ((_e1208.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1231 = phi_13169_;
                let _e1234 = global_10.member_4[2u];
                let _e1236 = (_e1231.xy * _e1234);
                phi_13354_ = normalize((((_e1201 * _e1236.x) + ((cross(_e951, _e1201) * select(1f, -1f, (_e1204 < 0f))) * _e1236.y)) + (_e951 * _e1231.z)));
            }
            let _e1247 = phi_13354_;
            phi_13353_ = _e1247;
        }
        let _e1249 = phi_13353_;
        phi_13352_ = _e1249;
    }
    let _e1251 = phi_13352_;
    let _e1254 = global_10.member_5[3u];
    let _e1255 = (_e1254 > 0.5f);
    if _e1255 {
        let _e1258 = global_10.member_1[2u];
        phi_13349_ = clamp(_e1258, 0f, 1f);
    } else {
        phi_13349_ = 0f;
    }
    let _e1261 = phi_13349_;
    phi_4075_ = _e1255;
    if _e1255 {
        let _e1262 = global_29;
        phi_4075_ = !(_e1262);
    }
    let _e1265 = phi_4075_;
    phi_13464_ = _e1251;
    if (_e1265 && (_e1261 <= 0f)) {
        phi_13464_ = -(_e1251);
    }
    let _e1270 = phi_13464_;
    let _e1272 = global.member_4;
    let _e1274 = normalize(_e1272.xyz);
    let _e1276 = global.member_6;
    let _e1277 = _e1276.xyz;
    let _e1278 = global_19;
    let _e1279 = (_e1277 - _e1278);
    let _e1280 = normalize(_e1279);
    let _e1282 = normalize((_e1274 + _e1280));
    let _e1283 = global_29;
    let _e1285 = (_e900 * select(-1f, 1f, _e1283));
    let _e1287 = global_30[0u];
    let _e1288 = (_e1287 > 0.5f);
    let _e1291 = global.member_5[3u];
    phi_14316_ = 1f;
    phi_14264_ = _e898;
    if ((_e1291 > 0.5f) && _e1288) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1297 = global.member_21[0u];
                let _e1298 = i32(_e1297);
                let _e1300 = global.member_20;
                let _e1305 = global.member_20[3u];
                let _e1306 = (dot(_e1300.xyz, _e1278) + _e1305);
                phi_13355_ = 0i;
                local_42 = _e1306;
                local_43 = _e1306;
                local_44 = _e1306;
                loop {
                    let _e1308 = phi_13355_;
                    local_23 = _e1308;
                    local_24 = _e1308;
                    local_25 = _e1308;
                    local_26 = _e1308;
                    local_27 = _e1308;
                    local_28 = _e1308;
                    local_29 = _e1308;
                    local_34 = _e1308;
                    local_35 = _e1308;
                    local_36 = _e1308;
                    let _e1310 = (_e1308 < (_e1298 - 1i));
                    phi_6675_ = _e1310;
                    if _e1310 {
                        let _e1313 = global.member_16[_e1308];
                        phi_6675_ = (_e1306 > _e1313);
                    }
                    let _e1316 = phi_6675_;
                    if _e1316 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_13355_ = (_e1308 + 1i);
                    }
                }
                let _e1320 = local_23;
                let _e1322 = global.member_16[_e1320];
                if (_e1306 > _e1322) {
                    phi_13433_ = vec3<f32>(1f, 1f, 1f);
                    phi_13432_ = 1f;
                    break;
                }
                let _e1324 = dot(_e1285, _e1274);
                let _e1328 = sqrt(max((1f - (_e1324 * _e1324)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1332 = global.member_25[2u];
                        let _e1333 = (_e1332 <= 0f);
                        local_30 = _e1332;
                        local_37 = _e1333;
                        local_38 = _e1332;
                        if _e1333 {
                            let _e1336 = global.member_22[2u];
                            phi_13357_ = _e1336;
                            break;
                        }
                        let _e1339 = global.member_14[0i];
                        let _e1342 = local_24;
                        let _e1344 = global.member_14[_e1342];
                        let _e1364 = global.member_25[3u];
                        phi_13357_ = max((_e1364 * (length(vec3<f32>(_e1344[0].x, _e1344[1].x, _e1344[2].x)) / length(vec3<f32>(_e1339[0].x, _e1339[1].x, _e1339[2].x)))), min(_e1364, 1f));
                        break;
                    }
                }
                let _e1369 = phi_13357_;
                let _e1372 = local_25;
                let _e1374 = global.member_18[_e1372];
                let _e1379 = (_e1278 + (_e1285 * (_e1374 * (1f + (_e1369 * _e1328)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1383 = local_26;
                        let _e1385 = global.member_14[_e1383];
                        let _e1390 = (_e1385 * vec4<f32>(_e1379.x, _e1379.y, _e1379.z, 1f));
                        let _e1392 = (_e1390.x < 0f);
                        phi_6865_ = _e1392;
                        if !(_e1392) {
                            phi_6865_ = (_e1390.x > 1f);
                        }
                        let _e1396 = phi_6865_;
                        phi_6872_ = _e1396;
                        if !(_e1396) {
                            phi_6872_ = (_e1390.y < 0f);
                        }
                        let _e1401 = phi_6872_;
                        phi_6879_ = _e1401;
                        if !(_e1401) {
                            phi_6879_ = (_e1390.y > 1f);
                        }
                        let _e1406 = phi_6879_;
                        if _e1406 {
                            phi_13375_ = 1f;
                            break;
                        }
                        let _e1408 = local_27;
                        let _e1412 = local_28;
                        let _e1418 = global.member_23;
                        let _e1419 = _e1418.xy;
                        let _e1420 = (vec2<f32>(f32((_e1408 & 1i)), f32((_e1412 >> bitcast<u32>(1i)))) * _e1419);
                        let _e1425 = local_29;
                        let _e1427 = global.member_19[_e1425];
                        let _e1428 = (min(_e1390.z, 1f) - _e1427);
                        let _e1431 = (_e1420 + (_e1390.xy * _e1419));
                        let _e1433 = global.member_22;
                        let _e1434 = _e1433.xy;
                        let _e1435 = (_e1434 * 0.5f);
                        let _e1436 = (_e1420 + _e1435);
                        let _e1438 = ((_e1420 + _e1419) - _e1435);
                        let _e1443 = vec4<f32>(_e1436.x, _e1436.y, _e1438.x, _e1438.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1446 = local_30;
                                let _e1447 = i32(_e1446);
                                if (_e1447 > 0i) {
                                    let _e1450 = global_3;
                                    let _e1454 = global.member_10[3u];
                                    let _e1462 = (fract((52.982918f * fract(dot((_e1450.xy + vec2((5.588238f * _e1454))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_13374_ = vec2<f32>(cos(_e1462), sin(_e1462));
                                    phi_13372_ = 0f;
                                    phi_13371_ = 0f;
                                    phi_13370_ = 0i;
                                    loop {
                                        let _e1469 = phi_13374_;
                                        let _e1471 = phi_13372_;
                                        let _e1473 = phi_13371_;
                                        let _e1475 = phi_13370_;
                                        local_31 = _e1473;
                                        local_32 = _e1471;
                                        if (_e1475 < _e1447) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1479 = ((f32(_e1475) + 0.5f) * (1f / f32(_e1447)));
                                            let _e1483 = (1f - (0.5f * _e1479));
                                            let _e1488 = clamp((_e1431 + ((_e1469 * sqrt(_e1479)) * (_e1434 * _e1369))), _e1443.xy, _e1443.zw);
                                            let _e1493 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1488.x, _e1488.y, _e1428).xy, _e1428);
                                            phi_13374_ = vec2<f32>(((_e1469.x * -0.7373688f) - (_e1469.y * 0.6754903f)), ((_e1469.x * 0.6754903f) + (_e1469.y * -0.7373688f)));
                                            phi_13372_ = (_e1471 + _e1483);
                                            phi_13371_ = (_e1473 + (_e1483 * _e1493));
                                            phi_13370_ = (_e1475 + 1i);
                                        }
                                    }
                                    let _e1508 = local_31;
                                    let _e1510 = local_32;
                                    phi_13373_ = (_e1508 / _e1510);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1515 = global.member_22[2u];
                                        let _e1516 = i32(_e1515);
                                        if (_e1516 <= 0i) {
                                            let _e1520 = clamp(_e1431, _e1443.xy, _e1443.zw);
                                            let _e1525 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1520.x, _e1520.y, _e1428).xy, _e1428);
                                            phi_13369_ = _e1525;
                                            break;
                                        }
                                        let _e1527 = ((_e1431 / _e1434) + vec2<f32>(0.5f, 0.5f));
                                        let _e1528 = floor(_e1527);
                                        let _e1529 = (_e1527 - _e1528);
                                        let _e1531 = (_e1516 == 1i);
                                        if _e1531 {
                                            let _e1532 = (_e1529 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1532);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1532);
                                            let _e1538 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1529) / _e1538) - vec2<f32>(1f, 1f));
                                            let _e1542 = local_18[1i];
                                            local_19[1i] = ((_e1529 / _e1542) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1546 = (_e1529 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1546);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1546);
                                            let _e1554 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1529 * 2f)) / _e1554) - vec2<f32>(2f, 2f));
                                            let _e1559 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1529) / _e1559);
                                            let _e1562 = local_18[2i];
                                            local_19[2i] = ((_e1529 / _e1562) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1567 = select(3i, 2i, _e1531);
                                        phi_13362_ = 0f;
                                        phi_13359_ = 0i;
                                        loop {
                                            let _e1569 = phi_13362_;
                                            let _e1571 = phi_13359_;
                                            local_33 = _e1569;
                                            if (_e1571 < _e1567) {
                                                phi_13368_ = _e1569;
                                                phi_13365_ = 0i;
                                                loop {
                                                    let _e1574 = phi_13368_;
                                                    let _e1576 = phi_13365_;
                                                    local_96 = _e1574;
                                                    if (_e1576 < _e1567) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1580 = local_19[_e1576][0u];
                                                        let _e1583 = local_19[_e1571][1u];
                                                        let _e1589 = clamp((_e1434 * ((_e1528 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1580, _e1583))), _e1443.xy, _e1443.zw);
                                                        let _e1592 = local_18[_e1576][0u];
                                                        let _e1595 = local_18[_e1571][1u];
                                                        let _e1601 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1589.x, _e1589.y, _e1428).xy, _e1428);
                                                        phi_13368_ = (_e1574 + ((_e1592 * _e1595) * _e1601));
                                                        phi_13365_ = (_e1576 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4962 = local_96;
                                                phi_13362_ = _e4962;
                                                phi_13359_ = (_e1571 + 1i);
                                            }
                                        }
                                        let _e1607 = local_33;
                                        phi_13369_ = (_e1607 * select(0.0069444445f, 0.0625f, _e1531));
                                        break;
                                    }
                                }
                                let _e1610 = phi_13369_;
                                phi_13373_ = _e1610;
                                break;
                            }
                        }
                        let _e1612 = phi_13373_;
                        phi_13375_ = _e1612;
                        break;
                    }
                }
                let _e1614 = phi_13375_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1616 = local_34;
                let _e1618 = local_20[_e1616];
                let _e1621 = local_35;
                let _e1623 = global.member_17[_e1621];
                phi_13430_ = _e1614;
                phi_13427_ = _e1618;
                if (_e1306 > _e1623) {
                    let _e1627 = ((_e1306 - _e1623) / (_e1322 - _e1623));
                    let _e1629 = local_36;
                    let _e1630 = (_e1629 + 1i);
                    if (_e1630 < _e1298) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1634 = local_37;
                                if _e1634 {
                                    let _e1637 = global.member_22[2u];
                                    phi_13386_ = _e1637;
                                    break;
                                }
                                let _e1640 = global.member_14[0i];
                                let _e1643 = global.member_14[_e1630];
                                let _e1663 = global.member_25[3u];
                                phi_13386_ = max((_e1663 * (length(vec3<f32>(_e1643[0].x, _e1643[1].x, _e1643[2].x)) / length(vec3<f32>(_e1640[0].x, _e1640[1].x, _e1640[2].x)))), min(_e1663, 1f));
                                break;
                            }
                        }
                        let _e1668 = phi_13386_;
                        let _e1671 = global.member_18[_e1630];
                        let _e1676 = (_e1278 + (_e1285 * (_e1671 * (1f + (_e1668 * _e1328)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1680 = global.member_14[_e1630];
                                let _e1685 = (_e1680 * vec4<f32>(_e1676.x, _e1676.y, _e1676.z, 1f));
                                let _e1687 = (_e1685.x < 0f);
                                phi_7351_ = _e1687;
                                if !(_e1687) {
                                    phi_7351_ = (_e1685.x > 1f);
                                }
                                let _e1691 = phi_7351_;
                                phi_7358_ = _e1691;
                                if !(_e1691) {
                                    phi_7358_ = (_e1685.y < 0f);
                                }
                                let _e1696 = phi_7358_;
                                phi_7365_ = _e1696;
                                if !(_e1696) {
                                    phi_7365_ = (_e1685.y > 1f);
                                }
                                let _e1701 = phi_7365_;
                                if _e1701 {
                                    phi_13405_ = 1f;
                                    break;
                                }
                                let _e1709 = global.member_23;
                                let _e1710 = _e1709.xy;
                                let _e1711 = (vec2<f32>(f32((_e1630 & 1i)), f32((_e1630 >> bitcast<u32>(1i)))) * _e1710);
                                let _e1716 = global.member_19[_e1630];
                                let _e1717 = (min(_e1685.z, 1f) - _e1716);
                                let _e1720 = (_e1711 + (_e1685.xy * _e1710));
                                let _e1722 = global.member_22;
                                let _e1723 = _e1722.xy;
                                let _e1724 = (_e1723 * 0.5f);
                                let _e1725 = (_e1711 + _e1724);
                                let _e1727 = ((_e1711 + _e1710) - _e1724);
                                let _e1732 = vec4<f32>(_e1725.x, _e1725.y, _e1727.x, _e1727.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1735 = local_38;
                                        let _e1736 = i32(_e1735);
                                        if (_e1736 > 0i) {
                                            let _e1739 = global_3;
                                            let _e1743 = global.member_10[3u];
                                            let _e1751 = (fract((52.982918f * fract(dot((_e1739.xy + vec2((5.588238f * _e1743))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_13404_ = vec2<f32>(cos(_e1751), sin(_e1751));
                                            phi_13402_ = 0f;
                                            phi_13401_ = 0f;
                                            phi_13400_ = 0i;
                                            loop {
                                                let _e1758 = phi_13404_;
                                                let _e1760 = phi_13402_;
                                                let _e1762 = phi_13401_;
                                                let _e1764 = phi_13400_;
                                                local_39 = _e1762;
                                                local_40 = _e1760;
                                                if (_e1764 < _e1736) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1768 = ((f32(_e1764) + 0.5f) * (1f / f32(_e1736)));
                                                    let _e1772 = (1f - (0.5f * _e1768));
                                                    let _e1777 = clamp((_e1720 + ((_e1758 * sqrt(_e1768)) * (_e1723 * _e1668))), _e1732.xy, _e1732.zw);
                                                    let _e1782 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1777.x, _e1777.y, _e1717).xy, _e1717);
                                                    phi_13404_ = vec2<f32>(((_e1758.x * -0.7373688f) - (_e1758.y * 0.6754903f)), ((_e1758.x * 0.6754903f) + (_e1758.y * -0.7373688f)));
                                                    phi_13402_ = (_e1760 + _e1772);
                                                    phi_13401_ = (_e1762 + (_e1772 * _e1782));
                                                    phi_13400_ = (_e1764 + 1i);
                                                }
                                            }
                                            let _e1797 = local_39;
                                            let _e1799 = local_40;
                                            phi_13403_ = (_e1797 / _e1799);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1804 = global.member_22[2u];
                                                let _e1805 = i32(_e1804);
                                                if (_e1805 <= 0i) {
                                                    let _e1809 = clamp(_e1720, _e1732.xy, _e1732.zw);
                                                    let _e1814 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1809.x, _e1809.y, _e1717).xy, _e1717);
                                                    phi_13399_ = _e1814;
                                                    break;
                                                }
                                                let _e1816 = ((_e1720 / _e1723) + vec2<f32>(0.5f, 0.5f));
                                                let _e1817 = floor(_e1816);
                                                let _e1818 = (_e1816 - _e1817);
                                                let _e1820 = (_e1805 == 1i);
                                                if _e1820 {
                                                    let _e1821 = (_e1818 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1821);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1821);
                                                    let _e1827 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1818) / _e1827) - vec2<f32>(1f, 1f));
                                                    let _e1831 = local_16[1i];
                                                    local_17[1i] = ((_e1818 / _e1831) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1835 = (_e1818 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1835);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1835);
                                                    let _e1843 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1818 * 2f)) / _e1843) - vec2<f32>(2f, 2f));
                                                    let _e1848 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1818) / _e1848);
                                                    let _e1851 = local_16[2i];
                                                    local_17[2i] = ((_e1818 / _e1851) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1856 = select(3i, 2i, _e1820);
                                                phi_13392_ = 0f;
                                                phi_13389_ = 0i;
                                                loop {
                                                    let _e1858 = phi_13392_;
                                                    let _e1860 = phi_13389_;
                                                    local_41 = _e1858;
                                                    if (_e1860 < _e1856) {
                                                        phi_13398_ = _e1858;
                                                        phi_13395_ = 0i;
                                                        loop {
                                                            let _e1863 = phi_13398_;
                                                            let _e1865 = phi_13395_;
                                                            local_97 = _e1863;
                                                            if (_e1865 < _e1856) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1869 = local_17[_e1865][0u];
                                                                let _e1872 = local_17[_e1860][1u];
                                                                let _e1878 = clamp((_e1723 * ((_e1817 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1869, _e1872))), _e1732.xy, _e1732.zw);
                                                                let _e1881 = local_16[_e1865][0u];
                                                                let _e1884 = local_16[_e1860][1u];
                                                                let _e1890 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1878.x, _e1878.y, _e1717).xy, _e1717);
                                                                phi_13398_ = (_e1863 + ((_e1881 * _e1884) * _e1890));
                                                                phi_13395_ = (_e1865 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4987 = local_97;
                                                        phi_13392_ = _e4987;
                                                        phi_13389_ = (_e1860 + 1i);
                                                    }
                                                }
                                                let _e1896 = local_41;
                                                phi_13399_ = (_e1896 * select(0.0069444445f, 0.0625f, _e1820));
                                                break;
                                            }
                                        }
                                        let _e1899 = phi_13399_;
                                        phi_13403_ = _e1899;
                                        break;
                                    }
                                }
                                let _e1901 = phi_13403_;
                                phi_13405_ = _e1901;
                                break;
                            }
                        }
                        let _e1903 = phi_13405_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1906 = local_21[_e1630];
                        phi_13431_ = mix(_e1614, _e1903, _e1627);
                        phi_13428_ = mix(_e1618, _e1906, vec3(_e1627));
                    } else {
                        phi_13431_ = mix(_e1614, 1f, _e1627);
                        phi_13428_ = _e1618;
                    }
                    let _e1911 = phi_13431_;
                    let _e1913 = phi_13428_;
                    phi_13430_ = _e1911;
                    phi_13427_ = _e1913;
                }
                let _e1915 = phi_13430_;
                let _e1917 = phi_13427_;
                let _e1920 = global.member_22[3u];
                phi_13433_ = select(vec3<f32>(1f, 1f, 1f), _e1917, vec3((_e1920 > 0.5f)));
                phi_13432_ = _e1915;
                break;
            }
        }
        let _e1925 = phi_13433_;
        let _e1927 = phi_13432_;
        phi_14317_ = _e1927;
        if (_e1927 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1931 = smoothstep(0f, 0.05f, dot(_e1270, _e1274));
                    let _e1934 = global.member_21[1u];
                    if ((_e1934 < 0.5f) || (_e1931 <= 0f)) {
                        phi_13513_ = 1f;
                        break;
                    }
                    let _e1940 = global.member_24[3u];
                    let _e1941 = i32(_e1940);
                    let _e1942 = global_3;
                    let _e1944 = vec2<i32>(_e1942.xy);
                    let _e1954 = i32(_e1934);
                    let _e1956 = local_42;
                    let _e1960 = local_43;
                    phi_13493_ = 0f;
                    phi_13492_ = 255f;
                    phi_13491_ = 0f;
                    phi_13490_ = -1i;
                    phi_13500_ = (0.1f * _e1960);
                    loop {
                        let _e1963 = phi_13493_;
                        let _e1965 = phi_13492_;
                        let _e1967 = phi_13491_;
                        let _e1969 = phi_13490_;
                        let _e1971 = phi_13500_;
                        local_45 = _e1967;
                        local_46 = _e1967;
                        local_47 = _e1963;
                        local_48 = _e1965;
                        if (_e1969 <= 1i) {
                            phi_13508_ = _e1967;
                            phi_13504_ = _e1963;
                            phi_13499_ = _e1971;
                            phi_13495_ = -1i;
                            phi_15333_ = _e1965;
                            loop {
                                let _e1974 = phi_13508_;
                                let _e1976 = phi_13504_;
                                let _e1978 = phi_13499_;
                                let _e1980 = phi_13495_;
                                let _e1982 = phi_15333_;
                                local_98 = _e1976;
                                local_99 = _e1982;
                                local_100 = _e1974;
                                local_101 = _e1978;
                                if (_e1980 <= 1i) {
                                    let _e1985 = ((_e1944 >> bitcast<vec2<u32>>(vec2(_e1941))) + vec2<i32>(_e1980, _e1969));
                                    let _e1987 = (_e1985.x < 0i);
                                    phi_7854_ = _e1987;
                                    if !(_e1987) {
                                        phi_7854_ = (_e1985.y < 0i);
                                    }
                                    let _e1992 = phi_7854_;
                                    phi_7862_ = _e1992;
                                    if !(_e1992) {
                                        phi_7862_ = (_e1985.x >= _e1954);
                                    }
                                    let _e1996 = phi_7862_;
                                    if _e1996 {
                                        phi_15345_ = _e1974;
                                        phi_15344_ = _e1976;
                                        phi_15342_ = _e1978;
                                        phi_15334_ = _e1982;
                                        continue;
                                    }
                                    let _e2001 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1944) / vec2(f32((1i << bitcast<u32>(_e1941))))) - vec2<f32>(_e1985)))), vec2<f32>(0f, 0f));
                                    let _e2004 = (_e2001.x * _e2001.y);
                                    let _e2010 = global_4.member[((_e1985.y * _e1954) + _e1985.x)];
                                    let _e2014 = local_44;
                                    let _e2016 = abs((bitcast<f32>((_e2010 & 4294967040u)) - _e2014));
                                    let _e2017 = (_e2016 < _e1978);
                                    phi_15337_ = _e1982;
                                    if _e2017 {
                                        phi_15337_ = f32((_e2010 & 255u));
                                    }
                                    let _e2021 = phi_15337_;
                                    let _e2022 = select(_e1978, _e2016, _e2017);
                                    if ((_e2004 <= 0f) || (_e2016 > ((0.005f * _e1956) + 0.001f))) {
                                        phi_15345_ = _e1974;
                                        phi_15344_ = _e1976;
                                        phi_15342_ = _e2022;
                                        phi_15334_ = _e2021;
                                        continue;
                                    }
                                    phi_15345_ = (_e1974 + _e2004);
                                    phi_15344_ = (_e1976 + (_e2004 * f32((_e2010 & 255u))));
                                    phi_15342_ = _e2022;
                                    phi_15334_ = _e2021;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2032 = phi_15345_;
                                    let _e2034 = phi_15344_;
                                    let _e2036 = phi_15342_;
                                    let _e2038 = phi_15334_;
                                    phi_13508_ = _e2032;
                                    phi_13504_ = _e2034;
                                    phi_13499_ = _e2036;
                                    phi_13495_ = (_e1980 + 1i);
                                    phi_15333_ = _e2038;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5005 = local_98;
                            phi_13493_ = _e5005;
                            let _e5008 = local_99;
                            phi_13492_ = _e5008;
                            let _e5011 = local_100;
                            phi_13491_ = _e5011;
                            phi_13490_ = (_e1969 + 1i);
                            let _e5015 = local_101;
                            phi_13500_ = _e5015;
                        }
                    }
                    let _e2042 = local_45;
                    if (_e2042 > 0f) {
                        let _e2045 = local_46;
                        let _e2048 = local_47;
                        phi_13494_ = (_e2048 / (255f * _e2045));
                    } else {
                        let _e2051 = local_48;
                        phi_13494_ = (_e2051 * 0.003921569f);
                    }
                    let _e2054 = phi_13494_;
                    phi_13513_ = mix(1f, _e2054, _e1931);
                    break;
                }
            }
            let _e2057 = phi_13513_;
            phi_14317_ = (_e1927 * _e2057);
        }
        let _e2060 = phi_14317_;
        phi_14316_ = _e2060;
        phi_14264_ = (_e898 * _e1925);
    }
    let _e2063 = phi_14316_;
    let _e2065 = phi_14264_;
    let _e2067 = global.member_5;
    let _e2071 = global.member_4[3u];
    let _e2072 = (_e2067.xyz * _e2071);
    let _e2073 = (_e903 > 0.5f);
    if _e2073 {
        phi_13953_ = 1f;
    } else {
        let _e2076 = global_10.member_4[3u];
        if _e296 {
            phi_13846_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e2081 = textureSampleGrad(global_24, global_7, _e444, _e442.xy, _e442.zw);
                phi_13846_ = (_e2081 * _e446.x);
            }
            let _e2084 = phi_13846_;
            phi_13950_ = _e2084;
            if (_e446.y > 0f) {
                let _e2089 = textureSampleGrad(global_24, global_7, _e440, _e438.xy, _e438.zw);
                phi_13950_ = (_e2084 + (_e2089 * _e446.y));
            }
            let _e2093 = phi_13950_;
            phi_13951_ = _e2093;
            if (_e446.z > 0f) {
                let _e2098 = textureSampleGrad(global_24, global_7, _e436, _e434.xy, _e434.zw);
                phi_13951_ = (_e2093 + (_e2098 * _e446.z));
            }
            let _e2102 = phi_13951_;
            phi_13952_ = _e2102;
        } else {
            let _e2103 = textureSample(global_24, global_7, _e292);
            phi_13952_ = _e2103;
        }
        let _e2105 = phi_13952_;
        phi_13953_ = (1f + (_e2076 * (_e2105.x - 1f)));
    }
    let _e2111 = phi_13953_;
    phi_14060_ = _e2111;
    if _e904 {
        let _e2114 = global_10.member_4[3u];
        if _e296 {
            phi_13978_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e2119 = textureSampleGrad(global_31, global_7, _e444, _e442.xy, _e442.zw);
                phi_13978_ = (_e2119 * _e446.x);
            }
            let _e2122 = phi_13978_;
            phi_13990_ = _e2122;
            if (_e446.y > 0f) {
                let _e2127 = textureSampleGrad(global_31, global_7, _e440, _e438.xy, _e438.zw);
                phi_13990_ = (_e2122 + (_e2127 * _e446.y));
            }
            let _e2131 = phi_13990_;
            phi_13991_ = _e2131;
            if (_e446.z > 0f) {
                let _e2136 = textureSampleGrad(global_31, global_7, _e436, _e434.xy, _e434.zw);
                phi_13991_ = (_e2131 + (_e2136 * _e446.z));
            }
            let _e2140 = phi_13991_;
            phi_13992_ = _e2140;
        } else {
            let _e2141 = textureSample(global_31, global_7, _e292);
            phi_13992_ = _e2141;
        }
        let _e2143 = phi_13992_;
        phi_14060_ = ((1f + (_e2114 * (_e2143.x - 1f))) * _e947.w);
    }
    let _e2151 = phi_14060_;
    let _e2153 = global_12[3u];
    let _e2154 = abs(_e2153);
    phi_14419_ = _e2151;
    if (_e2154 > 0f) {
        phi_14419_ = (_e2151 * min(_e2154, 1f));
    }
    let _e2159 = phi_14419_;
    if !(_e1255) {
        let _e2161 = dot(_e1270, _e1274);
        let _e2168 = global_10.member_1[3u];
        let _e2172 = global_10.member_1[2u];
        let _e2179 = global.member_29[0u];
        if (_e2179 > 0.5f) {
            let _e2182 = global.member_29;
            let _e2189 = ((_e2182.z * _e1270.x) - (_e2182.w * _e1270.z));
            let _e2193 = ((_e2182.w * _e1270.x) + (_e2182.z * _e1270.z));
            let _e2197 = (1.092548f * _e2189);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1270.y), (0.488603f * _e2193), (0.488603f * _e2189), (_e2197 * _e1270.y), ((1.092548f * _e1270.y) * _e2193), (0.315392f * (((3f * _e2193) * _e2193) - 1f)), (_e2197 * _e2193), (0.546274f * ((_e2189 * _e2189) - (_e1270.y * _e1270.y))));
            phi_14802_ = vec3<f32>(0f, 0f, 0f);
            phi_14801_ = 0i;
            loop {
                let _e2212 = phi_14802_;
                let _e2214 = phi_14801_;
                local_49 = _e2212;
                if (_e2214 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2218 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2214, 0i)), 0i);
                    let _e2221 = local_15[_e2214];
                    phi_14802_ = (_e2212 + (_e2218.xyz * _e2221));
                    phi_14801_ = (_e2214 + 1i);
                }
            }
            let _e2226 = local_49;
            let _e2230 = global.member_29[1u];
            phi_14803_ = (max(_e2226, vec3<f32>(0f, 0f, 0f)) * _e2230);
        } else {
            let _e2233 = global.member_9;
            let _e2236 = global.member_8;
            let _e2245 = global.member_8[3u];
            phi_14803_ = (mix(_e2233.xyz, _e2236.xyz, vec3(((_e1270.y * 0.5f) + 0.5f))) * _e2245);
        }
        let _e2248 = phi_14803_;
        let _e2254 = ((_e2065 * ((_e2248 * _e2159) + ((_e2072 * max(_e2161, 0f)) * _e2063))) + ((_e2072 * ((pow(max(dot(_e1270, _e1282), 0f), _e2168) * _e2172) * step(0f, _e2161))) * _e2063));
        switch bitcast<i32>(0u) {
            default: {
                let _e2258 = global.member_35[0u];
                if (_e2258 < 0.5f) {
                    phi_14903_ = 1f;
                    phi_14884_ = vec3<f32>(0f, 0f, 0f);
                    phi_14875_ = 1f;
                    phi_14852_ = false;
                    break;
                }
                let _e2260 = i32(_e2258);
                let _e2263 = global.member_35[1u];
                let _e2264 = i32(_e2263);
                let _e2265 = (_e2260 * _e2264);
                let _e2268 = global.member_35[3u];
                let _e2271 = global_3;
                let _e2277 = global.member_35[2u];
                let _e2281 = f32((1i << bitcast<u32>(i32(_e2277))));
                let _e2283 = (vec2<f32>(vec2<i32>(_e2271.xy)) / vec2(_e2281));
                let _e2285 = vec2<i32>(floor(_e2283));
                let _e2287 = (_e2283 - vec2<f32>(_e2285));
                let _e2288 = length(_e1279);
                let _e2291 = fwidth(_e2288);
                phi_14818_ = 0f;
                phi_14815_ = vec3<f32>(0f, 0f, 0f);
                phi_14812_ = 0f;
                phi_14811_ = 0f;
                phi_14810_ = 0i;
                loop {
                    let _e2296 = phi_14818_;
                    let _e2298 = phi_14815_;
                    let _e2300 = phi_14812_;
                    let _e2302 = phi_14811_;
                    let _e2304 = phi_14810_;
                    local_50 = _e2302;
                    local_51 = _e2302;
                    local_52 = _e2300;
                    local_53 = _e2302;
                    local_54 = _e2302;
                    local_55 = _e2302;
                    local_56 = _e2298;
                    local_57 = _e2296;
                    local_58 = _e2302;
                    if (_e2304 < 4i) {
                        let _e2309 = vec2<i32>((_e2304 & 1i), (_e2304 >> bitcast<u32>(1i)));
                        let _e2314 = min((_e2285 + _e2309), vec2<i32>((_e2260 - 1i), (_e2264 - 1i)));
                        let _e2318 = ((_e2314.y * _e2260) + _e2314.x);
                        let _e2321 = global_5.member[_e2318];
                        if (abs((bitcast<f32>((_e2321 & 4294967040u)) - _e2288)) > (((0.01f * _e2288) + 0.01f) + ((1.5f * _e2291) * _e2281))) {
                            phi_15391_ = _e2296;
                            phi_15388_ = _e2298;
                            phi_15379_ = _e2300;
                            phi_15374_ = _e2302;
                            continue;
                        }
                        let _e2329 = mix((vec2<f32>(1f, 1f) - _e2287), _e2287, vec2<f32>(_e2309));
                        let _e2333 = max((_e2329.x * _e2329.y), 0.01f);
                        phi_15393_ = _e2296;
                        phi_15390_ = _e2298;
                        if ((i32((_e2268 + 0.5f)) & 2i) != 0i) {
                            let _e2345 = global_5.member[((2i * _e2265) + _e2318)];
                            let _e2370 = global_5.member[((3i * _e2265) + _e2318)];
                            phi_15393_ = (_e2296 + (_e2333 * bitcast<f32>(_e2370)));
                            phi_15390_ = (_e2298 + ((vec3<f32>(f32((_e2345 & 511u)), f32(((_e2345 >> bitcast<u32>(9i)) & 511u)), f32(((_e2345 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2345 >> bitcast<u32>(27i))) - 24i)))) * _e2333));
                        }
                        let _e2375 = phi_15393_;
                        let _e2377 = phi_15390_;
                        phi_15391_ = _e2375;
                        phi_15388_ = _e2377;
                        phi_15379_ = (_e2300 + (_e2333 * f32((_e2321 & 255u))));
                        phi_15374_ = (_e2302 + _e2333);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2379 = phi_15391_;
                        let _e2381 = phi_15388_;
                        let _e2383 = phi_15379_;
                        let _e2385 = phi_15374_;
                        phi_14818_ = _e2379;
                        phi_14815_ = _e2381;
                        phi_14812_ = _e2383;
                        phi_14811_ = _e2385;
                        phi_14810_ = (_e2304 + 1i);
                    }
                }
                let _e2388 = local_50;
                if (_e2388 < 0.0001f) {
                    phi_14903_ = 1f;
                    phi_14884_ = vec3<f32>(0f, 0f, 0f);
                    phi_14875_ = 1f;
                    phi_14852_ = false;
                    break;
                }
                let _e2391 = local_51;
                let _e2394 = local_52;
                let _e2397 = local_53;
                let _e2399 = local_54;
                let _e2401 = local_55;
                let _e2404 = local_56;
                let _e2407 = local_57;
                let _e2409 = local_58;
                phi_14903_ = (_e2394 / (255f * _e2391));
                phi_14884_ = (_e2404 / vec3<f32>(_e2397, _e2399, _e2401));
                phi_14875_ = (_e2407 / _e2409);
                phi_14852_ = true;
                break;
            }
        }
        let _e2412 = phi_14903_;
        let _e2414 = phi_14884_;
        let _e2416 = phi_14875_;
        let _e2418 = phi_14852_;
        phi_14952_ = _e2254;
        if _e2418 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2422 = global.member_35[3u];
                    let _e2424 = i32((_e2422 + 0.5f));
                    if ((_e2424 & 1i) != 0i) {
                        phi_14923_ = max(vec3(_e2412), (((((((_e2065 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e2412) + ((_e2065 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e2412) + ((_e2065 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e2412));
                    } else {
                        phi_14923_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e2441 = phi_14923_;
                    let _e2442 = (_e2248 * _e2441);
                    if ((_e2424 & 2i) == 0i) {
                        phi_14924_ = _e2442;
                        break;
                    }
                    let _e2449 = global.member_36[1u];
                    phi_14924_ = mix(_e2442, (_e2414 + (_e2442 * _e2416)), vec3(_e2449));
                    break;
                }
            }
            let _e2453 = phi_14924_;
            phi_14952_ = (_e2254 + ((_e2065 * (_e2453 - _e2248)) * _e2159));
        }
        let _e2459 = phi_14952_;
        let _e2462 = global.member_13[3u];
        phi_14951_ = _e2459;
        if (_e2462 > 0.5f) {
            let _e2465 = global.member_11;
            let _e2470 = global.member_11[3u];
            let _e2472 = global_3;
            let _e2473 = _e2472.xy;
            let _e2475 = global.member_12;
            let _e2480 = global.member_13;
            let _e2483 = clamp(floor((_e2473 * _e2475.xy)), vec2<f32>(0f, 0f), (_e2480.xy - vec2<f32>(1f, 1f)));
            let _e2488 = global.member_12[2u];
            let _e2492 = global.member_12[3u];
            let _e2497 = global.member_13[2u];
            let _e2502 = global.member_13[1u];
            let _e2508 = global.member_13[0u];
            let _e2512 = u32(((((clamp(floor(((log2(max((dot(_e2465.xyz, _e1278) + _e2470), 0.000001f)) * _e2488) + _e2492)), 0f, (_e2497 - 1f)) * _e2502) + _e2483.y) * _e2508) + _e2483.x));
            let _e2519 = global_22.member[(_e2512 >> bitcast<u32>(2i))][(_e2512 & 3u)];
            let _e2520 = (_e2519 & 65535u);
            phi_14953_ = _e2459;
            phi_14949_ = _e2520;
            loop {
                let _e2524 = phi_14953_;
                let _e2526 = phi_14949_;
                local_105 = _e2524;
                if (_e2526 < (_e2520 + (_e2519 >> bitcast<u32>(16i)))) {
                    let _e2529 = (_e2526 / 3u);
                    let _e2536 = global_23.member[(_e2529 >> bitcast<u32>(2i))][(_e2529 & 3u)];
                    let _e2542 = ((_e2536 >> bitcast<u32>(((_e2526 - (_e2529 * 3u)) * 10u))) & 1023u);
                    let _e2545 = global_18.member[_e2542];
                    let _e2547 = (_e2545.xyz - _e1278);
                    let _e2548 = dot(_e2547, _e2547);
                    let _e2550 = (_e2548 * _e2545.w);
                    let _e2553 = clamp((1f - (_e2550 * _e2550)), 0f, 1f);
                    let _e2556 = (_e2547 * inverseSqrt(max(_e2548, 0.00000001f)));
                    let _e2559 = global_20.member[_e2542];
                    let _e2562 = global_21.member[_e2542];
                    let _e2570 = clamp(((dot(-(_e2556), _e2562.xyz) * _e2559.w) + _e2562.w), 0f, 1f);
                    let _e2577 = (_e2559.xyz * ((((_e2553 * _e2553) * _e2570) * _e2570) / max(_e2548, 0.0001f)));
                    phi_15288_ = _e2577;
                    if _e1288 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2581 = global.member_21[2u];
                                let _e2582 = u32(_e2581);
                                if (_e2542 < _e2582) {
                                    let _e2586 = global.member_26[_e2542];
                                    let _e2589 = global.member_15[_e2542];
                                    let _e2598 = (_e2586.z * max((_e2589 * vec4<f32>(_e1278.x, _e1278.y, _e1278.z, 1f)).w, 0f));
                                    let _e2601 = global.member_25[0u];
                                    let _e2607 = global.member_25[1u];
                                    let _e2610 = ((_e1278 + (_e1285 * (_e2598 * _e2601))) + (_e2556 * (_e2598 * _e2607)));
                                    let _e2615 = (_e2589 * vec4<f32>(_e2610.x, _e2610.y, _e2610.z, 1f));
                                    if (_e2615.w <= 0f) {
                                        phi_15209_ = 1f;
                                        break;
                                    }
                                    let _e2620 = (_e2615.xyz / vec3(_e2615.w));
                                    let _e2622 = (_e2620.x < 0f);
                                    phi_8976_ = _e2622;
                                    if !(_e2622) {
                                        phi_8976_ = (_e2620.x > 1f);
                                    }
                                    let _e2626 = phi_8976_;
                                    phi_8983_ = _e2626;
                                    if !(_e2626) {
                                        phi_8983_ = (_e2620.y < 0f);
                                    }
                                    let _e2631 = phi_8983_;
                                    phi_8990_ = _e2631;
                                    if !(_e2631) {
                                        phi_8990_ = (_e2620.y > 1f);
                                    }
                                    let _e2636 = phi_8990_;
                                    phi_8997_ = _e2636;
                                    if !(_e2636) {
                                        phi_8997_ = (_e2620.z > 1f);
                                    }
                                    let _e2641 = phi_8997_;
                                    if _e2641 {
                                        phi_15209_ = 1f;
                                        break;
                                    }
                                    let _e2644 = _e2586.xy;
                                    let _e2646 = global.member_23;
                                    let _e2647 = _e2646.zw;
                                    let _e2650 = global.member_25[3u];
                                    let _e2652 = (_e2644 + (_e2620.xy * _e2647));
                                    let _e2654 = global.member_22;
                                    let _e2655 = _e2654.xy;
                                    let _e2656 = (_e2655 * 0.5f);
                                    let _e2657 = (_e2644 + _e2656);
                                    let _e2659 = ((_e2644 + _e2647) - _e2656);
                                    let _e2664 = vec4<f32>(_e2657.x, _e2657.y, _e2659.x, _e2659.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2668 = global.member_25[2u];
                                            let _e2669 = i32(_e2668);
                                            if (_e2669 > 0i) {
                                                let _e2674 = global.member_10[3u];
                                                let _e2682 = (fract((52.982918f * fract(dot((_e2473 + vec2((5.588238f * _e2674))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_15208_ = vec2<f32>(cos(_e2682), sin(_e2682));
                                                phi_15206_ = 0f;
                                                phi_15205_ = 0f;
                                                phi_15204_ = 0i;
                                                loop {
                                                    let _e2689 = phi_15208_;
                                                    let _e2691 = phi_15206_;
                                                    let _e2693 = phi_15205_;
                                                    let _e2695 = phi_15204_;
                                                    local_59 = _e2693;
                                                    local_60 = _e2691;
                                                    if (_e2695 < _e2669) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2699 = ((f32(_e2695) + 0.5f) * (1f / f32(_e2669)));
                                                        let _e2703 = (1f - (0.5f * _e2699));
                                                        let _e2708 = clamp((_e2652 + ((_e2689 * sqrt(_e2699)) * (_e2655 * _e2650))), _e2664.xy, _e2664.zw);
                                                        let _e2713 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2708.x, _e2708.y, _e2620.z).xy, _e2620.z);
                                                        phi_15208_ = vec2<f32>(((_e2689.x * -0.7373688f) - (_e2689.y * 0.6754903f)), ((_e2689.x * 0.6754903f) + (_e2689.y * -0.7373688f)));
                                                        phi_15206_ = (_e2691 + _e2703);
                                                        phi_15205_ = (_e2693 + (_e2703 * _e2713));
                                                        phi_15204_ = (_e2695 + 1i);
                                                    }
                                                }
                                                let _e2728 = local_59;
                                                let _e2730 = local_60;
                                                phi_15207_ = (_e2728 / _e2730);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2735 = global.member_22[2u];
                                                    let _e2736 = i32(_e2735);
                                                    if (_e2736 <= 0i) {
                                                        let _e2740 = clamp(_e2652, _e2664.xy, _e2664.zw);
                                                        let _e2745 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2740.x, _e2740.y, _e2620.z).xy, _e2620.z);
                                                        phi_15203_ = _e2745;
                                                        break;
                                                    }
                                                    let _e2747 = ((_e2652 / _e2655) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2748 = floor(_e2747);
                                                    let _e2749 = (_e2747 - _e2748);
                                                    let _e2751 = (_e2736 == 1i);
                                                    if _e2751 {
                                                        let _e2752 = (_e2749 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2752);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2752);
                                                        let _e2758 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2749) / _e2758) - vec2<f32>(1f, 1f));
                                                        let _e2762 = local_11[1i];
                                                        local_12[1i] = ((_e2749 / _e2762) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2766 = (_e2749 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2766);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2766);
                                                        let _e2774 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2749 * 2f)) / _e2774) - vec2<f32>(2f, 2f));
                                                        let _e2779 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2749) / _e2779);
                                                        let _e2782 = local_11[2i];
                                                        local_12[2i] = ((_e2749 / _e2782) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2787 = select(3i, 2i, _e2751);
                                                    phi_15196_ = 0f;
                                                    phi_15193_ = 0i;
                                                    loop {
                                                        let _e2789 = phi_15196_;
                                                        let _e2791 = phi_15193_;
                                                        local_61 = _e2789;
                                                        if (_e2791 < _e2787) {
                                                            phi_15202_ = _e2789;
                                                            phi_15199_ = 0i;
                                                            loop {
                                                                let _e2794 = phi_15202_;
                                                                let _e2796 = phi_15199_;
                                                                local_103 = _e2794;
                                                                if (_e2796 < _e2787) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2800 = local_12[_e2796][0u];
                                                                    let _e2803 = local_12[_e2791][1u];
                                                                    let _e2809 = clamp((_e2655 * ((_e2748 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2800, _e2803))), _e2664.xy, _e2664.zw);
                                                                    let _e2812 = local_11[_e2796][0u];
                                                                    let _e2815 = local_11[_e2791][1u];
                                                                    let _e2821 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2809.x, _e2809.y, _e2620.z).xy, _e2620.z);
                                                                    phi_15202_ = (_e2794 + ((_e2812 * _e2815) * _e2821));
                                                                    phi_15199_ = (_e2796 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5096 = local_103;
                                                            phi_15196_ = _e5096;
                                                            phi_15193_ = (_e2791 + 1i);
                                                        }
                                                    }
                                                    let _e2827 = local_61;
                                                    phi_15203_ = (_e2827 * select(0.0069444445f, 0.0625f, _e2751));
                                                    break;
                                                }
                                            }
                                            let _e2830 = phi_15203_;
                                            phi_15207_ = _e2830;
                                            break;
                                        }
                                    }
                                    let _e2832 = phi_15207_;
                                    phi_15209_ = _e2832;
                                    break;
                                }
                                let _e2833 = (_e2542 - _e2582);
                                let _e2836 = global.member_21[3u];
                                if (_e2833 >= u32(_e2836)) {
                                    phi_15209_ = 1f;
                                    break;
                                }
                                let _e2841 = global.member_27[_e2833];
                                let _e2844 = global.member_28[_e2833];
                                let _e2846 = _e2841.xyz;
                                let _e2849 = (_e2841.w * length((_e1278 - _e2846)));
                                let _e2852 = global.member_25[0u];
                                let _e2858 = global.member_25[1u];
                                let _e2862 = (((_e1278 + (_e1285 * (_e2849 * _e2852))) + (_e2556 * (_e2849 * _e2858))) - _e2846);
                                let _e2863 = abs(_e2862);
                                let _e2866 = (_e2863.x >= _e2863.y);
                                phi_9069_ = _e2866;
                                if _e2866 {
                                    phi_9069_ = (_e2863.x >= _e2863.z);
                                }
                                let _e2870 = phi_9069_;
                                if _e2870 {
                                    phi_15175_ = select(1i, 0i, (_e2862.x > 0f));
                                    phi_15173_ = _e2863.x;
                                } else {
                                    let _e2875 = (_e2863.y >= _e2863.z);
                                    if _e2875 {
                                        phi_15176_ = select(3i, 2i, (_e2862.y > 0f));
                                    } else {
                                        phi_15176_ = select(5i, 4i, (_e2862.z > 0f));
                                    }
                                    let _e2883 = phi_15176_;
                                    phi_15175_ = _e2883;
                                    phi_15173_ = select(_e2863.z, _e2863.y, _e2875);
                                }
                                let _e2886 = phi_15175_;
                                let _e2888 = phi_15173_;
                                if (_e2888 <= 0f) {
                                    phi_15209_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2891 = local_13[_e2886];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2894 = local_14[_e2886];
                                let _e2899 = global.member_24[2u];
                                let _e2902 = (vec2<f32>(dot(_e2862, _e2891), dot(_e2862, _e2894)) / vec2((_e2888 * _e2899)));
                                let _e2906 = (_e2844.z + (_e2844.w / _e2888));
                                if (_e2906 > 1f) {
                                    phi_15209_ = 1f;
                                    break;
                                }
                                let _e2921 = global.member_24;
                                let _e2922 = _e2921.xy;
                                let _e2924 = (_e2844.xy + (vec2<f32>(f32((_e2886 - (i32(floor((f32(_e2886) / f32(3i)))) * 3i))), f32((_e2886 / 3i))) * _e2922));
                                let _e2934 = global.member_25[3u];
                                let _e2936 = (_e2924 + (vec2<f32>((0.5f + (0.5f * _e2902.x)), (0.5f - (0.5f * _e2902.y))) * _e2922));
                                let _e2938 = global.member_22;
                                let _e2939 = _e2938.xy;
                                let _e2940 = (_e2939 * 0.5f);
                                let _e2941 = (_e2924 + _e2940);
                                let _e2943 = ((_e2924 + _e2922) - _e2940);
                                let _e2948 = vec4<f32>(_e2941.x, _e2941.y, _e2943.x, _e2943.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2952 = global.member_25[2u];
                                        let _e2953 = i32(_e2952);
                                        if (_e2953 > 0i) {
                                            let _e2958 = global.member_10[3u];
                                            let _e2966 = (fract((52.982918f * fract(dot((_e2473 + vec2((5.588238f * _e2958))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_15192_ = vec2<f32>(cos(_e2966), sin(_e2966));
                                            phi_15190_ = 0f;
                                            phi_15189_ = 0f;
                                            phi_15188_ = 0i;
                                            loop {
                                                let _e2973 = phi_15192_;
                                                let _e2975 = phi_15190_;
                                                let _e2977 = phi_15189_;
                                                let _e2979 = phi_15188_;
                                                local_62 = _e2977;
                                                local_63 = _e2975;
                                                if (_e2979 < _e2953) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2983 = ((f32(_e2979) + 0.5f) * (1f / f32(_e2953)));
                                                    let _e2987 = (1f - (0.5f * _e2983));
                                                    let _e2992 = clamp((_e2936 + ((_e2973 * sqrt(_e2983)) * (_e2939 * _e2934))), _e2948.xy, _e2948.zw);
                                                    let _e2997 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2992.x, _e2992.y, _e2906).xy, _e2906);
                                                    phi_15192_ = vec2<f32>(((_e2973.x * -0.7373688f) - (_e2973.y * 0.6754903f)), ((_e2973.x * 0.6754903f) + (_e2973.y * -0.7373688f)));
                                                    phi_15190_ = (_e2975 + _e2987);
                                                    phi_15189_ = (_e2977 + (_e2987 * _e2997));
                                                    phi_15188_ = (_e2979 + 1i);
                                                }
                                            }
                                            let _e3012 = local_62;
                                            let _e3014 = local_63;
                                            phi_15191_ = (_e3012 / _e3014);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3019 = global.member_22[2u];
                                                let _e3020 = i32(_e3019);
                                                if (_e3020 <= 0i) {
                                                    let _e3024 = clamp(_e2936, _e2948.xy, _e2948.zw);
                                                    let _e3029 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3024.x, _e3024.y, _e2906).xy, _e2906);
                                                    phi_15187_ = _e3029;
                                                    break;
                                                }
                                                let _e3031 = ((_e2936 / _e2939) + vec2<f32>(0.5f, 0.5f));
                                                let _e3032 = floor(_e3031);
                                                let _e3033 = (_e3031 - _e3032);
                                                let _e3035 = (_e3020 == 1i);
                                                if _e3035 {
                                                    let _e3036 = (_e3033 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e3036);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e3036);
                                                    let _e3042 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e3033) / _e3042) - vec2<f32>(1f, 1f));
                                                    let _e3046 = local_9[1i];
                                                    local_10[1i] = ((_e3033 / _e3046) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3050 = (_e3033 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e3050);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e3050);
                                                    let _e3058 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e3033 * 2f)) / _e3058) - vec2<f32>(2f, 2f));
                                                    let _e3063 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e3033) / _e3063);
                                                    let _e3066 = local_9[2i];
                                                    local_10[2i] = ((_e3033 / _e3066) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3071 = select(3i, 2i, _e3035);
                                                phi_15180_ = 0f;
                                                phi_15177_ = 0i;
                                                loop {
                                                    let _e3073 = phi_15180_;
                                                    let _e3075 = phi_15177_;
                                                    local_64 = _e3073;
                                                    if (_e3075 < _e3071) {
                                                        phi_15186_ = _e3073;
                                                        phi_15183_ = 0i;
                                                        loop {
                                                            let _e3078 = phi_15186_;
                                                            let _e3080 = phi_15183_;
                                                            local_104 = _e3078;
                                                            if (_e3080 < _e3071) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3084 = local_10[_e3080][0u];
                                                                let _e3087 = local_10[_e3075][1u];
                                                                let _e3093 = clamp((_e2939 * ((_e3032 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3084, _e3087))), _e2948.xy, _e2948.zw);
                                                                let _e3096 = local_9[_e3080][0u];
                                                                let _e3099 = local_9[_e3075][1u];
                                                                let _e3105 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3093.x, _e3093.y, _e2906).xy, _e2906);
                                                                phi_15186_ = (_e3078 + ((_e3096 * _e3099) * _e3105));
                                                                phi_15183_ = (_e3080 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5115 = local_104;
                                                        phi_15180_ = _e5115;
                                                        phi_15177_ = (_e3075 + 1i);
                                                    }
                                                }
                                                let _e3111 = local_64;
                                                phi_15187_ = (_e3111 * select(0.0069444445f, 0.0625f, _e3035));
                                                break;
                                            }
                                        }
                                        let _e3114 = phi_15187_;
                                        phi_15191_ = _e3114;
                                        break;
                                    }
                                }
                                let _e3116 = phi_15191_;
                                phi_15209_ = _e3116;
                                break;
                            }
                        }
                        let _e3118 = phi_15209_;
                        phi_15288_ = (_e2577 * _e3118);
                    }
                    let _e3121 = phi_15288_;
                    let _e3122 = dot(_e1270, _e2556);
                    local_102 = (_e2524 + (((_e2065 * max(_e3122, 0f)) * _e3121) + (_e3121 * ((pow(max(dot(_e1270, normalize((_e2556 + _e1280))), 0f), _e2168) * _e2172) * step(0f, _e3122)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5082 = local_102;
                    phi_14953_ = _e5082;
                    phi_14949_ = (_e2526 + bitcast<u32>(1i));
                }
            }
            let _e5126 = local_105;
            phi_14951_ = _e5126;
        }
        let _e3140 = phi_14951_;
        phi_14950_ = _e3140;
    } else {
        if _e296 {
            phi_14090_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e446.x > 0f) {
                let _e3145 = textureSampleGrad(global_31, global_7, _e444, _e442.xy, _e442.zw);
                phi_14090_ = (_e3145 * _e446.x);
            }
            let _e3148 = phi_14090_;
            phi_14104_ = _e3148;
            if (_e446.y > 0f) {
                let _e3153 = textureSampleGrad(global_31, global_7, _e440, _e438.xy, _e438.zw);
                phi_14104_ = (_e3148 + (_e3153 * _e446.y));
            }
            let _e3157 = phi_14104_;
            phi_14105_ = _e3157;
            if (_e446.z > 0f) {
                let _e3162 = textureSampleGrad(global_31, global_7, _e436, _e434.xy, _e434.zw);
                phi_14105_ = (_e3157 + (_e3162 * _e446.z));
            }
            let _e3166 = phi_14105_;
            phi_14106_ = _e3166;
        } else {
            let _e3167 = textureSample(global_31, global_7, _e292);
            phi_14106_ = _e3167;
        }
        let _e3169 = phi_14106_;
        let _e3172 = global_10.member_4[0u];
        let _e3176 = global_32[1u];
        let _e3178 = clamp(((_e3172 * _e3169.z) * _e3176), 0f, 1f);
        let _e3181 = global_10.member_4[1u];
        let _e3185 = global_32[0u];
        let _e3187 = clamp(((_e3181 * _e3169.y) * _e3185), 0.045f, 1f);
        phi_14273_ = _e3178;
        phi_14255_ = _e3187;
        if (_e896 > 0f) {
            phi_14273_ = mix(_e3178, _e894.y, _e896);
            phi_14255_ = mix(_e3187, max(_e894.x, 0.045f), _e896);
        }
        let _e3195 = phi_14273_;
        let _e3197 = phi_14255_;
        let _e3198 = (_e3197 * _e3197);
        let _e3200 = (_e2065 * (1f - _e3195));
        let _e3202 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2065, vec3(_e3195));
        let _e3203 = (_e1261 > 0f);
        phi_14300_ = _e1270;
        if _e3203 {
            let _e3204 = dpdx(_e1278);
            let _e3205 = dpdy(_e1278);
            let _e3206 = cross(_e3204, _e3205);
            phi_14301_ = _e1270;
            if (dot(_e3206, _e3206) > 0.00000000000000000001f) {
                phi_14301_ = normalize(((normalize(_e3206) * select(1f, -1f, (dot(_e3206, _e1280) < 0f))) + (_e1270 - _e900)));
            }
            let _e3218 = phi_14301_;
            phi_14300_ = _e3218;
        }
        let _e3220 = phi_14300_;
        let _e3222 = max(dot(_e3220, _e1280), 0.0001f);
        let _e3225 = dot(_e3220, _e1274);
        let _e3226 = clamp(_e3225, 0f, 1f);
        let _e3228 = clamp(dot(_e3220, _e1282), 0f, 1f);
        let _e3230 = clamp(dot(_e1280, _e1282), 0f, 1f);
        phi_14305_ = _e3222;
        phi_14304_ = _e3230;
        if _e3203 {
            phi_14305_ = max(_e3222, 0.5f);
            phi_14304_ = max(_e3230, 0.5f);
        }
        let _e3234 = phi_14305_;
        let _e3236 = phi_14304_;
        let _e3239 = (vec3<f32>(1f, 1f, 1f) - _e3202);
        let _e3241 = (_e3202 + (_e3239 * pow((1f - _e3236), 5f)));
        let _e3242 = (_e3198 * _e3198);
        let _e3244 = (_e3242 - 1f);
        let _e3246 = (((_e3228 * _e3228) * _e3244) + 1f);
        let _e3251 = (1f - _e3242);
        let _e3254 = sqrt((((_e3234 * _e3234) * _e3251) + _e3242));
        let _e3273 = ((((((vec3<f32>(1f, 1f, 1f) - _e3241) * _e3200) * clamp(dot(_e1270, _e1274), 0f, 1f)) + (((_e3241 * ((_e3242 / ((3.1415927f * _e3246) * _e3246)) * (0.5f / max(((_e3226 * _e3254) + (_e3234 * sqrt((((_e3226 * _e3226) * _e3251) + _e3242)))), 0.00001f)))) * 3.1415927f) * _e3226)) * _e2072) * _e2063);
        phi_14433_ = _e3273;
        if _e3203 {
            phi_14433_ = (_e3273 + (((((_e3200 * _e2072) * _e2063) * _e1261) * clamp(-(_e3225), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1280), _e1274), 0f, 1f), 3f)))));
        }
        let _e3289 = phi_14433_;
        let _e3292 = global.member_29[0u];
        if (_e3292 > 0.5f) {
            let _e3298 = textureSample(global_8, global_9, (((vec2<f32>(_e3234, _e3197) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3301 = global.member_29;
            let _e3308 = ((_e3301.z * _e1270.x) - (_e3301.w * _e1270.z));
            let _e3312 = ((_e3301.w * _e1270.x) + (_e3301.z * _e1270.z));
            let _e3316 = (1.092548f * _e3308);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1270.y), (0.488603f * _e3312), (0.488603f * _e3308), (_e3316 * _e1270.y), ((1.092548f * _e1270.y) * _e3312), (0.315392f * (((3f * _e3312) * _e3312) - 1f)), (_e3316 * _e3312), (0.546274f * ((_e3308 * _e3308) - (_e1270.y * _e1270.y))));
            phi_14337_ = vec3<f32>(0f, 0f, 0f);
            phi_14336_ = 0i;
            loop {
                let _e3331 = phi_14337_;
                let _e3333 = phi_14336_;
                local_65 = _e3331;
                if (_e3333 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3337 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e3333, 0i)), 0i);
                    let _e3340 = local_8[_e3333];
                    phi_14337_ = (_e3331 + (_e3337.xyz * _e3340));
                    phi_14336_ = (_e3333 + 1i);
                }
            }
            let _e3345 = local_65;
            let _e3349 = global.member_29[1u];
            let _e3352 = reflect(-(_e1280), _e3220);
            let _e3369 = vec2<f32>(((atan2(((_e3301.z * _e3352.x) - (_e3301.w * _e3352.z)), -(((_e3301.w * _e3352.x) + (_e3301.z * _e3352.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3352.y, -1f, 1f)) * 0.31830987f));
            let _e3370 = (_e3197 * 5f);
            let _e3372 = min(i32(_e3370), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3374 = local_6[_e3372];
            let _e3378 = ((_e3369 * vec2<f32>(_e3374.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3379 = floor(_e3378);
            let _e3380 = (_e3378 - _e3379);
            let _e3382 = i32(_e3379.x);
            let _e3384 = i32(_e3379.y);
            phi_14340_ = _e3382;
            if (_e3382 < 0i) {
                phi_14340_ = (_e3382 + _e3374.z);
            }
            let _e3389 = phi_14340_;
            phi_14341_ = _e3389;
            if (_e3389 >= _e3374.z) {
                phi_14341_ = (_e3389 - _e3374.z);
            }
            let _e3394 = phi_14341_;
            let _e3395 = (_e3394 + 1i);
            let _e3397 = select(_e3395, 0i, (_e3395 == _e3374.z));
            let _e3401 = min((_e3384 + 1i), (_e3374.w - 1i));
            let _e3402 = max(_e3384, 0i);
            let _e3403 = _e3374.xy;
            let _e3406 = textureLoad(global_6, (_e3403 + vec2<i32>(_e3394, _e3402)), 0i);
            let _e3410 = textureLoad(global_6, (_e3403 + vec2<i32>(_e3397, _e3402)), 0i);
            let _e3414 = textureLoad(global_6, (_e3403 + vec2<i32>(_e3394, _e3401)), 0i);
            let _e3418 = textureLoad(global_6, (_e3403 + vec2<i32>(_e3397, _e3401)), 0i);
            let _e3421 = vec3(_e3380.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3429 = local_7[(_e3372 + 1i)];
            let _e3433 = ((_e3369 * vec2<f32>(_e3429.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3434 = floor(_e3433);
            let _e3435 = (_e3433 - _e3434);
            let _e3437 = i32(_e3434.x);
            let _e3439 = i32(_e3434.y);
            phi_14347_ = _e3437;
            if (_e3437 < 0i) {
                phi_14347_ = (_e3437 + _e3429.z);
            }
            let _e3444 = phi_14347_;
            phi_14348_ = _e3444;
            if (_e3444 >= _e3429.z) {
                phi_14348_ = (_e3444 - _e3429.z);
            }
            let _e3449 = phi_14348_;
            let _e3450 = (_e3449 + 1i);
            let _e3452 = select(_e3450, 0i, (_e3450 == _e3429.z));
            let _e3456 = min((_e3439 + 1i), (_e3429.w - 1i));
            let _e3457 = max(_e3439, 0i);
            let _e3458 = _e3429.xy;
            let _e3461 = textureLoad(global_6, (_e3458 + vec2<i32>(_e3449, _e3457)), 0i);
            let _e3465 = textureLoad(global_6, (_e3458 + vec2<i32>(_e3452, _e3457)), 0i);
            let _e3469 = textureLoad(global_6, (_e3458 + vec2<i32>(_e3449, _e3456)), 0i);
            let _e3473 = textureLoad(global_6, (_e3458 + vec2<i32>(_e3452, _e3456)), 0i);
            let _e3476 = vec3(_e3435.x);
            phi_14391_ = (max(_e3345, vec3<f32>(0f, 0f, 0f)) * _e3349);
            phi_14379_ = _e3298.xy;
            phi_14355_ = (mix(mix(mix(_e3406.xyz, _e3410.xyz, _e3421), mix(_e3414.xyz, _e3418.xyz, _e3421), vec3(_e3380.y)), mix(mix(_e3461.xyz, _e3465.xyz, _e3476), mix(_e3469.xyz, _e3473.xyz, _e3476), vec3(_e3435.y)), vec3((_e3370 - f32(_e3372)))) * _e3349);
        } else {
            let _e3488 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3197) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3501 = global.member_9;
            let _e3502 = _e3501.xyz;
            let _e3504 = global.member_8;
            let _e3505 = _e3504.xyz;
            let _e3513 = global.member_8[3u];
            let _e3514 = (mix(_e3502, _e3505, vec3(((_e1270.y * 0.5f) + 0.5f))) * _e3513);
            phi_14391_ = _e3514;
            phi_14379_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3488.x * _e3488.x), exp2((-9.28f * _e3234))) * _e3488.x) + _e3488.y)) + _e3488.zw);
            phi_14355_ = mix((mix(_e3502, _e3505, vec3(((reflect(-(_e1280), _e3220).y * 0.5f) + 0.5f))) * _e3513), _e3514, vec3(_e3197));
        }
        let _e3526 = phi_14391_;
        let _e3528 = phi_14379_;
        let _e3530 = phi_14355_;
        phi_4633_ = _e2073;
        if _e2073 {
            let _e3533 = global.member_33[2u];
            phi_4633_ = (_e3533 > 0.5f);
        }
        let _e3536 = phi_4633_;
        phi_14400_ = _e3530;
        if _e3536 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3539 = global.member_31;
                    let _e3540 = _e3539.xyz;
                    let _e3543 = global.member_33[0u];
                    let _e3548 = global.member_31[3u];
                    let _e3557 = global.member_32[1u];
                    let _e3563 = global.member_32[0u];
                    let _e3566 = (((_e3563 * (1f - smoothstep((_e3543 * 0.5f), _e3543, abs((dot(_e3540, _e1278) - _e3548))))) * smoothstep(0.5f, 0.9f, dot(_e1285, _e3540))) * (1f - smoothstep((_e3557 * 0.5f), _e3557, _e3197)));
                    if (_e3566 <= 0f) {
                        phi_14376_ = _e3530;
                        break;
                    }
                    let _e3573 = global.member_32[3u];
                    let _e3575 = (_e1278 + ((_e1270 - (_e3540 * dot(_e1270, _e3540))) * _e3573));
                    let _e3577 = global.member_30;
                    let _e3582 = (_e3577 * vec4<f32>(_e3575.x, _e3575.y, _e3575.z, 1f));
                    let _e3594 = global.member_32[2u];
                    phi_14375_ = 0f;
                    phi_14374_ = vec3<f32>(0f, 0f, 0f);
                    phi_14373_ = 0i;
                    loop {
                        let _e3597 = phi_14375_;
                        let _e3599 = phi_14374_;
                        let _e3601 = phi_14373_;
                        local_66 = _e3599;
                        local_67 = _e3597;
                        if (_e3601 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3603 = f32(_e3601);
                            let _e3608 = (_e3603 * 2.3999631f);
                            let _e3612 = global.member_33[1u];
                            let _e3617 = ((((vec2<f32>(_e3582.x, -(_e3582.y)) / vec2(_e3582.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3608) * _e3612), sin(_e3608)) * (sqrt(((_e3603 + 0.5f) * 0.083333336f)) * (_e3594 * _e3197))));
                            let _e3619 = min(_e3617, (vec2<f32>(1f, 1f) - _e3617));
                            let _e3623 = smoothstep(0f, 0.04f, min(_e3619.x, _e3619.y));
                            let _e3625 = textureSampleLevel(global_24, global_7, clamp(_e3617, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3626 = _e3625.xyz;
                            phi_14375_ = (_e3597 + (_e3625.w * _e3623));
                            phi_14374_ = (_e3599 + ((_e3626 / (vec3<f32>(1f, 1f, 1f) - min(_e3626, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3623));
                            phi_14373_ = (_e3601 + 1i);
                        }
                    }
                    let _e3637 = local_66;
                    let _e3640 = local_67;
                    phi_14376_ = mix(_e3530, ((_e3637 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3530 * (1f - (_e3640 * 0.083333336f)))), vec3(_e3566));
                    break;
                }
            }
            let _e3648 = phi_14376_;
            phi_14400_ = _e3648;
        }
        let _e3650 = phi_14400_;
        let _e3655 = ((_e3202 * _e3528.x) + vec3(_e3528.y));
        let _e3657 = ((vec3<f32>(1f, 1f, 1f) - _e3655) * _e3200);
        let _e3662 = (_e3289 + (((_e3657 * _e3526) + (_e3655 * _e3650)) * _e2159));
        switch bitcast<i32>(0u) {
            default: {
                let _e3666 = global.member_35[0u];
                if (_e3666 < 0.5f) {
                    phi_14529_ = 1f;
                    phi_14519_ = vec3<f32>(0f, 1f, 0f);
                    phi_14510_ = vec3<f32>(0f, 0f, 0f);
                    phi_14501_ = 1f;
                    phi_14493_ = vec3<f32>(0f, 0f, 0f);
                    phi_14486_ = vec3<f32>(0f, 0f, 0f);
                    phi_14479_ = vec2<f32>(0f, 0f);
                    phi_14478_ = false;
                    break;
                }
                let _e3668 = i32(_e3666);
                let _e3671 = global.member_35[1u];
                let _e3672 = i32(_e3671);
                let _e3673 = (_e3668 * _e3672);
                let _e3676 = global.member_35[3u];
                let _e3678 = i32((_e3676 + 0.5f));
                let _e3679 = global_3;
                let _e3685 = global.member_35[2u];
                let _e3689 = f32((1i << bitcast<u32>(i32(_e3685))));
                let _e3691 = (vec2<f32>(vec2<i32>(_e3679.xy)) / vec2(_e3689));
                let _e3693 = vec2<i32>(floor(_e3691));
                let _e3695 = (_e3691 - vec2<f32>(_e3693));
                let _e3696 = length(_e1279);
                let _e3699 = fwidth(_e3696);
                phi_14453_ = vec3<f32>(0f, 0f, 0f);
                phi_14448_ = vec3<f32>(0f, 0f, 0f);
                phi_14446_ = vec2<f32>(0f, 0f);
                phi_14444_ = 0f;
                phi_14441_ = vec3<f32>(0f, 0f, 0f);
                phi_14439_ = vec3<f32>(0f, 0f, 0f);
                phi_14438_ = 0f;
                phi_14437_ = 0f;
                phi_14436_ = 0i;
                loop {
                    let _e3704 = phi_14453_;
                    let _e3706 = phi_14448_;
                    let _e3708 = phi_14446_;
                    let _e3710 = phi_14444_;
                    let _e3712 = phi_14441_;
                    let _e3714 = phi_14439_;
                    let _e3716 = phi_14438_;
                    let _e3718 = phi_14437_;
                    let _e3720 = phi_14436_;
                    local_68 = _e3718;
                    local_69 = _e3718;
                    local_70 = _e3716;
                    local_71 = _e3714;
                    local_72 = _e3714;
                    local_73 = _e3714;
                    local_74 = _e3718;
                    local_75 = _e3718;
                    local_76 = _e3718;
                    local_77 = _e3712;
                    local_78 = _e3710;
                    local_79 = _e3718;
                    local_80 = _e3708;
                    local_81 = _e3706;
                    local_82 = _e3708;
                    local_83 = _e3704;
                    local_84 = _e3718;
                    local_85 = _e3718;
                    local_86 = _e3708;
                    if (_e3720 < 4i) {
                        let _e3725 = vec2<i32>((_e3720 & 1i), (_e3720 >> bitcast<u32>(1i)));
                        let _e3730 = min((_e3693 + _e3725), vec2<i32>((_e3668 - 1i), (_e3672 - 1i)));
                        let _e3734 = ((_e3730.y * _e3668) + _e3730.x);
                        let _e3737 = global_5.member[_e3734];
                        if (abs((bitcast<f32>((_e3737 & 4294967040u)) - _e3696)) > (((0.01f * _e3696) + 0.01f) + ((1.5f * _e3699) * _e3689))) {
                            phi_15370_ = _e3704;
                            phi_15368_ = _e3706;
                            phi_15366_ = _e3708;
                            phi_15363_ = _e3710;
                            phi_15360_ = _e3712;
                            phi_15356_ = _e3714;
                            phi_15351_ = _e3716;
                            phi_15346_ = _e3718;
                            continue;
                        }
                        let _e3745 = mix((vec2<f32>(1f, 1f) - _e3695), _e3695, vec2<f32>(_e3725));
                        let _e3749 = max((_e3745.x * _e3745.y), 0.01f);
                        phi_15359_ = _e3714;
                        if ((_e3678 & 1i) != 0i) {
                            let _e3760 = global_5.member[(_e3673 + _e3734)];
                            let _e3761 = unpack2x16snorm(_e3760);
                            let _e3767 = ((1f - abs(_e3761.x)) - abs(_e3761.y));
                            let _e3768 = vec3<f32>(_e3761.x, _e3761.y, _e3767);
                            phi_14458_ = _e3768;
                            if (_e3767 < 0f) {
                                let _e3778 = ((vec2<f32>(1f, 1f) - abs(_e3768.yx)) * vec2<f32>(select(-1f, 1f, (_e3761.x >= 0f)), select(-1f, 1f, (_e3761.y >= 0f))));
                                let _e3783 = vec3<f32>(_e3778.x, _e3768.y, _e3768.z);
                                phi_14458_ = vec3<f32>(_e3783.x, _e3778.y, _e3783.z);
                            }
                            let _e3790 = phi_14458_;
                            phi_15359_ = (_e3714 + (normalize(_e3790) * _e3749));
                        }
                        let _e3795 = phi_15359_;
                        phi_15365_ = _e3710;
                        phi_15362_ = _e3712;
                        if ((_e3678 & 2i) != 0i) {
                            let _e3802 = global_5.member[((2i * _e3673) + _e3734)];
                            let _e3827 = global_5.member[((3i * _e3673) + _e3734)];
                            phi_15365_ = (_e3710 + (_e3749 * bitcast<f32>(_e3827)));
                            phi_15362_ = (_e3712 + ((vec3<f32>(f32((_e3802 & 511u)), f32(((_e3802 >> bitcast<u32>(9i)) & 511u)), f32(((_e3802 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3802 >> bitcast<u32>(27i))) - 24i)))) * _e3749));
                        }
                        let _e3832 = phi_15365_;
                        let _e3834 = phi_15362_;
                        phi_15371_ = _e3704;
                        phi_15369_ = _e3706;
                        phi_15367_ = _e3708;
                        if ((_e3678 & 4i) != 0i) {
                            let _e3841 = global_5.member[((5i * _e3673) + _e3734)];
                            let _e3842 = unpack2x16float(_e3841);
                            let _e3849 = global_5.member[((4i * _e3673) + _e3734)];
                            let _e3876 = global_5.member[((6i * _e3673) + _e3734)];
                            phi_15371_ = (_e3704 + ((vec3<f32>(f32((_e3876 & 511u)), f32(((_e3876 >> bitcast<u32>(9i)) & 511u)), f32(((_e3876 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3876 >> bitcast<u32>(27i))) - 24i)))) * (_e3749 * _e3842.y)));
                            phi_15369_ = (_e3706 + ((vec3<f32>(f32((_e3849 & 511u)), f32(((_e3849 >> bitcast<u32>(9i)) & 511u)), f32(((_e3849 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3849 >> bitcast<u32>(27i))) - 24i)))) * (_e3749 * _e3842.x)));
                            phi_15367_ = (_e3708 + (_e3842 * _e3749));
                        }
                        let _e3900 = phi_15371_;
                        let _e3902 = phi_15369_;
                        let _e3904 = phi_15367_;
                        phi_15370_ = _e3900;
                        phi_15368_ = _e3902;
                        phi_15366_ = _e3904;
                        phi_15363_ = _e3832;
                        phi_15360_ = _e3834;
                        phi_15356_ = _e3795;
                        phi_15351_ = (_e3716 + (_e3749 * f32((_e3737 & 255u))));
                        phi_15346_ = (_e3718 + _e3749);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3906 = phi_15370_;
                        let _e3908 = phi_15368_;
                        let _e3910 = phi_15366_;
                        let _e3912 = phi_15363_;
                        let _e3914 = phi_15360_;
                        let _e3916 = phi_15356_;
                        let _e3918 = phi_15351_;
                        let _e3920 = phi_15346_;
                        phi_14453_ = _e3906;
                        phi_14448_ = _e3908;
                        phi_14446_ = _e3910;
                        phi_14444_ = _e3912;
                        phi_14441_ = _e3914;
                        phi_14439_ = _e3916;
                        phi_14438_ = _e3918;
                        phi_14437_ = _e3920;
                        phi_14436_ = (_e3720 + 1i);
                    }
                }
                let _e3923 = local_68;
                if (_e3923 < 0.0001f) {
                    phi_14529_ = 1f;
                    phi_14519_ = vec3<f32>(0f, 1f, 0f);
                    phi_14510_ = vec3<f32>(0f, 0f, 0f);
                    phi_14501_ = 1f;
                    phi_14493_ = vec3<f32>(0f, 0f, 0f);
                    phi_14486_ = vec3<f32>(0f, 0f, 0f);
                    phi_14479_ = vec2<f32>(0f, 0f);
                    phi_14478_ = false;
                    break;
                }
                let _e3926 = local_69;
                let _e3929 = local_70;
                let _e3932 = local_71;
                let _e3934 = local_72;
                phi_14528_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e3932, _e3934) > 0.00000001f) {
                    let _e3938 = local_73;
                    phi_14528_ = normalize(_e3938);
                }
                let _e3941 = phi_14528_;
                let _e3943 = local_74;
                let _e3945 = local_75;
                let _e3947 = local_76;
                let _e3950 = local_77;
                let _e3953 = local_78;
                let _e3955 = local_79;
                let _e3958 = local_80;
                if (_e3958.x > 0.00001f) {
                    let _e3963 = local_81;
                    phi_14449_ = (_e3963 / vec3(_e3958.x));
                } else {
                    phi_14449_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3966 = phi_14449_;
                let _e3968 = local_82;
                if (_e3968.y > 0.00001f) {
                    let _e3973 = local_83;
                    phi_14454_ = (_e3973 / vec3(_e3968.y));
                } else {
                    phi_14454_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3976 = phi_14454_;
                let _e3978 = local_84;
                let _e3980 = local_85;
                let _e3983 = local_86;
                phi_14529_ = (_e3929 / (255f * _e3926));
                phi_14519_ = _e3941;
                phi_14510_ = (_e3950 / vec3<f32>(_e3943, _e3945, _e3947));
                phi_14501_ = (_e3953 / _e3955);
                phi_14493_ = _e3966;
                phi_14486_ = _e3976;
                phi_14479_ = (_e3983 / vec2<f32>(_e3978, _e3980));
                phi_14478_ = true;
                break;
            }
        }
        let _e3986 = phi_14529_;
        let _e3988 = phi_14519_;
        let _e3990 = phi_14510_;
        let _e3992 = phi_14501_;
        let _e3994 = phi_14493_;
        let _e3996 = phi_14486_;
        let _e3998 = phi_14479_;
        let _e4000 = phi_14478_;
        phi_14759_ = _e3662;
        if _e4000 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4004 = global.member_35[3u];
                    let _e4006 = i32((_e4004 + 0.5f));
                    let _e4008 = ((_e4006 & 1i) != 0i);
                    local_87 = _e4008;
                    local_88 = _e4006;
                    if _e4008 {
                        phi_14539_ = max(vec3(_e3986), (((((((_e3200 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3986) + ((_e3200 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3986) + ((_e3200 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3986));
                    } else {
                        phi_14539_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4023 = phi_14539_;
                    let _e4024 = (_e3526 * _e4023);
                    if ((_e4006 & 2i) == 0i) {
                        phi_14540_ = _e4024;
                        break;
                    }
                    let _e4031 = global.member_36[1u];
                    phi_14540_ = mix(_e4024, (_e3990 + (_e4024 * _e3992)), vec3(_e4031));
                    break;
                }
            }
            let _e4035 = phi_14540_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4040 = local_87;
                    phi_14579_ = _e3650;
                    if _e4040 {
                        let _e4043 = sqrt(clamp((1f - _e3986), 0f, 1f));
                        phi_14579_ = (_e3650 * smoothstep(((_e4043 - 0.2f) - _e3197), _e4043, dot(_e3988, reflect(-(_e1280), _e3220))));
                    }
                    let _e4050 = phi_14579_;
                    let _e4052 = local_88;
                    if ((_e4052 & 4i) == 0i) {
                        phi_14580_ = _e4050;
                        break;
                    }
                    let _e4057 = global.member_36[3u];
                    let _e4058 = max(_e4057, 0.01f);
                    let _e4061 = clamp((_e3197 / (0.5f * _e4058)), 0f, 1f);
                    let _e4073 = global.member_36[2u];
                    phi_14580_ = mix(_e4050, mix(_e3994, _e3996, vec3(_e4061)), vec3(clamp(((mix(_e3998.x, _e3998.y, _e4061) * (1f - smoothstep((0.6f * _e4058), _e4058, _e3197))) * _e4073), 0f, 1f)));
                    break;
                }
            }
            let _e4079 = phi_14580_;
            phi_14759_ = (_e3662 + (((_e3657 * (_e4035 - _e3526)) + (_e3655 * (_e4079 - _e3650))) * _e2159));
        }
        let _e4088 = phi_14759_;
        let _e4091 = global.member_13[3u];
        phi_14954_ = _e4088;
        if (_e4091 > 0.5f) {
            let _e4094 = global.member_11;
            let _e4099 = global.member_11[3u];
            let _e4101 = global_3;
            let _e4102 = _e4101.xy;
            let _e4104 = global.member_12;
            let _e4109 = global.member_13;
            let _e4112 = clamp(floor((_e4102 * _e4104.xy)), vec2<f32>(0f, 0f), (_e4109.xy - vec2<f32>(1f, 1f)));
            let _e4117 = global.member_12[2u];
            let _e4121 = global.member_12[3u];
            let _e4126 = global.member_13[2u];
            let _e4131 = global.member_13[1u];
            let _e4137 = global.member_13[0u];
            let _e4141 = u32(((((clamp(floor(((log2(max((dot(_e4094.xyz, _e1278) + _e4099), 0.000001f)) * _e4117) + _e4121)), 0f, (_e4126 - 1f)) * _e4131) + _e4112.y) * _e4137) + _e4112.x));
            let _e4148 = global_22.member[(_e4141 >> bitcast<u32>(2i))][(_e4141 & 3u)];
            let _e4149 = (_e4148 & 65535u);
            phi_14758_ = _e4088;
            phi_14609_ = _e4149;
            loop {
                let _e4153 = phi_14758_;
                let _e4155 = phi_14609_;
                local_109 = _e4153;
                if (_e4155 < (_e4149 + (_e4148 >> bitcast<u32>(16i)))) {
                    let _e4158 = (_e4155 / 3u);
                    let _e4165 = global_23.member[(_e4158 >> bitcast<u32>(2i))][(_e4158 & 3u)];
                    let _e4171 = ((_e4165 >> bitcast<u32>(((_e4155 - (_e4158 * 3u)) * 10u))) & 1023u);
                    let _e4174 = global_18.member[_e4171];
                    let _e4176 = (_e4174.xyz - _e1278);
                    let _e4177 = dot(_e4176, _e4176);
                    let _e4179 = (_e4177 * _e4174.w);
                    let _e4182 = clamp((1f - (_e4179 * _e4179)), 0f, 1f);
                    let _e4185 = (_e4176 * inverseSqrt(max(_e4177, 0.00000001f)));
                    let _e4188 = global_20.member[_e4171];
                    let _e4191 = global_21.member[_e4171];
                    let _e4199 = clamp(((dot(-(_e4185), _e4191.xyz) * _e4188.w) + _e4191.w), 0f, 1f);
                    let _e4206 = (_e4188.xyz * ((((_e4182 * _e4182) * _e4199) * _e4199) / max(_e4177, 0.0001f)));
                    phi_14756_ = _e4206;
                    if _e1288 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4210 = global.member_21[2u];
                                let _e4211 = u32(_e4210);
                                if (_e4171 < _e4211) {
                                    let _e4215 = global.member_26[_e4171];
                                    let _e4218 = global.member_15[_e4171];
                                    let _e4227 = (_e4215.z * max((_e4218 * vec4<f32>(_e1278.x, _e1278.y, _e1278.z, 1f)).w, 0f));
                                    let _e4230 = global.member_25[0u];
                                    let _e4236 = global.member_25[1u];
                                    let _e4239 = ((_e1278 + (_e1285 * (_e4227 * _e4230))) + (_e4185 * (_e4227 * _e4236)));
                                    let _e4244 = (_e4218 * vec4<f32>(_e4239.x, _e4239.y, _e4239.z, 1f));
                                    if (_e4244.w <= 0f) {
                                        phi_14646_ = 1f;
                                        break;
                                    }
                                    let _e4249 = (_e4244.xyz / vec3(_e4244.w));
                                    let _e4251 = (_e4249.x < 0f);
                                    phi_11622_ = _e4251;
                                    if !(_e4251) {
                                        phi_11622_ = (_e4249.x > 1f);
                                    }
                                    let _e4255 = phi_11622_;
                                    phi_11629_ = _e4255;
                                    if !(_e4255) {
                                        phi_11629_ = (_e4249.y < 0f);
                                    }
                                    let _e4260 = phi_11629_;
                                    phi_11636_ = _e4260;
                                    if !(_e4260) {
                                        phi_11636_ = (_e4249.y > 1f);
                                    }
                                    let _e4265 = phi_11636_;
                                    phi_11643_ = _e4265;
                                    if !(_e4265) {
                                        phi_11643_ = (_e4249.z > 1f);
                                    }
                                    let _e4270 = phi_11643_;
                                    if _e4270 {
                                        phi_14646_ = 1f;
                                        break;
                                    }
                                    let _e4273 = _e4215.xy;
                                    let _e4275 = global.member_23;
                                    let _e4276 = _e4275.zw;
                                    let _e4279 = global.member_25[3u];
                                    let _e4281 = (_e4273 + (_e4249.xy * _e4276));
                                    let _e4283 = global.member_22;
                                    let _e4284 = _e4283.xy;
                                    let _e4285 = (_e4284 * 0.5f);
                                    let _e4286 = (_e4273 + _e4285);
                                    let _e4288 = ((_e4273 + _e4276) - _e4285);
                                    let _e4293 = vec4<f32>(_e4286.x, _e4286.y, _e4288.x, _e4288.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4297 = global.member_25[2u];
                                            let _e4298 = i32(_e4297);
                                            if (_e4298 > 0i) {
                                                let _e4303 = global.member_10[3u];
                                                let _e4311 = (fract((52.982918f * fract(dot((_e4102 + vec2((5.588238f * _e4303))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_14645_ = vec2<f32>(cos(_e4311), sin(_e4311));
                                                phi_14643_ = 0f;
                                                phi_14642_ = 0f;
                                                phi_14641_ = 0i;
                                                loop {
                                                    let _e4318 = phi_14645_;
                                                    let _e4320 = phi_14643_;
                                                    let _e4322 = phi_14642_;
                                                    let _e4324 = phi_14641_;
                                                    local_89 = _e4322;
                                                    local_90 = _e4320;
                                                    if (_e4324 < _e4298) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4328 = ((f32(_e4324) + 0.5f) * (1f / f32(_e4298)));
                                                        let _e4332 = (1f - (0.5f * _e4328));
                                                        let _e4337 = clamp((_e4281 + ((_e4318 * sqrt(_e4328)) * (_e4284 * _e4279))), _e4293.xy, _e4293.zw);
                                                        let _e4342 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4337.x, _e4337.y, _e4249.z).xy, _e4249.z);
                                                        phi_14645_ = vec2<f32>(((_e4318.x * -0.7373688f) - (_e4318.y * 0.6754903f)), ((_e4318.x * 0.6754903f) + (_e4318.y * -0.7373688f)));
                                                        phi_14643_ = (_e4320 + _e4332);
                                                        phi_14642_ = (_e4322 + (_e4332 * _e4342));
                                                        phi_14641_ = (_e4324 + 1i);
                                                    }
                                                }
                                                let _e4357 = local_89;
                                                let _e4359 = local_90;
                                                phi_14644_ = (_e4357 / _e4359);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4364 = global.member_22[2u];
                                                    let _e4365 = i32(_e4364);
                                                    if (_e4365 <= 0i) {
                                                        let _e4369 = clamp(_e4281, _e4293.xy, _e4293.zw);
                                                        let _e4374 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4369.x, _e4369.y, _e4249.z).xy, _e4249.z);
                                                        phi_14640_ = _e4374;
                                                        break;
                                                    }
                                                    let _e4376 = ((_e4281 / _e4284) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4377 = floor(_e4376);
                                                    let _e4378 = (_e4376 - _e4377);
                                                    let _e4380 = (_e4365 == 1i);
                                                    if _e4380 {
                                                        let _e4381 = (_e4378 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e4381);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e4381);
                                                        let _e4387 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e4378) / _e4387) - vec2<f32>(1f, 1f));
                                                        let _e4391 = local_2[1i];
                                                        local_3[1i] = ((_e4378 / _e4391) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4395 = (_e4378 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e4395);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e4395);
                                                        let _e4403 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e4378 * 2f)) / _e4403) - vec2<f32>(2f, 2f));
                                                        let _e4408 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e4378) / _e4408);
                                                        let _e4411 = local_2[2i];
                                                        local_3[2i] = ((_e4378 / _e4411) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4416 = select(3i, 2i, _e4380);
                                                    phi_14633_ = 0f;
                                                    phi_14630_ = 0i;
                                                    loop {
                                                        let _e4418 = phi_14633_;
                                                        let _e4420 = phi_14630_;
                                                        local_91 = _e4418;
                                                        if (_e4420 < _e4416) {
                                                            phi_14639_ = _e4418;
                                                            phi_14636_ = 0i;
                                                            loop {
                                                                let _e4423 = phi_14639_;
                                                                let _e4425 = phi_14636_;
                                                                local_107 = _e4423;
                                                                if (_e4425 < _e4416) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4429 = local_3[_e4425][0u];
                                                                    let _e4432 = local_3[_e4420][1u];
                                                                    let _e4438 = clamp((_e4284 * ((_e4377 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4429, _e4432))), _e4293.xy, _e4293.zw);
                                                                    let _e4441 = local_2[_e4425][0u];
                                                                    let _e4444 = local_2[_e4420][1u];
                                                                    let _e4450 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4438.x, _e4438.y, _e4249.z).xy, _e4249.z);
                                                                    phi_14639_ = (_e4423 + ((_e4441 * _e4444) * _e4450));
                                                                    phi_14636_ = (_e4425 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5233 = local_107;
                                                            phi_14633_ = _e5233;
                                                            phi_14630_ = (_e4420 + 1i);
                                                        }
                                                    }
                                                    let _e4456 = local_91;
                                                    phi_14640_ = (_e4456 * select(0.0069444445f, 0.0625f, _e4380));
                                                    break;
                                                }
                                            }
                                            let _e4459 = phi_14640_;
                                            phi_14644_ = _e4459;
                                            break;
                                        }
                                    }
                                    let _e4461 = phi_14644_;
                                    phi_14646_ = _e4461;
                                    break;
                                }
                                let _e4462 = (_e4171 - _e4211);
                                let _e4465 = global.member_21[3u];
                                if (_e4462 >= u32(_e4465)) {
                                    phi_14646_ = 1f;
                                    break;
                                }
                                let _e4470 = global.member_27[_e4462];
                                let _e4473 = global.member_28[_e4462];
                                let _e4475 = _e4470.xyz;
                                let _e4478 = (_e4470.w * length((_e1278 - _e4475)));
                                let _e4481 = global.member_25[0u];
                                let _e4487 = global.member_25[1u];
                                let _e4491 = (((_e1278 + (_e1285 * (_e4478 * _e4481))) + (_e4185 * (_e4478 * _e4487))) - _e4475);
                                let _e4492 = abs(_e4491);
                                let _e4495 = (_e4492.x >= _e4492.y);
                                phi_11715_ = _e4495;
                                if _e4495 {
                                    phi_11715_ = (_e4492.x >= _e4492.z);
                                }
                                let _e4499 = phi_11715_;
                                if _e4499 {
                                    phi_14612_ = select(1i, 0i, (_e4491.x > 0f));
                                    phi_14610_ = _e4492.x;
                                } else {
                                    let _e4504 = (_e4492.y >= _e4492.z);
                                    if _e4504 {
                                        phi_14613_ = select(3i, 2i, (_e4491.y > 0f));
                                    } else {
                                        phi_14613_ = select(5i, 4i, (_e4491.z > 0f));
                                    }
                                    let _e4512 = phi_14613_;
                                    phi_14612_ = _e4512;
                                    phi_14610_ = select(_e4492.z, _e4492.y, _e4504);
                                }
                                let _e4515 = phi_14612_;
                                let _e4517 = phi_14610_;
                                if (_e4517 <= 0f) {
                                    phi_14646_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4520 = local_4[_e4515];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4523 = local_5[_e4515];
                                let _e4528 = global.member_24[2u];
                                let _e4531 = (vec2<f32>(dot(_e4491, _e4520), dot(_e4491, _e4523)) / vec2((_e4517 * _e4528)));
                                let _e4535 = (_e4473.z + (_e4473.w / _e4517));
                                if (_e4535 > 1f) {
                                    phi_14646_ = 1f;
                                    break;
                                }
                                let _e4550 = global.member_24;
                                let _e4551 = _e4550.xy;
                                let _e4553 = (_e4473.xy + (vec2<f32>(f32((_e4515 - (i32(floor((f32(_e4515) / f32(3i)))) * 3i))), f32((_e4515 / 3i))) * _e4551));
                                let _e4563 = global.member_25[3u];
                                let _e4565 = (_e4553 + (vec2<f32>((0.5f + (0.5f * _e4531.x)), (0.5f - (0.5f * _e4531.y))) * _e4551));
                                let _e4567 = global.member_22;
                                let _e4568 = _e4567.xy;
                                let _e4569 = (_e4568 * 0.5f);
                                let _e4570 = (_e4553 + _e4569);
                                let _e4572 = ((_e4553 + _e4551) - _e4569);
                                let _e4577 = vec4<f32>(_e4570.x, _e4570.y, _e4572.x, _e4572.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4581 = global.member_25[2u];
                                        let _e4582 = i32(_e4581);
                                        if (_e4582 > 0i) {
                                            let _e4587 = global.member_10[3u];
                                            let _e4595 = (fract((52.982918f * fract(dot((_e4102 + vec2((5.588238f * _e4587))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_14629_ = vec2<f32>(cos(_e4595), sin(_e4595));
                                            phi_14627_ = 0f;
                                            phi_14626_ = 0f;
                                            phi_14625_ = 0i;
                                            loop {
                                                let _e4602 = phi_14629_;
                                                let _e4604 = phi_14627_;
                                                let _e4606 = phi_14626_;
                                                let _e4608 = phi_14625_;
                                                local_92 = _e4606;
                                                local_93 = _e4604;
                                                if (_e4608 < _e4582) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4612 = ((f32(_e4608) + 0.5f) * (1f / f32(_e4582)));
                                                    let _e4616 = (1f - (0.5f * _e4612));
                                                    let _e4621 = clamp((_e4565 + ((_e4602 * sqrt(_e4612)) * (_e4568 * _e4563))), _e4577.xy, _e4577.zw);
                                                    let _e4626 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4621.x, _e4621.y, _e4535).xy, _e4535);
                                                    phi_14629_ = vec2<f32>(((_e4602.x * -0.7373688f) - (_e4602.y * 0.6754903f)), ((_e4602.x * 0.6754903f) + (_e4602.y * -0.7373688f)));
                                                    phi_14627_ = (_e4604 + _e4616);
                                                    phi_14626_ = (_e4606 + (_e4616 * _e4626));
                                                    phi_14625_ = (_e4608 + 1i);
                                                }
                                            }
                                            let _e4641 = local_92;
                                            let _e4643 = local_93;
                                            phi_14628_ = (_e4641 / _e4643);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4648 = global.member_22[2u];
                                                let _e4649 = i32(_e4648);
                                                if (_e4649 <= 0i) {
                                                    let _e4653 = clamp(_e4565, _e4577.xy, _e4577.zw);
                                                    let _e4658 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4653.x, _e4653.y, _e4535).xy, _e4535);
                                                    phi_14624_ = _e4658;
                                                    break;
                                                }
                                                let _e4660 = ((_e4565 / _e4568) + vec2<f32>(0.5f, 0.5f));
                                                let _e4661 = floor(_e4660);
                                                let _e4662 = (_e4660 - _e4661);
                                                let _e4664 = (_e4649 == 1i);
                                                if _e4664 {
                                                    let _e4665 = (_e4662 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e4665);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e4665);
                                                    let _e4671 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e4662) / _e4671) - vec2<f32>(1f, 1f));
                                                    let _e4675 = local[1i];
                                                    local_1[1i] = ((_e4662 / _e4675) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4679 = (_e4662 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4679);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4679);
                                                    let _e4687 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e4662 * 2f)) / _e4687) - vec2<f32>(2f, 2f));
                                                    let _e4692 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e4662) / _e4692);
                                                    let _e4695 = local[2i];
                                                    local_1[2i] = ((_e4662 / _e4695) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4700 = select(3i, 2i, _e4664);
                                                phi_14617_ = 0f;
                                                phi_14614_ = 0i;
                                                loop {
                                                    let _e4702 = phi_14617_;
                                                    let _e4704 = phi_14614_;
                                                    local_94 = _e4702;
                                                    if (_e4704 < _e4700) {
                                                        phi_14623_ = _e4702;
                                                        phi_14620_ = 0i;
                                                        loop {
                                                            let _e4707 = phi_14623_;
                                                            let _e4709 = phi_14620_;
                                                            local_108 = _e4707;
                                                            if (_e4709 < _e4700) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4713 = local_1[_e4709][0u];
                                                                let _e4716 = local_1[_e4704][1u];
                                                                let _e4722 = clamp((_e4568 * ((_e4661 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4713, _e4716))), _e4577.xy, _e4577.zw);
                                                                let _e4725 = local[_e4709][0u];
                                                                let _e4728 = local[_e4704][1u];
                                                                let _e4734 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4722.x, _e4722.y, _e4535).xy, _e4535);
                                                                phi_14623_ = (_e4707 + ((_e4725 * _e4728) * _e4734));
                                                                phi_14620_ = (_e4709 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5252 = local_108;
                                                        phi_14617_ = _e5252;
                                                        phi_14614_ = (_e4704 + 1i);
                                                    }
                                                }
                                                let _e4740 = local_94;
                                                phi_14624_ = (_e4740 * select(0.0069444445f, 0.0625f, _e4664));
                                                break;
                                            }
                                        }
                                        let _e4743 = phi_14624_;
                                        phi_14628_ = _e4743;
                                        break;
                                    }
                                }
                                let _e4745 = phi_14628_;
                                phi_14646_ = _e4745;
                                break;
                            }
                        }
                        let _e4747 = phi_14646_;
                        phi_14756_ = (_e4206 * _e4747);
                    }
                    let _e4750 = phi_14756_;
                    let _e4752 = normalize((_e4185 + _e1280));
                    let _e4754 = clamp(dot(_e1270, _e4185), 0f, 1f);
                    let _e4756 = clamp(dot(_e1270, _e4752), 0f, 1f);
                    let _e4762 = (_e3202 + (_e3239 * pow((1f - clamp(dot(_e1280, _e4752), 0f, 1f)), 5f)));
                    let _e4765 = (((_e4756 * _e4756) * _e3244) + 1f);
                    local_106 = (_e4153 + (((((vec3<f32>(1f, 1f, 1f) - _e4762) * _e3200) + ((_e4762 * ((_e3242 / ((3.1415927f * _e4765) * _e4765)) * (0.5f / max(((_e4754 * _e3254) + (_e3234 * sqrt((((_e4754 * _e4754) * _e3251) + _e3242)))), 0.00001f)))) * 3.1415927f)) * _e4754) * _e4750));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5219 = local_106;
                    phi_14758_ = _e5219;
                    phi_14609_ = (_e4155 + bitcast<u32>(1i));
                }
            }
            let _e5263 = local_109;
            phi_14954_ = _e5263;
        }
        let _e4790 = phi_14954_;
        phi_14950_ = _e4790;
    }
    let _e4792 = phi_14950_;
    let _e4795 = global_10.member_1[1u];
    let _e4799 = global_10.member_5;
    let _e4801 = textureSample(global_33, global_7, _e292);
    let _e4804 = global_30;
    let _e4809 = global_32[2u];
    let _e4813 = -(length(_e1279));
    let _e4816 = global.member_7[3u];
    let _e4822 = global.member_9[3u];
    phi_15018_ = (1f - exp((_e4813 * _e4816)));
    if (_e4822 != 0f) {
        let _e4826 = (_e4822 * (_e1278 - _e1277).y);
        if (abs(_e4826) < 0.0001f) {
            phi_15015_ = (1f - (0.5f * _e4826));
        } else {
            phi_15015_ = ((1f - exp(min(-(_e4826), 60f))) / _e4826);
        }
        let _e4837 = phi_15015_;
        let _e4841 = global.member_6[1u];
        let _e4844 = global.member_6[3u];
        phi_15018_ = (1f - exp(((_e4813 * (_e4816 * exp(min((-(_e4822) * (_e4841 - _e4844)), 30f)))) * _e4837)));
    }
    let _e4855 = phi_15018_;
    let _e4857 = global.member_7;
    let _e4860 = mix((mix(_e4792, _e2065, vec3(_e4795)) + (((_e4799.xyz * _e4801.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4804.yzw)) * _e4809)), _e4857.xyz, vec3(_e4855));
    let _e4863 = global.member_33[3u];
    phi_15019_ = _e4860;
    if (_e4863 > 0.5f) {
        phi_15019_ = (_e4860 / (vec3<f32>(1f, 1f, 1f) + _e4860));
    }
    let _e4868 = phi_15019_;
    global_34 = vec4<f32>(_e4868.x, _e4868.y, _e4868.z, (_e469 * _e474));
    let _e4873 = global_36;
    let _e4874 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4874.w <= 0f) {
                phi_15172_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_15172_ = (((_e4874.xy / vec2(_e4874.w)) - (_e4873.xy / vec2(_e4873.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4888 = phi_15172_;
    global_35 = _e4888;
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
