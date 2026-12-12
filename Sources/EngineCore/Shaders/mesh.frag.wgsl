// Generated from mesh.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 401b6751a101c8ca
// glsl-fnv1a64: 508e69670ad04374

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
    var phi_13114_: vec2<f32>;
    var phi_13115_: vec2<f32>;
    var phi_13116_: vec2<f32>;
    var phi_13117_: vec2<f32>;
    var phi_13118_: vec2<f32>;
    var phi_13119_: vec2<f32>;
    var phi_13120_: vec2<f32>;
    var phi_13121_: vec2<f32>;
    var phi_13122_: vec2<f32>;
    var phi_13123_: vec4<f32>;
    var phi_13124_: vec4<f32>;
    var phi_13125_: vec4<f32>;
    var phi_13296_: vec4<f32>;
    var phi_13274_: vec2<f32>;
    var phi_13247_: vec4<f32>;
    var phi_13227_: vec2<f32>;
    var phi_13202_: vec4<f32>;
    var phi_13183_: vec2<f32>;
    var phi_13164_: vec3<f32>;
    var phi_13144_: vec3<f32>;
    var phi_13126_: vec4<f32>;
    var phi_13129_: vec3<f32>;
    var phi_13127_: f32;
    var local_22: vec3<f32>;
    var phi_14164_: vec2<f32>;
    var phi_14090_: f32;
    var phi_13501_: vec3<f32>;
    var phi_13132_: vec3<f32>;
    var phi_13159_: vec3<f32>;
    var phi_13973_: vec4<f32>;
    var phi_13141_: vec3<f32>;
    var phi_13133_: vec3<f32>;
    var phi_13214_: vec2<f32>;
    var phi_13215_: vec3<f32>;
    var phi_13265_: vec3<f32>;
    var phi_13258_: vec2<f32>;
    var phi_13259_: vec3<f32>;
    var phi_13314_: vec3<f32>;
    var phi_13307_: vec2<f32>;
    var phi_13308_: vec3<f32>;
    var phi_13315_: vec3<f32>;
    var phi_13135_: vec2<f32>;
    var phi_13136_: vec3<f32>;
    var phi_13321_: vec3<f32>;
    var phi_13320_: vec3<f32>;
    var phi_13319_: vec3<f32>;
    var phi_13316_: f32;
    var phi_4053_: bool;
    var phi_13431_: vec3<f32>;
    var phi_13322_: i32;
    var phi_6643_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_13324_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6833_: bool;
    var phi_6840_: bool;
    var phi_6847_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_13341_: vec2<f32>;
    var phi_13339_: f32;
    var phi_13338_: f32;
    var phi_13337_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_13329_: f32;
    var phi_13326_: i32;
    var phi_13335_: f32;
    var phi_13332_: i32;
    var local_33: f32;
    var phi_13336_: f32;
    var phi_13340_: f32;
    var phi_13342_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_13353_: f32;
    var phi_7319_: bool;
    var phi_7326_: bool;
    var phi_7333_: bool;
    var local_38: f32;
    var phi_13371_: vec2<f32>;
    var phi_13369_: f32;
    var phi_13368_: f32;
    var phi_13367_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_13359_: f32;
    var phi_13356_: i32;
    var phi_13365_: f32;
    var phi_13362_: i32;
    var local_41: f32;
    var phi_13366_: f32;
    var phi_13370_: f32;
    var phi_13372_: f32;
    var phi_13398_: f32;
    var phi_13395_: vec3<f32>;
    var phi_13397_: f32;
    var phi_13394_: vec3<f32>;
    var phi_13400_: vec3<f32>;
    var phi_13399_: f32;
    var local_42: f32;
    var local_43: f32;
    var phi_13460_: f32;
    var phi_13459_: f32;
    var phi_13458_: f32;
    var phi_13457_: i32;
    var phi_13467_: f32;
    var phi_13475_: f32;
    var phi_13471_: f32;
    var phi_13466_: f32;
    var phi_13462_: i32;
    var phi_15148_: f32;
    var phi_7822_: bool;
    var phi_7830_: bool;
    var local_44: f32;
    var phi_15152_: f32;
    var phi_15160_: f32;
    var phi_15159_: f32;
    var phi_15157_: f32;
    var phi_15149_: f32;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_13461_: f32;
    var phi_13480_: f32;
    var phi_14284_: f32;
    var phi_14283_: f32;
    var phi_14231_: vec3<f32>;
    var phi_13813_: vec4<f32>;
    var phi_13917_: vec4<f32>;
    var phi_13918_: vec4<f32>;
    var phi_13919_: vec4<f32>;
    var phi_13920_: f32;
    var phi_13945_: vec4<f32>;
    var phi_13957_: vec4<f32>;
    var phi_13958_: vec4<f32>;
    var phi_13959_: vec4<f32>;
    var phi_14027_: f32;
    var phi_14386_: f32;
    var phi_14769_: vec3<f32>;
    var phi_14768_: i32;
    var local_49: vec3<f32>;
    var phi_14770_: vec3<f32>;
    var phi_14785_: f32;
    var phi_14782_: vec3<f32>;
    var phi_14779_: f32;
    var phi_14778_: f32;
    var phi_14777_: i32;
    var phi_15208_: f32;
    var phi_15205_: vec3<f32>;
    var phi_15206_: f32;
    var phi_15203_: vec3<f32>;
    var phi_15194_: f32;
    var phi_15189_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var local_56: vec3<f32>;
    var local_57: f32;
    var local_58: f32;
    var phi_14870_: f32;
    var phi_14851_: vec3<f32>;
    var phi_14842_: f32;
    var phi_14819_: bool;
    var phi_14890_: vec3<f32>;
    var phi_14891_: vec3<f32>;
    var phi_14919_: vec3<f32>;
    var phi_14920_: vec3<f32>;
    var phi_14916_: u32;
    var phi_8944_: bool;
    var phi_8951_: bool;
    var phi_8958_: bool;
    var phi_8965_: bool;
    var phi_15023_: vec2<f32>;
    var phi_15021_: f32;
    var phi_15020_: f32;
    var phi_15019_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_15011_: f32;
    var phi_15008_: i32;
    var phi_15017_: f32;
    var phi_15014_: i32;
    var local_61: f32;
    var phi_15018_: f32;
    var phi_15022_: f32;
    var phi_9037_: bool;
    var phi_14991_: i32;
    var phi_14990_: i32;
    var phi_14988_: f32;
    var phi_15007_: vec2<f32>;
    var phi_15005_: f32;
    var phi_15004_: f32;
    var phi_15003_: i32;
    var local_62: f32;
    var local_63: f32;
    var phi_14995_: f32;
    var phi_14992_: i32;
    var phi_15001_: f32;
    var phi_14998_: i32;
    var local_64: f32;
    var phi_15002_: f32;
    var phi_15006_: f32;
    var phi_15024_: f32;
    var phi_15103_: vec3<f32>;
    var phi_14918_: vec3<f32>;
    var phi_14057_: vec4<f32>;
    var phi_14071_: vec4<f32>;
    var phi_14072_: vec4<f32>;
    var phi_14073_: vec4<f32>;
    var phi_14240_: f32;
    var phi_14222_: f32;
    var phi_14268_: vec3<f32>;
    var phi_14267_: vec3<f32>;
    var phi_14272_: f32;
    var phi_14271_: f32;
    var phi_14400_: vec3<f32>;
    var phi_14304_: vec3<f32>;
    var phi_14303_: i32;
    var local_65: vec3<f32>;
    var phi_14307_: i32;
    var phi_14308_: i32;
    var phi_14314_: i32;
    var phi_14315_: i32;
    var phi_14358_: vec3<f32>;
    var phi_14346_: vec2<f32>;
    var phi_14322_: vec3<f32>;
    var phi_4604_: bool;
    var phi_14342_: f32;
    var phi_14341_: vec3<f32>;
    var phi_14340_: i32;
    var local_66: vec3<f32>;
    var local_67: f32;
    var phi_14343_: vec3<f32>;
    var phi_14367_: vec3<f32>;
    var phi_14420_: vec3<f32>;
    var phi_14415_: vec3<f32>;
    var phi_14413_: vec2<f32>;
    var phi_14411_: f32;
    var phi_14408_: vec3<f32>;
    var phi_14406_: vec3<f32>;
    var phi_14405_: f32;
    var phi_14404_: f32;
    var phi_14403_: i32;
    var phi_14425_: vec3<f32>;
    var phi_15174_: vec3<f32>;
    var phi_15180_: f32;
    var phi_15177_: vec3<f32>;
    var phi_15186_: vec3<f32>;
    var phi_15184_: vec3<f32>;
    var phi_15182_: vec2<f32>;
    var phi_15185_: vec3<f32>;
    var phi_15183_: vec3<f32>;
    var phi_15181_: vec2<f32>;
    var phi_15178_: f32;
    var phi_15175_: vec3<f32>;
    var phi_15171_: vec3<f32>;
    var phi_15166_: f32;
    var phi_15161_: f32;
    var local_68: f32;
    var local_69: f32;
    var local_70: f32;
    var local_71: vec3<f32>;
    var local_72: vec3<f32>;
    var local_73: vec3<f32>;
    var phi_14495_: vec3<f32>;
    var local_74: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: vec3<f32>;
    var local_78: f32;
    var local_79: f32;
    var local_80: vec2<f32>;
    var local_81: vec3<f32>;
    var phi_14416_: vec3<f32>;
    var local_82: vec2<f32>;
    var local_83: vec3<f32>;
    var phi_14421_: vec3<f32>;
    var local_84: f32;
    var local_85: f32;
    var local_86: vec2<f32>;
    var phi_14496_: f32;
    var phi_14486_: vec3<f32>;
    var phi_14477_: vec3<f32>;
    var phi_14468_: f32;
    var phi_14460_: vec3<f32>;
    var phi_14453_: vec3<f32>;
    var phi_14446_: vec2<f32>;
    var phi_14445_: bool;
    var phi_14506_: vec3<f32>;
    var phi_14507_: vec3<f32>;
    var local_87: bool;
    var phi_14546_: vec3<f32>;
    var local_88: i32;
    var phi_14547_: vec3<f32>;
    var phi_14726_: vec3<f32>;
    var phi_14725_: vec3<f32>;
    var phi_14576_: u32;
    var phi_11590_: bool;
    var phi_11597_: bool;
    var phi_11604_: bool;
    var phi_11611_: bool;
    var phi_14612_: vec2<f32>;
    var phi_14610_: f32;
    var phi_14609_: f32;
    var phi_14608_: i32;
    var local_89: f32;
    var local_90: f32;
    var phi_14600_: f32;
    var phi_14597_: i32;
    var phi_14606_: f32;
    var phi_14603_: i32;
    var local_91: f32;
    var phi_14607_: f32;
    var phi_14611_: f32;
    var phi_11683_: bool;
    var phi_14580_: i32;
    var phi_14579_: i32;
    var phi_14577_: f32;
    var phi_14596_: vec2<f32>;
    var phi_14594_: f32;
    var phi_14593_: f32;
    var phi_14592_: i32;
    var local_92: f32;
    var local_93: f32;
    var phi_14584_: f32;
    var phi_14581_: i32;
    var phi_14590_: f32;
    var phi_14587_: i32;
    var local_94: f32;
    var phi_14591_: f32;
    var phi_14595_: f32;
    var phi_14613_: f32;
    var phi_14723_: vec3<f32>;
    var phi_14921_: vec3<f32>;
    var phi_14917_: vec3<f32>;
    var phi_14982_: f32;
    var phi_14985_: f32;
    var phi_14986_: vec3<f32>;
    var phi_14987_: vec2<f32>;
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
            phi_13114_ = _e320.yz;
        } else {
            phi_13114_ = vec2<f32>(_e320.z, -(_e320.y));
        }
        let _e337 = phi_13114_;
        let _e338 = (_e337 + _e327);
        let _e339 = (_e297 > 1.5f);
        if _e339 {
            phi_13115_ = _e320.zx;
        } else {
            phi_13115_ = _e320.xz;
        }
        let _e343 = phi_13115_;
        let _e344 = (_e343 + _e327);
        if _e330 {
            phi_13116_ = _e320.yx;
        } else {
            phi_13116_ = vec2<f32>(_e320.x, -(_e320.y));
        }
        let _e351 = phi_13116_;
        let _e352 = (_e351 + _e327);
        if _e330 {
            phi_13117_ = _e322.yz;
        } else {
            phi_13117_ = vec2<f32>(_e322.z, -(_e322.y));
        }
        let _e359 = phi_13117_;
        if _e330 {
            phi_13118_ = _e324.yz;
        } else {
            phi_13118_ = vec2<f32>(_e324.z, -(_e324.y));
        }
        let _e366 = phi_13118_;
        let _e371 = vec4<f32>(_e359.x, _e359.y, _e366.x, _e366.y);
        if _e339 {
            phi_13119_ = _e322.zx;
        } else {
            phi_13119_ = _e322.xz;
        }
        let _e375 = phi_13119_;
        if _e339 {
            phi_13120_ = _e324.zx;
        } else {
            phi_13120_ = _e324.xz;
        }
        let _e379 = phi_13120_;
        let _e384 = vec4<f32>(_e375.x, _e375.y, _e379.x, _e379.y);
        if _e330 {
            phi_13121_ = _e322.yx;
        } else {
            phi_13121_ = vec2<f32>(_e322.x, -(_e322.y));
        }
        let _e391 = phi_13121_;
        if _e330 {
            phi_13122_ = _e324.yx;
        } else {
            phi_13122_ = vec2<f32>(_e324.x, -(_e324.y));
        }
        let _e398 = phi_13122_;
        let _e403 = vec4<f32>(_e391.x, _e391.y, _e398.x, _e398.y);
        phi_13123_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e318.x > 0f) {
            let _e408 = textureSampleGrad(global_26, global_7, _e338, _e371.xy, _e371.zw);
            phi_13123_ = (_e408 * _e318.x);
        }
        let _e411 = phi_13123_;
        phi_13124_ = _e411;
        if (_e318.y > 0f) {
            let _e416 = textureSampleGrad(global_26, global_7, _e344, _e384.xy, _e384.zw);
            phi_13124_ = (_e411 + (_e416 * _e318.y));
        }
        let _e420 = phi_13124_;
        phi_13125_ = _e420;
        if (_e318.z > 0f) {
            let _e425 = textureSampleGrad(global_26, global_7, _e352, _e403.xy, _e403.zw);
            phi_13125_ = (_e420 + (_e425 * _e318.z));
        }
        let _e429 = phi_13125_;
        phi_13296_ = _e403;
        phi_13274_ = _e352;
        phi_13247_ = _e384;
        phi_13227_ = _e344;
        phi_13202_ = _e371;
        phi_13183_ = _e338;
        phi_13164_ = _e318;
        phi_13144_ = _e306;
        phi_13126_ = _e429;
    } else {
        let _e430 = textureSample(global_26, global_7, _e290);
        phi_13296_ = vec4<f32>();
        phi_13274_ = vec2<f32>();
        phi_13247_ = vec4<f32>();
        phi_13227_ = vec2<f32>();
        phi_13202_ = vec4<f32>();
        phi_13183_ = vec2<f32>();
        phi_13164_ = vec3<f32>();
        phi_13144_ = vec3<f32>();
        phi_13126_ = _e430;
    }
    let _e432 = phi_13296_;
    let _e434 = phi_13274_;
    let _e436 = phi_13247_;
    let _e438 = phi_13227_;
    let _e440 = phi_13202_;
    let _e442 = phi_13183_;
    let _e444 = phi_13164_;
    let _e446 = phi_13144_;
    let _e448 = phi_13126_;
    let _e449 = global_27;
    let _e450 = _e449.xyz;
    let _e452 = global_10.member;
    let _e455 = _e448.xyz;
    let _e456 = ((_e450 * _e452.xyz) * _e455);
    let _e458 = global_27[3u];
    let _e461 = global_10.member[3u];
    let _e467 = global_10.member_1[0u];
    phi_13129_ = _e456;
    if (_e467 > 0.5f) {
        let _e469 = global_19;
        let _e472 = floor((_e469.xz * vec2<f32>(0.5f, 0.5f)));
        let _e476 = abs((_e472.x + _e472.y));
        phi_13129_ = (_e456 * select(0.75f, 1f, ((_e476 - (floor((_e476 / 2f)) * 2f)) < 0.5f)));
    }
    let _e485 = phi_13129_;
    let _e488 = global_10.member_3[3u];
    phi_14164_ = vec2<f32>(0f, 0f);
    phi_14090_ = 0f;
    phi_13501_ = _e485;
    if (_e488 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e493 = global_10.member_2[3u];
                let _e495 = vec4<f32>(_e493, _e488, 0f, 0f).xyy;
                let _e497 = floor((_e495 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e499 = (_e495 - (_e497 * 65536f));
                let _e501 = floor((_e499 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e503 = (_e499 - (_e501 * 256f));
                let _e515 = (_e497.y - 128f);
                let _e522 = (floor((_e515 * 0.03125f)) * 0.33333334f);
                let _e526 = global_11;
                let _e527 = normalize(_e526);
                let _e528 = global_12;
                let _e529 = _e528.xyz;
                let _e530 = dot(_e527, _e529);
                let _e536 = ((_e530 / max(length((_e529 - (_e527 * _e530))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e503.x, _e501.x, _e497.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_95 = (vec2<f32>(_e503.y, _e501.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e536) < -2f) {
                    phi_13127_ = 0f;
                    break;
                }
                let _e539 = global_13;
                let _e540 = (_e539 * (4f * exp2(((_e515 - (floor((_e515 / 32f)) * 32f)) * 0.33333334f))));
                let _e541 = floor(_e540);
                let _e542 = (_e540 - _e541);
                let _e546 = ((_e542 * _e542) * (vec3<f32>(3f, 3f, 3f) - (_e542 * 2f)));
                let _e548 = bitcast<vec3<u32>>(vec3<i32>(_e541));
                let _e557 = ((((_e548.x * 1597334677u) ^ (_e548.y * 3812015801u)) ^ (_e548.z * 2798796415u)) * 1597334677u);
                let _e566 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(1f, 0f, 0f))));
                let _e575 = ((((_e566.x * 1597334677u) ^ (_e566.y * 3812015801u)) ^ (_e566.z * 2798796415u)) * 1597334677u);
                let _e586 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(0f, 1f, 0f))));
                let _e595 = ((((_e586.x * 1597334677u) ^ (_e586.y * 3812015801u)) ^ (_e586.z * 2798796415u)) * 1597334677u);
                let _e604 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(1f, 1f, 0f))));
                let _e613 = ((((_e604.x * 1597334677u) ^ (_e604.y * 3812015801u)) ^ (_e604.z * 2798796415u)) * 1597334677u);
                let _e625 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(0f, 0f, 1f))));
                let _e634 = ((((_e625.x * 1597334677u) ^ (_e625.y * 3812015801u)) ^ (_e625.z * 2798796415u)) * 1597334677u);
                let _e643 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(1f, 0f, 1f))));
                let _e652 = ((((_e643.x * 1597334677u) ^ (_e643.y * 3812015801u)) ^ (_e643.z * 2798796415u)) * 1597334677u);
                let _e662 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(0f, 1f, 1f))));
                let _e671 = ((((_e662.x * 1597334677u) ^ (_e662.y * 3812015801u)) ^ (_e662.z * 2798796415u)) * 1597334677u);
                let _e680 = bitcast<vec3<u32>>(vec3<i32>((_e541 + vec3<f32>(1f, 1f, 1f))));
                let _e689 = ((((_e680.x * 1597334677u) ^ (_e680.y * 3812015801u)) ^ (_e680.z * 2798796415u)) * 1597334677u);
                let _e702 = ((_e540 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e703 = floor(_e702);
                let _e704 = (_e702 - _e703);
                let _e708 = ((_e704 * _e704) * (vec3<f32>(3f, 3f, 3f) - (_e704 * 2f)));
                let _e710 = bitcast<vec3<u32>>(vec3<i32>(_e703));
                let _e719 = ((((_e710.x * 1597334677u) ^ (_e710.y * 3812015801u)) ^ (_e710.z * 2798796415u)) * 1597334677u);
                let _e728 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 0f, 0f))));
                let _e737 = ((((_e728.x * 1597334677u) ^ (_e728.y * 3812015801u)) ^ (_e728.z * 2798796415u)) * 1597334677u);
                let _e748 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(0f, 1f, 0f))));
                let _e757 = ((((_e748.x * 1597334677u) ^ (_e748.y * 3812015801u)) ^ (_e748.z * 2798796415u)) * 1597334677u);
                let _e766 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 1f, 0f))));
                let _e775 = ((((_e766.x * 1597334677u) ^ (_e766.y * 3812015801u)) ^ (_e766.z * 2798796415u)) * 1597334677u);
                let _e787 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(0f, 0f, 1f))));
                let _e796 = ((((_e787.x * 1597334677u) ^ (_e787.y * 3812015801u)) ^ (_e787.z * 2798796415u)) * 1597334677u);
                let _e805 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 0f, 1f))));
                let _e814 = ((((_e805.x * 1597334677u) ^ (_e805.y * 3812015801u)) ^ (_e805.z * 2798796415u)) * 1597334677u);
                let _e824 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(0f, 1f, 1f))));
                let _e833 = ((((_e824.x * 1597334677u) ^ (_e824.y * 3812015801u)) ^ (_e824.z * 2798796415u)) * 1597334677u);
                let _e842 = bitcast<vec3<u32>>(vec3<i32>((_e703 + vec3<f32>(1f, 1f, 1f))));
                let _e851 = ((((_e842.x * 1597334677u) ^ (_e842.y * 3812015801u)) ^ (_e842.z * 2798796415u)) * 1597334677u);
                let _e864 = mix(0.45f, 0.05f, _e522);
                phi_13127_ = smoothstep(-(_e864), _e864, ((_e536 + -24.45f) + ((((mix(mix(mix((f32(((_e557 ^ (_e557 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e575 ^ (_e575 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e546.x), mix((f32(((_e595 ^ (_e595 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e613 ^ (_e613 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e546.x), _e546.y), mix(mix((f32(((_e634 ^ (_e634 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e652 ^ (_e652 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e546.x), mix((f32(((_e671 ^ (_e671 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e689 ^ (_e689 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e546.x), _e546.y), _e546.z) * 0.65f) + (mix(mix(mix((f32(((_e719 ^ (_e719 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e737 ^ (_e737 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), mix((f32(((_e757 ^ (_e757 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e775 ^ (_e775 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), _e708.y), mix(mix((f32(((_e796 ^ (_e796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e814 ^ (_e814 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), mix((f32(((_e833 ^ (_e833 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e851 ^ (_e851 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e708.x), _e708.y), _e708.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e522))));
                break;
            }
        }
        let _e873 = phi_13127_;
        let _e875 = local_22;
        let _e4895 = local_95;
        phi_14164_ = _e4895;
        phi_14090_ = _e873;
        phi_13501_ = mix(_e485, ((_e450 * _e875) * mix(vec3<f32>(1f, 1f, 1f), (_e455 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e873));
    }
    let _e883 = phi_14164_;
    let _e885 = phi_14090_;
    let _e887 = phi_13501_;
    let _e888 = global_11;
    let _e889 = normalize(_e888);
    let _e892 = global_10.member_6[3u];
    let _e893 = (_e892 < -0.5f);
    phi_13973_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_13141_ = _e446;
    phi_13133_ = _e889;
    if _e893 {
        let _e894 = textureSample(global_24, global_7, _e276);
        let _e895 = global_12;
        let _e896 = _e895.xyz;
        let _e899 = (_e896 - (_e889 * dot(_e889, _e896)));
        phi_13132_ = _e889;
        if (dot(_e899, _e899) > 0.000000000001f) {
            let _e902 = normalize(_e899);
            let _e905 = global_12[3u];
            phi_13132_ = normalize((((_e902 * ((_e894.x * 2f) - 1f)) + ((cross(_e889, _e902) * select(1f, -1f, (_e905 < 0f))) * ((_e894.y * 2f) - 1f))) + (_e889 * ((_e894.z * 2f) - 1f))));
        }
        let _e925 = phi_13132_;
        phi_13159_ = _e446;
        if _e294 {
            let _e926 = global_14;
            let _e927 = global_15;
            let _e928 = global_16;
            phi_13159_ = normalize((transpose(mat3x3<f32>(_e926, _e927, _e928)) * _e925));
        }
        let _e934 = phi_13159_;
        phi_13973_ = _e894;
        phi_13141_ = _e934;
        phi_13133_ = _e925;
    }
    let _e936 = phi_13973_;
    let _e938 = phi_13141_;
    let _e940 = phi_13133_;
    let _e943 = global_10.member_6[1u];
    let _e944 = (_e943 > 0.5f);
    if (_e944 && _e294) {
        let _e948 = global_10.member_7[1u];
        let _e951 = ((_e948 > 0.5f) && (_e948 < 1.5f));
        let _e953 = sign((_e938 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_13265_ = vec3<f32>(0f, 0f, 0f);
        if (_e444.x > 0f) {
            let _e956 = vec3(_e951);
            let _e957 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e956);
            let _e958 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e956);
            let _e960 = vec3<f32>(_e953.x, 0f, 0f);
            let _e963 = textureSampleGrad(global_17, global_7, _e442, _e440.xy, _e440.zw);
            let _e966 = global_10.member_6[2u];
            if (_e966 > 0.5f) {
                if (_e966 > 1.5f) {
                    phi_13214_ = _e963.xw;
                } else {
                    phi_13214_ = _e963.xy;
                }
                let _e972 = phi_13214_;
                let _e974 = ((_e972 * 2f) - vec2<f32>(1f, 1f));
                phi_13215_ = vec3<f32>(_e974.x, _e974.y, sqrt(clamp((1f - dot(_e974, _e974)), 0f, 1f)));
            } else {
                phi_13215_ = ((_e963.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e986 = phi_13215_;
            let _e989 = global_10.member_4[2u];
            let _e991 = (_e986.xy * _e989);
            let _e996 = vec3<f32>(_e991.x, _e986.y, _e986.z);
            let _e1006 = (vec3<f32>(dot(_e938, _e957), dot(_e938, _e958), dot(_e938, _e960)) + vec3<f32>(0f, 0f, 1f));
            let _e1007 = (vec3<f32>(_e996.x, _e991.y, _e996.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1013 = (((_e1006 * dot(_e1006, _e1007)) / vec3(_e1006.z)) - _e1007);
            phi_13265_ = ((((_e957 * _e1013.x) + (_e958 * _e1013.y)) + (_e960 * _e1013.z)) * _e444.x);
        }
        let _e1024 = phi_13265_;
        phi_13314_ = _e1024;
        if (_e444.y > 0f) {
            let _e1028 = vec3((_e948 > 1.5f));
            let _e1029 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1028);
            let _e1030 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1028);
            let _e1032 = vec3<f32>(0f, _e953.y, 0f);
            let _e1035 = textureSampleGrad(global_17, global_7, _e438, _e436.xy, _e436.zw);
            let _e1038 = global_10.member_6[2u];
            if (_e1038 > 0.5f) {
                if (_e1038 > 1.5f) {
                    phi_13258_ = _e1035.xw;
                } else {
                    phi_13258_ = _e1035.xy;
                }
                let _e1044 = phi_13258_;
                let _e1046 = ((_e1044 * 2f) - vec2<f32>(1f, 1f));
                phi_13259_ = vec3<f32>(_e1046.x, _e1046.y, sqrt(clamp((1f - dot(_e1046, _e1046)), 0f, 1f)));
            } else {
                phi_13259_ = ((_e1035.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1058 = phi_13259_;
            let _e1061 = global_10.member_4[2u];
            let _e1063 = (_e1058.xy * _e1061);
            let _e1068 = vec3<f32>(_e1063.x, _e1058.y, _e1058.z);
            let _e1078 = (vec3<f32>(dot(_e938, _e1029), dot(_e938, _e1030), dot(_e938, _e1032)) + vec3<f32>(0f, 0f, 1f));
            let _e1079 = (vec3<f32>(_e1068.x, _e1063.y, _e1068.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1085 = (((_e1078 * dot(_e1078, _e1079)) / vec3(_e1078.z)) - _e1079);
            phi_13314_ = (_e1024 + ((((_e1029 * _e1085.x) + (_e1030 * _e1085.y)) + (_e1032 * _e1085.z)) * _e444.y));
        }
        let _e1097 = phi_13314_;
        phi_13315_ = _e1097;
        if (_e444.z > 0f) {
            let _e1100 = vec3(_e951);
            let _e1101 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1100);
            let _e1102 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1100);
            let _e1104 = vec3<f32>(0f, 0f, _e953.z);
            let _e1107 = textureSampleGrad(global_17, global_7, _e434, _e432.xy, _e432.zw);
            let _e1110 = global_10.member_6[2u];
            if (_e1110 > 0.5f) {
                if (_e1110 > 1.5f) {
                    phi_13307_ = _e1107.xw;
                } else {
                    phi_13307_ = _e1107.xy;
                }
                let _e1116 = phi_13307_;
                let _e1118 = ((_e1116 * 2f) - vec2<f32>(1f, 1f));
                phi_13308_ = vec3<f32>(_e1118.x, _e1118.y, sqrt(clamp((1f - dot(_e1118, _e1118)), 0f, 1f)));
            } else {
                phi_13308_ = ((_e1107.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1130 = phi_13308_;
            let _e1133 = global_10.member_4[2u];
            let _e1135 = (_e1130.xy * _e1133);
            let _e1140 = vec3<f32>(_e1135.x, _e1130.y, _e1130.z);
            let _e1150 = (vec3<f32>(dot(_e938, _e1101), dot(_e938, _e1102), dot(_e938, _e1104)) + vec3<f32>(0f, 0f, 1f));
            let _e1151 = (vec3<f32>(_e1140.x, _e1135.y, _e1140.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1157 = (((_e1150 * dot(_e1150, _e1151)) / vec3(_e1150.z)) - _e1151);
            phi_13315_ = (_e1097 + ((((_e1101 * _e1157.x) + (_e1102 * _e1157.y)) + (_e1104 * _e1157.z)) * _e444.z));
        }
        let _e1169 = phi_13315_;
        let _e1170 = global_14;
        let _e1171 = global_15;
        let _e1172 = global_16;
        let _e1175 = cross(_e1170, _e1171);
        phi_13319_ = normalize(((mat3x3<f32>(cross(_e1171, _e1172), cross(_e1172, _e1170), _e1175) * _e1169) * select(1f, -1f, (dot(_e1175, _e1172) < 0f))));
    } else {
        phi_13320_ = _e940;
        if _e944 {
            let _e1183 = global_12;
            let _e1184 = _e1183.xyz;
            let _e1187 = (_e1184 - (_e940 * dot(_e940, _e1184)));
            phi_13321_ = _e940;
            if (dot(_e1187, _e1187) > 0.000000000001f) {
                let _e1190 = normalize(_e1187);
                let _e1193 = global_12[3u];
                let _e1197 = textureSample(global_17, global_7, _e290);
                let _e1200 = global_10.member_6[2u];
                if (_e1200 > 0.5f) {
                    if (_e1200 > 1.5f) {
                        phi_13135_ = _e1197.xw;
                    } else {
                        phi_13135_ = _e1197.xy;
                    }
                    let _e1206 = phi_13135_;
                    let _e1208 = ((_e1206 * 2f) - vec2<f32>(1f, 1f));
                    phi_13136_ = vec3<f32>(_e1208.x, _e1208.y, sqrt(clamp((1f - dot(_e1208, _e1208)), 0f, 1f)));
                } else {
                    phi_13136_ = ((_e1197.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1220 = phi_13136_;
                let _e1223 = global_10.member_4[2u];
                let _e1225 = (_e1220.xy * _e1223);
                phi_13321_ = normalize((((_e1190 * _e1225.x) + ((cross(_e940, _e1190) * select(1f, -1f, (_e1193 < 0f))) * _e1225.y)) + (_e940 * _e1220.z)));
            }
            let _e1236 = phi_13321_;
            phi_13320_ = _e1236;
        }
        let _e1238 = phi_13320_;
        phi_13319_ = _e1238;
    }
    let _e1240 = phi_13319_;
    let _e1243 = global_10.member_5[3u];
    let _e1244 = (_e1243 > 0.5f);
    if _e1244 {
        let _e1247 = global_10.member_1[2u];
        phi_13316_ = clamp(_e1247, 0f, 1f);
    } else {
        phi_13316_ = 0f;
    }
    let _e1250 = phi_13316_;
    phi_4053_ = _e1244;
    if _e1244 {
        let _e1251 = global_28;
        phi_4053_ = !(_e1251);
    }
    let _e1254 = phi_4053_;
    phi_13431_ = _e1240;
    if (_e1254 && (_e1250 <= 0f)) {
        phi_13431_ = -(_e1240);
    }
    let _e1259 = phi_13431_;
    let _e1261 = global.member_4;
    let _e1263 = normalize(_e1261.xyz);
    let _e1265 = global.member_6;
    let _e1266 = _e1265.xyz;
    let _e1267 = global_19;
    let _e1268 = (_e1266 - _e1267);
    let _e1269 = normalize(_e1268);
    let _e1271 = normalize((_e1263 + _e1269));
    let _e1272 = global_28;
    let _e1274 = (_e889 * select(-1f, 1f, _e1272));
    let _e1276 = global_29[0u];
    let _e1277 = (_e1276 > 0.5f);
    let _e1280 = global.member_5[3u];
    phi_14283_ = 1f;
    phi_14231_ = _e887;
    if ((_e1280 > 0.5f) && _e1277) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1286 = global.member_21[0u];
                let _e1287 = i32(_e1286);
                let _e1289 = global.member_20;
                let _e1294 = global.member_20[3u];
                let _e1295 = (dot(_e1289.xyz, _e1267) + _e1294);
                phi_13322_ = 0i;
                local_42 = _e1295;
                local_43 = _e1295;
                local_44 = _e1295;
                loop {
                    let _e1297 = phi_13322_;
                    local_23 = _e1297;
                    local_24 = _e1297;
                    local_25 = _e1297;
                    local_26 = _e1297;
                    local_27 = _e1297;
                    local_28 = _e1297;
                    local_29 = _e1297;
                    local_34 = _e1297;
                    local_35 = _e1297;
                    local_36 = _e1297;
                    let _e1299 = (_e1297 < (_e1287 - 1i));
                    phi_6643_ = _e1299;
                    if _e1299 {
                        let _e1302 = global.member_16[_e1297];
                        phi_6643_ = (_e1295 > _e1302);
                    }
                    let _e1305 = phi_6643_;
                    if _e1305 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_13322_ = (_e1297 + 1i);
                    }
                }
                let _e1309 = local_23;
                let _e1311 = global.member_16[_e1309];
                if (_e1295 > _e1311) {
                    phi_13400_ = vec3<f32>(1f, 1f, 1f);
                    phi_13399_ = 1f;
                    break;
                }
                let _e1313 = dot(_e1274, _e1263);
                let _e1317 = sqrt(max((1f - (_e1313 * _e1313)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1321 = global.member_25[2u];
                        let _e1322 = (_e1321 <= 0f);
                        local_30 = _e1321;
                        local_37 = _e1322;
                        local_38 = _e1321;
                        if _e1322 {
                            let _e1325 = global.member_22[2u];
                            phi_13324_ = _e1325;
                            break;
                        }
                        let _e1328 = global.member_14[0i];
                        let _e1331 = local_24;
                        let _e1333 = global.member_14[_e1331];
                        let _e1353 = global.member_25[3u];
                        phi_13324_ = max((_e1353 * (length(vec3<f32>(_e1333[0].x, _e1333[1].x, _e1333[2].x)) / length(vec3<f32>(_e1328[0].x, _e1328[1].x, _e1328[2].x)))), min(_e1353, 1f));
                        break;
                    }
                }
                let _e1358 = phi_13324_;
                let _e1361 = local_25;
                let _e1363 = global.member_18[_e1361];
                let _e1368 = (_e1267 + (_e1274 * (_e1363 * (1f + (_e1358 * _e1317)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1372 = local_26;
                        let _e1374 = global.member_14[_e1372];
                        let _e1379 = (_e1374 * vec4<f32>(_e1368.x, _e1368.y, _e1368.z, 1f));
                        let _e1381 = (_e1379.x < 0f);
                        phi_6833_ = _e1381;
                        if !(_e1381) {
                            phi_6833_ = (_e1379.x > 1f);
                        }
                        let _e1385 = phi_6833_;
                        phi_6840_ = _e1385;
                        if !(_e1385) {
                            phi_6840_ = (_e1379.y < 0f);
                        }
                        let _e1390 = phi_6840_;
                        phi_6847_ = _e1390;
                        if !(_e1390) {
                            phi_6847_ = (_e1379.y > 1f);
                        }
                        let _e1395 = phi_6847_;
                        if _e1395 {
                            phi_13342_ = 1f;
                            break;
                        }
                        let _e1397 = local_27;
                        let _e1401 = local_28;
                        let _e1407 = global.member_23;
                        let _e1408 = _e1407.xy;
                        let _e1409 = (vec2<f32>(f32((_e1397 & 1i)), f32((_e1401 >> bitcast<u32>(1i)))) * _e1408);
                        let _e1414 = local_29;
                        let _e1416 = global.member_19[_e1414];
                        let _e1417 = (min(_e1379.z, 1f) - _e1416);
                        let _e1420 = (_e1409 + (_e1379.xy * _e1408));
                        let _e1422 = global.member_22;
                        let _e1423 = _e1422.xy;
                        let _e1424 = (_e1423 * 0.5f);
                        let _e1425 = (_e1409 + _e1424);
                        let _e1427 = ((_e1409 + _e1408) - _e1424);
                        let _e1432 = vec4<f32>(_e1425.x, _e1425.y, _e1427.x, _e1427.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1435 = local_30;
                                let _e1436 = i32(_e1435);
                                if (_e1436 > 0i) {
                                    let _e1439 = global_3;
                                    let _e1443 = global.member_10[3u];
                                    let _e1451 = (fract((52.982918f * fract(dot((_e1439.xy + vec2((5.588238f * _e1443))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_13341_ = vec2<f32>(cos(_e1451), sin(_e1451));
                                    phi_13339_ = 0f;
                                    phi_13338_ = 0f;
                                    phi_13337_ = 0i;
                                    loop {
                                        let _e1458 = phi_13341_;
                                        let _e1460 = phi_13339_;
                                        let _e1462 = phi_13338_;
                                        let _e1464 = phi_13337_;
                                        local_31 = _e1462;
                                        local_32 = _e1460;
                                        if (_e1464 < _e1436) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1468 = ((f32(_e1464) + 0.5f) * (1f / f32(_e1436)));
                                            let _e1472 = (1f - (0.5f * _e1468));
                                            let _e1477 = clamp((_e1420 + ((_e1458 * sqrt(_e1468)) * (_e1423 * _e1358))), _e1432.xy, _e1432.zw);
                                            let _e1482 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1477.x, _e1477.y, _e1417).xy, _e1417);
                                            phi_13341_ = vec2<f32>(((_e1458.x * -0.7373688f) - (_e1458.y * 0.6754903f)), ((_e1458.x * 0.6754903f) + (_e1458.y * -0.7373688f)));
                                            phi_13339_ = (_e1460 + _e1472);
                                            phi_13338_ = (_e1462 + (_e1472 * _e1482));
                                            phi_13337_ = (_e1464 + 1i);
                                        }
                                    }
                                    let _e1497 = local_31;
                                    let _e1499 = local_32;
                                    phi_13340_ = (_e1497 / _e1499);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1504 = global.member_22[2u];
                                        let _e1505 = i32(_e1504);
                                        if (_e1505 <= 0i) {
                                            let _e1509 = clamp(_e1420, _e1432.xy, _e1432.zw);
                                            let _e1514 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1509.x, _e1509.y, _e1417).xy, _e1417);
                                            phi_13336_ = _e1514;
                                            break;
                                        }
                                        let _e1516 = ((_e1420 / _e1423) + vec2<f32>(0.5f, 0.5f));
                                        let _e1517 = floor(_e1516);
                                        let _e1518 = (_e1516 - _e1517);
                                        let _e1520 = (_e1505 == 1i);
                                        if _e1520 {
                                            let _e1521 = (_e1518 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1521);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1521);
                                            let _e1527 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1518) / _e1527) - vec2<f32>(1f, 1f));
                                            let _e1531 = local_18[1i];
                                            local_19[1i] = ((_e1518 / _e1531) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1535 = (_e1518 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1535);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1535);
                                            let _e1543 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1518 * 2f)) / _e1543) - vec2<f32>(2f, 2f));
                                            let _e1548 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1518) / _e1548);
                                            let _e1551 = local_18[2i];
                                            local_19[2i] = ((_e1518 / _e1551) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1556 = select(3i, 2i, _e1520);
                                        phi_13329_ = 0f;
                                        phi_13326_ = 0i;
                                        loop {
                                            let _e1558 = phi_13329_;
                                            let _e1560 = phi_13326_;
                                            local_33 = _e1558;
                                            if (_e1560 < _e1556) {
                                                phi_13335_ = _e1558;
                                                phi_13332_ = 0i;
                                                loop {
                                                    let _e1563 = phi_13335_;
                                                    let _e1565 = phi_13332_;
                                                    local_96 = _e1563;
                                                    if (_e1565 < _e1556) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1569 = local_19[_e1565][0u];
                                                        let _e1572 = local_19[_e1560][1u];
                                                        let _e1578 = clamp((_e1423 * ((_e1517 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1569, _e1572))), _e1432.xy, _e1432.zw);
                                                        let _e1581 = local_18[_e1565][0u];
                                                        let _e1584 = local_18[_e1560][1u];
                                                        let _e1590 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1578.x, _e1578.y, _e1417).xy, _e1417);
                                                        phi_13335_ = (_e1563 + ((_e1581 * _e1584) * _e1590));
                                                        phi_13332_ = (_e1565 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4942 = local_96;
                                                phi_13329_ = _e4942;
                                                phi_13326_ = (_e1560 + 1i);
                                            }
                                        }
                                        let _e1596 = local_33;
                                        phi_13336_ = (_e1596 * select(0.0069444445f, 0.0625f, _e1520));
                                        break;
                                    }
                                }
                                let _e1599 = phi_13336_;
                                phi_13340_ = _e1599;
                                break;
                            }
                        }
                        let _e1601 = phi_13340_;
                        phi_13342_ = _e1601;
                        break;
                    }
                }
                let _e1603 = phi_13342_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1605 = local_34;
                let _e1607 = local_20[_e1605];
                let _e1610 = local_35;
                let _e1612 = global.member_17[_e1610];
                phi_13397_ = _e1603;
                phi_13394_ = _e1607;
                if (_e1295 > _e1612) {
                    let _e1616 = ((_e1295 - _e1612) / (_e1311 - _e1612));
                    let _e1618 = local_36;
                    let _e1619 = (_e1618 + 1i);
                    if (_e1619 < _e1287) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1623 = local_37;
                                if _e1623 {
                                    let _e1626 = global.member_22[2u];
                                    phi_13353_ = _e1626;
                                    break;
                                }
                                let _e1629 = global.member_14[0i];
                                let _e1632 = global.member_14[_e1619];
                                let _e1652 = global.member_25[3u];
                                phi_13353_ = max((_e1652 * (length(vec3<f32>(_e1632[0].x, _e1632[1].x, _e1632[2].x)) / length(vec3<f32>(_e1629[0].x, _e1629[1].x, _e1629[2].x)))), min(_e1652, 1f));
                                break;
                            }
                        }
                        let _e1657 = phi_13353_;
                        let _e1660 = global.member_18[_e1619];
                        let _e1665 = (_e1267 + (_e1274 * (_e1660 * (1f + (_e1657 * _e1317)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1669 = global.member_14[_e1619];
                                let _e1674 = (_e1669 * vec4<f32>(_e1665.x, _e1665.y, _e1665.z, 1f));
                                let _e1676 = (_e1674.x < 0f);
                                phi_7319_ = _e1676;
                                if !(_e1676) {
                                    phi_7319_ = (_e1674.x > 1f);
                                }
                                let _e1680 = phi_7319_;
                                phi_7326_ = _e1680;
                                if !(_e1680) {
                                    phi_7326_ = (_e1674.y < 0f);
                                }
                                let _e1685 = phi_7326_;
                                phi_7333_ = _e1685;
                                if !(_e1685) {
                                    phi_7333_ = (_e1674.y > 1f);
                                }
                                let _e1690 = phi_7333_;
                                if _e1690 {
                                    phi_13372_ = 1f;
                                    break;
                                }
                                let _e1698 = global.member_23;
                                let _e1699 = _e1698.xy;
                                let _e1700 = (vec2<f32>(f32((_e1619 & 1i)), f32((_e1619 >> bitcast<u32>(1i)))) * _e1699);
                                let _e1705 = global.member_19[_e1619];
                                let _e1706 = (min(_e1674.z, 1f) - _e1705);
                                let _e1709 = (_e1700 + (_e1674.xy * _e1699));
                                let _e1711 = global.member_22;
                                let _e1712 = _e1711.xy;
                                let _e1713 = (_e1712 * 0.5f);
                                let _e1714 = (_e1700 + _e1713);
                                let _e1716 = ((_e1700 + _e1699) - _e1713);
                                let _e1721 = vec4<f32>(_e1714.x, _e1714.y, _e1716.x, _e1716.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1724 = local_38;
                                        let _e1725 = i32(_e1724);
                                        if (_e1725 > 0i) {
                                            let _e1728 = global_3;
                                            let _e1732 = global.member_10[3u];
                                            let _e1740 = (fract((52.982918f * fract(dot((_e1728.xy + vec2((5.588238f * _e1732))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_13371_ = vec2<f32>(cos(_e1740), sin(_e1740));
                                            phi_13369_ = 0f;
                                            phi_13368_ = 0f;
                                            phi_13367_ = 0i;
                                            loop {
                                                let _e1747 = phi_13371_;
                                                let _e1749 = phi_13369_;
                                                let _e1751 = phi_13368_;
                                                let _e1753 = phi_13367_;
                                                local_39 = _e1751;
                                                local_40 = _e1749;
                                                if (_e1753 < _e1725) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1757 = ((f32(_e1753) + 0.5f) * (1f / f32(_e1725)));
                                                    let _e1761 = (1f - (0.5f * _e1757));
                                                    let _e1766 = clamp((_e1709 + ((_e1747 * sqrt(_e1757)) * (_e1712 * _e1657))), _e1721.xy, _e1721.zw);
                                                    let _e1771 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1766.x, _e1766.y, _e1706).xy, _e1706);
                                                    phi_13371_ = vec2<f32>(((_e1747.x * -0.7373688f) - (_e1747.y * 0.6754903f)), ((_e1747.x * 0.6754903f) + (_e1747.y * -0.7373688f)));
                                                    phi_13369_ = (_e1749 + _e1761);
                                                    phi_13368_ = (_e1751 + (_e1761 * _e1771));
                                                    phi_13367_ = (_e1753 + 1i);
                                                }
                                            }
                                            let _e1786 = local_39;
                                            let _e1788 = local_40;
                                            phi_13370_ = (_e1786 / _e1788);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1793 = global.member_22[2u];
                                                let _e1794 = i32(_e1793);
                                                if (_e1794 <= 0i) {
                                                    let _e1798 = clamp(_e1709, _e1721.xy, _e1721.zw);
                                                    let _e1803 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1798.x, _e1798.y, _e1706).xy, _e1706);
                                                    phi_13366_ = _e1803;
                                                    break;
                                                }
                                                let _e1805 = ((_e1709 / _e1712) + vec2<f32>(0.5f, 0.5f));
                                                let _e1806 = floor(_e1805);
                                                let _e1807 = (_e1805 - _e1806);
                                                let _e1809 = (_e1794 == 1i);
                                                if _e1809 {
                                                    let _e1810 = (_e1807 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1810);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1810);
                                                    let _e1816 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1807) / _e1816) - vec2<f32>(1f, 1f));
                                                    let _e1820 = local_16[1i];
                                                    local_17[1i] = ((_e1807 / _e1820) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1824 = (_e1807 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1824);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1824);
                                                    let _e1832 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1807 * 2f)) / _e1832) - vec2<f32>(2f, 2f));
                                                    let _e1837 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1807) / _e1837);
                                                    let _e1840 = local_16[2i];
                                                    local_17[2i] = ((_e1807 / _e1840) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1845 = select(3i, 2i, _e1809);
                                                phi_13359_ = 0f;
                                                phi_13356_ = 0i;
                                                loop {
                                                    let _e1847 = phi_13359_;
                                                    let _e1849 = phi_13356_;
                                                    local_41 = _e1847;
                                                    if (_e1849 < _e1845) {
                                                        phi_13365_ = _e1847;
                                                        phi_13362_ = 0i;
                                                        loop {
                                                            let _e1852 = phi_13365_;
                                                            let _e1854 = phi_13362_;
                                                            local_97 = _e1852;
                                                            if (_e1854 < _e1845) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1858 = local_17[_e1854][0u];
                                                                let _e1861 = local_17[_e1849][1u];
                                                                let _e1867 = clamp((_e1712 * ((_e1806 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1858, _e1861))), _e1721.xy, _e1721.zw);
                                                                let _e1870 = local_16[_e1854][0u];
                                                                let _e1873 = local_16[_e1849][1u];
                                                                let _e1879 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1867.x, _e1867.y, _e1706).xy, _e1706);
                                                                phi_13365_ = (_e1852 + ((_e1870 * _e1873) * _e1879));
                                                                phi_13362_ = (_e1854 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4967 = local_97;
                                                        phi_13359_ = _e4967;
                                                        phi_13356_ = (_e1849 + 1i);
                                                    }
                                                }
                                                let _e1885 = local_41;
                                                phi_13366_ = (_e1885 * select(0.0069444445f, 0.0625f, _e1809));
                                                break;
                                            }
                                        }
                                        let _e1888 = phi_13366_;
                                        phi_13370_ = _e1888;
                                        break;
                                    }
                                }
                                let _e1890 = phi_13370_;
                                phi_13372_ = _e1890;
                                break;
                            }
                        }
                        let _e1892 = phi_13372_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1895 = local_21[_e1619];
                        phi_13398_ = mix(_e1603, _e1892, _e1616);
                        phi_13395_ = mix(_e1607, _e1895, vec3(_e1616));
                    } else {
                        phi_13398_ = mix(_e1603, 1f, _e1616);
                        phi_13395_ = _e1607;
                    }
                    let _e1900 = phi_13398_;
                    let _e1902 = phi_13395_;
                    phi_13397_ = _e1900;
                    phi_13394_ = _e1902;
                }
                let _e1904 = phi_13397_;
                let _e1906 = phi_13394_;
                let _e1909 = global.member_22[3u];
                phi_13400_ = select(vec3<f32>(1f, 1f, 1f), _e1906, vec3((_e1909 > 0.5f)));
                phi_13399_ = _e1904;
                break;
            }
        }
        let _e1914 = phi_13400_;
        let _e1916 = phi_13399_;
        phi_14284_ = _e1916;
        if (_e1916 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1920 = smoothstep(0f, 0.05f, dot(_e1259, _e1263));
                    let _e1923 = global.member_21[1u];
                    if ((_e1923 < 0.5f) || (_e1920 <= 0f)) {
                        phi_13480_ = 1f;
                        break;
                    }
                    let _e1929 = global.member_24[3u];
                    let _e1930 = i32(_e1929);
                    let _e1931 = global_3;
                    let _e1933 = vec2<i32>(_e1931.xy);
                    let _e1943 = i32(_e1923);
                    let _e1945 = local_42;
                    let _e1949 = local_43;
                    phi_13460_ = 0f;
                    phi_13459_ = 255f;
                    phi_13458_ = 0f;
                    phi_13457_ = -1i;
                    phi_13467_ = (0.1f * _e1949);
                    loop {
                        let _e1952 = phi_13460_;
                        let _e1954 = phi_13459_;
                        let _e1956 = phi_13458_;
                        let _e1958 = phi_13457_;
                        let _e1960 = phi_13467_;
                        local_45 = _e1956;
                        local_46 = _e1956;
                        local_47 = _e1952;
                        local_48 = _e1954;
                        if (_e1958 <= 1i) {
                            phi_13475_ = _e1956;
                            phi_13471_ = _e1952;
                            phi_13466_ = _e1960;
                            phi_13462_ = -1i;
                            phi_15148_ = _e1954;
                            loop {
                                let _e1963 = phi_13475_;
                                let _e1965 = phi_13471_;
                                let _e1967 = phi_13466_;
                                let _e1969 = phi_13462_;
                                let _e1971 = phi_15148_;
                                local_98 = _e1965;
                                local_99 = _e1971;
                                local_100 = _e1963;
                                local_101 = _e1967;
                                if (_e1969 <= 1i) {
                                    let _e1974 = ((_e1933 >> bitcast<vec2<u32>>(vec2(_e1930))) + vec2<i32>(_e1969, _e1958));
                                    let _e1976 = (_e1974.x < 0i);
                                    phi_7822_ = _e1976;
                                    if !(_e1976) {
                                        phi_7822_ = (_e1974.y < 0i);
                                    }
                                    let _e1981 = phi_7822_;
                                    phi_7830_ = _e1981;
                                    if !(_e1981) {
                                        phi_7830_ = (_e1974.x >= _e1943);
                                    }
                                    let _e1985 = phi_7830_;
                                    if _e1985 {
                                        phi_15160_ = _e1963;
                                        phi_15159_ = _e1965;
                                        phi_15157_ = _e1967;
                                        phi_15149_ = _e1971;
                                        continue;
                                    }
                                    let _e1990 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1933) / vec2(f32((1i << bitcast<u32>(_e1930))))) - vec2<f32>(_e1974)))), vec2<f32>(0f, 0f));
                                    let _e1993 = (_e1990.x * _e1990.y);
                                    let _e1999 = global_4.member[((_e1974.y * _e1943) + _e1974.x)];
                                    let _e2003 = local_44;
                                    let _e2005 = abs((bitcast<f32>((_e1999 & 4294967040u)) - _e2003));
                                    let _e2006 = (_e2005 < _e1967);
                                    phi_15152_ = _e1971;
                                    if _e2006 {
                                        phi_15152_ = f32((_e1999 & 255u));
                                    }
                                    let _e2010 = phi_15152_;
                                    let _e2011 = select(_e1967, _e2005, _e2006);
                                    if ((_e1993 <= 0f) || (_e2005 > ((0.005f * _e1945) + 0.001f))) {
                                        phi_15160_ = _e1963;
                                        phi_15159_ = _e1965;
                                        phi_15157_ = _e2011;
                                        phi_15149_ = _e2010;
                                        continue;
                                    }
                                    phi_15160_ = (_e1963 + _e1993);
                                    phi_15159_ = (_e1965 + (_e1993 * f32((_e1999 & 255u))));
                                    phi_15157_ = _e2011;
                                    phi_15149_ = _e2010;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2021 = phi_15160_;
                                    let _e2023 = phi_15159_;
                                    let _e2025 = phi_15157_;
                                    let _e2027 = phi_15149_;
                                    phi_13475_ = _e2021;
                                    phi_13471_ = _e2023;
                                    phi_13466_ = _e2025;
                                    phi_13462_ = (_e1969 + 1i);
                                    phi_15148_ = _e2027;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4985 = local_98;
                            phi_13460_ = _e4985;
                            let _e4988 = local_99;
                            phi_13459_ = _e4988;
                            let _e4991 = local_100;
                            phi_13458_ = _e4991;
                            phi_13457_ = (_e1958 + 1i);
                            let _e4995 = local_101;
                            phi_13467_ = _e4995;
                        }
                    }
                    let _e2031 = local_45;
                    if (_e2031 > 0f) {
                        let _e2034 = local_46;
                        let _e2037 = local_47;
                        phi_13461_ = (_e2037 / (255f * _e2034));
                    } else {
                        let _e2040 = local_48;
                        phi_13461_ = (_e2040 * 0.003921569f);
                    }
                    let _e2043 = phi_13461_;
                    phi_13480_ = mix(1f, _e2043, _e1920);
                    break;
                }
            }
            let _e2046 = phi_13480_;
            phi_14284_ = (_e1916 * _e2046);
        }
        let _e2049 = phi_14284_;
        phi_14283_ = _e2049;
        phi_14231_ = (_e887 * _e1914);
    }
    let _e2052 = phi_14283_;
    let _e2054 = phi_14231_;
    let _e2056 = global.member_5;
    let _e2060 = global.member_4[3u];
    let _e2061 = (_e2056.xyz * _e2060);
    let _e2062 = (_e892 > 0.5f);
    if _e2062 {
        phi_13920_ = 1f;
    } else {
        let _e2065 = global_10.member_4[3u];
        if _e294 {
            phi_13813_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e2070 = textureSampleGrad(global_24, global_7, _e442, _e440.xy, _e440.zw);
                phi_13813_ = (_e2070 * _e444.x);
            }
            let _e2073 = phi_13813_;
            phi_13917_ = _e2073;
            if (_e444.y > 0f) {
                let _e2078 = textureSampleGrad(global_24, global_7, _e438, _e436.xy, _e436.zw);
                phi_13917_ = (_e2073 + (_e2078 * _e444.y));
            }
            let _e2082 = phi_13917_;
            phi_13918_ = _e2082;
            if (_e444.z > 0f) {
                let _e2087 = textureSampleGrad(global_24, global_7, _e434, _e432.xy, _e432.zw);
                phi_13918_ = (_e2082 + (_e2087 * _e444.z));
            }
            let _e2091 = phi_13918_;
            phi_13919_ = _e2091;
        } else {
            let _e2092 = textureSample(global_24, global_7, _e290);
            phi_13919_ = _e2092;
        }
        let _e2094 = phi_13919_;
        phi_13920_ = (1f + (_e2065 * (_e2094.x - 1f)));
    }
    let _e2100 = phi_13920_;
    phi_14027_ = _e2100;
    if _e893 {
        let _e2103 = global_10.member_4[3u];
        if _e294 {
            phi_13945_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e2108 = textureSampleGrad(global_30, global_7, _e442, _e440.xy, _e440.zw);
                phi_13945_ = (_e2108 * _e444.x);
            }
            let _e2111 = phi_13945_;
            phi_13957_ = _e2111;
            if (_e444.y > 0f) {
                let _e2116 = textureSampleGrad(global_30, global_7, _e438, _e436.xy, _e436.zw);
                phi_13957_ = (_e2111 + (_e2116 * _e444.y));
            }
            let _e2120 = phi_13957_;
            phi_13958_ = _e2120;
            if (_e444.z > 0f) {
                let _e2125 = textureSampleGrad(global_30, global_7, _e434, _e432.xy, _e432.zw);
                phi_13958_ = (_e2120 + (_e2125 * _e444.z));
            }
            let _e2129 = phi_13958_;
            phi_13959_ = _e2129;
        } else {
            let _e2130 = textureSample(global_30, global_7, _e290);
            phi_13959_ = _e2130;
        }
        let _e2132 = phi_13959_;
        phi_14027_ = ((1f + (_e2103 * (_e2132.x - 1f))) * _e936.w);
    }
    let _e2140 = phi_14027_;
    let _e2142 = global_12[3u];
    let _e2143 = abs(_e2142);
    phi_14386_ = _e2140;
    if (_e2143 > 0f) {
        phi_14386_ = (_e2140 * min(_e2143, 1f));
    }
    let _e2148 = phi_14386_;
    if !(_e1244) {
        let _e2150 = dot(_e1259, _e1263);
        let _e2157 = global_10.member_1[3u];
        let _e2161 = global_10.member_1[2u];
        let _e2168 = global.member_29[0u];
        if (_e2168 > 0.5f) {
            let _e2171 = global.member_29;
            let _e2178 = ((_e2171.z * _e1259.x) - (_e2171.w * _e1259.z));
            let _e2182 = ((_e2171.w * _e1259.x) + (_e2171.z * _e1259.z));
            let _e2186 = (1.092548f * _e2178);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1259.y), (0.488603f * _e2182), (0.488603f * _e2178), (_e2186 * _e1259.y), ((1.092548f * _e1259.y) * _e2182), (0.315392f * (((3f * _e2182) * _e2182) - 1f)), (_e2186 * _e2182), (0.546274f * ((_e2178 * _e2178) - (_e1259.y * _e1259.y))));
            phi_14769_ = vec3<f32>(0f, 0f, 0f);
            phi_14768_ = 0i;
            loop {
                let _e2201 = phi_14769_;
                let _e2203 = phi_14768_;
                local_49 = _e2201;
                if (_e2203 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2207 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2203, 0i)), 0i);
                    let _e2210 = local_15[_e2203];
                    phi_14769_ = (_e2201 + (_e2207.xyz * _e2210));
                    phi_14768_ = (_e2203 + 1i);
                }
            }
            let _e2215 = local_49;
            let _e2219 = global.member_29[1u];
            phi_14770_ = (max(_e2215, vec3<f32>(0f, 0f, 0f)) * _e2219);
        } else {
            let _e2222 = global.member_9;
            let _e2225 = global.member_8;
            let _e2234 = global.member_8[3u];
            phi_14770_ = (mix(_e2222.xyz, _e2225.xyz, vec3(((_e1259.y * 0.5f) + 0.5f))) * _e2234);
        }
        let _e2237 = phi_14770_;
        let _e2243 = ((_e2054 * ((_e2237 * _e2148) + ((_e2061 * max(_e2150, 0f)) * _e2052))) + ((_e2061 * ((pow(max(dot(_e1259, _e1271), 0f), _e2157) * _e2161) * step(0f, _e2150))) * _e2052));
        switch bitcast<i32>(0u) {
            default: {
                let _e2247 = global.member_35[0u];
                if (_e2247 < 0.5f) {
                    phi_14870_ = 1f;
                    phi_14851_ = vec3<f32>(0f, 0f, 0f);
                    phi_14842_ = 1f;
                    phi_14819_ = false;
                    break;
                }
                let _e2249 = i32(_e2247);
                let _e2252 = global.member_35[1u];
                let _e2253 = i32(_e2252);
                let _e2254 = (_e2249 * _e2253);
                let _e2257 = global.member_35[3u];
                let _e2260 = global_3;
                let _e2266 = global.member_35[2u];
                let _e2270 = f32((1i << bitcast<u32>(i32(_e2266))));
                let _e2272 = (vec2<f32>(vec2<i32>(_e2260.xy)) / vec2(_e2270));
                let _e2274 = vec2<i32>(floor(_e2272));
                let _e2276 = (_e2272 - vec2<f32>(_e2274));
                let _e2277 = length(_e1268);
                let _e2280 = fwidth(_e2277);
                phi_14785_ = 0f;
                phi_14782_ = vec3<f32>(0f, 0f, 0f);
                phi_14779_ = 0f;
                phi_14778_ = 0f;
                phi_14777_ = 0i;
                loop {
                    let _e2285 = phi_14785_;
                    let _e2287 = phi_14782_;
                    let _e2289 = phi_14779_;
                    let _e2291 = phi_14778_;
                    let _e2293 = phi_14777_;
                    local_50 = _e2291;
                    local_51 = _e2291;
                    local_52 = _e2289;
                    local_53 = _e2291;
                    local_54 = _e2291;
                    local_55 = _e2291;
                    local_56 = _e2287;
                    local_57 = _e2285;
                    local_58 = _e2291;
                    if (_e2293 < 4i) {
                        let _e2298 = vec2<i32>((_e2293 & 1i), (_e2293 >> bitcast<u32>(1i)));
                        let _e2303 = min((_e2274 + _e2298), vec2<i32>((_e2249 - 1i), (_e2253 - 1i)));
                        let _e2307 = ((_e2303.y * _e2249) + _e2303.x);
                        let _e2310 = global_5.member[_e2307];
                        if (abs((bitcast<f32>((_e2310 & 4294967040u)) - _e2277)) > (((0.01f * _e2277) + 0.01f) + ((1.5f * _e2280) * _e2270))) {
                            phi_15206_ = _e2285;
                            phi_15203_ = _e2287;
                            phi_15194_ = _e2289;
                            phi_15189_ = _e2291;
                            continue;
                        }
                        let _e2318 = mix((vec2<f32>(1f, 1f) - _e2276), _e2276, vec2<f32>(_e2298));
                        let _e2322 = max((_e2318.x * _e2318.y), 0.01f);
                        phi_15208_ = _e2285;
                        phi_15205_ = _e2287;
                        if ((i32((_e2257 + 0.5f)) & 2i) != 0i) {
                            let _e2334 = global_5.member[((2i * _e2254) + _e2307)];
                            let _e2359 = global_5.member[((3i * _e2254) + _e2307)];
                            phi_15208_ = (_e2285 + (_e2322 * bitcast<f32>(_e2359)));
                            phi_15205_ = (_e2287 + ((vec3<f32>(f32((_e2334 & 511u)), f32(((_e2334 >> bitcast<u32>(9i)) & 511u)), f32(((_e2334 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2334 >> bitcast<u32>(27i))) - 24i)))) * _e2322));
                        }
                        let _e2364 = phi_15208_;
                        let _e2366 = phi_15205_;
                        phi_15206_ = _e2364;
                        phi_15203_ = _e2366;
                        phi_15194_ = (_e2289 + (_e2322 * f32((_e2310 & 255u))));
                        phi_15189_ = (_e2291 + _e2322);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2368 = phi_15206_;
                        let _e2370 = phi_15203_;
                        let _e2372 = phi_15194_;
                        let _e2374 = phi_15189_;
                        phi_14785_ = _e2368;
                        phi_14782_ = _e2370;
                        phi_14779_ = _e2372;
                        phi_14778_ = _e2374;
                        phi_14777_ = (_e2293 + 1i);
                    }
                }
                let _e2377 = local_50;
                if (_e2377 < 0.0001f) {
                    phi_14870_ = 1f;
                    phi_14851_ = vec3<f32>(0f, 0f, 0f);
                    phi_14842_ = 1f;
                    phi_14819_ = false;
                    break;
                }
                let _e2380 = local_51;
                let _e2383 = local_52;
                let _e2386 = local_53;
                let _e2388 = local_54;
                let _e2390 = local_55;
                let _e2393 = local_56;
                let _e2396 = local_57;
                let _e2398 = local_58;
                phi_14870_ = (_e2383 / (255f * _e2380));
                phi_14851_ = (_e2393 / vec3<f32>(_e2386, _e2388, _e2390));
                phi_14842_ = (_e2396 / _e2398);
                phi_14819_ = true;
                break;
            }
        }
        let _e2401 = phi_14870_;
        let _e2403 = phi_14851_;
        let _e2405 = phi_14842_;
        let _e2407 = phi_14819_;
        phi_14919_ = _e2243;
        if _e2407 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2411 = global.member_35[3u];
                    let _e2413 = i32((_e2411 + 0.5f));
                    if ((_e2413 & 1i) != 0i) {
                        phi_14890_ = max(vec3(_e2401), (((((((_e2054 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e2401) + ((_e2054 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e2401) + ((_e2054 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e2401));
                    } else {
                        phi_14890_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e2430 = phi_14890_;
                    let _e2431 = (_e2237 * _e2430);
                    if ((_e2413 & 2i) == 0i) {
                        phi_14891_ = _e2431;
                        break;
                    }
                    let _e2438 = global.member_36[1u];
                    phi_14891_ = mix(_e2431, (_e2403 + (_e2431 * _e2405)), vec3(_e2438));
                    break;
                }
            }
            let _e2442 = phi_14891_;
            phi_14919_ = (_e2243 + ((_e2054 * (_e2442 - _e2237)) * _e2148));
        }
        let _e2448 = phi_14919_;
        let _e2451 = global.member_13[3u];
        phi_14918_ = _e2448;
        if (_e2451 > 0.5f) {
            let _e2454 = global.member_11;
            let _e2459 = global.member_11[3u];
            let _e2461 = global_3;
            let _e2462 = _e2461.xy;
            let _e2464 = global.member_12;
            let _e2469 = global.member_13;
            let _e2472 = clamp(floor((_e2462 * _e2464.xy)), vec2<f32>(0f, 0f), (_e2469.xy - vec2<f32>(1f, 1f)));
            let _e2477 = global.member_12[2u];
            let _e2481 = global.member_12[3u];
            let _e2486 = global.member_13[2u];
            let _e2491 = global.member_13[1u];
            let _e2497 = global.member_13[0u];
            let _e2501 = u32(((((clamp(floor(((log2(max((dot(_e2454.xyz, _e1267) + _e2459), 0.000001f)) * _e2477) + _e2481)), 0f, (_e2486 - 1f)) * _e2491) + _e2472.y) * _e2497) + _e2472.x));
            let _e2508 = global_22.member[(_e2501 >> bitcast<u32>(2i))][(_e2501 & 3u)];
            let _e2509 = (_e2508 & 65535u);
            phi_14920_ = _e2448;
            phi_14916_ = _e2509;
            loop {
                let _e2513 = phi_14920_;
                let _e2515 = phi_14916_;
                local_105 = _e2513;
                if (_e2515 < (_e2509 + (_e2508 >> bitcast<u32>(16i)))) {
                    let _e2518 = (_e2515 / 3u);
                    let _e2525 = global_23.member[(_e2518 >> bitcast<u32>(2i))][(_e2518 & 3u)];
                    let _e2531 = ((_e2525 >> bitcast<u32>(((_e2515 - (_e2518 * 3u)) * 10u))) & 1023u);
                    let _e2534 = global_18.member[_e2531];
                    let _e2536 = (_e2534.xyz - _e1267);
                    let _e2537 = dot(_e2536, _e2536);
                    let _e2539 = (_e2537 * _e2534.w);
                    let _e2542 = clamp((1f - (_e2539 * _e2539)), 0f, 1f);
                    let _e2545 = (_e2536 * inverseSqrt(max(_e2537, 0.00000001f)));
                    let _e2548 = global_20.member[_e2531];
                    let _e2551 = global_21.member[_e2531];
                    let _e2559 = clamp(((dot(-(_e2545), _e2551.xyz) * _e2548.w) + _e2551.w), 0f, 1f);
                    let _e2566 = (_e2548.xyz * ((((_e2542 * _e2542) * _e2559) * _e2559) / max(_e2537, 0.0001f)));
                    phi_15103_ = _e2566;
                    if _e1277 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2570 = global.member_21[2u];
                                let _e2571 = u32(_e2570);
                                if (_e2531 < _e2571) {
                                    let _e2575 = global.member_26[_e2531];
                                    let _e2578 = global.member_15[_e2531];
                                    let _e2587 = (_e2575.z * max((_e2578 * vec4<f32>(_e1267.x, _e1267.y, _e1267.z, 1f)).w, 0f));
                                    let _e2590 = global.member_25[0u];
                                    let _e2596 = global.member_25[1u];
                                    let _e2599 = ((_e1267 + (_e1274 * (_e2587 * _e2590))) + (_e2545 * (_e2587 * _e2596)));
                                    let _e2604 = (_e2578 * vec4<f32>(_e2599.x, _e2599.y, _e2599.z, 1f));
                                    if (_e2604.w <= 0f) {
                                        phi_15024_ = 1f;
                                        break;
                                    }
                                    let _e2609 = (_e2604.xyz / vec3(_e2604.w));
                                    let _e2611 = (_e2609.x < 0f);
                                    phi_8944_ = _e2611;
                                    if !(_e2611) {
                                        phi_8944_ = (_e2609.x > 1f);
                                    }
                                    let _e2615 = phi_8944_;
                                    phi_8951_ = _e2615;
                                    if !(_e2615) {
                                        phi_8951_ = (_e2609.y < 0f);
                                    }
                                    let _e2620 = phi_8951_;
                                    phi_8958_ = _e2620;
                                    if !(_e2620) {
                                        phi_8958_ = (_e2609.y > 1f);
                                    }
                                    let _e2625 = phi_8958_;
                                    phi_8965_ = _e2625;
                                    if !(_e2625) {
                                        phi_8965_ = (_e2609.z > 1f);
                                    }
                                    let _e2630 = phi_8965_;
                                    if _e2630 {
                                        phi_15024_ = 1f;
                                        break;
                                    }
                                    let _e2633 = _e2575.xy;
                                    let _e2635 = global.member_23;
                                    let _e2636 = _e2635.zw;
                                    let _e2639 = global.member_25[3u];
                                    let _e2641 = (_e2633 + (_e2609.xy * _e2636));
                                    let _e2643 = global.member_22;
                                    let _e2644 = _e2643.xy;
                                    let _e2645 = (_e2644 * 0.5f);
                                    let _e2646 = (_e2633 + _e2645);
                                    let _e2648 = ((_e2633 + _e2636) - _e2645);
                                    let _e2653 = vec4<f32>(_e2646.x, _e2646.y, _e2648.x, _e2648.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2657 = global.member_25[2u];
                                            let _e2658 = i32(_e2657);
                                            if (_e2658 > 0i) {
                                                let _e2663 = global.member_10[3u];
                                                let _e2671 = (fract((52.982918f * fract(dot((_e2462 + vec2((5.588238f * _e2663))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_15023_ = vec2<f32>(cos(_e2671), sin(_e2671));
                                                phi_15021_ = 0f;
                                                phi_15020_ = 0f;
                                                phi_15019_ = 0i;
                                                loop {
                                                    let _e2678 = phi_15023_;
                                                    let _e2680 = phi_15021_;
                                                    let _e2682 = phi_15020_;
                                                    let _e2684 = phi_15019_;
                                                    local_59 = _e2682;
                                                    local_60 = _e2680;
                                                    if (_e2684 < _e2658) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2688 = ((f32(_e2684) + 0.5f) * (1f / f32(_e2658)));
                                                        let _e2692 = (1f - (0.5f * _e2688));
                                                        let _e2697 = clamp((_e2641 + ((_e2678 * sqrt(_e2688)) * (_e2644 * _e2639))), _e2653.xy, _e2653.zw);
                                                        let _e2702 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2697.x, _e2697.y, _e2609.z).xy, _e2609.z);
                                                        phi_15023_ = vec2<f32>(((_e2678.x * -0.7373688f) - (_e2678.y * 0.6754903f)), ((_e2678.x * 0.6754903f) + (_e2678.y * -0.7373688f)));
                                                        phi_15021_ = (_e2680 + _e2692);
                                                        phi_15020_ = (_e2682 + (_e2692 * _e2702));
                                                        phi_15019_ = (_e2684 + 1i);
                                                    }
                                                }
                                                let _e2717 = local_59;
                                                let _e2719 = local_60;
                                                phi_15022_ = (_e2717 / _e2719);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2724 = global.member_22[2u];
                                                    let _e2725 = i32(_e2724);
                                                    if (_e2725 <= 0i) {
                                                        let _e2729 = clamp(_e2641, _e2653.xy, _e2653.zw);
                                                        let _e2734 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2729.x, _e2729.y, _e2609.z).xy, _e2609.z);
                                                        phi_15018_ = _e2734;
                                                        break;
                                                    }
                                                    let _e2736 = ((_e2641 / _e2644) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2737 = floor(_e2736);
                                                    let _e2738 = (_e2736 - _e2737);
                                                    let _e2740 = (_e2725 == 1i);
                                                    if _e2740 {
                                                        let _e2741 = (_e2738 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2741);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2741);
                                                        let _e2747 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2738) / _e2747) - vec2<f32>(1f, 1f));
                                                        let _e2751 = local_11[1i];
                                                        local_12[1i] = ((_e2738 / _e2751) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2755 = (_e2738 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2755);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2755);
                                                        let _e2763 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2738 * 2f)) / _e2763) - vec2<f32>(2f, 2f));
                                                        let _e2768 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2738) / _e2768);
                                                        let _e2771 = local_11[2i];
                                                        local_12[2i] = ((_e2738 / _e2771) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2776 = select(3i, 2i, _e2740);
                                                    phi_15011_ = 0f;
                                                    phi_15008_ = 0i;
                                                    loop {
                                                        let _e2778 = phi_15011_;
                                                        let _e2780 = phi_15008_;
                                                        local_61 = _e2778;
                                                        if (_e2780 < _e2776) {
                                                            phi_15017_ = _e2778;
                                                            phi_15014_ = 0i;
                                                            loop {
                                                                let _e2783 = phi_15017_;
                                                                let _e2785 = phi_15014_;
                                                                local_103 = _e2783;
                                                                if (_e2785 < _e2776) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2789 = local_12[_e2785][0u];
                                                                    let _e2792 = local_12[_e2780][1u];
                                                                    let _e2798 = clamp((_e2644 * ((_e2737 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2789, _e2792))), _e2653.xy, _e2653.zw);
                                                                    let _e2801 = local_11[_e2785][0u];
                                                                    let _e2804 = local_11[_e2780][1u];
                                                                    let _e2810 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2798.x, _e2798.y, _e2609.z).xy, _e2609.z);
                                                                    phi_15017_ = (_e2783 + ((_e2801 * _e2804) * _e2810));
                                                                    phi_15014_ = (_e2785 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5076 = local_103;
                                                            phi_15011_ = _e5076;
                                                            phi_15008_ = (_e2780 + 1i);
                                                        }
                                                    }
                                                    let _e2816 = local_61;
                                                    phi_15018_ = (_e2816 * select(0.0069444445f, 0.0625f, _e2740));
                                                    break;
                                                }
                                            }
                                            let _e2819 = phi_15018_;
                                            phi_15022_ = _e2819;
                                            break;
                                        }
                                    }
                                    let _e2821 = phi_15022_;
                                    phi_15024_ = _e2821;
                                    break;
                                }
                                let _e2822 = (_e2531 - _e2571);
                                let _e2825 = global.member_21[3u];
                                if (_e2822 >= u32(_e2825)) {
                                    phi_15024_ = 1f;
                                    break;
                                }
                                let _e2830 = global.member_27[_e2822];
                                let _e2833 = global.member_28[_e2822];
                                let _e2835 = _e2830.xyz;
                                let _e2838 = (_e2830.w * length((_e1267 - _e2835)));
                                let _e2841 = global.member_25[0u];
                                let _e2847 = global.member_25[1u];
                                let _e2851 = (((_e1267 + (_e1274 * (_e2838 * _e2841))) + (_e2545 * (_e2838 * _e2847))) - _e2835);
                                let _e2852 = abs(_e2851);
                                let _e2855 = (_e2852.x >= _e2852.y);
                                phi_9037_ = _e2855;
                                if _e2855 {
                                    phi_9037_ = (_e2852.x >= _e2852.z);
                                }
                                let _e2859 = phi_9037_;
                                if _e2859 {
                                    phi_14990_ = select(1i, 0i, (_e2851.x > 0f));
                                    phi_14988_ = _e2852.x;
                                } else {
                                    let _e2864 = (_e2852.y >= _e2852.z);
                                    if _e2864 {
                                        phi_14991_ = select(3i, 2i, (_e2851.y > 0f));
                                    } else {
                                        phi_14991_ = select(5i, 4i, (_e2851.z > 0f));
                                    }
                                    let _e2872 = phi_14991_;
                                    phi_14990_ = _e2872;
                                    phi_14988_ = select(_e2852.z, _e2852.y, _e2864);
                                }
                                let _e2875 = phi_14990_;
                                let _e2877 = phi_14988_;
                                if (_e2877 <= 0f) {
                                    phi_15024_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2880 = local_13[_e2875];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2883 = local_14[_e2875];
                                let _e2888 = global.member_24[2u];
                                let _e2891 = (vec2<f32>(dot(_e2851, _e2880), dot(_e2851, _e2883)) / vec2((_e2877 * _e2888)));
                                let _e2895 = (_e2833.z + (_e2833.w / _e2877));
                                if (_e2895 > 1f) {
                                    phi_15024_ = 1f;
                                    break;
                                }
                                let _e2910 = global.member_24;
                                let _e2911 = _e2910.xy;
                                let _e2913 = (_e2833.xy + (vec2<f32>(f32((_e2875 - (i32(floor((f32(_e2875) / f32(3i)))) * 3i))), f32((_e2875 / 3i))) * _e2911));
                                let _e2923 = global.member_25[3u];
                                let _e2925 = (_e2913 + (vec2<f32>((0.5f + (0.5f * _e2891.x)), (0.5f - (0.5f * _e2891.y))) * _e2911));
                                let _e2927 = global.member_22;
                                let _e2928 = _e2927.xy;
                                let _e2929 = (_e2928 * 0.5f);
                                let _e2930 = (_e2913 + _e2929);
                                let _e2932 = ((_e2913 + _e2911) - _e2929);
                                let _e2937 = vec4<f32>(_e2930.x, _e2930.y, _e2932.x, _e2932.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2941 = global.member_25[2u];
                                        let _e2942 = i32(_e2941);
                                        if (_e2942 > 0i) {
                                            let _e2947 = global.member_10[3u];
                                            let _e2955 = (fract((52.982918f * fract(dot((_e2462 + vec2((5.588238f * _e2947))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_15007_ = vec2<f32>(cos(_e2955), sin(_e2955));
                                            phi_15005_ = 0f;
                                            phi_15004_ = 0f;
                                            phi_15003_ = 0i;
                                            loop {
                                                let _e2962 = phi_15007_;
                                                let _e2964 = phi_15005_;
                                                let _e2966 = phi_15004_;
                                                let _e2968 = phi_15003_;
                                                local_62 = _e2966;
                                                local_63 = _e2964;
                                                if (_e2968 < _e2942) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2972 = ((f32(_e2968) + 0.5f) * (1f / f32(_e2942)));
                                                    let _e2976 = (1f - (0.5f * _e2972));
                                                    let _e2981 = clamp((_e2925 + ((_e2962 * sqrt(_e2972)) * (_e2928 * _e2923))), _e2937.xy, _e2937.zw);
                                                    let _e2986 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2981.x, _e2981.y, _e2895).xy, _e2895);
                                                    phi_15007_ = vec2<f32>(((_e2962.x * -0.7373688f) - (_e2962.y * 0.6754903f)), ((_e2962.x * 0.6754903f) + (_e2962.y * -0.7373688f)));
                                                    phi_15005_ = (_e2964 + _e2976);
                                                    phi_15004_ = (_e2966 + (_e2976 * _e2986));
                                                    phi_15003_ = (_e2968 + 1i);
                                                }
                                            }
                                            let _e3001 = local_62;
                                            let _e3003 = local_63;
                                            phi_15006_ = (_e3001 / _e3003);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3008 = global.member_22[2u];
                                                let _e3009 = i32(_e3008);
                                                if (_e3009 <= 0i) {
                                                    let _e3013 = clamp(_e2925, _e2937.xy, _e2937.zw);
                                                    let _e3018 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3013.x, _e3013.y, _e2895).xy, _e2895);
                                                    phi_15002_ = _e3018;
                                                    break;
                                                }
                                                let _e3020 = ((_e2925 / _e2928) + vec2<f32>(0.5f, 0.5f));
                                                let _e3021 = floor(_e3020);
                                                let _e3022 = (_e3020 - _e3021);
                                                let _e3024 = (_e3009 == 1i);
                                                if _e3024 {
                                                    let _e3025 = (_e3022 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e3025);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e3025);
                                                    let _e3031 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e3022) / _e3031) - vec2<f32>(1f, 1f));
                                                    let _e3035 = local_9[1i];
                                                    local_10[1i] = ((_e3022 / _e3035) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3039 = (_e3022 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e3039);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e3039);
                                                    let _e3047 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e3022 * 2f)) / _e3047) - vec2<f32>(2f, 2f));
                                                    let _e3052 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e3022) / _e3052);
                                                    let _e3055 = local_9[2i];
                                                    local_10[2i] = ((_e3022 / _e3055) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3060 = select(3i, 2i, _e3024);
                                                phi_14995_ = 0f;
                                                phi_14992_ = 0i;
                                                loop {
                                                    let _e3062 = phi_14995_;
                                                    let _e3064 = phi_14992_;
                                                    local_64 = _e3062;
                                                    if (_e3064 < _e3060) {
                                                        phi_15001_ = _e3062;
                                                        phi_14998_ = 0i;
                                                        loop {
                                                            let _e3067 = phi_15001_;
                                                            let _e3069 = phi_14998_;
                                                            local_104 = _e3067;
                                                            if (_e3069 < _e3060) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3073 = local_10[_e3069][0u];
                                                                let _e3076 = local_10[_e3064][1u];
                                                                let _e3082 = clamp((_e2928 * ((_e3021 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3073, _e3076))), _e2937.xy, _e2937.zw);
                                                                let _e3085 = local_9[_e3069][0u];
                                                                let _e3088 = local_9[_e3064][1u];
                                                                let _e3094 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3082.x, _e3082.y, _e2895).xy, _e2895);
                                                                phi_15001_ = (_e3067 + ((_e3085 * _e3088) * _e3094));
                                                                phi_14998_ = (_e3069 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5095 = local_104;
                                                        phi_14995_ = _e5095;
                                                        phi_14992_ = (_e3064 + 1i);
                                                    }
                                                }
                                                let _e3100 = local_64;
                                                phi_15002_ = (_e3100 * select(0.0069444445f, 0.0625f, _e3024));
                                                break;
                                            }
                                        }
                                        let _e3103 = phi_15002_;
                                        phi_15006_ = _e3103;
                                        break;
                                    }
                                }
                                let _e3105 = phi_15006_;
                                phi_15024_ = _e3105;
                                break;
                            }
                        }
                        let _e3107 = phi_15024_;
                        phi_15103_ = (_e2566 * _e3107);
                    }
                    let _e3110 = phi_15103_;
                    let _e3111 = dot(_e1259, _e2545);
                    local_102 = (_e2513 + (((_e2054 * max(_e3111, 0f)) * _e3110) + (_e3110 * ((pow(max(dot(_e1259, normalize((_e2545 + _e1269))), 0f), _e2157) * _e2161) * step(0f, _e3111)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5062 = local_102;
                    phi_14920_ = _e5062;
                    phi_14916_ = (_e2515 + bitcast<u32>(1i));
                }
            }
            let _e5106 = local_105;
            phi_14918_ = _e5106;
        }
        let _e3129 = phi_14918_;
        phi_14917_ = _e3129;
    } else {
        if _e294 {
            phi_14057_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e444.x > 0f) {
                let _e3134 = textureSampleGrad(global_30, global_7, _e442, _e440.xy, _e440.zw);
                phi_14057_ = (_e3134 * _e444.x);
            }
            let _e3137 = phi_14057_;
            phi_14071_ = _e3137;
            if (_e444.y > 0f) {
                let _e3142 = textureSampleGrad(global_30, global_7, _e438, _e436.xy, _e436.zw);
                phi_14071_ = (_e3137 + (_e3142 * _e444.y));
            }
            let _e3146 = phi_14071_;
            phi_14072_ = _e3146;
            if (_e444.z > 0f) {
                let _e3151 = textureSampleGrad(global_30, global_7, _e434, _e432.xy, _e432.zw);
                phi_14072_ = (_e3146 + (_e3151 * _e444.z));
            }
            let _e3155 = phi_14072_;
            phi_14073_ = _e3155;
        } else {
            let _e3156 = textureSample(global_30, global_7, _e290);
            phi_14073_ = _e3156;
        }
        let _e3158 = phi_14073_;
        let _e3161 = global_10.member_4[0u];
        let _e3164 = clamp((_e3161 * _e3158.z), 0f, 1f);
        let _e3167 = global_10.member_4[1u];
        let _e3170 = clamp((_e3167 * _e3158.y), 0.045f, 1f);
        phi_14240_ = _e3164;
        phi_14222_ = _e3170;
        if (_e885 > 0f) {
            phi_14240_ = mix(_e3164, _e883.y, _e885);
            phi_14222_ = mix(_e3170, max(_e883.x, 0.045f), _e885);
        }
        let _e3178 = phi_14240_;
        let _e3180 = phi_14222_;
        let _e3181 = (_e3180 * _e3180);
        let _e3183 = (_e2054 * (1f - _e3178));
        let _e3185 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2054, vec3(_e3178));
        let _e3186 = (_e1250 > 0f);
        phi_14267_ = _e1259;
        if _e3186 {
            let _e3187 = dpdx(_e1267);
            let _e3188 = dpdy(_e1267);
            let _e3189 = cross(_e3187, _e3188);
            phi_14268_ = _e1259;
            if (dot(_e3189, _e3189) > 0.00000000000000000001f) {
                phi_14268_ = normalize(((normalize(_e3189) * select(1f, -1f, (dot(_e3189, _e1269) < 0f))) + (_e1259 - _e889)));
            }
            let _e3201 = phi_14268_;
            phi_14267_ = _e3201;
        }
        let _e3203 = phi_14267_;
        let _e3205 = max(dot(_e3203, _e1269), 0.0001f);
        let _e3208 = dot(_e3203, _e1263);
        let _e3209 = clamp(_e3208, 0f, 1f);
        let _e3211 = clamp(dot(_e3203, _e1271), 0f, 1f);
        let _e3213 = clamp(dot(_e1269, _e1271), 0f, 1f);
        phi_14272_ = _e3205;
        phi_14271_ = _e3213;
        if _e3186 {
            phi_14272_ = max(_e3205, 0.5f);
            phi_14271_ = max(_e3213, 0.5f);
        }
        let _e3217 = phi_14272_;
        let _e3219 = phi_14271_;
        let _e3222 = (vec3<f32>(1f, 1f, 1f) - _e3185);
        let _e3224 = (_e3185 + (_e3222 * pow((1f - _e3219), 5f)));
        let _e3225 = (_e3181 * _e3181);
        let _e3227 = (_e3225 - 1f);
        let _e3229 = (((_e3211 * _e3211) * _e3227) + 1f);
        let _e3234 = (1f - _e3225);
        let _e3237 = sqrt((((_e3217 * _e3217) * _e3234) + _e3225));
        let _e3256 = ((((((vec3<f32>(1f, 1f, 1f) - _e3224) * _e3183) * clamp(dot(_e1259, _e1263), 0f, 1f)) + (((_e3224 * ((_e3225 / ((3.1415927f * _e3229) * _e3229)) * (0.5f / max(((_e3209 * _e3237) + (_e3217 * sqrt((((_e3209 * _e3209) * _e3234) + _e3225)))), 0.00001f)))) * 3.1415927f) * _e3209)) * _e2061) * _e2052);
        phi_14400_ = _e3256;
        if _e3186 {
            phi_14400_ = (_e3256 + (((((_e3183 * _e2061) * _e2052) * _e1250) * clamp(-(_e3208), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1269), _e1263), 0f, 1f), 3f)))));
        }
        let _e3272 = phi_14400_;
        let _e3275 = global.member_29[0u];
        if (_e3275 > 0.5f) {
            let _e3281 = textureSample(global_8, global_9, (((vec2<f32>(_e3217, _e3180) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3284 = global.member_29;
            let _e3291 = ((_e3284.z * _e1259.x) - (_e3284.w * _e1259.z));
            let _e3295 = ((_e3284.w * _e1259.x) + (_e3284.z * _e1259.z));
            let _e3299 = (1.092548f * _e3291);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1259.y), (0.488603f * _e3295), (0.488603f * _e3291), (_e3299 * _e1259.y), ((1.092548f * _e1259.y) * _e3295), (0.315392f * (((3f * _e3295) * _e3295) - 1f)), (_e3299 * _e3295), (0.546274f * ((_e3291 * _e3291) - (_e1259.y * _e1259.y))));
            phi_14304_ = vec3<f32>(0f, 0f, 0f);
            phi_14303_ = 0i;
            loop {
                let _e3314 = phi_14304_;
                let _e3316 = phi_14303_;
                local_65 = _e3314;
                if (_e3316 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3320 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e3316, 0i)), 0i);
                    let _e3323 = local_8[_e3316];
                    phi_14304_ = (_e3314 + (_e3320.xyz * _e3323));
                    phi_14303_ = (_e3316 + 1i);
                }
            }
            let _e3328 = local_65;
            let _e3332 = global.member_29[1u];
            let _e3335 = reflect(-(_e1269), _e3203);
            let _e3352 = vec2<f32>(((atan2(((_e3284.z * _e3335.x) - (_e3284.w * _e3335.z)), -(((_e3284.w * _e3335.x) + (_e3284.z * _e3335.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3335.y, -1f, 1f)) * 0.31830987f));
            let _e3353 = (_e3180 * 5f);
            let _e3355 = min(i32(_e3353), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3357 = local_6[_e3355];
            let _e3361 = ((_e3352 * vec2<f32>(_e3357.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3362 = floor(_e3361);
            let _e3363 = (_e3361 - _e3362);
            let _e3365 = i32(_e3362.x);
            let _e3367 = i32(_e3362.y);
            phi_14307_ = _e3365;
            if (_e3365 < 0i) {
                phi_14307_ = (_e3365 + _e3357.z);
            }
            let _e3372 = phi_14307_;
            phi_14308_ = _e3372;
            if (_e3372 >= _e3357.z) {
                phi_14308_ = (_e3372 - _e3357.z);
            }
            let _e3377 = phi_14308_;
            let _e3378 = (_e3377 + 1i);
            let _e3380 = select(_e3378, 0i, (_e3378 == _e3357.z));
            let _e3384 = min((_e3367 + 1i), (_e3357.w - 1i));
            let _e3385 = max(_e3367, 0i);
            let _e3386 = _e3357.xy;
            let _e3389 = textureLoad(global_6, (_e3386 + vec2<i32>(_e3377, _e3385)), 0i);
            let _e3393 = textureLoad(global_6, (_e3386 + vec2<i32>(_e3380, _e3385)), 0i);
            let _e3397 = textureLoad(global_6, (_e3386 + vec2<i32>(_e3377, _e3384)), 0i);
            let _e3401 = textureLoad(global_6, (_e3386 + vec2<i32>(_e3380, _e3384)), 0i);
            let _e3404 = vec3(_e3363.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3412 = local_7[(_e3355 + 1i)];
            let _e3416 = ((_e3352 * vec2<f32>(_e3412.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3417 = floor(_e3416);
            let _e3418 = (_e3416 - _e3417);
            let _e3420 = i32(_e3417.x);
            let _e3422 = i32(_e3417.y);
            phi_14314_ = _e3420;
            if (_e3420 < 0i) {
                phi_14314_ = (_e3420 + _e3412.z);
            }
            let _e3427 = phi_14314_;
            phi_14315_ = _e3427;
            if (_e3427 >= _e3412.z) {
                phi_14315_ = (_e3427 - _e3412.z);
            }
            let _e3432 = phi_14315_;
            let _e3433 = (_e3432 + 1i);
            let _e3435 = select(_e3433, 0i, (_e3433 == _e3412.z));
            let _e3439 = min((_e3422 + 1i), (_e3412.w - 1i));
            let _e3440 = max(_e3422, 0i);
            let _e3441 = _e3412.xy;
            let _e3444 = textureLoad(global_6, (_e3441 + vec2<i32>(_e3432, _e3440)), 0i);
            let _e3448 = textureLoad(global_6, (_e3441 + vec2<i32>(_e3435, _e3440)), 0i);
            let _e3452 = textureLoad(global_6, (_e3441 + vec2<i32>(_e3432, _e3439)), 0i);
            let _e3456 = textureLoad(global_6, (_e3441 + vec2<i32>(_e3435, _e3439)), 0i);
            let _e3459 = vec3(_e3418.x);
            phi_14358_ = (max(_e3328, vec3<f32>(0f, 0f, 0f)) * _e3332);
            phi_14346_ = _e3281.xy;
            phi_14322_ = (mix(mix(mix(_e3389.xyz, _e3393.xyz, _e3404), mix(_e3397.xyz, _e3401.xyz, _e3404), vec3(_e3363.y)), mix(mix(_e3444.xyz, _e3448.xyz, _e3459), mix(_e3452.xyz, _e3456.xyz, _e3459), vec3(_e3418.y)), vec3((_e3353 - f32(_e3355)))) * _e3332);
        } else {
            let _e3471 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3180) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3484 = global.member_9;
            let _e3485 = _e3484.xyz;
            let _e3487 = global.member_8;
            let _e3488 = _e3487.xyz;
            let _e3496 = global.member_8[3u];
            let _e3497 = (mix(_e3485, _e3488, vec3(((_e1259.y * 0.5f) + 0.5f))) * _e3496);
            phi_14358_ = _e3497;
            phi_14346_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3471.x * _e3471.x), exp2((-9.28f * _e3217))) * _e3471.x) + _e3471.y)) + _e3471.zw);
            phi_14322_ = mix((mix(_e3485, _e3488, vec3(((reflect(-(_e1269), _e3203).y * 0.5f) + 0.5f))) * _e3496), _e3497, vec3(_e3180));
        }
        let _e3509 = phi_14358_;
        let _e3511 = phi_14346_;
        let _e3513 = phi_14322_;
        phi_4604_ = _e2062;
        if _e2062 {
            let _e3516 = global.member_33[2u];
            phi_4604_ = (_e3516 > 0.5f);
        }
        let _e3519 = phi_4604_;
        phi_14367_ = _e3513;
        if _e3519 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3522 = global.member_31;
                    let _e3523 = _e3522.xyz;
                    let _e3526 = global.member_33[0u];
                    let _e3531 = global.member_31[3u];
                    let _e3540 = global.member_32[1u];
                    let _e3546 = global.member_32[0u];
                    let _e3549 = (((_e3546 * (1f - smoothstep((_e3526 * 0.5f), _e3526, abs((dot(_e3523, _e1267) - _e3531))))) * smoothstep(0.5f, 0.9f, dot(_e1274, _e3523))) * (1f - smoothstep((_e3540 * 0.5f), _e3540, _e3180)));
                    if (_e3549 <= 0f) {
                        phi_14343_ = _e3513;
                        break;
                    }
                    let _e3556 = global.member_32[3u];
                    let _e3558 = (_e1267 + ((_e1259 - (_e3523 * dot(_e1259, _e3523))) * _e3556));
                    let _e3560 = global.member_30;
                    let _e3565 = (_e3560 * vec4<f32>(_e3558.x, _e3558.y, _e3558.z, 1f));
                    let _e3577 = global.member_32[2u];
                    phi_14342_ = 0f;
                    phi_14341_ = vec3<f32>(0f, 0f, 0f);
                    phi_14340_ = 0i;
                    loop {
                        let _e3580 = phi_14342_;
                        let _e3582 = phi_14341_;
                        let _e3584 = phi_14340_;
                        local_66 = _e3582;
                        local_67 = _e3580;
                        if (_e3584 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3586 = f32(_e3584);
                            let _e3591 = (_e3586 * 2.3999631f);
                            let _e3595 = global.member_33[1u];
                            let _e3600 = ((((vec2<f32>(_e3565.x, -(_e3565.y)) / vec2(_e3565.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3591) * _e3595), sin(_e3591)) * (sqrt(((_e3586 + 0.5f) * 0.083333336f)) * (_e3577 * _e3180))));
                            let _e3602 = min(_e3600, (vec2<f32>(1f, 1f) - _e3600));
                            let _e3606 = smoothstep(0f, 0.04f, min(_e3602.x, _e3602.y));
                            let _e3608 = textureSampleLevel(global_24, global_7, clamp(_e3600, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3609 = _e3608.xyz;
                            phi_14342_ = (_e3580 + (_e3608.w * _e3606));
                            phi_14341_ = (_e3582 + ((_e3609 / (vec3<f32>(1f, 1f, 1f) - min(_e3609, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3606));
                            phi_14340_ = (_e3584 + 1i);
                        }
                    }
                    let _e3620 = local_66;
                    let _e3623 = local_67;
                    phi_14343_ = mix(_e3513, ((_e3620 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3513 * (1f - (_e3623 * 0.083333336f)))), vec3(_e3549));
                    break;
                }
            }
            let _e3631 = phi_14343_;
            phi_14367_ = _e3631;
        }
        let _e3633 = phi_14367_;
        let _e3638 = ((_e3185 * _e3511.x) + vec3(_e3511.y));
        let _e3640 = ((vec3<f32>(1f, 1f, 1f) - _e3638) * _e3183);
        let _e3645 = (_e3272 + (((_e3640 * _e3509) + (_e3638 * _e3633)) * _e2148));
        switch bitcast<i32>(0u) {
            default: {
                let _e3649 = global.member_35[0u];
                if (_e3649 < 0.5f) {
                    phi_14496_ = 1f;
                    phi_14486_ = vec3<f32>(0f, 1f, 0f);
                    phi_14477_ = vec3<f32>(0f, 0f, 0f);
                    phi_14468_ = 1f;
                    phi_14460_ = vec3<f32>(0f, 0f, 0f);
                    phi_14453_ = vec3<f32>(0f, 0f, 0f);
                    phi_14446_ = vec2<f32>(0f, 0f);
                    phi_14445_ = false;
                    break;
                }
                let _e3651 = i32(_e3649);
                let _e3654 = global.member_35[1u];
                let _e3655 = i32(_e3654);
                let _e3656 = (_e3651 * _e3655);
                let _e3659 = global.member_35[3u];
                let _e3661 = i32((_e3659 + 0.5f));
                let _e3662 = global_3;
                let _e3668 = global.member_35[2u];
                let _e3672 = f32((1i << bitcast<u32>(i32(_e3668))));
                let _e3674 = (vec2<f32>(vec2<i32>(_e3662.xy)) / vec2(_e3672));
                let _e3676 = vec2<i32>(floor(_e3674));
                let _e3678 = (_e3674 - vec2<f32>(_e3676));
                let _e3679 = length(_e1268);
                let _e3682 = fwidth(_e3679);
                phi_14420_ = vec3<f32>(0f, 0f, 0f);
                phi_14415_ = vec3<f32>(0f, 0f, 0f);
                phi_14413_ = vec2<f32>(0f, 0f);
                phi_14411_ = 0f;
                phi_14408_ = vec3<f32>(0f, 0f, 0f);
                phi_14406_ = vec3<f32>(0f, 0f, 0f);
                phi_14405_ = 0f;
                phi_14404_ = 0f;
                phi_14403_ = 0i;
                loop {
                    let _e3687 = phi_14420_;
                    let _e3689 = phi_14415_;
                    let _e3691 = phi_14413_;
                    let _e3693 = phi_14411_;
                    let _e3695 = phi_14408_;
                    let _e3697 = phi_14406_;
                    let _e3699 = phi_14405_;
                    let _e3701 = phi_14404_;
                    let _e3703 = phi_14403_;
                    local_68 = _e3701;
                    local_69 = _e3701;
                    local_70 = _e3699;
                    local_71 = _e3697;
                    local_72 = _e3697;
                    local_73 = _e3697;
                    local_74 = _e3701;
                    local_75 = _e3701;
                    local_76 = _e3701;
                    local_77 = _e3695;
                    local_78 = _e3693;
                    local_79 = _e3701;
                    local_80 = _e3691;
                    local_81 = _e3689;
                    local_82 = _e3691;
                    local_83 = _e3687;
                    local_84 = _e3701;
                    local_85 = _e3701;
                    local_86 = _e3691;
                    if (_e3703 < 4i) {
                        let _e3708 = vec2<i32>((_e3703 & 1i), (_e3703 >> bitcast<u32>(1i)));
                        let _e3713 = min((_e3676 + _e3708), vec2<i32>((_e3651 - 1i), (_e3655 - 1i)));
                        let _e3717 = ((_e3713.y * _e3651) + _e3713.x);
                        let _e3720 = global_5.member[_e3717];
                        if (abs((bitcast<f32>((_e3720 & 4294967040u)) - _e3679)) > (((0.01f * _e3679) + 0.01f) + ((1.5f * _e3682) * _e3672))) {
                            phi_15185_ = _e3687;
                            phi_15183_ = _e3689;
                            phi_15181_ = _e3691;
                            phi_15178_ = _e3693;
                            phi_15175_ = _e3695;
                            phi_15171_ = _e3697;
                            phi_15166_ = _e3699;
                            phi_15161_ = _e3701;
                            continue;
                        }
                        let _e3728 = mix((vec2<f32>(1f, 1f) - _e3678), _e3678, vec2<f32>(_e3708));
                        let _e3732 = max((_e3728.x * _e3728.y), 0.01f);
                        phi_15174_ = _e3697;
                        if ((_e3661 & 1i) != 0i) {
                            let _e3743 = global_5.member[(_e3656 + _e3717)];
                            let _e3744 = unpack2x16snorm(_e3743);
                            let _e3750 = ((1f - abs(_e3744.x)) - abs(_e3744.y));
                            let _e3751 = vec3<f32>(_e3744.x, _e3744.y, _e3750);
                            phi_14425_ = _e3751;
                            if (_e3750 < 0f) {
                                let _e3761 = ((vec2<f32>(1f, 1f) - abs(_e3751.yx)) * vec2<f32>(select(-1f, 1f, (_e3744.x >= 0f)), select(-1f, 1f, (_e3744.y >= 0f))));
                                let _e3766 = vec3<f32>(_e3761.x, _e3751.y, _e3751.z);
                                phi_14425_ = vec3<f32>(_e3766.x, _e3761.y, _e3766.z);
                            }
                            let _e3773 = phi_14425_;
                            phi_15174_ = (_e3697 + (normalize(_e3773) * _e3732));
                        }
                        let _e3778 = phi_15174_;
                        phi_15180_ = _e3693;
                        phi_15177_ = _e3695;
                        if ((_e3661 & 2i) != 0i) {
                            let _e3785 = global_5.member[((2i * _e3656) + _e3717)];
                            let _e3810 = global_5.member[((3i * _e3656) + _e3717)];
                            phi_15180_ = (_e3693 + (_e3732 * bitcast<f32>(_e3810)));
                            phi_15177_ = (_e3695 + ((vec3<f32>(f32((_e3785 & 511u)), f32(((_e3785 >> bitcast<u32>(9i)) & 511u)), f32(((_e3785 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3785 >> bitcast<u32>(27i))) - 24i)))) * _e3732));
                        }
                        let _e3815 = phi_15180_;
                        let _e3817 = phi_15177_;
                        phi_15186_ = _e3687;
                        phi_15184_ = _e3689;
                        phi_15182_ = _e3691;
                        if ((_e3661 & 4i) != 0i) {
                            let _e3824 = global_5.member[((5i * _e3656) + _e3717)];
                            let _e3825 = unpack2x16float(_e3824);
                            let _e3832 = global_5.member[((4i * _e3656) + _e3717)];
                            let _e3859 = global_5.member[((6i * _e3656) + _e3717)];
                            phi_15186_ = (_e3687 + ((vec3<f32>(f32((_e3859 & 511u)), f32(((_e3859 >> bitcast<u32>(9i)) & 511u)), f32(((_e3859 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3859 >> bitcast<u32>(27i))) - 24i)))) * (_e3732 * _e3825.y)));
                            phi_15184_ = (_e3689 + ((vec3<f32>(f32((_e3832 & 511u)), f32(((_e3832 >> bitcast<u32>(9i)) & 511u)), f32(((_e3832 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3832 >> bitcast<u32>(27i))) - 24i)))) * (_e3732 * _e3825.x)));
                            phi_15182_ = (_e3691 + (_e3825 * _e3732));
                        }
                        let _e3883 = phi_15186_;
                        let _e3885 = phi_15184_;
                        let _e3887 = phi_15182_;
                        phi_15185_ = _e3883;
                        phi_15183_ = _e3885;
                        phi_15181_ = _e3887;
                        phi_15178_ = _e3815;
                        phi_15175_ = _e3817;
                        phi_15171_ = _e3778;
                        phi_15166_ = (_e3699 + (_e3732 * f32((_e3720 & 255u))));
                        phi_15161_ = (_e3701 + _e3732);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3889 = phi_15185_;
                        let _e3891 = phi_15183_;
                        let _e3893 = phi_15181_;
                        let _e3895 = phi_15178_;
                        let _e3897 = phi_15175_;
                        let _e3899 = phi_15171_;
                        let _e3901 = phi_15166_;
                        let _e3903 = phi_15161_;
                        phi_14420_ = _e3889;
                        phi_14415_ = _e3891;
                        phi_14413_ = _e3893;
                        phi_14411_ = _e3895;
                        phi_14408_ = _e3897;
                        phi_14406_ = _e3899;
                        phi_14405_ = _e3901;
                        phi_14404_ = _e3903;
                        phi_14403_ = (_e3703 + 1i);
                    }
                }
                let _e3906 = local_68;
                if (_e3906 < 0.0001f) {
                    phi_14496_ = 1f;
                    phi_14486_ = vec3<f32>(0f, 1f, 0f);
                    phi_14477_ = vec3<f32>(0f, 0f, 0f);
                    phi_14468_ = 1f;
                    phi_14460_ = vec3<f32>(0f, 0f, 0f);
                    phi_14453_ = vec3<f32>(0f, 0f, 0f);
                    phi_14446_ = vec2<f32>(0f, 0f);
                    phi_14445_ = false;
                    break;
                }
                let _e3909 = local_69;
                let _e3912 = local_70;
                let _e3915 = local_71;
                let _e3917 = local_72;
                phi_14495_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e3915, _e3917) > 0.00000001f) {
                    let _e3921 = local_73;
                    phi_14495_ = normalize(_e3921);
                }
                let _e3924 = phi_14495_;
                let _e3926 = local_74;
                let _e3928 = local_75;
                let _e3930 = local_76;
                let _e3933 = local_77;
                let _e3936 = local_78;
                let _e3938 = local_79;
                let _e3941 = local_80;
                if (_e3941.x > 0.00001f) {
                    let _e3946 = local_81;
                    phi_14416_ = (_e3946 / vec3(_e3941.x));
                } else {
                    phi_14416_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3949 = phi_14416_;
                let _e3951 = local_82;
                if (_e3951.y > 0.00001f) {
                    let _e3956 = local_83;
                    phi_14421_ = (_e3956 / vec3(_e3951.y));
                } else {
                    phi_14421_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3959 = phi_14421_;
                let _e3961 = local_84;
                let _e3963 = local_85;
                let _e3966 = local_86;
                phi_14496_ = (_e3912 / (255f * _e3909));
                phi_14486_ = _e3924;
                phi_14477_ = (_e3933 / vec3<f32>(_e3926, _e3928, _e3930));
                phi_14468_ = (_e3936 / _e3938);
                phi_14460_ = _e3949;
                phi_14453_ = _e3959;
                phi_14446_ = (_e3966 / vec2<f32>(_e3961, _e3963));
                phi_14445_ = true;
                break;
            }
        }
        let _e3969 = phi_14496_;
        let _e3971 = phi_14486_;
        let _e3973 = phi_14477_;
        let _e3975 = phi_14468_;
        let _e3977 = phi_14460_;
        let _e3979 = phi_14453_;
        let _e3981 = phi_14446_;
        let _e3983 = phi_14445_;
        phi_14726_ = _e3645;
        if _e3983 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3987 = global.member_35[3u];
                    let _e3989 = i32((_e3987 + 0.5f));
                    let _e3991 = ((_e3989 & 1i) != 0i);
                    local_87 = _e3991;
                    local_88 = _e3989;
                    if _e3991 {
                        phi_14506_ = max(vec3(_e3969), (((((((_e3183 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3969) + ((_e3183 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3969) + ((_e3183 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3969));
                    } else {
                        phi_14506_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e4006 = phi_14506_;
                    let _e4007 = (_e3509 * _e4006);
                    if ((_e3989 & 2i) == 0i) {
                        phi_14507_ = _e4007;
                        break;
                    }
                    let _e4014 = global.member_36[1u];
                    phi_14507_ = mix(_e4007, (_e3973 + (_e4007 * _e3975)), vec3(_e4014));
                    break;
                }
            }
            let _e4018 = phi_14507_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4023 = local_87;
                    phi_14546_ = _e3633;
                    if _e4023 {
                        let _e4026 = sqrt(clamp((1f - _e3969), 0f, 1f));
                        phi_14546_ = (_e3633 * smoothstep(((_e4026 - 0.2f) - _e3180), _e4026, dot(_e3971, reflect(-(_e1269), _e3203))));
                    }
                    let _e4033 = phi_14546_;
                    let _e4035 = local_88;
                    if ((_e4035 & 4i) == 0i) {
                        phi_14547_ = _e4033;
                        break;
                    }
                    let _e4040 = global.member_36[3u];
                    let _e4041 = max(_e4040, 0.01f);
                    let _e4044 = clamp((_e3180 / (0.5f * _e4041)), 0f, 1f);
                    let _e4056 = global.member_36[2u];
                    phi_14547_ = mix(_e4033, mix(_e3977, _e3979, vec3(_e4044)), vec3(clamp(((mix(_e3981.x, _e3981.y, _e4044) * (1f - smoothstep((0.6f * _e4041), _e4041, _e3180))) * _e4056), 0f, 1f)));
                    break;
                }
            }
            let _e4062 = phi_14547_;
            phi_14726_ = (_e3645 + (((_e3640 * (_e4018 - _e3509)) + (_e3638 * (_e4062 - _e3633))) * _e2148));
        }
        let _e4071 = phi_14726_;
        let _e4074 = global.member_13[3u];
        phi_14921_ = _e4071;
        if (_e4074 > 0.5f) {
            let _e4077 = global.member_11;
            let _e4082 = global.member_11[3u];
            let _e4084 = global_3;
            let _e4085 = _e4084.xy;
            let _e4087 = global.member_12;
            let _e4092 = global.member_13;
            let _e4095 = clamp(floor((_e4085 * _e4087.xy)), vec2<f32>(0f, 0f), (_e4092.xy - vec2<f32>(1f, 1f)));
            let _e4100 = global.member_12[2u];
            let _e4104 = global.member_12[3u];
            let _e4109 = global.member_13[2u];
            let _e4114 = global.member_13[1u];
            let _e4120 = global.member_13[0u];
            let _e4124 = u32(((((clamp(floor(((log2(max((dot(_e4077.xyz, _e1267) + _e4082), 0.000001f)) * _e4100) + _e4104)), 0f, (_e4109 - 1f)) * _e4114) + _e4095.y) * _e4120) + _e4095.x));
            let _e4131 = global_22.member[(_e4124 >> bitcast<u32>(2i))][(_e4124 & 3u)];
            let _e4132 = (_e4131 & 65535u);
            phi_14725_ = _e4071;
            phi_14576_ = _e4132;
            loop {
                let _e4136 = phi_14725_;
                let _e4138 = phi_14576_;
                local_109 = _e4136;
                if (_e4138 < (_e4132 + (_e4131 >> bitcast<u32>(16i)))) {
                    let _e4141 = (_e4138 / 3u);
                    let _e4148 = global_23.member[(_e4141 >> bitcast<u32>(2i))][(_e4141 & 3u)];
                    let _e4154 = ((_e4148 >> bitcast<u32>(((_e4138 - (_e4141 * 3u)) * 10u))) & 1023u);
                    let _e4157 = global_18.member[_e4154];
                    let _e4159 = (_e4157.xyz - _e1267);
                    let _e4160 = dot(_e4159, _e4159);
                    let _e4162 = (_e4160 * _e4157.w);
                    let _e4165 = clamp((1f - (_e4162 * _e4162)), 0f, 1f);
                    let _e4168 = (_e4159 * inverseSqrt(max(_e4160, 0.00000001f)));
                    let _e4171 = global_20.member[_e4154];
                    let _e4174 = global_21.member[_e4154];
                    let _e4182 = clamp(((dot(-(_e4168), _e4174.xyz) * _e4171.w) + _e4174.w), 0f, 1f);
                    let _e4189 = (_e4171.xyz * ((((_e4165 * _e4165) * _e4182) * _e4182) / max(_e4160, 0.0001f)));
                    phi_14723_ = _e4189;
                    if _e1277 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4193 = global.member_21[2u];
                                let _e4194 = u32(_e4193);
                                if (_e4154 < _e4194) {
                                    let _e4198 = global.member_26[_e4154];
                                    let _e4201 = global.member_15[_e4154];
                                    let _e4210 = (_e4198.z * max((_e4201 * vec4<f32>(_e1267.x, _e1267.y, _e1267.z, 1f)).w, 0f));
                                    let _e4213 = global.member_25[0u];
                                    let _e4219 = global.member_25[1u];
                                    let _e4222 = ((_e1267 + (_e1274 * (_e4210 * _e4213))) + (_e4168 * (_e4210 * _e4219)));
                                    let _e4227 = (_e4201 * vec4<f32>(_e4222.x, _e4222.y, _e4222.z, 1f));
                                    if (_e4227.w <= 0f) {
                                        phi_14613_ = 1f;
                                        break;
                                    }
                                    let _e4232 = (_e4227.xyz / vec3(_e4227.w));
                                    let _e4234 = (_e4232.x < 0f);
                                    phi_11590_ = _e4234;
                                    if !(_e4234) {
                                        phi_11590_ = (_e4232.x > 1f);
                                    }
                                    let _e4238 = phi_11590_;
                                    phi_11597_ = _e4238;
                                    if !(_e4238) {
                                        phi_11597_ = (_e4232.y < 0f);
                                    }
                                    let _e4243 = phi_11597_;
                                    phi_11604_ = _e4243;
                                    if !(_e4243) {
                                        phi_11604_ = (_e4232.y > 1f);
                                    }
                                    let _e4248 = phi_11604_;
                                    phi_11611_ = _e4248;
                                    if !(_e4248) {
                                        phi_11611_ = (_e4232.z > 1f);
                                    }
                                    let _e4253 = phi_11611_;
                                    if _e4253 {
                                        phi_14613_ = 1f;
                                        break;
                                    }
                                    let _e4256 = _e4198.xy;
                                    let _e4258 = global.member_23;
                                    let _e4259 = _e4258.zw;
                                    let _e4262 = global.member_25[3u];
                                    let _e4264 = (_e4256 + (_e4232.xy * _e4259));
                                    let _e4266 = global.member_22;
                                    let _e4267 = _e4266.xy;
                                    let _e4268 = (_e4267 * 0.5f);
                                    let _e4269 = (_e4256 + _e4268);
                                    let _e4271 = ((_e4256 + _e4259) - _e4268);
                                    let _e4276 = vec4<f32>(_e4269.x, _e4269.y, _e4271.x, _e4271.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4280 = global.member_25[2u];
                                            let _e4281 = i32(_e4280);
                                            if (_e4281 > 0i) {
                                                let _e4286 = global.member_10[3u];
                                                let _e4294 = (fract((52.982918f * fract(dot((_e4085 + vec2((5.588238f * _e4286))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_14612_ = vec2<f32>(cos(_e4294), sin(_e4294));
                                                phi_14610_ = 0f;
                                                phi_14609_ = 0f;
                                                phi_14608_ = 0i;
                                                loop {
                                                    let _e4301 = phi_14612_;
                                                    let _e4303 = phi_14610_;
                                                    let _e4305 = phi_14609_;
                                                    let _e4307 = phi_14608_;
                                                    local_89 = _e4305;
                                                    local_90 = _e4303;
                                                    if (_e4307 < _e4281) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4311 = ((f32(_e4307) + 0.5f) * (1f / f32(_e4281)));
                                                        let _e4315 = (1f - (0.5f * _e4311));
                                                        let _e4320 = clamp((_e4264 + ((_e4301 * sqrt(_e4311)) * (_e4267 * _e4262))), _e4276.xy, _e4276.zw);
                                                        let _e4325 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4320.x, _e4320.y, _e4232.z).xy, _e4232.z);
                                                        phi_14612_ = vec2<f32>(((_e4301.x * -0.7373688f) - (_e4301.y * 0.6754903f)), ((_e4301.x * 0.6754903f) + (_e4301.y * -0.7373688f)));
                                                        phi_14610_ = (_e4303 + _e4315);
                                                        phi_14609_ = (_e4305 + (_e4315 * _e4325));
                                                        phi_14608_ = (_e4307 + 1i);
                                                    }
                                                }
                                                let _e4340 = local_89;
                                                let _e4342 = local_90;
                                                phi_14611_ = (_e4340 / _e4342);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4347 = global.member_22[2u];
                                                    let _e4348 = i32(_e4347);
                                                    if (_e4348 <= 0i) {
                                                        let _e4352 = clamp(_e4264, _e4276.xy, _e4276.zw);
                                                        let _e4357 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4352.x, _e4352.y, _e4232.z).xy, _e4232.z);
                                                        phi_14607_ = _e4357;
                                                        break;
                                                    }
                                                    let _e4359 = ((_e4264 / _e4267) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4360 = floor(_e4359);
                                                    let _e4361 = (_e4359 - _e4360);
                                                    let _e4363 = (_e4348 == 1i);
                                                    if _e4363 {
                                                        let _e4364 = (_e4361 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e4364);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e4364);
                                                        let _e4370 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e4361) / _e4370) - vec2<f32>(1f, 1f));
                                                        let _e4374 = local_2[1i];
                                                        local_3[1i] = ((_e4361 / _e4374) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4378 = (_e4361 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e4378);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e4378);
                                                        let _e4386 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e4361 * 2f)) / _e4386) - vec2<f32>(2f, 2f));
                                                        let _e4391 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e4361) / _e4391);
                                                        let _e4394 = local_2[2i];
                                                        local_3[2i] = ((_e4361 / _e4394) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4399 = select(3i, 2i, _e4363);
                                                    phi_14600_ = 0f;
                                                    phi_14597_ = 0i;
                                                    loop {
                                                        let _e4401 = phi_14600_;
                                                        let _e4403 = phi_14597_;
                                                        local_91 = _e4401;
                                                        if (_e4403 < _e4399) {
                                                            phi_14606_ = _e4401;
                                                            phi_14603_ = 0i;
                                                            loop {
                                                                let _e4406 = phi_14606_;
                                                                let _e4408 = phi_14603_;
                                                                local_107 = _e4406;
                                                                if (_e4408 < _e4399) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4412 = local_3[_e4408][0u];
                                                                    let _e4415 = local_3[_e4403][1u];
                                                                    let _e4421 = clamp((_e4267 * ((_e4360 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4412, _e4415))), _e4276.xy, _e4276.zw);
                                                                    let _e4424 = local_2[_e4408][0u];
                                                                    let _e4427 = local_2[_e4403][1u];
                                                                    let _e4433 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4421.x, _e4421.y, _e4232.z).xy, _e4232.z);
                                                                    phi_14606_ = (_e4406 + ((_e4424 * _e4427) * _e4433));
                                                                    phi_14603_ = (_e4408 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5213 = local_107;
                                                            phi_14600_ = _e5213;
                                                            phi_14597_ = (_e4403 + 1i);
                                                        }
                                                    }
                                                    let _e4439 = local_91;
                                                    phi_14607_ = (_e4439 * select(0.0069444445f, 0.0625f, _e4363));
                                                    break;
                                                }
                                            }
                                            let _e4442 = phi_14607_;
                                            phi_14611_ = _e4442;
                                            break;
                                        }
                                    }
                                    let _e4444 = phi_14611_;
                                    phi_14613_ = _e4444;
                                    break;
                                }
                                let _e4445 = (_e4154 - _e4194);
                                let _e4448 = global.member_21[3u];
                                if (_e4445 >= u32(_e4448)) {
                                    phi_14613_ = 1f;
                                    break;
                                }
                                let _e4453 = global.member_27[_e4445];
                                let _e4456 = global.member_28[_e4445];
                                let _e4458 = _e4453.xyz;
                                let _e4461 = (_e4453.w * length((_e1267 - _e4458)));
                                let _e4464 = global.member_25[0u];
                                let _e4470 = global.member_25[1u];
                                let _e4474 = (((_e1267 + (_e1274 * (_e4461 * _e4464))) + (_e4168 * (_e4461 * _e4470))) - _e4458);
                                let _e4475 = abs(_e4474);
                                let _e4478 = (_e4475.x >= _e4475.y);
                                phi_11683_ = _e4478;
                                if _e4478 {
                                    phi_11683_ = (_e4475.x >= _e4475.z);
                                }
                                let _e4482 = phi_11683_;
                                if _e4482 {
                                    phi_14579_ = select(1i, 0i, (_e4474.x > 0f));
                                    phi_14577_ = _e4475.x;
                                } else {
                                    let _e4487 = (_e4475.y >= _e4475.z);
                                    if _e4487 {
                                        phi_14580_ = select(3i, 2i, (_e4474.y > 0f));
                                    } else {
                                        phi_14580_ = select(5i, 4i, (_e4474.z > 0f));
                                    }
                                    let _e4495 = phi_14580_;
                                    phi_14579_ = _e4495;
                                    phi_14577_ = select(_e4475.z, _e4475.y, _e4487);
                                }
                                let _e4498 = phi_14579_;
                                let _e4500 = phi_14577_;
                                if (_e4500 <= 0f) {
                                    phi_14613_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4503 = local_4[_e4498];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4506 = local_5[_e4498];
                                let _e4511 = global.member_24[2u];
                                let _e4514 = (vec2<f32>(dot(_e4474, _e4503), dot(_e4474, _e4506)) / vec2((_e4500 * _e4511)));
                                let _e4518 = (_e4456.z + (_e4456.w / _e4500));
                                if (_e4518 > 1f) {
                                    phi_14613_ = 1f;
                                    break;
                                }
                                let _e4533 = global.member_24;
                                let _e4534 = _e4533.xy;
                                let _e4536 = (_e4456.xy + (vec2<f32>(f32((_e4498 - (i32(floor((f32(_e4498) / f32(3i)))) * 3i))), f32((_e4498 / 3i))) * _e4534));
                                let _e4546 = global.member_25[3u];
                                let _e4548 = (_e4536 + (vec2<f32>((0.5f + (0.5f * _e4514.x)), (0.5f - (0.5f * _e4514.y))) * _e4534));
                                let _e4550 = global.member_22;
                                let _e4551 = _e4550.xy;
                                let _e4552 = (_e4551 * 0.5f);
                                let _e4553 = (_e4536 + _e4552);
                                let _e4555 = ((_e4536 + _e4534) - _e4552);
                                let _e4560 = vec4<f32>(_e4553.x, _e4553.y, _e4555.x, _e4555.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4564 = global.member_25[2u];
                                        let _e4565 = i32(_e4564);
                                        if (_e4565 > 0i) {
                                            let _e4570 = global.member_10[3u];
                                            let _e4578 = (fract((52.982918f * fract(dot((_e4085 + vec2((5.588238f * _e4570))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_14596_ = vec2<f32>(cos(_e4578), sin(_e4578));
                                            phi_14594_ = 0f;
                                            phi_14593_ = 0f;
                                            phi_14592_ = 0i;
                                            loop {
                                                let _e4585 = phi_14596_;
                                                let _e4587 = phi_14594_;
                                                let _e4589 = phi_14593_;
                                                let _e4591 = phi_14592_;
                                                local_92 = _e4589;
                                                local_93 = _e4587;
                                                if (_e4591 < _e4565) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4595 = ((f32(_e4591) + 0.5f) * (1f / f32(_e4565)));
                                                    let _e4599 = (1f - (0.5f * _e4595));
                                                    let _e4604 = clamp((_e4548 + ((_e4585 * sqrt(_e4595)) * (_e4551 * _e4546))), _e4560.xy, _e4560.zw);
                                                    let _e4609 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4604.x, _e4604.y, _e4518).xy, _e4518);
                                                    phi_14596_ = vec2<f32>(((_e4585.x * -0.7373688f) - (_e4585.y * 0.6754903f)), ((_e4585.x * 0.6754903f) + (_e4585.y * -0.7373688f)));
                                                    phi_14594_ = (_e4587 + _e4599);
                                                    phi_14593_ = (_e4589 + (_e4599 * _e4609));
                                                    phi_14592_ = (_e4591 + 1i);
                                                }
                                            }
                                            let _e4624 = local_92;
                                            let _e4626 = local_93;
                                            phi_14595_ = (_e4624 / _e4626);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4631 = global.member_22[2u];
                                                let _e4632 = i32(_e4631);
                                                if (_e4632 <= 0i) {
                                                    let _e4636 = clamp(_e4548, _e4560.xy, _e4560.zw);
                                                    let _e4641 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4636.x, _e4636.y, _e4518).xy, _e4518);
                                                    phi_14591_ = _e4641;
                                                    break;
                                                }
                                                let _e4643 = ((_e4548 / _e4551) + vec2<f32>(0.5f, 0.5f));
                                                let _e4644 = floor(_e4643);
                                                let _e4645 = (_e4643 - _e4644);
                                                let _e4647 = (_e4632 == 1i);
                                                if _e4647 {
                                                    let _e4648 = (_e4645 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e4648);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e4648);
                                                    let _e4654 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e4645) / _e4654) - vec2<f32>(1f, 1f));
                                                    let _e4658 = local[1i];
                                                    local_1[1i] = ((_e4645 / _e4658) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4662 = (_e4645 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4662);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4662);
                                                    let _e4670 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e4645 * 2f)) / _e4670) - vec2<f32>(2f, 2f));
                                                    let _e4675 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e4645) / _e4675);
                                                    let _e4678 = local[2i];
                                                    local_1[2i] = ((_e4645 / _e4678) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4683 = select(3i, 2i, _e4647);
                                                phi_14584_ = 0f;
                                                phi_14581_ = 0i;
                                                loop {
                                                    let _e4685 = phi_14584_;
                                                    let _e4687 = phi_14581_;
                                                    local_94 = _e4685;
                                                    if (_e4687 < _e4683) {
                                                        phi_14590_ = _e4685;
                                                        phi_14587_ = 0i;
                                                        loop {
                                                            let _e4690 = phi_14590_;
                                                            let _e4692 = phi_14587_;
                                                            local_108 = _e4690;
                                                            if (_e4692 < _e4683) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4696 = local_1[_e4692][0u];
                                                                let _e4699 = local_1[_e4687][1u];
                                                                let _e4705 = clamp((_e4551 * ((_e4644 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4696, _e4699))), _e4560.xy, _e4560.zw);
                                                                let _e4708 = local[_e4692][0u];
                                                                let _e4711 = local[_e4687][1u];
                                                                let _e4717 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4705.x, _e4705.y, _e4518).xy, _e4518);
                                                                phi_14590_ = (_e4690 + ((_e4708 * _e4711) * _e4717));
                                                                phi_14587_ = (_e4692 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5232 = local_108;
                                                        phi_14584_ = _e5232;
                                                        phi_14581_ = (_e4687 + 1i);
                                                    }
                                                }
                                                let _e4723 = local_94;
                                                phi_14591_ = (_e4723 * select(0.0069444445f, 0.0625f, _e4647));
                                                break;
                                            }
                                        }
                                        let _e4726 = phi_14591_;
                                        phi_14595_ = _e4726;
                                        break;
                                    }
                                }
                                let _e4728 = phi_14595_;
                                phi_14613_ = _e4728;
                                break;
                            }
                        }
                        let _e4730 = phi_14613_;
                        phi_14723_ = (_e4189 * _e4730);
                    }
                    let _e4733 = phi_14723_;
                    let _e4735 = normalize((_e4168 + _e1269));
                    let _e4737 = clamp(dot(_e1259, _e4168), 0f, 1f);
                    let _e4739 = clamp(dot(_e1259, _e4735), 0f, 1f);
                    let _e4745 = (_e3185 + (_e3222 * pow((1f - clamp(dot(_e1269, _e4735), 0f, 1f)), 5f)));
                    let _e4748 = (((_e4739 * _e4739) * _e3227) + 1f);
                    local_106 = (_e4136 + (((((vec3<f32>(1f, 1f, 1f) - _e4745) * _e3183) + ((_e4745 * ((_e3225 / ((3.1415927f * _e4748) * _e4748)) * (0.5f / max(((_e4737 * _e3237) + (_e3217 * sqrt((((_e4737 * _e4737) * _e3234) + _e3225)))), 0.00001f)))) * 3.1415927f)) * _e4737) * _e4733));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5199 = local_106;
                    phi_14725_ = _e5199;
                    phi_14576_ = (_e4138 + bitcast<u32>(1i));
                }
            }
            let _e5243 = local_109;
            phi_14921_ = _e5243;
        }
        let _e4773 = phi_14921_;
        phi_14917_ = _e4773;
    }
    let _e4775 = phi_14917_;
    let _e4778 = global_10.member_1[1u];
    let _e4782 = global_10.member_5;
    let _e4784 = textureSample(global_31, global_7, _e290);
    let _e4787 = global_29;
    let _e4793 = -(length(_e1268));
    let _e4796 = global.member_7[3u];
    let _e4802 = global.member_9[3u];
    phi_14985_ = (1f - exp((_e4793 * _e4796)));
    if (_e4802 != 0f) {
        let _e4806 = (_e4802 * (_e1267 - _e1266).y);
        if (abs(_e4806) < 0.0001f) {
            phi_14982_ = (1f - (0.5f * _e4806));
        } else {
            phi_14982_ = ((1f - exp(min(-(_e4806), 60f))) / _e4806);
        }
        let _e4817 = phi_14982_;
        let _e4821 = global.member_6[1u];
        let _e4824 = global.member_6[3u];
        phi_14985_ = (1f - exp(((_e4793 * (_e4796 * exp(min((-(_e4802) * (_e4821 - _e4824)), 30f)))) * _e4817)));
    }
    let _e4835 = phi_14985_;
    let _e4837 = global.member_7;
    let _e4840 = mix((mix(_e4775, _e2054, vec3(_e4778)) + ((_e4782.xyz * _e4784.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4787.yzw))), _e4837.xyz, vec3(_e4835));
    let _e4843 = global.member_33[3u];
    phi_14986_ = _e4840;
    if (_e4843 > 0.5f) {
        phi_14986_ = (_e4840 / (vec3<f32>(1f, 1f, 1f) + _e4840));
    }
    let _e4848 = phi_14986_;
    global_32 = vec4<f32>(_e4848.x, _e4848.y, _e4848.z, ((_e458 * _e461) * _e448.w));
    let _e4853 = global_34;
    let _e4854 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4854.w <= 0f) {
                phi_14987_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_14987_ = (((_e4854.xy / vec2(_e4854.w)) - (_e4853.xy / vec2(_e4853.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4868 = phi_14987_;
    global_33 = _e4868;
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
