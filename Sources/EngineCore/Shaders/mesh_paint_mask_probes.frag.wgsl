// Generated from mesh_paint_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 1b54b179ed1fad2e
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
@group(2) @binding(25) 
var<storage> global_5: type_44;
@group(2) @binding(14) 
var global_6: texture_2d<f32>;
@group(2) @binding(17) 
var global_7: sampler;
@group(2) @binding(15) 
var global_8: texture_2d<f32>;
@group(2) @binding(23) 
var global_9: sampler;
@group(2) @binding(2) 
var<uniform> global_10: type_52;
var<private> global_11: vec3<f32>;
var<private> global_12: vec4<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
var<private> global_16: vec3<f32>;
@group(2) @binding(11) 
var global_17: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_18: type_58;
var<private> global_19: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_20: type_58;
@group(2) @binding(5) 
var<uniform> global_21: type_58;
@group(2) @binding(6) 
var<uniform> global_22: type_61;
@group(2) @binding(7) 
var<uniform> global_23: type_61;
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
    var local_21: array<f32, 9>;
    var local_22: array<vec2<f32>, 3>;
    var local_23: array<vec2<f32>, 3>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec2<f32>, 3>;
    var local_26: array<vec3<f32>, 4>;
    var local_27: array<vec3<f32>, 4>;
    var phi_24419_: vec2<f32>;
    var phi_24420_: vec2<f32>;
    var phi_24421_: vec2<f32>;
    var phi_24422_: vec2<f32>;
    var phi_24423_: vec2<f32>;
    var phi_24424_: vec2<f32>;
    var phi_24425_: vec2<f32>;
    var phi_24426_: vec2<f32>;
    var phi_24427_: vec2<f32>;
    var phi_24428_: vec4<f32>;
    var phi_24429_: vec4<f32>;
    var phi_24430_: vec4<f32>;
    var phi_24601_: vec4<f32>;
    var phi_24579_: vec2<f32>;
    var phi_24552_: vec4<f32>;
    var phi_24532_: vec2<f32>;
    var phi_24507_: vec4<f32>;
    var phi_24488_: vec2<f32>;
    var phi_24469_: vec3<f32>;
    var phi_24449_: vec3<f32>;
    var phi_24431_: vec4<f32>;
    var phi_24434_: vec3<f32>;
    var phi_24432_: f32;
    var local_28: vec3<f32>;
    var phi_25469_: vec2<f32>;
    var phi_25395_: f32;
    var phi_24806_: vec3<f32>;
    var phi_24437_: vec3<f32>;
    var phi_24464_: vec3<f32>;
    var phi_25278_: vec4<f32>;
    var phi_24446_: vec3<f32>;
    var phi_24438_: vec3<f32>;
    var phi_24519_: vec2<f32>;
    var phi_24520_: vec3<f32>;
    var phi_24570_: vec3<f32>;
    var phi_24563_: vec2<f32>;
    var phi_24564_: vec3<f32>;
    var phi_24619_: vec3<f32>;
    var phi_24612_: vec2<f32>;
    var phi_24613_: vec3<f32>;
    var phi_24620_: vec3<f32>;
    var phi_24440_: vec2<f32>;
    var phi_24441_: vec3<f32>;
    var phi_24626_: vec3<f32>;
    var phi_24625_: vec3<f32>;
    var phi_24624_: vec3<f32>;
    var phi_24621_: f32;
    var phi_4785_: bool;
    var phi_24736_: vec3<f32>;
    var phi_24627_: i32;
    var phi_7468_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24629_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7658_: bool;
    var phi_7665_: bool;
    var phi_7672_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24646_: vec2<f32>;
    var phi_24644_: f32;
    var phi_24643_: f32;
    var phi_24642_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24634_: f32;
    var phi_24631_: i32;
    var phi_24640_: f32;
    var phi_24637_: i32;
    var local_39: f32;
    var phi_24641_: f32;
    var phi_24645_: f32;
    var phi_24647_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24658_: f32;
    var phi_8144_: bool;
    var phi_8151_: bool;
    var phi_8158_: bool;
    var local_44: f32;
    var phi_24676_: vec2<f32>;
    var phi_24674_: f32;
    var phi_24673_: f32;
    var phi_24672_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24664_: f32;
    var phi_24661_: i32;
    var phi_24670_: f32;
    var phi_24667_: i32;
    var local_47: f32;
    var phi_24671_: f32;
    var phi_24675_: f32;
    var phi_24677_: f32;
    var phi_24703_: f32;
    var phi_24700_: vec3<f32>;
    var phi_24702_: f32;
    var phi_24699_: vec3<f32>;
    var phi_24705_: vec3<f32>;
    var phi_24704_: f32;
    var local_48: f32;
    var local_49: f32;
    var phi_24765_: f32;
    var phi_24764_: f32;
    var phi_24763_: f32;
    var phi_24762_: i32;
    var phi_24772_: f32;
    var phi_24780_: f32;
    var phi_24776_: f32;
    var phi_24771_: f32;
    var phi_24767_: i32;
    var phi_26743_: f32;
    var phi_8647_: bool;
    var phi_8655_: bool;
    var local_50: f32;
    var phi_26747_: f32;
    var phi_26755_: f32;
    var phi_26754_: f32;
    var phi_26752_: f32;
    var phi_26744_: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var phi_24766_: f32;
    var phi_24785_: f32;
    var phi_25589_: f32;
    var phi_25588_: f32;
    var phi_25536_: vec3<f32>;
    var phi_25118_: vec4<f32>;
    var phi_25222_: vec4<f32>;
    var phi_25223_: vec4<f32>;
    var phi_25224_: vec4<f32>;
    var phi_25225_: f32;
    var phi_25250_: vec4<f32>;
    var phi_25262_: vec4<f32>;
    var phi_25263_: vec4<f32>;
    var phi_25264_: vec4<f32>;
    var phi_25332_: f32;
    var phi_25691_: f32;
    var phi_26248_: vec3<f32>;
    var phi_26247_: i32;
    var local_55: vec3<f32>;
    var phi_26249_: vec3<f32>;
    var phi_26259_: vec3<f32>;
    var phi_26258_: i32;
    var local_56: vec3<f32>;
    var phi_26260_: vec3<f32>;
    var phi_26266_: vec3<f32>;
    var phi_26265_: i32;
    var phi_26736_: f32;
    var phi_26787_: vec3<f32>;
    var phi_26786_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_26276_: vec3<f32>;
    var phi_26277_: vec3<f32>;
    var phi_26273_: u32;
    var phi_12169_: bool;
    var phi_12176_: bool;
    var phi_12183_: bool;
    var phi_12190_: bool;
    var phi_26629_: vec2<f32>;
    var phi_26627_: f32;
    var phi_26626_: f32;
    var phi_26625_: i32;
    var local_58: f32;
    var local_59: f32;
    var phi_26617_: f32;
    var phi_26614_: i32;
    var phi_26623_: f32;
    var phi_26620_: i32;
    var local_60: f32;
    var phi_26624_: f32;
    var phi_26628_: f32;
    var phi_12262_: bool;
    var phi_26597_: i32;
    var phi_26596_: i32;
    var phi_26594_: f32;
    var phi_26613_: vec2<f32>;
    var phi_26611_: f32;
    var phi_26610_: f32;
    var phi_26609_: i32;
    var local_61: f32;
    var local_62: f32;
    var phi_26601_: f32;
    var phi_26598_: i32;
    var phi_26607_: f32;
    var phi_26604_: i32;
    var local_63: f32;
    var phi_26608_: f32;
    var phi_26612_: f32;
    var phi_26630_: f32;
    var phi_26693_: vec3<f32>;
    var phi_26275_: vec3<f32>;
    var phi_25362_: vec4<f32>;
    var phi_25376_: vec4<f32>;
    var phi_25377_: vec4<f32>;
    var phi_25378_: vec4<f32>;
    var phi_25545_: f32;
    var phi_25527_: f32;
    var phi_25573_: vec3<f32>;
    var phi_25572_: vec3<f32>;
    var phi_25577_: f32;
    var phi_25576_: f32;
    var phi_25705_: vec3<f32>;
    var phi_25609_: vec3<f32>;
    var phi_25608_: i32;
    var local_64: vec3<f32>;
    var phi_25612_: i32;
    var phi_25613_: i32;
    var phi_25619_: i32;
    var phi_25620_: i32;
    var phi_25663_: vec3<f32>;
    var phi_25651_: vec2<f32>;
    var phi_25627_: vec3<f32>;
    var phi_5354_: bool;
    var phi_25647_: f32;
    var phi_25646_: vec3<f32>;
    var phi_25645_: i32;
    var local_65: vec3<f32>;
    var local_66: f32;
    var phi_25648_: vec3<f32>;
    var phi_25672_: vec3<f32>;
    var phi_25712_: vec3<f32>;
    var phi_25711_: i32;
    var phi_26242_: f32;
    var phi_26757_: vec3<f32>;
    var phi_26756_: vec3<f32>;
    var phi_25713_: vec3<f32>;
    var phi_25736_: i32;
    var phi_25737_: i32;
    var phi_25743_: i32;
    var phi_25744_: i32;
    var phi_25750_: vec3<f32>;
    var phi_25832_: vec3<f32>;
    var phi_25766_: f32;
    var phi_25765_: i32;
    var phi_25767_: f32;
    var phi_25768_: vec3<f32>;
    var phi_25769_: vec3<f32>;
    var phi_25770_: i32;
    var phi_25771_: i32;
    var phi_25777_: vec2<u32>;
    var phi_25779_: vec2<u32>;
    var phi_25782_: vec2<u32>;
    var phi_25783_: vec2<u32>;
    var phi_25784_: i32;
    var phi_25785_: i32;
    var phi_25791_: vec2<u32>;
    var phi_25793_: vec2<u32>;
    var phi_25796_: vec2<u32>;
    var phi_25797_: vec2<u32>;
    var phi_26771_: vec3<f32>;
    var phi_26770_: f32;
    var local_67: f32;
    var local_68: vec3<f32>;
    var phi_5472_: bool;
    var phi_25907_: f32;
    var phi_25906_: vec3<f32>;
    var phi_25905_: i32;
    var local_69: vec3<f32>;
    var local_70: f32;
    var phi_25908_: vec3<f32>;
    var phi_25942_: vec3<f32>;
    var phi_25941_: vec3<f32>;
    var phi_26200_: vec3<f32>;
    var phi_26199_: vec3<f32>;
    var phi_26043_: u32;
    var phi_18513_: bool;
    var phi_18520_: bool;
    var phi_18527_: bool;
    var phi_18534_: bool;
    var phi_26079_: vec2<f32>;
    var phi_26077_: f32;
    var phi_26076_: f32;
    var phi_26075_: i32;
    var local_71: f32;
    var local_72: f32;
    var phi_26067_: f32;
    var phi_26064_: i32;
    var phi_26073_: f32;
    var phi_26070_: i32;
    var local_73: f32;
    var phi_26074_: f32;
    var phi_26078_: f32;
    var phi_18606_: bool;
    var phi_26047_: i32;
    var phi_26046_: i32;
    var phi_26044_: f32;
    var phi_26063_: vec2<f32>;
    var phi_26061_: f32;
    var phi_26060_: f32;
    var phi_26059_: i32;
    var local_74: f32;
    var local_75: f32;
    var phi_26051_: f32;
    var phi_26048_: i32;
    var phi_26057_: f32;
    var phi_26054_: i32;
    var local_76: f32;
    var phi_26058_: f32;
    var phi_26062_: f32;
    var phi_26080_: f32;
    var phi_26197_: vec3<f32>;
    var phi_26278_: vec3<f32>;
    var phi_26274_: vec3<f32>;
    var phi_26361_: f32;
    var phi_26364_: f32;
    var phi_26374_: vec3<f32>;
    var phi_26373_: i32;
    var local_77: vec3<f32>;
    var phi_26375_: vec3<f32>;
    var phi_26379_: vec3<f32>;
    var phi_26378_: i32;
    var phi_26589_: f32;
    var phi_26801_: vec3<f32>;
    var phi_26800_: vec3<f32>;
    var phi_26380_: vec3<f32>;
    var phi_26415_: vec3<f32>;
    var phi_26416_: vec3<f32>;
    var phi_26588_: vec2<f32>;
    var local_78: vec2<f32>;
    var local_79: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: f32;
    var local_84: f32;
    var local_85: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var local_88: vec3<f32>;
    var local_89: vec3<f32>;
    var local_90: vec3<f32>;
    var local_91: f32;
    var local_92: f32;
    var local_93: vec3<f32>;
    var local_94: vec3<f32>;

    let _e294 = global_10.member_2;
    let _e296 = global_25;
    let _e300 = global_10.member_2[2u];
    let _e303 = global_10.member_3;
    let _e308 = global_10.member_3[2u];
    let _e310 = vec2<f32>((dot(_e294.xy, _e296) + _e300), (dot(_e303.xy, _e296) + _e308));
    let _e313 = global_10.member_7[0u];
    let _e314 = (_e313 > 0f);
    if _e314 {
        let _e317 = global_10.member_7[1u];
        let _e318 = global_14;
        let _e319 = global_15;
        let _e320 = global_16;
        let _e323 = global_11;
        let _e326 = normalize((transpose(mat3x3<f32>(_e318, _e319, _e320)) * normalize(_e323)));
        let _e329 = max((abs(_e326) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e330 = (_e329 * _e329);
        let _e338 = (_e330 / vec3(max(((_e330.x + _e330.y) + _e330.z), 0.00000001f)));
        let _e339 = global_13;
        let _e340 = (_e339 * _e313);
        let _e341 = dpdx(_e339);
        let _e342 = (_e341 * _e313);
        let _e343 = dpdy(_e339);
        let _e344 = (_e343 * _e313);
        let _e346 = global_10.member_7;
        let _e347 = _e346.zw;
        let _e350 = ((_e317 > 0.5f) && (_e317 < 1.5f));
        if _e350 {
            phi_24419_ = _e340.yz;
        } else {
            phi_24419_ = vec2<f32>(_e340.z, -(_e340.y));
        }
        let _e357 = phi_24419_;
        let _e358 = (_e357 + _e347);
        let _e359 = (_e317 > 1.5f);
        if _e359 {
            phi_24420_ = _e340.zx;
        } else {
            phi_24420_ = _e340.xz;
        }
        let _e363 = phi_24420_;
        let _e364 = (_e363 + _e347);
        if _e350 {
            phi_24421_ = _e340.yx;
        } else {
            phi_24421_ = vec2<f32>(_e340.x, -(_e340.y));
        }
        let _e371 = phi_24421_;
        let _e372 = (_e371 + _e347);
        if _e350 {
            phi_24422_ = _e342.yz;
        } else {
            phi_24422_ = vec2<f32>(_e342.z, -(_e342.y));
        }
        let _e379 = phi_24422_;
        if _e350 {
            phi_24423_ = _e344.yz;
        } else {
            phi_24423_ = vec2<f32>(_e344.z, -(_e344.y));
        }
        let _e386 = phi_24423_;
        let _e391 = vec4<f32>(_e379.x, _e379.y, _e386.x, _e386.y);
        if _e359 {
            phi_24424_ = _e342.zx;
        } else {
            phi_24424_ = _e342.xz;
        }
        let _e395 = phi_24424_;
        if _e359 {
            phi_24425_ = _e344.zx;
        } else {
            phi_24425_ = _e344.xz;
        }
        let _e399 = phi_24425_;
        let _e404 = vec4<f32>(_e395.x, _e395.y, _e399.x, _e399.y);
        if _e350 {
            phi_24426_ = _e342.yx;
        } else {
            phi_24426_ = vec2<f32>(_e342.x, -(_e342.y));
        }
        let _e411 = phi_24426_;
        if _e350 {
            phi_24427_ = _e344.yx;
        } else {
            phi_24427_ = vec2<f32>(_e344.x, -(_e344.y));
        }
        let _e418 = phi_24427_;
        let _e423 = vec4<f32>(_e411.x, _e411.y, _e418.x, _e418.y);
        phi_24428_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e338.x > 0f) {
            let _e428 = textureSampleGrad(global_26, global_7, _e358, _e391.xy, _e391.zw);
            phi_24428_ = (_e428 * _e338.x);
        }
        let _e431 = phi_24428_;
        phi_24429_ = _e431;
        if (_e338.y > 0f) {
            let _e436 = textureSampleGrad(global_26, global_7, _e364, _e404.xy, _e404.zw);
            phi_24429_ = (_e431 + (_e436 * _e338.y));
        }
        let _e440 = phi_24429_;
        phi_24430_ = _e440;
        if (_e338.z > 0f) {
            let _e445 = textureSampleGrad(global_26, global_7, _e372, _e423.xy, _e423.zw);
            phi_24430_ = (_e440 + (_e445 * _e338.z));
        }
        let _e449 = phi_24430_;
        phi_24601_ = _e423;
        phi_24579_ = _e372;
        phi_24552_ = _e404;
        phi_24532_ = _e364;
        phi_24507_ = _e391;
        phi_24488_ = _e358;
        phi_24469_ = _e338;
        phi_24449_ = _e326;
        phi_24431_ = _e449;
    } else {
        let _e450 = textureSample(global_26, global_7, _e310);
        phi_24601_ = vec4<f32>();
        phi_24579_ = vec2<f32>();
        phi_24552_ = vec4<f32>();
        phi_24532_ = vec2<f32>();
        phi_24507_ = vec4<f32>();
        phi_24488_ = vec2<f32>();
        phi_24469_ = vec3<f32>();
        phi_24449_ = vec3<f32>();
        phi_24431_ = _e450;
    }
    let _e452 = phi_24601_;
    let _e454 = phi_24579_;
    let _e456 = phi_24552_;
    let _e458 = phi_24532_;
    let _e460 = phi_24507_;
    let _e462 = phi_24488_;
    let _e464 = phi_24469_;
    let _e466 = phi_24449_;
    let _e468 = phi_24431_;
    let _e469 = global_27;
    let _e470 = _e469.xyz;
    let _e472 = global_10.member;
    let _e475 = _e468.xyz;
    let _e479 = global_10.member[3u];
    let _e484 = global_10.member_6[0u];
    if ((_e479 * _e468.w) < _e484) {
        discard;
    }
    let _e487 = global_27[3u];
    let _e488 = global_28;
    let _e490 = (((_e470 * _e472.xyz) * _e475) * _e488.xyz);
    let _e492 = global_28[3u];
    let _e496 = global_10.member_1[0u];
    phi_24434_ = _e490;
    if (_e496 > 0.5f) {
        let _e498 = global_19;
        let _e501 = floor((_e498.xz * vec2<f32>(0.5f, 0.5f)));
        let _e505 = abs((_e501.x + _e501.y));
        phi_24434_ = (_e490 * select(0.75f, 1f, ((_e505 - (floor((_e505 / 2f)) * 2f)) < 0.5f)));
    }
    let _e514 = phi_24434_;
    let _e517 = global_10.member_3[3u];
    phi_25469_ = vec2<f32>(0f, 0f);
    phi_25395_ = 0f;
    phi_24806_ = _e514;
    if (_e517 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e522 = global_10.member_2[3u];
                let _e524 = vec4<f32>(_e522, _e517, 0f, 0f).xyy;
                let _e526 = floor((_e524 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e528 = (_e524 - (_e526 * 65536f));
                let _e530 = floor((_e528 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e532 = (_e528 - (_e530 * 256f));
                let _e544 = (_e526.y - 128f);
                let _e551 = (floor((_e544 * 0.03125f)) * 0.33333334f);
                let _e555 = global_11;
                let _e556 = normalize(_e555);
                let _e557 = global_12;
                let _e558 = _e557.xyz;
                let _e559 = dot(_e556, _e558);
                let _e565 = ((_e559 / max(length((_e558 - (_e556 * _e559))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e532.x, _e530.x, _e526.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_78 = (vec2<f32>(_e532.y, _e530.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e565) < -2f) {
                    phi_24432_ = 0f;
                    break;
                }
                let _e568 = global_13;
                let _e569 = (_e568 * (4f * exp2(((_e544 - (floor((_e544 / 32f)) * 32f)) * 0.33333334f))));
                let _e570 = floor(_e569);
                let _e571 = (_e569 - _e570);
                let _e575 = ((_e571 * _e571) * (vec3<f32>(3f, 3f, 3f) - (_e571 * 2f)));
                let _e577 = bitcast<vec3<u32>>(vec3<i32>(_e570));
                let _e586 = ((((_e577.x * 1597334677u) ^ (_e577.y * 3812015801u)) ^ (_e577.z * 2798796415u)) * 1597334677u);
                let _e595 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(1f, 0f, 0f))));
                let _e604 = ((((_e595.x * 1597334677u) ^ (_e595.y * 3812015801u)) ^ (_e595.z * 2798796415u)) * 1597334677u);
                let _e615 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(0f, 1f, 0f))));
                let _e624 = ((((_e615.x * 1597334677u) ^ (_e615.y * 3812015801u)) ^ (_e615.z * 2798796415u)) * 1597334677u);
                let _e633 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(1f, 1f, 0f))));
                let _e642 = ((((_e633.x * 1597334677u) ^ (_e633.y * 3812015801u)) ^ (_e633.z * 2798796415u)) * 1597334677u);
                let _e654 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(0f, 0f, 1f))));
                let _e663 = ((((_e654.x * 1597334677u) ^ (_e654.y * 3812015801u)) ^ (_e654.z * 2798796415u)) * 1597334677u);
                let _e672 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(1f, 0f, 1f))));
                let _e681 = ((((_e672.x * 1597334677u) ^ (_e672.y * 3812015801u)) ^ (_e672.z * 2798796415u)) * 1597334677u);
                let _e691 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(0f, 1f, 1f))));
                let _e700 = ((((_e691.x * 1597334677u) ^ (_e691.y * 3812015801u)) ^ (_e691.z * 2798796415u)) * 1597334677u);
                let _e709 = bitcast<vec3<u32>>(vec3<i32>((_e570 + vec3<f32>(1f, 1f, 1f))));
                let _e718 = ((((_e709.x * 1597334677u) ^ (_e709.y * 3812015801u)) ^ (_e709.z * 2798796415u)) * 1597334677u);
                let _e731 = ((_e569 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e732 = floor(_e731);
                let _e733 = (_e731 - _e732);
                let _e737 = ((_e733 * _e733) * (vec3<f32>(3f, 3f, 3f) - (_e733 * 2f)));
                let _e739 = bitcast<vec3<u32>>(vec3<i32>(_e732));
                let _e748 = ((((_e739.x * 1597334677u) ^ (_e739.y * 3812015801u)) ^ (_e739.z * 2798796415u)) * 1597334677u);
                let _e757 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(1f, 0f, 0f))));
                let _e766 = ((((_e757.x * 1597334677u) ^ (_e757.y * 3812015801u)) ^ (_e757.z * 2798796415u)) * 1597334677u);
                let _e777 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(0f, 1f, 0f))));
                let _e786 = ((((_e777.x * 1597334677u) ^ (_e777.y * 3812015801u)) ^ (_e777.z * 2798796415u)) * 1597334677u);
                let _e795 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(1f, 1f, 0f))));
                let _e804 = ((((_e795.x * 1597334677u) ^ (_e795.y * 3812015801u)) ^ (_e795.z * 2798796415u)) * 1597334677u);
                let _e816 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(0f, 0f, 1f))));
                let _e825 = ((((_e816.x * 1597334677u) ^ (_e816.y * 3812015801u)) ^ (_e816.z * 2798796415u)) * 1597334677u);
                let _e834 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(1f, 0f, 1f))));
                let _e843 = ((((_e834.x * 1597334677u) ^ (_e834.y * 3812015801u)) ^ (_e834.z * 2798796415u)) * 1597334677u);
                let _e853 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(0f, 1f, 1f))));
                let _e862 = ((((_e853.x * 1597334677u) ^ (_e853.y * 3812015801u)) ^ (_e853.z * 2798796415u)) * 1597334677u);
                let _e871 = bitcast<vec3<u32>>(vec3<i32>((_e732 + vec3<f32>(1f, 1f, 1f))));
                let _e880 = ((((_e871.x * 1597334677u) ^ (_e871.y * 3812015801u)) ^ (_e871.z * 2798796415u)) * 1597334677u);
                let _e893 = mix(0.45f, 0.05f, _e551);
                phi_24432_ = smoothstep(-(_e893), _e893, ((_e565 + -24.45f) + ((((mix(mix(mix((f32(((_e586 ^ (_e586 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e604 ^ (_e604 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e575.x), mix((f32(((_e624 ^ (_e624 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e642 ^ (_e642 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e575.x), _e575.y), mix(mix((f32(((_e663 ^ (_e663 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e681 ^ (_e681 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e575.x), mix((f32(((_e700 ^ (_e700 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e718 ^ (_e718 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e575.x), _e575.y), _e575.z) * 0.65f) + (mix(mix(mix((f32(((_e748 ^ (_e748 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e766 ^ (_e766 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e737.x), mix((f32(((_e786 ^ (_e786 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e804 ^ (_e804 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e737.x), _e737.y), mix(mix((f32(((_e825 ^ (_e825 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e843 ^ (_e843 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e737.x), mix((f32(((_e862 ^ (_e862 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e880 ^ (_e880 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e737.x), _e737.y), _e737.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e551))));
                break;
            }
        }
        let _e902 = phi_24432_;
        let _e904 = local_28;
        let _e9001 = local_78;
        phi_25469_ = _e9001;
        phi_25395_ = _e902;
        phi_24806_ = mix(_e514, ((_e470 * _e904) * mix(vec3<f32>(1f, 1f, 1f), (_e475 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e902));
    }
    let _e912 = phi_25469_;
    let _e914 = phi_25395_;
    let _e916 = phi_24806_;
    let _e917 = global_11;
    let _e918 = normalize(_e917);
    let _e921 = global_10.member_6[3u];
    let _e922 = (_e921 < -0.5f);
    phi_25278_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_24446_ = _e466;
    phi_24438_ = _e918;
    if _e922 {
        let _e923 = textureSample(global_24, global_7, _e296);
        let _e924 = global_12;
        let _e925 = _e924.xyz;
        let _e928 = (_e925 - (_e918 * dot(_e918, _e925)));
        phi_24437_ = _e918;
        if (dot(_e928, _e928) > 0.000000000001f) {
            let _e931 = normalize(_e928);
            let _e934 = global_12[3u];
            phi_24437_ = normalize((((_e931 * ((_e923.x * 2f) - 1f)) + ((cross(_e918, _e931) * select(1f, -1f, (_e934 < 0f))) * ((_e923.y * 2f) - 1f))) + (_e918 * ((_e923.z * 2f) - 1f))));
        }
        let _e954 = phi_24437_;
        phi_24464_ = _e466;
        if _e314 {
            let _e955 = global_14;
            let _e956 = global_15;
            let _e957 = global_16;
            phi_24464_ = normalize((transpose(mat3x3<f32>(_e955, _e956, _e957)) * _e954));
        }
        let _e963 = phi_24464_;
        phi_25278_ = _e923;
        phi_24446_ = _e963;
        phi_24438_ = _e954;
    }
    let _e965 = phi_25278_;
    let _e967 = phi_24446_;
    let _e969 = phi_24438_;
    let _e972 = global_10.member_6[1u];
    let _e973 = (_e972 > 0.5f);
    if (_e973 && _e314) {
        let _e977 = global_10.member_7[1u];
        let _e980 = ((_e977 > 0.5f) && (_e977 < 1.5f));
        let _e982 = sign((_e967 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24570_ = vec3<f32>(0f, 0f, 0f);
        if (_e464.x > 0f) {
            let _e985 = vec3(_e980);
            let _e986 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e985);
            let _e987 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e985);
            let _e989 = vec3<f32>(_e982.x, 0f, 0f);
            let _e992 = textureSampleGrad(global_17, global_7, _e462, _e460.xy, _e460.zw);
            let _e995 = global_10.member_6[2u];
            if (_e995 > 0.5f) {
                if (_e995 > 1.5f) {
                    phi_24519_ = _e992.xw;
                } else {
                    phi_24519_ = _e992.xy;
                }
                let _e1001 = phi_24519_;
                let _e1003 = ((_e1001 * 2f) - vec2<f32>(1f, 1f));
                phi_24520_ = vec3<f32>(_e1003.x, _e1003.y, sqrt(clamp((1f - dot(_e1003, _e1003)), 0f, 1f)));
            } else {
                phi_24520_ = ((_e992.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1015 = phi_24520_;
            let _e1018 = global_10.member_4[2u];
            let _e1020 = (_e1015.xy * _e1018);
            let _e1025 = vec3<f32>(_e1020.x, _e1015.y, _e1015.z);
            let _e1035 = (vec3<f32>(dot(_e967, _e986), dot(_e967, _e987), dot(_e967, _e989)) + vec3<f32>(0f, 0f, 1f));
            let _e1036 = (vec3<f32>(_e1025.x, _e1020.y, _e1025.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1042 = (((_e1035 * dot(_e1035, _e1036)) / vec3(_e1035.z)) - _e1036);
            phi_24570_ = ((((_e986 * _e1042.x) + (_e987 * _e1042.y)) + (_e989 * _e1042.z)) * _e464.x);
        }
        let _e1053 = phi_24570_;
        phi_24619_ = _e1053;
        if (_e464.y > 0f) {
            let _e1057 = vec3((_e977 > 1.5f));
            let _e1058 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1057);
            let _e1059 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1057);
            let _e1061 = vec3<f32>(0f, _e982.y, 0f);
            let _e1064 = textureSampleGrad(global_17, global_7, _e458, _e456.xy, _e456.zw);
            let _e1067 = global_10.member_6[2u];
            if (_e1067 > 0.5f) {
                if (_e1067 > 1.5f) {
                    phi_24563_ = _e1064.xw;
                } else {
                    phi_24563_ = _e1064.xy;
                }
                let _e1073 = phi_24563_;
                let _e1075 = ((_e1073 * 2f) - vec2<f32>(1f, 1f));
                phi_24564_ = vec3<f32>(_e1075.x, _e1075.y, sqrt(clamp((1f - dot(_e1075, _e1075)), 0f, 1f)));
            } else {
                phi_24564_ = ((_e1064.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1087 = phi_24564_;
            let _e1090 = global_10.member_4[2u];
            let _e1092 = (_e1087.xy * _e1090);
            let _e1097 = vec3<f32>(_e1092.x, _e1087.y, _e1087.z);
            let _e1107 = (vec3<f32>(dot(_e967, _e1058), dot(_e967, _e1059), dot(_e967, _e1061)) + vec3<f32>(0f, 0f, 1f));
            let _e1108 = (vec3<f32>(_e1097.x, _e1092.y, _e1097.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1114 = (((_e1107 * dot(_e1107, _e1108)) / vec3(_e1107.z)) - _e1108);
            phi_24619_ = (_e1053 + ((((_e1058 * _e1114.x) + (_e1059 * _e1114.y)) + (_e1061 * _e1114.z)) * _e464.y));
        }
        let _e1126 = phi_24619_;
        phi_24620_ = _e1126;
        if (_e464.z > 0f) {
            let _e1129 = vec3(_e980);
            let _e1130 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1129);
            let _e1131 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1129);
            let _e1133 = vec3<f32>(0f, 0f, _e982.z);
            let _e1136 = textureSampleGrad(global_17, global_7, _e454, _e452.xy, _e452.zw);
            let _e1139 = global_10.member_6[2u];
            if (_e1139 > 0.5f) {
                if (_e1139 > 1.5f) {
                    phi_24612_ = _e1136.xw;
                } else {
                    phi_24612_ = _e1136.xy;
                }
                let _e1145 = phi_24612_;
                let _e1147 = ((_e1145 * 2f) - vec2<f32>(1f, 1f));
                phi_24613_ = vec3<f32>(_e1147.x, _e1147.y, sqrt(clamp((1f - dot(_e1147, _e1147)), 0f, 1f)));
            } else {
                phi_24613_ = ((_e1136.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1159 = phi_24613_;
            let _e1162 = global_10.member_4[2u];
            let _e1164 = (_e1159.xy * _e1162);
            let _e1169 = vec3<f32>(_e1164.x, _e1159.y, _e1159.z);
            let _e1179 = (vec3<f32>(dot(_e967, _e1130), dot(_e967, _e1131), dot(_e967, _e1133)) + vec3<f32>(0f, 0f, 1f));
            let _e1180 = (vec3<f32>(_e1169.x, _e1164.y, _e1169.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1186 = (((_e1179 * dot(_e1179, _e1180)) / vec3(_e1179.z)) - _e1180);
            phi_24620_ = (_e1126 + ((((_e1130 * _e1186.x) + (_e1131 * _e1186.y)) + (_e1133 * _e1186.z)) * _e464.z));
        }
        let _e1198 = phi_24620_;
        let _e1199 = global_14;
        let _e1200 = global_15;
        let _e1201 = global_16;
        let _e1204 = cross(_e1199, _e1200);
        phi_24624_ = normalize(((mat3x3<f32>(cross(_e1200, _e1201), cross(_e1201, _e1199), _e1204) * _e1198) * select(1f, -1f, (dot(_e1204, _e1201) < 0f))));
    } else {
        phi_24625_ = _e969;
        if _e973 {
            let _e1212 = global_12;
            let _e1213 = _e1212.xyz;
            let _e1216 = (_e1213 - (_e969 * dot(_e969, _e1213)));
            phi_24626_ = _e969;
            if (dot(_e1216, _e1216) > 0.000000000001f) {
                let _e1219 = normalize(_e1216);
                let _e1222 = global_12[3u];
                let _e1226 = textureSample(global_17, global_7, _e310);
                let _e1229 = global_10.member_6[2u];
                if (_e1229 > 0.5f) {
                    if (_e1229 > 1.5f) {
                        phi_24440_ = _e1226.xw;
                    } else {
                        phi_24440_ = _e1226.xy;
                    }
                    let _e1235 = phi_24440_;
                    let _e1237 = ((_e1235 * 2f) - vec2<f32>(1f, 1f));
                    phi_24441_ = vec3<f32>(_e1237.x, _e1237.y, sqrt(clamp((1f - dot(_e1237, _e1237)), 0f, 1f)));
                } else {
                    phi_24441_ = ((_e1226.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1249 = phi_24441_;
                let _e1252 = global_10.member_4[2u];
                let _e1254 = (_e1249.xy * _e1252);
                phi_24626_ = normalize((((_e1219 * _e1254.x) + ((cross(_e969, _e1219) * select(1f, -1f, (_e1222 < 0f))) * _e1254.y)) + (_e969 * _e1249.z)));
            }
            let _e1265 = phi_24626_;
            phi_24625_ = _e1265;
        }
        let _e1267 = phi_24625_;
        phi_24624_ = _e1267;
    }
    let _e1269 = phi_24624_;
    let _e1272 = global_10.member_5[3u];
    let _e1273 = (_e1272 > 0.5f);
    if _e1273 {
        let _e1276 = global_10.member_1[2u];
        phi_24621_ = clamp(_e1276, 0f, 1f);
    } else {
        phi_24621_ = 0f;
    }
    let _e1279 = phi_24621_;
    phi_4785_ = _e1273;
    if _e1273 {
        let _e1280 = global_29;
        phi_4785_ = !(_e1280);
    }
    let _e1283 = phi_4785_;
    phi_24736_ = _e1269;
    if (_e1283 && (_e1279 <= 0f)) {
        phi_24736_ = -(_e1269);
    }
    let _e1288 = phi_24736_;
    let _e1290 = global.member_4;
    let _e1292 = normalize(_e1290.xyz);
    let _e1294 = global.member_6;
    let _e1295 = _e1294.xyz;
    let _e1296 = global_19;
    let _e1297 = (_e1295 - _e1296);
    let _e1298 = normalize(_e1297);
    let _e1300 = normalize((_e1292 + _e1298));
    let _e1301 = global_29;
    let _e1303 = (_e918 * select(-1f, 1f, _e1301));
    let _e1305 = global_30[0u];
    let _e1306 = (_e1305 > 0.5f);
    let _e1309 = global.member_5[3u];
    phi_25588_ = 1f;
    phi_25536_ = _e916;
    if ((_e1309 > 0.5f) && _e1306) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1315 = global.member_21[0u];
                let _e1316 = i32(_e1315);
                let _e1318 = global.member_20;
                let _e1323 = global.member_20[3u];
                let _e1324 = (dot(_e1318.xyz, _e1296) + _e1323);
                phi_24627_ = 0i;
                local_48 = _e1324;
                local_49 = _e1324;
                local_50 = _e1324;
                loop {
                    let _e1326 = phi_24627_;
                    local_29 = _e1326;
                    local_30 = _e1326;
                    local_31 = _e1326;
                    local_32 = _e1326;
                    local_33 = _e1326;
                    local_34 = _e1326;
                    local_35 = _e1326;
                    local_40 = _e1326;
                    local_41 = _e1326;
                    local_42 = _e1326;
                    let _e1328 = (_e1326 < (_e1316 - 1i));
                    phi_7468_ = _e1328;
                    if _e1328 {
                        let _e1331 = global.member_16[_e1326];
                        phi_7468_ = (_e1324 > _e1331);
                    }
                    let _e1334 = phi_7468_;
                    if _e1334 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24627_ = (_e1326 + 1i);
                    }
                }
                let _e1338 = local_29;
                let _e1340 = global.member_16[_e1338];
                if (_e1324 > _e1340) {
                    phi_24705_ = vec3<f32>(1f, 1f, 1f);
                    phi_24704_ = 1f;
                    break;
                }
                let _e1342 = dot(_e1303, _e1292);
                let _e1346 = sqrt(max((1f - (_e1342 * _e1342)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1350 = global.member_25[2u];
                        let _e1351 = (_e1350 <= 0f);
                        local_36 = _e1350;
                        local_43 = _e1351;
                        local_44 = _e1350;
                        if _e1351 {
                            let _e1354 = global.member_22[2u];
                            phi_24629_ = _e1354;
                            break;
                        }
                        let _e1357 = global.member_14[0i];
                        let _e1360 = local_30;
                        let _e1362 = global.member_14[_e1360];
                        let _e1382 = global.member_25[3u];
                        phi_24629_ = max((_e1382 * (length(vec3<f32>(_e1362[0].x, _e1362[1].x, _e1362[2].x)) / length(vec3<f32>(_e1357[0].x, _e1357[1].x, _e1357[2].x)))), min(_e1382, 1f));
                        break;
                    }
                }
                let _e1387 = phi_24629_;
                let _e1390 = local_31;
                let _e1392 = global.member_18[_e1390];
                let _e1397 = (_e1296 + (_e1303 * (_e1392 * (1f + (_e1387 * _e1346)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1401 = local_32;
                        let _e1403 = global.member_14[_e1401];
                        let _e1408 = (_e1403 * vec4<f32>(_e1397.x, _e1397.y, _e1397.z, 1f));
                        let _e1410 = (_e1408.x < 0f);
                        phi_7658_ = _e1410;
                        if !(_e1410) {
                            phi_7658_ = (_e1408.x > 1f);
                        }
                        let _e1414 = phi_7658_;
                        phi_7665_ = _e1414;
                        if !(_e1414) {
                            phi_7665_ = (_e1408.y < 0f);
                        }
                        let _e1419 = phi_7665_;
                        phi_7672_ = _e1419;
                        if !(_e1419) {
                            phi_7672_ = (_e1408.y > 1f);
                        }
                        let _e1424 = phi_7672_;
                        if _e1424 {
                            phi_24647_ = 1f;
                            break;
                        }
                        let _e1426 = local_33;
                        let _e1430 = local_34;
                        let _e1436 = global.member_23;
                        let _e1437 = _e1436.xy;
                        let _e1438 = (vec2<f32>(f32((_e1426 & 1i)), f32((_e1430 >> bitcast<u32>(1i)))) * _e1437);
                        let _e1443 = local_35;
                        let _e1445 = global.member_19[_e1443];
                        let _e1446 = (min(_e1408.z, 1f) - _e1445);
                        let _e1449 = (_e1438 + (_e1408.xy * _e1437));
                        let _e1451 = global.member_22;
                        let _e1452 = _e1451.xy;
                        let _e1453 = (_e1452 * 0.5f);
                        let _e1454 = (_e1438 + _e1453);
                        let _e1456 = ((_e1438 + _e1437) - _e1453);
                        let _e1461 = vec4<f32>(_e1454.x, _e1454.y, _e1456.x, _e1456.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1464 = local_36;
                                let _e1465 = i32(_e1464);
                                if (_e1465 > 0i) {
                                    let _e1468 = global_3;
                                    let _e1472 = global.member_10[3u];
                                    let _e1480 = (fract((52.982918f * fract(dot((_e1468.xy + vec2((5.588238f * _e1472))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24646_ = vec2<f32>(cos(_e1480), sin(_e1480));
                                    phi_24644_ = 0f;
                                    phi_24643_ = 0f;
                                    phi_24642_ = 0i;
                                    loop {
                                        let _e1487 = phi_24646_;
                                        let _e1489 = phi_24644_;
                                        let _e1491 = phi_24643_;
                                        let _e1493 = phi_24642_;
                                        local_37 = _e1491;
                                        local_38 = _e1489;
                                        if (_e1493 < _e1465) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1497 = ((f32(_e1493) + 0.5f) * (1f / f32(_e1465)));
                                            let _e1501 = (1f - (0.5f * _e1497));
                                            let _e1506 = clamp((_e1449 + ((_e1487 * sqrt(_e1497)) * (_e1452 * _e1387))), _e1461.xy, _e1461.zw);
                                            let _e1511 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1506.x, _e1506.y, _e1446).xy, _e1446);
                                            phi_24646_ = vec2<f32>(((_e1487.x * -0.7373688f) - (_e1487.y * 0.6754903f)), ((_e1487.x * 0.6754903f) + (_e1487.y * -0.7373688f)));
                                            phi_24644_ = (_e1489 + _e1501);
                                            phi_24643_ = (_e1491 + (_e1501 * _e1511));
                                            phi_24642_ = (_e1493 + 1i);
                                        }
                                    }
                                    let _e1526 = local_37;
                                    let _e1528 = local_38;
                                    phi_24645_ = (_e1526 / _e1528);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1533 = global.member_22[2u];
                                        let _e1534 = i32(_e1533);
                                        if (_e1534 <= 0i) {
                                            let _e1538 = clamp(_e1449, _e1461.xy, _e1461.zw);
                                            let _e1543 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1538.x, _e1538.y, _e1446).xy, _e1446);
                                            phi_24641_ = _e1543;
                                            break;
                                        }
                                        let _e1545 = ((_e1449 / _e1452) + vec2<f32>(0.5f, 0.5f));
                                        let _e1546 = floor(_e1545);
                                        let _e1547 = (_e1545 - _e1546);
                                        let _e1549 = (_e1534 == 1i);
                                        if _e1549 {
                                            let _e1550 = (_e1547 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1550);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1550);
                                            let _e1556 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1547) / _e1556) - vec2<f32>(1f, 1f));
                                            let _e1560 = local_24[1i];
                                            local_25[1i] = ((_e1547 / _e1560) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1564 = (_e1547 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1564);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1564);
                                            let _e1572 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1547 * 2f)) / _e1572) - vec2<f32>(2f, 2f));
                                            let _e1577 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1547) / _e1577);
                                            let _e1580 = local_24[2i];
                                            local_25[2i] = ((_e1547 / _e1580) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1585 = select(3i, 2i, _e1549);
                                        phi_24634_ = 0f;
                                        phi_24631_ = 0i;
                                        loop {
                                            let _e1587 = phi_24634_;
                                            let _e1589 = phi_24631_;
                                            local_39 = _e1587;
                                            if (_e1589 < _e1585) {
                                                phi_24640_ = _e1587;
                                                phi_24637_ = 0i;
                                                loop {
                                                    let _e1592 = phi_24640_;
                                                    let _e1594 = phi_24637_;
                                                    local_79 = _e1592;
                                                    if (_e1594 < _e1585) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1598 = local_25[_e1594][0u];
                                                        let _e1601 = local_25[_e1589][1u];
                                                        let _e1607 = clamp((_e1452 * ((_e1546 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1598, _e1601))), _e1461.xy, _e1461.zw);
                                                        let _e1610 = local_24[_e1594][0u];
                                                        let _e1613 = local_24[_e1589][1u];
                                                        let _e1619 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1607.x, _e1607.y, _e1446).xy, _e1446);
                                                        phi_24640_ = (_e1592 + ((_e1610 * _e1613) * _e1619));
                                                        phi_24637_ = (_e1594 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9048 = local_79;
                                                phi_24634_ = _e9048;
                                                phi_24631_ = (_e1589 + 1i);
                                            }
                                        }
                                        let _e1625 = local_39;
                                        phi_24641_ = (_e1625 * select(0.0069444445f, 0.0625f, _e1549));
                                        break;
                                    }
                                }
                                let _e1628 = phi_24641_;
                                phi_24645_ = _e1628;
                                break;
                            }
                        }
                        let _e1630 = phi_24645_;
                        phi_24647_ = _e1630;
                        break;
                    }
                }
                let _e1632 = phi_24647_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1634 = local_40;
                let _e1636 = local_26[_e1634];
                let _e1639 = local_41;
                let _e1641 = global.member_17[_e1639];
                phi_24702_ = _e1632;
                phi_24699_ = _e1636;
                if (_e1324 > _e1641) {
                    let _e1645 = ((_e1324 - _e1641) / (_e1340 - _e1641));
                    let _e1647 = local_42;
                    let _e1648 = (_e1647 + 1i);
                    if (_e1648 < _e1316) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1652 = local_43;
                                if _e1652 {
                                    let _e1655 = global.member_22[2u];
                                    phi_24658_ = _e1655;
                                    break;
                                }
                                let _e1658 = global.member_14[0i];
                                let _e1661 = global.member_14[_e1648];
                                let _e1681 = global.member_25[3u];
                                phi_24658_ = max((_e1681 * (length(vec3<f32>(_e1661[0].x, _e1661[1].x, _e1661[2].x)) / length(vec3<f32>(_e1658[0].x, _e1658[1].x, _e1658[2].x)))), min(_e1681, 1f));
                                break;
                            }
                        }
                        let _e1686 = phi_24658_;
                        let _e1689 = global.member_18[_e1648];
                        let _e1694 = (_e1296 + (_e1303 * (_e1689 * (1f + (_e1686 * _e1346)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1698 = global.member_14[_e1648];
                                let _e1703 = (_e1698 * vec4<f32>(_e1694.x, _e1694.y, _e1694.z, 1f));
                                let _e1705 = (_e1703.x < 0f);
                                phi_8144_ = _e1705;
                                if !(_e1705) {
                                    phi_8144_ = (_e1703.x > 1f);
                                }
                                let _e1709 = phi_8144_;
                                phi_8151_ = _e1709;
                                if !(_e1709) {
                                    phi_8151_ = (_e1703.y < 0f);
                                }
                                let _e1714 = phi_8151_;
                                phi_8158_ = _e1714;
                                if !(_e1714) {
                                    phi_8158_ = (_e1703.y > 1f);
                                }
                                let _e1719 = phi_8158_;
                                if _e1719 {
                                    phi_24677_ = 1f;
                                    break;
                                }
                                let _e1727 = global.member_23;
                                let _e1728 = _e1727.xy;
                                let _e1729 = (vec2<f32>(f32((_e1648 & 1i)), f32((_e1648 >> bitcast<u32>(1i)))) * _e1728);
                                let _e1734 = global.member_19[_e1648];
                                let _e1735 = (min(_e1703.z, 1f) - _e1734);
                                let _e1738 = (_e1729 + (_e1703.xy * _e1728));
                                let _e1740 = global.member_22;
                                let _e1741 = _e1740.xy;
                                let _e1742 = (_e1741 * 0.5f);
                                let _e1743 = (_e1729 + _e1742);
                                let _e1745 = ((_e1729 + _e1728) - _e1742);
                                let _e1750 = vec4<f32>(_e1743.x, _e1743.y, _e1745.x, _e1745.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1753 = local_44;
                                        let _e1754 = i32(_e1753);
                                        if (_e1754 > 0i) {
                                            let _e1757 = global_3;
                                            let _e1761 = global.member_10[3u];
                                            let _e1769 = (fract((52.982918f * fract(dot((_e1757.xy + vec2((5.588238f * _e1761))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24676_ = vec2<f32>(cos(_e1769), sin(_e1769));
                                            phi_24674_ = 0f;
                                            phi_24673_ = 0f;
                                            phi_24672_ = 0i;
                                            loop {
                                                let _e1776 = phi_24676_;
                                                let _e1778 = phi_24674_;
                                                let _e1780 = phi_24673_;
                                                let _e1782 = phi_24672_;
                                                local_45 = _e1780;
                                                local_46 = _e1778;
                                                if (_e1782 < _e1754) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1786 = ((f32(_e1782) + 0.5f) * (1f / f32(_e1754)));
                                                    let _e1790 = (1f - (0.5f * _e1786));
                                                    let _e1795 = clamp((_e1738 + ((_e1776 * sqrt(_e1786)) * (_e1741 * _e1686))), _e1750.xy, _e1750.zw);
                                                    let _e1800 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1795.x, _e1795.y, _e1735).xy, _e1735);
                                                    phi_24676_ = vec2<f32>(((_e1776.x * -0.7373688f) - (_e1776.y * 0.6754903f)), ((_e1776.x * 0.6754903f) + (_e1776.y * -0.7373688f)));
                                                    phi_24674_ = (_e1778 + _e1790);
                                                    phi_24673_ = (_e1780 + (_e1790 * _e1800));
                                                    phi_24672_ = (_e1782 + 1i);
                                                }
                                            }
                                            let _e1815 = local_45;
                                            let _e1817 = local_46;
                                            phi_24675_ = (_e1815 / _e1817);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1822 = global.member_22[2u];
                                                let _e1823 = i32(_e1822);
                                                if (_e1823 <= 0i) {
                                                    let _e1827 = clamp(_e1738, _e1750.xy, _e1750.zw);
                                                    let _e1832 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1827.x, _e1827.y, _e1735).xy, _e1735);
                                                    phi_24671_ = _e1832;
                                                    break;
                                                }
                                                let _e1834 = ((_e1738 / _e1741) + vec2<f32>(0.5f, 0.5f));
                                                let _e1835 = floor(_e1834);
                                                let _e1836 = (_e1834 - _e1835);
                                                let _e1838 = (_e1823 == 1i);
                                                if _e1838 {
                                                    let _e1839 = (_e1836 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1839);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1839);
                                                    let _e1845 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1836) / _e1845) - vec2<f32>(1f, 1f));
                                                    let _e1849 = local_22[1i];
                                                    local_23[1i] = ((_e1836 / _e1849) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1853 = (_e1836 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1853);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1853);
                                                    let _e1861 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1836 * 2f)) / _e1861) - vec2<f32>(2f, 2f));
                                                    let _e1866 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1836) / _e1866);
                                                    let _e1869 = local_22[2i];
                                                    local_23[2i] = ((_e1836 / _e1869) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1874 = select(3i, 2i, _e1838);
                                                phi_24664_ = 0f;
                                                phi_24661_ = 0i;
                                                loop {
                                                    let _e1876 = phi_24664_;
                                                    let _e1878 = phi_24661_;
                                                    local_47 = _e1876;
                                                    if (_e1878 < _e1874) {
                                                        phi_24670_ = _e1876;
                                                        phi_24667_ = 0i;
                                                        loop {
                                                            let _e1881 = phi_24670_;
                                                            let _e1883 = phi_24667_;
                                                            local_80 = _e1881;
                                                            if (_e1883 < _e1874) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1887 = local_23[_e1883][0u];
                                                                let _e1890 = local_23[_e1878][1u];
                                                                let _e1896 = clamp((_e1741 * ((_e1835 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1887, _e1890))), _e1750.xy, _e1750.zw);
                                                                let _e1899 = local_22[_e1883][0u];
                                                                let _e1902 = local_22[_e1878][1u];
                                                                let _e1908 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1896.x, _e1896.y, _e1735).xy, _e1735);
                                                                phi_24670_ = (_e1881 + ((_e1899 * _e1902) * _e1908));
                                                                phi_24667_ = (_e1883 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9073 = local_80;
                                                        phi_24664_ = _e9073;
                                                        phi_24661_ = (_e1878 + 1i);
                                                    }
                                                }
                                                let _e1914 = local_47;
                                                phi_24671_ = (_e1914 * select(0.0069444445f, 0.0625f, _e1838));
                                                break;
                                            }
                                        }
                                        let _e1917 = phi_24671_;
                                        phi_24675_ = _e1917;
                                        break;
                                    }
                                }
                                let _e1919 = phi_24675_;
                                phi_24677_ = _e1919;
                                break;
                            }
                        }
                        let _e1921 = phi_24677_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1924 = local_27[_e1648];
                        phi_24703_ = mix(_e1632, _e1921, _e1645);
                        phi_24700_ = mix(_e1636, _e1924, vec3(_e1645));
                    } else {
                        phi_24703_ = mix(_e1632, 1f, _e1645);
                        phi_24700_ = _e1636;
                    }
                    let _e1929 = phi_24703_;
                    let _e1931 = phi_24700_;
                    phi_24702_ = _e1929;
                    phi_24699_ = _e1931;
                }
                let _e1933 = phi_24702_;
                let _e1935 = phi_24699_;
                let _e1938 = global.member_22[3u];
                phi_24705_ = select(vec3<f32>(1f, 1f, 1f), _e1935, vec3((_e1938 > 0.5f)));
                phi_24704_ = _e1933;
                break;
            }
        }
        let _e1943 = phi_24705_;
        let _e1945 = phi_24704_;
        phi_25589_ = _e1945;
        if (_e1945 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1949 = smoothstep(0f, 0.05f, dot(_e1288, _e1292));
                    let _e1952 = global.member_21[1u];
                    if ((_e1952 < 0.5f) || (_e1949 <= 0f)) {
                        phi_24785_ = 1f;
                        break;
                    }
                    let _e1958 = global.member_24[3u];
                    let _e1959 = i32(_e1958);
                    let _e1960 = global_3;
                    let _e1962 = vec2<i32>(_e1960.xy);
                    let _e1972 = i32(_e1952);
                    let _e1974 = local_48;
                    let _e1978 = local_49;
                    phi_24765_ = 0f;
                    phi_24764_ = 255f;
                    phi_24763_ = 0f;
                    phi_24762_ = -1i;
                    phi_24772_ = (0.1f * _e1978);
                    loop {
                        let _e1981 = phi_24765_;
                        let _e1983 = phi_24764_;
                        let _e1985 = phi_24763_;
                        let _e1987 = phi_24762_;
                        let _e1989 = phi_24772_;
                        local_51 = _e1985;
                        local_52 = _e1985;
                        local_53 = _e1981;
                        local_54 = _e1983;
                        if (_e1987 <= 1i) {
                            phi_24780_ = _e1985;
                            phi_24776_ = _e1981;
                            phi_24771_ = _e1989;
                            phi_24767_ = -1i;
                            phi_26743_ = _e1983;
                            loop {
                                let _e1992 = phi_24780_;
                                let _e1994 = phi_24776_;
                                let _e1996 = phi_24771_;
                                let _e1998 = phi_24767_;
                                let _e2000 = phi_26743_;
                                local_81 = _e1994;
                                local_82 = _e2000;
                                local_83 = _e1992;
                                local_84 = _e1996;
                                if (_e1998 <= 1i) {
                                    let _e2003 = ((_e1962 >> bitcast<vec2<u32>>(vec2(_e1959))) + vec2<i32>(_e1998, _e1987));
                                    let _e2005 = (_e2003.x < 0i);
                                    phi_8647_ = _e2005;
                                    if !(_e2005) {
                                        phi_8647_ = (_e2003.y < 0i);
                                    }
                                    let _e2010 = phi_8647_;
                                    phi_8655_ = _e2010;
                                    if !(_e2010) {
                                        phi_8655_ = (_e2003.x >= _e1972);
                                    }
                                    let _e2014 = phi_8655_;
                                    if _e2014 {
                                        phi_26755_ = _e1992;
                                        phi_26754_ = _e1994;
                                        phi_26752_ = _e1996;
                                        phi_26744_ = _e2000;
                                        continue;
                                    }
                                    let _e2019 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1962) / vec2(f32((1i << bitcast<u32>(_e1959))))) - vec2<f32>(_e2003)))), vec2<f32>(0f, 0f));
                                    let _e2022 = (_e2019.x * _e2019.y);
                                    let _e2028 = global_4.member[((_e2003.y * _e1972) + _e2003.x)];
                                    let _e2032 = local_50;
                                    let _e2034 = abs((bitcast<f32>((_e2028 & 4294967040u)) - _e2032));
                                    let _e2035 = (_e2034 < _e1996);
                                    phi_26747_ = _e2000;
                                    if _e2035 {
                                        phi_26747_ = f32((_e2028 & 255u));
                                    }
                                    let _e2039 = phi_26747_;
                                    let _e2040 = select(_e1996, _e2034, _e2035);
                                    if ((_e2022 <= 0f) || (_e2034 > ((0.005f * _e1974) + 0.001f))) {
                                        phi_26755_ = _e1992;
                                        phi_26754_ = _e1994;
                                        phi_26752_ = _e2040;
                                        phi_26744_ = _e2039;
                                        continue;
                                    }
                                    phi_26755_ = (_e1992 + _e2022);
                                    phi_26754_ = (_e1994 + (_e2022 * f32((_e2028 & 255u))));
                                    phi_26752_ = _e2040;
                                    phi_26744_ = _e2039;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2050 = phi_26755_;
                                    let _e2052 = phi_26754_;
                                    let _e2054 = phi_26752_;
                                    let _e2056 = phi_26744_;
                                    phi_24780_ = _e2050;
                                    phi_24776_ = _e2052;
                                    phi_24771_ = _e2054;
                                    phi_24767_ = (_e1998 + 1i);
                                    phi_26743_ = _e2056;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9091 = local_81;
                            phi_24765_ = _e9091;
                            let _e9094 = local_82;
                            phi_24764_ = _e9094;
                            let _e9097 = local_83;
                            phi_24763_ = _e9097;
                            phi_24762_ = (_e1987 + 1i);
                            let _e9101 = local_84;
                            phi_24772_ = _e9101;
                        }
                    }
                    let _e2060 = local_51;
                    if (_e2060 > 0f) {
                        let _e2063 = local_52;
                        let _e2066 = local_53;
                        phi_24766_ = (_e2066 / (255f * _e2063));
                    } else {
                        let _e2069 = local_54;
                        phi_24766_ = (_e2069 * 0.003921569f);
                    }
                    let _e2072 = phi_24766_;
                    phi_24785_ = mix(1f, _e2072, _e1949);
                    break;
                }
            }
            let _e2075 = phi_24785_;
            phi_25589_ = (_e1945 * _e2075);
        }
        let _e2078 = phi_25589_;
        phi_25588_ = _e2078;
        phi_25536_ = (_e916 * _e1943);
    }
    let _e2081 = phi_25588_;
    let _e2083 = phi_25536_;
    let _e2085 = global.member_5;
    let _e2089 = global.member_4[3u];
    let _e2090 = (_e2085.xyz * _e2089);
    let _e2091 = (_e921 > 0.5f);
    if _e2091 {
        phi_25225_ = 1f;
    } else {
        let _e2094 = global_10.member_4[3u];
        if _e314 {
            phi_25118_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e2099 = textureSampleGrad(global_24, global_7, _e462, _e460.xy, _e460.zw);
                phi_25118_ = (_e2099 * _e464.x);
            }
            let _e2102 = phi_25118_;
            phi_25222_ = _e2102;
            if (_e464.y > 0f) {
                let _e2107 = textureSampleGrad(global_24, global_7, _e458, _e456.xy, _e456.zw);
                phi_25222_ = (_e2102 + (_e2107 * _e464.y));
            }
            let _e2111 = phi_25222_;
            phi_25223_ = _e2111;
            if (_e464.z > 0f) {
                let _e2116 = textureSampleGrad(global_24, global_7, _e454, _e452.xy, _e452.zw);
                phi_25223_ = (_e2111 + (_e2116 * _e464.z));
            }
            let _e2120 = phi_25223_;
            phi_25224_ = _e2120;
        } else {
            let _e2121 = textureSample(global_24, global_7, _e310);
            phi_25224_ = _e2121;
        }
        let _e2123 = phi_25224_;
        phi_25225_ = (1f + (_e2094 * (_e2123.x - 1f)));
    }
    let _e2129 = phi_25225_;
    phi_25332_ = _e2129;
    if _e922 {
        let _e2132 = global_10.member_4[3u];
        if _e314 {
            phi_25250_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e2137 = textureSampleGrad(global_31, global_7, _e462, _e460.xy, _e460.zw);
                phi_25250_ = (_e2137 * _e464.x);
            }
            let _e2140 = phi_25250_;
            phi_25262_ = _e2140;
            if (_e464.y > 0f) {
                let _e2145 = textureSampleGrad(global_31, global_7, _e458, _e456.xy, _e456.zw);
                phi_25262_ = (_e2140 + (_e2145 * _e464.y));
            }
            let _e2149 = phi_25262_;
            phi_25263_ = _e2149;
            if (_e464.z > 0f) {
                let _e2154 = textureSampleGrad(global_31, global_7, _e454, _e452.xy, _e452.zw);
                phi_25263_ = (_e2149 + (_e2154 * _e464.z));
            }
            let _e2158 = phi_25263_;
            phi_25264_ = _e2158;
        } else {
            let _e2159 = textureSample(global_31, global_7, _e310);
            phi_25264_ = _e2159;
        }
        let _e2161 = phi_25264_;
        phi_25332_ = ((1f + (_e2132 * (_e2161.x - 1f))) * _e965.w);
    }
    let _e2169 = phi_25332_;
    let _e2171 = global_12[3u];
    let _e2172 = abs(_e2171);
    phi_25691_ = _e2169;
    if (_e2172 > 0f) {
        phi_25691_ = (_e2169 * min(_e2172, 1f));
    }
    let _e2177 = phi_25691_;
    if !(_e1273) {
        let _e2179 = dot(_e1288, _e1292);
        let _e2186 = global_10.member_1[3u];
        let _e2190 = global_10.member_1[2u];
        let _e2197 = global.member_29[0u];
        let _e2198 = (_e2197 > 0.5f);
        if _e2198 {
            let _e2200 = global.member_29;
            let _e2207 = ((_e2200.z * _e1288.x) - (_e2200.w * _e1288.z));
            let _e2211 = ((_e2200.w * _e1288.x) + (_e2200.z * _e1288.z));
            let _e2215 = (1.092548f * _e2207);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1288.y), (0.488603f * _e2211), (0.488603f * _e2207), (_e2215 * _e1288.y), ((1.092548f * _e1288.y) * _e2211), (0.315392f * (((3f * _e2211) * _e2211) - 1f)), (_e2215 * _e2211), (0.546274f * ((_e2207 * _e2207) - (_e1288.y * _e1288.y))));
            phi_26248_ = vec3<f32>(0f, 0f, 0f);
            phi_26247_ = 0i;
            loop {
                let _e2230 = phi_26248_;
                let _e2232 = phi_26247_;
                local_55 = _e2230;
                if (_e2232 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2236 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2232, 0i)), 0i);
                    let _e2239 = local_21[_e2232];
                    phi_26248_ = (_e2230 + (_e2236.xyz * _e2239));
                    phi_26247_ = (_e2232 + 1i);
                }
            }
            let _e2244 = local_55;
            let _e2248 = global.member_29[1u];
            phi_26249_ = (max(_e2244, vec3<f32>(0f, 0f, 0f)) * _e2248);
        } else {
            let _e2251 = global.member_9;
            let _e2254 = global.member_8;
            let _e2263 = global.member_8[3u];
            phi_26249_ = (mix(_e2251.xyz, _e2254.xyz, vec3(((_e1288.y * 0.5f) + 0.5f))) * _e2263);
        }
        let _e2266 = phi_26249_;
        let _e2272 = ((_e2083 * ((_e2266 * _e2177) + ((_e2090 * max(_e2179, 0f)) * _e2081))) + ((_e2090 * ((pow(max(dot(_e1288, _e1300), 0f), _e2186) * _e2190) * step(0f, _e2179))) * _e2081));
        let _e2275 = global.member_34[1u];
        phi_26276_ = _e2272;
        if (_e2275 > 0.5f) {
            if _e2198 {
                let _e2278 = global.member_29;
                let _e2285 = ((_e2278.z * _e1288.x) - (_e2278.w * _e1288.z));
                let _e2289 = ((_e2278.w * _e1288.x) + (_e2278.z * _e1288.z));
                let _e2293 = (1.092548f * _e2285);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1288.y), (0.488603f * _e2289), (0.488603f * _e2285), (_e2293 * _e1288.y), ((1.092548f * _e1288.y) * _e2289), (0.315392f * (((3f * _e2289) * _e2289) - 1f)), (_e2293 * _e2289), (0.546274f * ((_e2285 * _e2285) - (_e1288.y * _e1288.y))));
                phi_26259_ = vec3<f32>(0f, 0f, 0f);
                phi_26258_ = 0i;
                loop {
                    let _e2308 = phi_26259_;
                    let _e2310 = phi_26258_;
                    local_56 = _e2308;
                    if (_e2310 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2314 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2310, 0i)), 0i);
                        let _e2317 = local_20[_e2310];
                        phi_26259_ = (_e2308 + (_e2314.xyz * _e2317));
                        phi_26258_ = (_e2310 + 1i);
                    }
                }
                let _e2322 = local_56;
                let _e2326 = global.member_29[1u];
                phi_26260_ = (max(_e2322, vec3<f32>(0f, 0f, 0f)) * _e2326);
            } else {
                let _e2329 = global.member_9;
                let _e2332 = global.member_8;
                let _e2341 = global.member_8[3u];
                phi_26260_ = (mix(_e2329.xyz, _e2332.xyz, vec3(((_e1288.y * 0.5f) + 0.5f))) * _e2341);
            }
            let _e2344 = phi_26260_;
            let _e2348 = global.member_34[0u];
            phi_26266_ = _e2344;
            phi_26265_ = 0i;
            loop {
                let _e2351 = phi_26266_;
                let _e2353 = phi_26265_;
                local_57 = _e2351;
                if (_e2353 < i32(_e2275)) {
                    let _e2356 = (8i * (i32(_e2348) + _e2353));
                    let _e2360 = global_5.member[(_e2356 + 3i)];
                    let _e2361 = bitcast<vec4<f32>>(_e2360);
                    let _e2364 = global_5.member[_e2356];
                    let _e2365 = bitcast<vec4<f32>>(_e2364);
                    let _e2369 = global_5.member[(_e2356 + 1i)];
                    let _e2370 = bitcast<vec4<f32>>(_e2369);
                    let _e2374 = global_5.member[(_e2356 + 2i)];
                    let _e2375 = bitcast<vec4<f32>>(_e2374);
                    let _e2376 = _e2365.xyz;
                    let _e2380 = _e2370.xyz;
                    let _e2384 = _e2375.xyz;
                    let _e2388 = vec3<f32>((dot(_e2376, _e1296) + _e2365.w), (dot(_e2380, _e1296) + _e2370.w), (dot(_e2384, _e1296) + _e2375.w));
                    let _e2389 = _e2361.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2393 = (_e2389 - abs(_e2388));
                            let _e2398 = min(_e2393.x, min(_e2393.y, _e2393.z));
                            if (_e2398 <= 0f) {
                                phi_26736_ = 0f;
                                break;
                            }
                            if (_e2361.w <= 0f) {
                                phi_26736_ = 1f;
                                break;
                            }
                            let _e2402 = min((_e2398 / _e2361.w), 1f);
                            phi_26736_ = ((_e2402 * _e2402) * (3f - (2f * _e2402)));
                            break;
                        }
                    }
                    let _e2408 = phi_26736_;
                    if (_e2408 <= 0f) {
                        phi_26786_ = _e2351;
                        continue;
                    }
                    let _e2413 = global_5.member[(_e2356 + 4i)];
                    let _e2415 = bitcast<vec4<f32>>(_e2413).xyz;
                    let _e2419 = global_5.member[(_e2356 + 5i)];
                    let _e2420 = bitcast<vec4<f32>>(_e2419);
                    let _e2425 = global_5.member[(_e2356 + 6i)][0u];
                    let _e2426 = bitcast<i32>(_e2425);
                    let _e2427 = dot(_e2376, _e1288);
                    let _e2428 = dot(_e2380, _e1288);
                    let _e2429 = dot(_e2384, _e1288);
                    let _e2430 = vec3<f32>(_e2427, _e2428, _e2429);
                    let _e2436 = ((_e1296 + (_e1288 * _e2420.x)) + (_e1298 * _e2420.y));
                    let _e2451 = clamp(((((vec3<f32>((dot(_e2376, _e2436) + _e2365.w), (dot(_e2380, _e2436) + _e2370.w), (dot(_e2384, _e2436) + _e2375.w)) + _e2389) / max((_e2389 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2415) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2415 - vec3<f32>(1f, 1f, 1f)));
                    let _e2452 = vec3<i32>(_e2415);
                    let _e2456 = min(vec3<i32>(_e2451), max((_e2452 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2458 = (_e2451 - vec3<f32>(_e2456));
                    let _e2459 = (0.488603f * _e2428);
                    let _e2460 = (0.488603f * _e2429);
                    let _e2461 = (0.488603f * _e2427);
                    let _e2462 = (1.092548f * _e2427);
                    let _e2463 = (_e2462 * _e2428);
                    let _e2465 = ((1.092548f * _e2428) * _e2429);
                    let _e2469 = (0.315392f * (((3f * _e2429) * _e2429) - 1f));
                    let _e2470 = (_e2462 * _e2429);
                    let _e2474 = (0.546274f * ((_e2427 * _e2427) - (_e2428 * _e2428)));
                    let _e2475 = (_e2452 - vec3<i32>(1i, 1i, 1i));
                    let _e2476 = min(_e2456, _e2475);
                    let _e2487 = (_e2426 + ((_e2476.x + (_e2452.x * (_e2476.y + (_e2452.y * _e2476.z)))) * 4i));
                    let _e2488 = (vec3<f32>(1f, 1f, 1f) - _e2458);
                    let _e2495 = ((((((vec3<f32>(_e2476) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2415) * _e2389) * 2f) - _e2389) - _e2388);
                    let _e2501 = (dot((_e2495 * inverseSqrt(max(dot(_e2495, _e2495), 0.0000000001f))), _e2430) + 1f);
                    let _e2504 = (_e2488.x * _e2488.y);
                    let _e2511 = (_e2487 + 3i);
                    let _e2515 = global_5.member[_e2511][1u];
                    let _e2520 = (((_e2504 * _e2488.z) * ((0.25f * (_e2501 * _e2501)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2515).y > 0.5f)));
                    let _e2523 = global_5.member[_e2487];
                    let _e2527 = global_5.member[(_e2487 + 1i)];
                    let _e2531 = global_5.member[(_e2487 + 2i)];
                    let _e2534 = global_5.member[_e2511];
                    let _e2536 = unpack2x16float(_e2523.x);
                    let _e2538 = unpack2x16float(_e2523.y);
                    let _e2540 = unpack2x16float(_e2523.z);
                    let _e2542 = unpack2x16float(_e2523.w);
                    let _e2544 = unpack2x16float(_e2527.x);
                    let _e2546 = unpack2x16float(_e2527.y);
                    let _e2548 = unpack2x16float(_e2527.z);
                    let _e2550 = unpack2x16float(_e2527.w);
                    let _e2552 = unpack2x16float(_e2531.x);
                    let _e2554 = unpack2x16float(_e2531.y);
                    let _e2556 = unpack2x16float(_e2531.z);
                    let _e2558 = unpack2x16float(_e2531.w);
                    let _e2560 = unpack2x16float(_e2534.x);
                    let _e2616 = ((((((((((vec3<f32>(_e2536.x, _e2536.y, _e2538.x) * 0.282095f) + (vec3<f32>(_e2538.y, _e2540.x, _e2540.y) * _e2459)) + (vec3<f32>(_e2542.x, _e2542.y, _e2544.x) * _e2460)) + (vec3<f32>(_e2544.y, _e2546.x, _e2546.y) * _e2461)) + (vec3<f32>(_e2548.x, _e2548.y, _e2550.x) * _e2463)) + (vec3<f32>(_e2550.y, _e2552.x, _e2552.y) * _e2465)) + (vec3<f32>(_e2554.x, _e2554.y, _e2556.x) * _e2469)) + (vec3<f32>(_e2556.y, _e2558.x, _e2558.y) * _e2470)) + (vec3<f32>(_e2560.x, _e2560.y, unpack2x16float(_e2534.y).x) * _e2474)) * _e2520);
                    let _e2622 = min((_e2456 + vec3<i32>(1i, 0i, 0i)), _e2475);
                    let _e2631 = (_e2426 + ((_e2622.x + (_e2452.x * (_e2622.y + (_e2452.y * _e2622.z)))) * 4i));
                    let _e2638 = ((((((vec3<f32>(_e2622) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2415) * _e2389) * 2f) - _e2389) - _e2388);
                    let _e2644 = (dot((_e2638 * inverseSqrt(max(dot(_e2638, _e2638), 0.0000000001f))), _e2430) + 1f);
                    let _e2646 = (_e2458.x * _e2488.y);
                    let _e2652 = (_e2631 + 3i);
                    let _e2656 = global_5.member[_e2652][1u];
                    let _e2661 = (((_e2646 * _e2488.z) * ((0.25f * (_e2644 * _e2644)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2656).y > 0.5f)));
                    let _e2664 = global_5.member[_e2631];
                    let _e2668 = global_5.member[(_e2631 + 1i)];
                    let _e2672 = global_5.member[(_e2631 + 2i)];
                    let _e2675 = global_5.member[_e2652];
                    let _e2677 = unpack2x16float(_e2664.x);
                    let _e2679 = unpack2x16float(_e2664.y);
                    let _e2681 = unpack2x16float(_e2664.z);
                    let _e2683 = unpack2x16float(_e2664.w);
                    let _e2685 = unpack2x16float(_e2668.x);
                    let _e2687 = unpack2x16float(_e2668.y);
                    let _e2689 = unpack2x16float(_e2668.z);
                    let _e2691 = unpack2x16float(_e2668.w);
                    let _e2693 = unpack2x16float(_e2672.x);
                    let _e2695 = unpack2x16float(_e2672.y);
                    let _e2697 = unpack2x16float(_e2672.z);
                    let _e2699 = unpack2x16float(_e2672.w);
                    let _e2701 = unpack2x16float(_e2675.x);
                    let _e2757 = ((((((((((vec3<f32>(_e2677.x, _e2677.y, _e2679.x) * 0.282095f) + (vec3<f32>(_e2679.y, _e2681.x, _e2681.y) * _e2459)) + (vec3<f32>(_e2683.x, _e2683.y, _e2685.x) * _e2460)) + (vec3<f32>(_e2685.y, _e2687.x, _e2687.y) * _e2461)) + (vec3<f32>(_e2689.x, _e2689.y, _e2691.x) * _e2463)) + (vec3<f32>(_e2691.y, _e2693.x, _e2693.y) * _e2465)) + (vec3<f32>(_e2695.x, _e2695.y, _e2697.x) * _e2469)) + (vec3<f32>(_e2697.y, _e2699.x, _e2699.y) * _e2470)) + (vec3<f32>(_e2701.x, _e2701.y, unpack2x16float(_e2675.y).x) * _e2474)) * _e2661);
                    let _e2764 = min((_e2456 + vec3<i32>(0i, 1i, 0i)), _e2475);
                    let _e2773 = (_e2426 + ((_e2764.x + (_e2452.x * (_e2764.y + (_e2452.y * _e2764.z)))) * 4i));
                    let _e2780 = ((((((vec3<f32>(_e2764) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2415) * _e2389) * 2f) - _e2389) - _e2388);
                    let _e2786 = (dot((_e2780 * inverseSqrt(max(dot(_e2780, _e2780), 0.0000000001f))), _e2430) + 1f);
                    let _e2788 = (_e2488.x * _e2458.y);
                    let _e2794 = (_e2773 + 3i);
                    let _e2798 = global_5.member[_e2794][1u];
                    let _e2803 = (((_e2788 * _e2488.z) * ((0.25f * (_e2786 * _e2786)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2798).y > 0.5f)));
                    let _e2806 = global_5.member[_e2773];
                    let _e2810 = global_5.member[(_e2773 + 1i)];
                    let _e2814 = global_5.member[(_e2773 + 2i)];
                    let _e2817 = global_5.member[_e2794];
                    let _e2819 = unpack2x16float(_e2806.x);
                    let _e2821 = unpack2x16float(_e2806.y);
                    let _e2823 = unpack2x16float(_e2806.z);
                    let _e2825 = unpack2x16float(_e2806.w);
                    let _e2827 = unpack2x16float(_e2810.x);
                    let _e2829 = unpack2x16float(_e2810.y);
                    let _e2831 = unpack2x16float(_e2810.z);
                    let _e2833 = unpack2x16float(_e2810.w);
                    let _e2835 = unpack2x16float(_e2814.x);
                    let _e2837 = unpack2x16float(_e2814.y);
                    let _e2839 = unpack2x16float(_e2814.z);
                    let _e2841 = unpack2x16float(_e2814.w);
                    let _e2843 = unpack2x16float(_e2817.x);
                    let _e2899 = ((((((((((vec3<f32>(_e2819.x, _e2819.y, _e2821.x) * 0.282095f) + (vec3<f32>(_e2821.y, _e2823.x, _e2823.y) * _e2459)) + (vec3<f32>(_e2825.x, _e2825.y, _e2827.x) * _e2460)) + (vec3<f32>(_e2827.y, _e2829.x, _e2829.y) * _e2461)) + (vec3<f32>(_e2831.x, _e2831.y, _e2833.x) * _e2463)) + (vec3<f32>(_e2833.y, _e2835.x, _e2835.y) * _e2465)) + (vec3<f32>(_e2837.x, _e2837.y, _e2839.x) * _e2469)) + (vec3<f32>(_e2839.y, _e2841.x, _e2841.y) * _e2470)) + (vec3<f32>(_e2843.x, _e2843.y, unpack2x16float(_e2817.y).x) * _e2474)) * _e2803);
                    let _e2906 = min((_e2456 + vec3<i32>(1i, 1i, 0i)), _e2475);
                    let _e2915 = (_e2426 + ((_e2906.x + (_e2452.x * (_e2906.y + (_e2452.y * _e2906.z)))) * 4i));
                    let _e2922 = ((((((vec3<f32>(_e2906) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2415) * _e2389) * 2f) - _e2389) - _e2388);
                    let _e2928 = (dot((_e2922 * inverseSqrt(max(dot(_e2922, _e2922), 0.0000000001f))), _e2430) + 1f);
                    let _e2929 = (_e2458.x * _e2458.y);
                    let _e2935 = (_e2915 + 3i);
                    let _e2939 = global_5.member[_e2935][1u];
                    let _e2944 = (((_e2929 * _e2488.z) * ((0.25f * (_e2928 * _e2928)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2939).y > 0.5f)));
                    let _e2947 = global_5.member[_e2915];
                    let _e2951 = global_5.member[(_e2915 + 1i)];
                    let _e2955 = global_5.member[(_e2915 + 2i)];
                    let _e2958 = global_5.member[_e2935];
                    let _e2960 = unpack2x16float(_e2947.x);
                    let _e2962 = unpack2x16float(_e2947.y);
                    let _e2964 = unpack2x16float(_e2947.z);
                    let _e2966 = unpack2x16float(_e2947.w);
                    let _e2968 = unpack2x16float(_e2951.x);
                    let _e2970 = unpack2x16float(_e2951.y);
                    let _e2972 = unpack2x16float(_e2951.z);
                    let _e2974 = unpack2x16float(_e2951.w);
                    let _e2976 = unpack2x16float(_e2955.x);
                    let _e2978 = unpack2x16float(_e2955.y);
                    let _e2980 = unpack2x16float(_e2955.z);
                    let _e2982 = unpack2x16float(_e2955.w);
                    let _e2984 = unpack2x16float(_e2958.x);
                    let _e3040 = ((((((((((vec3<f32>(_e2960.x, _e2960.y, _e2962.x) * 0.282095f) + (vec3<f32>(_e2962.y, _e2964.x, _e2964.y) * _e2459)) + (vec3<f32>(_e2966.x, _e2966.y, _e2968.x) * _e2460)) + (vec3<f32>(_e2968.y, _e2970.x, _e2970.y) * _e2461)) + (vec3<f32>(_e2972.x, _e2972.y, _e2974.x) * _e2463)) + (vec3<f32>(_e2974.y, _e2976.x, _e2976.y) * _e2465)) + (vec3<f32>(_e2978.x, _e2978.y, _e2980.x) * _e2469)) + (vec3<f32>(_e2980.y, _e2982.x, _e2982.y) * _e2470)) + (vec3<f32>(_e2984.x, _e2984.y, unpack2x16float(_e2958.y).x) * _e2474)) * _e2944);
                    let _e3047 = min((_e2456 + vec3<i32>(0i, 0i, 1i)), _e2475);
                    let _e3056 = (_e2426 + ((_e3047.x + (_e2452.x * (_e3047.y + (_e2452.y * _e3047.z)))) * 4i));
                    let _e3063 = ((((((vec3<f32>(_e3047) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2415) * _e2389) * 2f) - _e2389) - _e2388);
                    let _e3069 = (dot((_e3063 * inverseSqrt(max(dot(_e3063, _e3063), 0.0000000001f))), _e2430) + 1f);
                    let _e3076 = (_e3056 + 3i);
                    let _e3080 = global_5.member[_e3076][1u];
                    let _e3085 = (((_e2504 * _e2458.z) * ((0.25f * (_e3069 * _e3069)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3080).y > 0.5f)));
                    let _e3088 = global_5.member[_e3056];
                    let _e3092 = global_5.member[(_e3056 + 1i)];
                    let _e3096 = global_5.member[(_e3056 + 2i)];
                    let _e3099 = global_5.member[_e3076];
                    let _e3101 = unpack2x16float(_e3088.x);
                    let _e3103 = unpack2x16float(_e3088.y);
                    let _e3105 = unpack2x16float(_e3088.z);
                    let _e3107 = unpack2x16float(_e3088.w);
                    let _e3109 = unpack2x16float(_e3092.x);
                    let _e3111 = unpack2x16float(_e3092.y);
                    let _e3113 = unpack2x16float(_e3092.z);
                    let _e3115 = unpack2x16float(_e3092.w);
                    let _e3117 = unpack2x16float(_e3096.x);
                    let _e3119 = unpack2x16float(_e3096.y);
                    let _e3121 = unpack2x16float(_e3096.z);
                    let _e3123 = unpack2x16float(_e3096.w);
                    let _e3125 = unpack2x16float(_e3099.x);
                    let _e3181 = ((((((((((vec3<f32>(_e3101.x, _e3101.y, _e3103.x) * 0.282095f) + (vec3<f32>(_e3103.y, _e3105.x, _e3105.y) * _e2459)) + (vec3<f32>(_e3107.x, _e3107.y, _e3109.x) * _e2460)) + (vec3<f32>(_e3109.y, _e3111.x, _e3111.y) * _e2461)) + (vec3<f32>(_e3113.x, _e3113.y, _e3115.x) * _e2463)) + (vec3<f32>(_e3115.y, _e3117.x, _e3117.y) * _e2465)) + (vec3<f32>(_e3119.x, _e3119.y, _e3121.x) * _e2469)) + (vec3<f32>(_e3121.y, _e3123.x, _e3123.y) * _e2470)) + (vec3<f32>(_e3125.x, _e3125.y, unpack2x16float(_e3099.y).x) * _e2474)) * _e3085);
                    let _e3188 = min((_e2456 + vec3<i32>(1i, 0i, 1i)), _e2475);
                    let _e3197 = (_e2426 + ((_e3188.x + (_e2452.x * (_e3188.y + (_e2452.y * _e3188.z)))) * 4i));
                    let _e3204 = ((((((vec3<f32>(_e3188) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2415) * _e2389) * 2f) - _e2389) - _e2388);
                    let _e3210 = (dot((_e3204 * inverseSqrt(max(dot(_e3204, _e3204), 0.0000000001f))), _e2430) + 1f);
                    let _e3216 = (_e3197 + 3i);
                    let _e3220 = global_5.member[_e3216][1u];
                    let _e3225 = (((_e2646 * _e2458.z) * ((0.25f * (_e3210 * _e3210)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3220).y > 0.5f)));
                    let _e3228 = global_5.member[_e3197];
                    let _e3232 = global_5.member[(_e3197 + 1i)];
                    let _e3236 = global_5.member[(_e3197 + 2i)];
                    let _e3239 = global_5.member[_e3216];
                    let _e3241 = unpack2x16float(_e3228.x);
                    let _e3243 = unpack2x16float(_e3228.y);
                    let _e3245 = unpack2x16float(_e3228.z);
                    let _e3247 = unpack2x16float(_e3228.w);
                    let _e3249 = unpack2x16float(_e3232.x);
                    let _e3251 = unpack2x16float(_e3232.y);
                    let _e3253 = unpack2x16float(_e3232.z);
                    let _e3255 = unpack2x16float(_e3232.w);
                    let _e3257 = unpack2x16float(_e3236.x);
                    let _e3259 = unpack2x16float(_e3236.y);
                    let _e3261 = unpack2x16float(_e3236.z);
                    let _e3263 = unpack2x16float(_e3236.w);
                    let _e3265 = unpack2x16float(_e3239.x);
                    let _e3321 = ((((((((((vec3<f32>(_e3241.x, _e3241.y, _e3243.x) * 0.282095f) + (vec3<f32>(_e3243.y, _e3245.x, _e3245.y) * _e2459)) + (vec3<f32>(_e3247.x, _e3247.y, _e3249.x) * _e2460)) + (vec3<f32>(_e3249.y, _e3251.x, _e3251.y) * _e2461)) + (vec3<f32>(_e3253.x, _e3253.y, _e3255.x) * _e2463)) + (vec3<f32>(_e3255.y, _e3257.x, _e3257.y) * _e2465)) + (vec3<f32>(_e3259.x, _e3259.y, _e3261.x) * _e2469)) + (vec3<f32>(_e3261.y, _e3263.x, _e3263.y) * _e2470)) + (vec3<f32>(_e3265.x, _e3265.y, unpack2x16float(_e3239.y).x) * _e2474)) * _e3225);
                    let _e3328 = min((_e2456 + vec3<i32>(0i, 1i, 1i)), _e2475);
                    let _e3337 = (_e2426 + ((_e3328.x + (_e2452.x * (_e3328.y + (_e2452.y * _e3328.z)))) * 4i));
                    let _e3344 = ((((((vec3<f32>(_e3328) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2415) * _e2389) * 2f) - _e2389) - _e2388);
                    let _e3350 = (dot((_e3344 * inverseSqrt(max(dot(_e3344, _e3344), 0.0000000001f))), _e2430) + 1f);
                    let _e3356 = (_e3337 + 3i);
                    let _e3360 = global_5.member[_e3356][1u];
                    let _e3365 = (((_e2788 * _e2458.z) * ((0.25f * (_e3350 * _e3350)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3360).y > 0.5f)));
                    let _e3368 = global_5.member[_e3337];
                    let _e3372 = global_5.member[(_e3337 + 1i)];
                    let _e3376 = global_5.member[(_e3337 + 2i)];
                    let _e3379 = global_5.member[_e3356];
                    let _e3381 = unpack2x16float(_e3368.x);
                    let _e3383 = unpack2x16float(_e3368.y);
                    let _e3385 = unpack2x16float(_e3368.z);
                    let _e3387 = unpack2x16float(_e3368.w);
                    let _e3389 = unpack2x16float(_e3372.x);
                    let _e3391 = unpack2x16float(_e3372.y);
                    let _e3393 = unpack2x16float(_e3372.z);
                    let _e3395 = unpack2x16float(_e3372.w);
                    let _e3397 = unpack2x16float(_e3376.x);
                    let _e3399 = unpack2x16float(_e3376.y);
                    let _e3401 = unpack2x16float(_e3376.z);
                    let _e3403 = unpack2x16float(_e3376.w);
                    let _e3405 = unpack2x16float(_e3379.x);
                    let _e3461 = ((((((((((vec3<f32>(_e3381.x, _e3381.y, _e3383.x) * 0.282095f) + (vec3<f32>(_e3383.y, _e3385.x, _e3385.y) * _e2459)) + (vec3<f32>(_e3387.x, _e3387.y, _e3389.x) * _e2460)) + (vec3<f32>(_e3389.y, _e3391.x, _e3391.y) * _e2461)) + (vec3<f32>(_e3393.x, _e3393.y, _e3395.x) * _e2463)) + (vec3<f32>(_e3395.y, _e3397.x, _e3397.y) * _e2465)) + (vec3<f32>(_e3399.x, _e3399.y, _e3401.x) * _e2469)) + (vec3<f32>(_e3401.y, _e3403.x, _e3403.y) * _e2470)) + (vec3<f32>(_e3405.x, _e3405.y, unpack2x16float(_e3379.y).x) * _e2474)) * _e3365);
                    let _e3468 = min((_e2456 + vec3<i32>(1i, 1i, 1i)), _e2475);
                    let _e3477 = (_e2426 + ((_e3468.x + (_e2452.x * (_e3468.y + (_e2452.y * _e3468.z)))) * 4i));
                    let _e3484 = ((((((vec3<f32>(_e3468) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2415) * _e2389) * 2f) - _e2389) - _e2388);
                    let _e3490 = (dot((_e3484 * inverseSqrt(max(dot(_e3484, _e3484), 0.0000000001f))), _e2430) + 1f);
                    let _e3496 = (_e3477 + 3i);
                    let _e3500 = global_5.member[_e3496][1u];
                    let _e3505 = (((_e2929 * _e2458.z) * ((0.25f * (_e3490 * _e3490)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3500).y > 0.5f)));
                    let _e3508 = global_5.member[_e3477];
                    let _e3512 = global_5.member[(_e3477 + 1i)];
                    let _e3516 = global_5.member[(_e3477 + 2i)];
                    let _e3519 = global_5.member[_e3496];
                    let _e3521 = unpack2x16float(_e3508.x);
                    let _e3523 = unpack2x16float(_e3508.y);
                    let _e3525 = unpack2x16float(_e3508.z);
                    let _e3527 = unpack2x16float(_e3508.w);
                    let _e3529 = unpack2x16float(_e3512.x);
                    let _e3531 = unpack2x16float(_e3512.y);
                    let _e3533 = unpack2x16float(_e3512.z);
                    let _e3535 = unpack2x16float(_e3512.w);
                    let _e3537 = unpack2x16float(_e3516.x);
                    let _e3539 = unpack2x16float(_e3516.y);
                    let _e3541 = unpack2x16float(_e3516.z);
                    let _e3543 = unpack2x16float(_e3516.w);
                    let _e3545 = unpack2x16float(_e3519.x);
                    let _e3601 = ((((((((((vec3<f32>(_e3521.x, _e3521.y, _e3523.x) * 0.282095f) + (vec3<f32>(_e3523.y, _e3525.x, _e3525.y) * _e2459)) + (vec3<f32>(_e3527.x, _e3527.y, _e3529.x) * _e2460)) + (vec3<f32>(_e3529.y, _e3531.x, _e3531.y) * _e2461)) + (vec3<f32>(_e3533.x, _e3533.y, _e3535.x) * _e2463)) + (vec3<f32>(_e3535.y, _e3537.x, _e3537.y) * _e2465)) + (vec3<f32>(_e3539.x, _e3539.y, _e3541.x) * _e2469)) + (vec3<f32>(_e3541.y, _e3543.x, _e3543.y) * _e2470)) + (vec3<f32>(_e3545.x, _e3545.y, unpack2x16float(_e3519.y).x) * _e2474)) * _e3505);
                    let _e3606 = (((((((vec4<f32>(_e2616.x, _e2616.y, _e2616.z, _e2520) + vec4<f32>(_e2757.x, _e2757.y, _e2757.z, _e2661)) + vec4<f32>(_e2899.x, _e2899.y, _e2899.z, _e2803)) + vec4<f32>(_e3040.x, _e3040.y, _e3040.z, _e2944)) + vec4<f32>(_e3181.x, _e3181.y, _e3181.z, _e3085)) + vec4<f32>(_e3321.x, _e3321.y, _e3321.z, _e3225)) + vec4<f32>(_e3461.x, _e3461.y, _e3461.z, _e3365)) + vec4<f32>(_e3601.x, _e3601.y, _e3601.z, _e3505));
                    phi_26787_ = _e2351;
                    if (_e3606.w > 0.00001f) {
                        phi_26787_ = mix(_e2351, ((max(_e3606.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3606.w)) * _e2420.z), vec3(_e2408));
                    }
                    let _e3618 = phi_26787_;
                    phi_26786_ = _e3618;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3620 = phi_26786_;
                    phi_26266_ = _e3620;
                    phi_26265_ = (_e2353 + 1i);
                }
            }
            let _e3623 = local_57;
            phi_26276_ = (_e2272 + ((_e2083 * (_e3623 - _e2344)) * _e2177));
        }
        let _e3629 = phi_26276_;
        let _e3632 = global.member_13[3u];
        phi_26275_ = _e3629;
        if (_e3632 > 0.5f) {
            let _e3635 = global.member_11;
            let _e3640 = global.member_11[3u];
            let _e3642 = global_3;
            let _e3643 = _e3642.xy;
            let _e3645 = global.member_12;
            let _e3650 = global.member_13;
            let _e3653 = clamp(floor((_e3643 * _e3645.xy)), vec2<f32>(0f, 0f), (_e3650.xy - vec2<f32>(1f, 1f)));
            let _e3658 = global.member_12[2u];
            let _e3662 = global.member_12[3u];
            let _e3667 = global.member_13[2u];
            let _e3672 = global.member_13[1u];
            let _e3678 = global.member_13[0u];
            let _e3682 = u32(((((clamp(floor(((log2(max((dot(_e3635.xyz, _e1296) + _e3640), 0.000001f)) * _e3658) + _e3662)), 0f, (_e3667 - 1f)) * _e3672) + _e3653.y) * _e3678) + _e3653.x));
            let _e3689 = global_22.member[(_e3682 >> bitcast<u32>(2i))][(_e3682 & 3u)];
            let _e3690 = (_e3689 & 65535u);
            phi_26277_ = _e3629;
            phi_26273_ = _e3690;
            loop {
                let _e3694 = phi_26277_;
                let _e3696 = phi_26273_;
                local_88 = _e3694;
                if (_e3696 < (_e3690 + (_e3689 >> bitcast<u32>(16i)))) {
                    let _e3699 = (_e3696 / 3u);
                    let _e3706 = global_23.member[(_e3699 >> bitcast<u32>(2i))][(_e3699 & 3u)];
                    let _e3712 = ((_e3706 >> bitcast<u32>(((_e3696 - (_e3699 * 3u)) * 10u))) & 1023u);
                    let _e3715 = global_18.member[_e3712];
                    let _e3717 = (_e3715.xyz - _e1296);
                    let _e3718 = dot(_e3717, _e3717);
                    let _e3720 = (_e3718 * _e3715.w);
                    let _e3723 = clamp((1f - (_e3720 * _e3720)), 0f, 1f);
                    let _e3726 = (_e3717 * inverseSqrt(max(_e3718, 0.00000001f)));
                    let _e3729 = global_20.member[_e3712];
                    let _e3732 = global_21.member[_e3712];
                    let _e3740 = clamp(((dot(-(_e3726), _e3732.xyz) * _e3729.w) + _e3732.w), 0f, 1f);
                    let _e3747 = (_e3729.xyz * ((((_e3723 * _e3723) * _e3740) * _e3740) / max(_e3718, 0.0001f)));
                    phi_26693_ = _e3747;
                    if _e1306 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3751 = global.member_21[2u];
                                let _e3752 = u32(_e3751);
                                if (_e3712 < _e3752) {
                                    let _e3756 = global.member_26[_e3712];
                                    let _e3759 = global.member_15[_e3712];
                                    let _e3768 = (_e3756.z * max((_e3759 * vec4<f32>(_e1296.x, _e1296.y, _e1296.z, 1f)).w, 0f));
                                    let _e3771 = global.member_25[0u];
                                    let _e3777 = global.member_25[1u];
                                    let _e3780 = ((_e1296 + (_e1303 * (_e3768 * _e3771))) + (_e3726 * (_e3768 * _e3777)));
                                    let _e3785 = (_e3759 * vec4<f32>(_e3780.x, _e3780.y, _e3780.z, 1f));
                                    if (_e3785.w <= 0f) {
                                        phi_26630_ = 1f;
                                        break;
                                    }
                                    let _e3790 = (_e3785.xyz / vec3(_e3785.w));
                                    let _e3792 = (_e3790.x < 0f);
                                    phi_12169_ = _e3792;
                                    if !(_e3792) {
                                        phi_12169_ = (_e3790.x > 1f);
                                    }
                                    let _e3796 = phi_12169_;
                                    phi_12176_ = _e3796;
                                    if !(_e3796) {
                                        phi_12176_ = (_e3790.y < 0f);
                                    }
                                    let _e3801 = phi_12176_;
                                    phi_12183_ = _e3801;
                                    if !(_e3801) {
                                        phi_12183_ = (_e3790.y > 1f);
                                    }
                                    let _e3806 = phi_12183_;
                                    phi_12190_ = _e3806;
                                    if !(_e3806) {
                                        phi_12190_ = (_e3790.z > 1f);
                                    }
                                    let _e3811 = phi_12190_;
                                    if _e3811 {
                                        phi_26630_ = 1f;
                                        break;
                                    }
                                    let _e3814 = _e3756.xy;
                                    let _e3816 = global.member_23;
                                    let _e3817 = _e3816.zw;
                                    let _e3820 = global.member_25[3u];
                                    let _e3822 = (_e3814 + (_e3790.xy * _e3817));
                                    let _e3824 = global.member_22;
                                    let _e3825 = _e3824.xy;
                                    let _e3826 = (_e3825 * 0.5f);
                                    let _e3827 = (_e3814 + _e3826);
                                    let _e3829 = ((_e3814 + _e3817) - _e3826);
                                    let _e3834 = vec4<f32>(_e3827.x, _e3827.y, _e3829.x, _e3829.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3838 = global.member_25[2u];
                                            let _e3839 = i32(_e3838);
                                            if (_e3839 > 0i) {
                                                let _e3844 = global.member_10[3u];
                                                let _e3852 = (fract((52.982918f * fract(dot((_e3643 + vec2((5.588238f * _e3844))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26629_ = vec2<f32>(cos(_e3852), sin(_e3852));
                                                phi_26627_ = 0f;
                                                phi_26626_ = 0f;
                                                phi_26625_ = 0i;
                                                loop {
                                                    let _e3859 = phi_26629_;
                                                    let _e3861 = phi_26627_;
                                                    let _e3863 = phi_26626_;
                                                    let _e3865 = phi_26625_;
                                                    local_58 = _e3863;
                                                    local_59 = _e3861;
                                                    if (_e3865 < _e3839) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3869 = ((f32(_e3865) + 0.5f) * (1f / f32(_e3839)));
                                                        let _e3873 = (1f - (0.5f * _e3869));
                                                        let _e3878 = clamp((_e3822 + ((_e3859 * sqrt(_e3869)) * (_e3825 * _e3820))), _e3834.xy, _e3834.zw);
                                                        let _e3883 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3878.x, _e3878.y, _e3790.z).xy, _e3790.z);
                                                        phi_26629_ = vec2<f32>(((_e3859.x * -0.7373688f) - (_e3859.y * 0.6754903f)), ((_e3859.x * 0.6754903f) + (_e3859.y * -0.7373688f)));
                                                        phi_26627_ = (_e3861 + _e3873);
                                                        phi_26626_ = (_e3863 + (_e3873 * _e3883));
                                                        phi_26625_ = (_e3865 + 1i);
                                                    }
                                                }
                                                let _e3898 = local_58;
                                                let _e3900 = local_59;
                                                phi_26628_ = (_e3898 / _e3900);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3905 = global.member_22[2u];
                                                    let _e3906 = i32(_e3905);
                                                    if (_e3906 <= 0i) {
                                                        let _e3910 = clamp(_e3822, _e3834.xy, _e3834.zw);
                                                        let _e3915 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3910.x, _e3910.y, _e3790.z).xy, _e3790.z);
                                                        phi_26624_ = _e3915;
                                                        break;
                                                    }
                                                    let _e3917 = ((_e3822 / _e3825) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3918 = floor(_e3917);
                                                    let _e3919 = (_e3917 - _e3918);
                                                    let _e3921 = (_e3906 == 1i);
                                                    if _e3921 {
                                                        let _e3922 = (_e3919 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3922);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3922);
                                                        let _e3928 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3919) / _e3928) - vec2<f32>(1f, 1f));
                                                        let _e3932 = local_16[1i];
                                                        local_17[1i] = ((_e3919 / _e3932) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3936 = (_e3919 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3936);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3936);
                                                        let _e3944 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3919 * 2f)) / _e3944) - vec2<f32>(2f, 2f));
                                                        let _e3949 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3919) / _e3949);
                                                        let _e3952 = local_16[2i];
                                                        local_17[2i] = ((_e3919 / _e3952) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3957 = select(3i, 2i, _e3921);
                                                    phi_26617_ = 0f;
                                                    phi_26614_ = 0i;
                                                    loop {
                                                        let _e3959 = phi_26617_;
                                                        let _e3961 = phi_26614_;
                                                        local_60 = _e3959;
                                                        if (_e3961 < _e3957) {
                                                            phi_26623_ = _e3959;
                                                            phi_26620_ = 0i;
                                                            loop {
                                                                let _e3964 = phi_26623_;
                                                                let _e3966 = phi_26620_;
                                                                local_86 = _e3964;
                                                                if (_e3966 < _e3957) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3970 = local_17[_e3966][0u];
                                                                    let _e3973 = local_17[_e3961][1u];
                                                                    let _e3979 = clamp((_e3825 * ((_e3918 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3970, _e3973))), _e3834.xy, _e3834.zw);
                                                                    let _e3982 = local_16[_e3966][0u];
                                                                    let _e3985 = local_16[_e3961][1u];
                                                                    let _e3991 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3979.x, _e3979.y, _e3790.z).xy, _e3790.z);
                                                                    phi_26623_ = (_e3964 + ((_e3982 * _e3985) * _e3991));
                                                                    phi_26620_ = (_e3966 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9166 = local_86;
                                                            phi_26617_ = _e9166;
                                                            phi_26614_ = (_e3961 + 1i);
                                                        }
                                                    }
                                                    let _e3997 = local_60;
                                                    phi_26624_ = (_e3997 * select(0.0069444445f, 0.0625f, _e3921));
                                                    break;
                                                }
                                            }
                                            let _e4000 = phi_26624_;
                                            phi_26628_ = _e4000;
                                            break;
                                        }
                                    }
                                    let _e4002 = phi_26628_;
                                    phi_26630_ = _e4002;
                                    break;
                                }
                                let _e4003 = (_e3712 - _e3752);
                                let _e4006 = global.member_21[3u];
                                if (_e4003 >= u32(_e4006)) {
                                    phi_26630_ = 1f;
                                    break;
                                }
                                let _e4011 = global.member_27[_e4003];
                                let _e4014 = global.member_28[_e4003];
                                let _e4016 = _e4011.xyz;
                                let _e4019 = (_e4011.w * length((_e1296 - _e4016)));
                                let _e4022 = global.member_25[0u];
                                let _e4028 = global.member_25[1u];
                                let _e4032 = (((_e1296 + (_e1303 * (_e4019 * _e4022))) + (_e3726 * (_e4019 * _e4028))) - _e4016);
                                let _e4033 = abs(_e4032);
                                let _e4036 = (_e4033.x >= _e4033.y);
                                phi_12262_ = _e4036;
                                if _e4036 {
                                    phi_12262_ = (_e4033.x >= _e4033.z);
                                }
                                let _e4040 = phi_12262_;
                                if _e4040 {
                                    phi_26596_ = select(1i, 0i, (_e4032.x > 0f));
                                    phi_26594_ = _e4033.x;
                                } else {
                                    let _e4045 = (_e4033.y >= _e4033.z);
                                    if _e4045 {
                                        phi_26597_ = select(3i, 2i, (_e4032.y > 0f));
                                    } else {
                                        phi_26597_ = select(5i, 4i, (_e4032.z > 0f));
                                    }
                                    let _e4053 = phi_26597_;
                                    phi_26596_ = _e4053;
                                    phi_26594_ = select(_e4033.z, _e4033.y, _e4045);
                                }
                                let _e4056 = phi_26596_;
                                let _e4058 = phi_26594_;
                                if (_e4058 <= 0f) {
                                    phi_26630_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4061 = local_18[_e4056];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4064 = local_19[_e4056];
                                let _e4069 = global.member_24[2u];
                                let _e4072 = (vec2<f32>(dot(_e4032, _e4061), dot(_e4032, _e4064)) / vec2((_e4058 * _e4069)));
                                let _e4076 = (_e4014.z + (_e4014.w / _e4058));
                                if (_e4076 > 1f) {
                                    phi_26630_ = 1f;
                                    break;
                                }
                                let _e4091 = global.member_24;
                                let _e4092 = _e4091.xy;
                                let _e4094 = (_e4014.xy + (vec2<f32>(f32((_e4056 - (i32(floor((f32(_e4056) / f32(3i)))) * 3i))), f32((_e4056 / 3i))) * _e4092));
                                let _e4104 = global.member_25[3u];
                                let _e4106 = (_e4094 + (vec2<f32>((0.5f + (0.5f * _e4072.x)), (0.5f - (0.5f * _e4072.y))) * _e4092));
                                let _e4108 = global.member_22;
                                let _e4109 = _e4108.xy;
                                let _e4110 = (_e4109 * 0.5f);
                                let _e4111 = (_e4094 + _e4110);
                                let _e4113 = ((_e4094 + _e4092) - _e4110);
                                let _e4118 = vec4<f32>(_e4111.x, _e4111.y, _e4113.x, _e4113.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4122 = global.member_25[2u];
                                        let _e4123 = i32(_e4122);
                                        if (_e4123 > 0i) {
                                            let _e4128 = global.member_10[3u];
                                            let _e4136 = (fract((52.982918f * fract(dot((_e3643 + vec2((5.588238f * _e4128))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26613_ = vec2<f32>(cos(_e4136), sin(_e4136));
                                            phi_26611_ = 0f;
                                            phi_26610_ = 0f;
                                            phi_26609_ = 0i;
                                            loop {
                                                let _e4143 = phi_26613_;
                                                let _e4145 = phi_26611_;
                                                let _e4147 = phi_26610_;
                                                let _e4149 = phi_26609_;
                                                local_61 = _e4147;
                                                local_62 = _e4145;
                                                if (_e4149 < _e4123) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4153 = ((f32(_e4149) + 0.5f) * (1f / f32(_e4123)));
                                                    let _e4157 = (1f - (0.5f * _e4153));
                                                    let _e4162 = clamp((_e4106 + ((_e4143 * sqrt(_e4153)) * (_e4109 * _e4104))), _e4118.xy, _e4118.zw);
                                                    let _e4167 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4162.x, _e4162.y, _e4076).xy, _e4076);
                                                    phi_26613_ = vec2<f32>(((_e4143.x * -0.7373688f) - (_e4143.y * 0.6754903f)), ((_e4143.x * 0.6754903f) + (_e4143.y * -0.7373688f)));
                                                    phi_26611_ = (_e4145 + _e4157);
                                                    phi_26610_ = (_e4147 + (_e4157 * _e4167));
                                                    phi_26609_ = (_e4149 + 1i);
                                                }
                                            }
                                            let _e4182 = local_61;
                                            let _e4184 = local_62;
                                            phi_26612_ = (_e4182 / _e4184);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4189 = global.member_22[2u];
                                                let _e4190 = i32(_e4189);
                                                if (_e4190 <= 0i) {
                                                    let _e4194 = clamp(_e4106, _e4118.xy, _e4118.zw);
                                                    let _e4199 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4194.x, _e4194.y, _e4076).xy, _e4076);
                                                    phi_26608_ = _e4199;
                                                    break;
                                                }
                                                let _e4201 = ((_e4106 / _e4109) + vec2<f32>(0.5f, 0.5f));
                                                let _e4202 = floor(_e4201);
                                                let _e4203 = (_e4201 - _e4202);
                                                let _e4205 = (_e4190 == 1i);
                                                if _e4205 {
                                                    let _e4206 = (_e4203 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4206);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4206);
                                                    let _e4212 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4203) / _e4212) - vec2<f32>(1f, 1f));
                                                    let _e4216 = local_14[1i];
                                                    local_15[1i] = ((_e4203 / _e4216) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4220 = (_e4203 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4220);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4220);
                                                    let _e4228 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4203 * 2f)) / _e4228) - vec2<f32>(2f, 2f));
                                                    let _e4233 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4203) / _e4233);
                                                    let _e4236 = local_14[2i];
                                                    local_15[2i] = ((_e4203 / _e4236) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4241 = select(3i, 2i, _e4205);
                                                phi_26601_ = 0f;
                                                phi_26598_ = 0i;
                                                loop {
                                                    let _e4243 = phi_26601_;
                                                    let _e4245 = phi_26598_;
                                                    local_63 = _e4243;
                                                    if (_e4245 < _e4241) {
                                                        phi_26607_ = _e4243;
                                                        phi_26604_ = 0i;
                                                        loop {
                                                            let _e4248 = phi_26607_;
                                                            let _e4250 = phi_26604_;
                                                            local_87 = _e4248;
                                                            if (_e4250 < _e4241) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4254 = local_15[_e4250][0u];
                                                                let _e4257 = local_15[_e4245][1u];
                                                                let _e4263 = clamp((_e4109 * ((_e4202 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4254, _e4257))), _e4118.xy, _e4118.zw);
                                                                let _e4266 = local_14[_e4250][0u];
                                                                let _e4269 = local_14[_e4245][1u];
                                                                let _e4275 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4263.x, _e4263.y, _e4076).xy, _e4076);
                                                                phi_26607_ = (_e4248 + ((_e4266 * _e4269) * _e4275));
                                                                phi_26604_ = (_e4250 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9185 = local_87;
                                                        phi_26601_ = _e9185;
                                                        phi_26598_ = (_e4245 + 1i);
                                                    }
                                                }
                                                let _e4281 = local_63;
                                                phi_26608_ = (_e4281 * select(0.0069444445f, 0.0625f, _e4205));
                                                break;
                                            }
                                        }
                                        let _e4284 = phi_26608_;
                                        phi_26612_ = _e4284;
                                        break;
                                    }
                                }
                                let _e4286 = phi_26612_;
                                phi_26630_ = _e4286;
                                break;
                            }
                        }
                        let _e4288 = phi_26630_;
                        phi_26693_ = (_e3747 * _e4288);
                    }
                    let _e4291 = phi_26693_;
                    let _e4292 = dot(_e1288, _e3726);
                    local_85 = (_e3694 + (((_e2083 * max(_e4292, 0f)) * _e4291) + (_e4291 * ((pow(max(dot(_e1288, normalize((_e3726 + _e1298))), 0f), _e2186) * _e2190) * step(0f, _e4292)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9152 = local_85;
                    phi_26277_ = _e9152;
                    phi_26273_ = (_e3696 + bitcast<u32>(1i));
                }
            }
            let _e9196 = local_88;
            phi_26275_ = _e9196;
        }
        let _e4310 = phi_26275_;
        phi_26274_ = _e4310;
    } else {
        if _e314 {
            phi_25362_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e4315 = textureSampleGrad(global_31, global_7, _e462, _e460.xy, _e460.zw);
                phi_25362_ = (_e4315 * _e464.x);
            }
            let _e4318 = phi_25362_;
            phi_25376_ = _e4318;
            if (_e464.y > 0f) {
                let _e4323 = textureSampleGrad(global_31, global_7, _e458, _e456.xy, _e456.zw);
                phi_25376_ = (_e4318 + (_e4323 * _e464.y));
            }
            let _e4327 = phi_25376_;
            phi_25377_ = _e4327;
            if (_e464.z > 0f) {
                let _e4332 = textureSampleGrad(global_31, global_7, _e454, _e452.xy, _e452.zw);
                phi_25377_ = (_e4327 + (_e4332 * _e464.z));
            }
            let _e4336 = phi_25377_;
            phi_25378_ = _e4336;
        } else {
            let _e4337 = textureSample(global_31, global_7, _e310);
            phi_25378_ = _e4337;
        }
        let _e4339 = phi_25378_;
        let _e4342 = global_10.member_4[0u];
        let _e4346 = global_32[1u];
        let _e4348 = clamp(((_e4342 * _e4339.z) * _e4346), 0f, 1f);
        let _e4351 = global_10.member_4[1u];
        let _e4355 = global_32[0u];
        let _e4357 = clamp(((_e4351 * _e4339.y) * _e4355), 0.045f, 1f);
        phi_25545_ = _e4348;
        phi_25527_ = _e4357;
        if (_e914 > 0f) {
            phi_25545_ = mix(_e4348, _e912.y, _e914);
            phi_25527_ = mix(_e4357, max(_e912.x, 0.045f), _e914);
        }
        let _e4365 = phi_25545_;
        let _e4367 = phi_25527_;
        let _e4368 = (_e4367 * _e4367);
        let _e4370 = (_e2083 * (1f - _e4365));
        let _e4372 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2083, vec3(_e4365));
        let _e4373 = (_e1279 > 0f);
        phi_25572_ = _e1288;
        if _e4373 {
            let _e4374 = dpdx(_e1296);
            let _e4375 = dpdy(_e1296);
            let _e4376 = cross(_e4374, _e4375);
            phi_25573_ = _e1288;
            if (dot(_e4376, _e4376) > 0.00000000000000000001f) {
                phi_25573_ = normalize(((normalize(_e4376) * select(1f, -1f, (dot(_e4376, _e1298) < 0f))) + (_e1288 - _e918)));
            }
            let _e4388 = phi_25573_;
            phi_25572_ = _e4388;
        }
        let _e4390 = phi_25572_;
        let _e4392 = max(dot(_e4390, _e1298), 0.0001f);
        let _e4395 = dot(_e4390, _e1292);
        let _e4396 = clamp(_e4395, 0f, 1f);
        let _e4398 = clamp(dot(_e4390, _e1300), 0f, 1f);
        let _e4400 = clamp(dot(_e1298, _e1300), 0f, 1f);
        phi_25577_ = _e4392;
        phi_25576_ = _e4400;
        if _e4373 {
            phi_25577_ = max(_e4392, 0.5f);
            phi_25576_ = max(_e4400, 0.5f);
        }
        let _e4404 = phi_25577_;
        let _e4406 = phi_25576_;
        let _e4409 = (vec3<f32>(1f, 1f, 1f) - _e4372);
        let _e4411 = (_e4372 + (_e4409 * pow((1f - _e4406), 5f)));
        let _e4412 = (_e4368 * _e4368);
        let _e4414 = (_e4412 - 1f);
        let _e4416 = (((_e4398 * _e4398) * _e4414) + 1f);
        let _e4421 = (1f - _e4412);
        let _e4424 = sqrt((((_e4404 * _e4404) * _e4421) + _e4412));
        let _e4443 = ((((((vec3<f32>(1f, 1f, 1f) - _e4411) * _e4370) * clamp(dot(_e1288, _e1292), 0f, 1f)) + (((_e4411 * ((_e4412 / ((3.1415927f * _e4416) * _e4416)) * (0.5f / max(((_e4396 * _e4424) + (_e4404 * sqrt((((_e4396 * _e4396) * _e4421) + _e4412)))), 0.00001f)))) * 3.1415927f) * _e4396)) * _e2090) * _e2081);
        phi_25705_ = _e4443;
        if _e4373 {
            phi_25705_ = (_e4443 + (((((_e4370 * _e2090) * _e2081) * _e1279) * clamp(-(_e4395), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1298), _e1292), 0f, 1f), 3f)))));
        }
        let _e4459 = phi_25705_;
        let _e4462 = global.member_29[0u];
        let _e4463 = (_e4462 > 0.5f);
        if _e4463 {
            let _e4468 = textureSample(global_8, global_9, (((vec2<f32>(_e4404, _e4367) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4471 = global.member_29;
            let _e4478 = ((_e4471.z * _e1288.x) - (_e4471.w * _e1288.z));
            let _e4482 = ((_e4471.w * _e1288.x) + (_e4471.z * _e1288.z));
            let _e4486 = (1.092548f * _e4478);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1288.y), (0.488603f * _e4482), (0.488603f * _e4478), (_e4486 * _e1288.y), ((1.092548f * _e1288.y) * _e4482), (0.315392f * (((3f * _e4482) * _e4482) - 1f)), (_e4486 * _e4482), (0.546274f * ((_e4478 * _e4478) - (_e1288.y * _e1288.y))));
            phi_25609_ = vec3<f32>(0f, 0f, 0f);
            phi_25608_ = 0i;
            loop {
                let _e4501 = phi_25609_;
                let _e4503 = phi_25608_;
                local_64 = _e4501;
                if (_e4503 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4507 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e4503, 0i)), 0i);
                    let _e4510 = local_13[_e4503];
                    phi_25609_ = (_e4501 + (_e4507.xyz * _e4510));
                    phi_25608_ = (_e4503 + 1i);
                }
            }
            let _e4515 = local_64;
            let _e4519 = global.member_29[1u];
            let _e4522 = reflect(-(_e1298), _e4390);
            let _e4539 = vec2<f32>(((atan2(((_e4471.z * _e4522.x) - (_e4471.w * _e4522.z)), -(((_e4471.w * _e4522.x) + (_e4471.z * _e4522.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4522.y, -1f, 1f)) * 0.31830987f));
            let _e4540 = (_e4367 * 5f);
            let _e4542 = min(i32(_e4540), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4544 = local_11[_e4542];
            let _e4548 = ((_e4539 * vec2<f32>(_e4544.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4549 = floor(_e4548);
            let _e4550 = (_e4548 - _e4549);
            let _e4552 = i32(_e4549.x);
            let _e4554 = i32(_e4549.y);
            phi_25612_ = _e4552;
            if (_e4552 < 0i) {
                phi_25612_ = (_e4552 + _e4544.z);
            }
            let _e4559 = phi_25612_;
            phi_25613_ = _e4559;
            if (_e4559 >= _e4544.z) {
                phi_25613_ = (_e4559 - _e4544.z);
            }
            let _e4564 = phi_25613_;
            let _e4565 = (_e4564 + 1i);
            let _e4567 = select(_e4565, 0i, (_e4565 == _e4544.z));
            let _e4571 = min((_e4554 + 1i), (_e4544.w - 1i));
            let _e4572 = max(_e4554, 0i);
            let _e4573 = _e4544.xy;
            let _e4576 = textureLoad(global_6, (_e4573 + vec2<i32>(_e4564, _e4572)), 0i);
            let _e4580 = textureLoad(global_6, (_e4573 + vec2<i32>(_e4567, _e4572)), 0i);
            let _e4584 = textureLoad(global_6, (_e4573 + vec2<i32>(_e4564, _e4571)), 0i);
            let _e4588 = textureLoad(global_6, (_e4573 + vec2<i32>(_e4567, _e4571)), 0i);
            let _e4591 = vec3(_e4550.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4599 = local_12[(_e4542 + 1i)];
            let _e4603 = ((_e4539 * vec2<f32>(_e4599.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4604 = floor(_e4603);
            let _e4605 = (_e4603 - _e4604);
            let _e4607 = i32(_e4604.x);
            let _e4609 = i32(_e4604.y);
            phi_25619_ = _e4607;
            if (_e4607 < 0i) {
                phi_25619_ = (_e4607 + _e4599.z);
            }
            let _e4614 = phi_25619_;
            phi_25620_ = _e4614;
            if (_e4614 >= _e4599.z) {
                phi_25620_ = (_e4614 - _e4599.z);
            }
            let _e4619 = phi_25620_;
            let _e4620 = (_e4619 + 1i);
            let _e4622 = select(_e4620, 0i, (_e4620 == _e4599.z));
            let _e4626 = min((_e4609 + 1i), (_e4599.w - 1i));
            let _e4627 = max(_e4609, 0i);
            let _e4628 = _e4599.xy;
            let _e4631 = textureLoad(global_6, (_e4628 + vec2<i32>(_e4619, _e4627)), 0i);
            let _e4635 = textureLoad(global_6, (_e4628 + vec2<i32>(_e4622, _e4627)), 0i);
            let _e4639 = textureLoad(global_6, (_e4628 + vec2<i32>(_e4619, _e4626)), 0i);
            let _e4643 = textureLoad(global_6, (_e4628 + vec2<i32>(_e4622, _e4626)), 0i);
            let _e4646 = vec3(_e4605.x);
            phi_25663_ = (max(_e4515, vec3<f32>(0f, 0f, 0f)) * _e4519);
            phi_25651_ = _e4468.xy;
            phi_25627_ = (mix(mix(mix(_e4576.xyz, _e4580.xyz, _e4591), mix(_e4584.xyz, _e4588.xyz, _e4591), vec3(_e4550.y)), mix(mix(_e4631.xyz, _e4635.xyz, _e4646), mix(_e4639.xyz, _e4643.xyz, _e4646), vec3(_e4605.y)), vec3((_e4540 - f32(_e4542)))) * _e4519);
        } else {
            let _e4658 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4367) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4671 = global.member_9;
            let _e4672 = _e4671.xyz;
            let _e4674 = global.member_8;
            let _e4675 = _e4674.xyz;
            let _e4683 = global.member_8[3u];
            let _e4684 = (mix(_e4672, _e4675, vec3(((_e1288.y * 0.5f) + 0.5f))) * _e4683);
            phi_25663_ = _e4684;
            phi_25651_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4658.x * _e4658.x), exp2((-9.28f * _e4404))) * _e4658.x) + _e4658.y)) + _e4658.zw);
            phi_25627_ = mix((mix(_e4672, _e4675, vec3(((reflect(-(_e1298), _e4390).y * 0.5f) + 0.5f))) * _e4683), _e4684, vec3(_e4367));
        }
        let _e4696 = phi_25663_;
        let _e4698 = phi_25651_;
        let _e4700 = phi_25627_;
        phi_5354_ = _e2091;
        if _e2091 {
            let _e4703 = global.member_33[2u];
            phi_5354_ = (_e4703 > 0.5f);
        }
        let _e4706 = phi_5354_;
        phi_25672_ = _e4700;
        if _e4706 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4709 = global.member_31;
                    let _e4710 = _e4709.xyz;
                    let _e4713 = global.member_33[0u];
                    let _e4718 = global.member_31[3u];
                    let _e4727 = global.member_32[1u];
                    let _e4733 = global.member_32[0u];
                    let _e4736 = (((_e4733 * (1f - smoothstep((_e4713 * 0.5f), _e4713, abs((dot(_e4710, _e1296) - _e4718))))) * smoothstep(0.5f, 0.9f, dot(_e1303, _e4710))) * (1f - smoothstep((_e4727 * 0.5f), _e4727, _e4367)));
                    if (_e4736 <= 0f) {
                        phi_25648_ = _e4700;
                        break;
                    }
                    let _e4743 = global.member_32[3u];
                    let _e4745 = (_e1296 + ((_e1288 - (_e4710 * dot(_e1288, _e4710))) * _e4743));
                    let _e4747 = global.member_30;
                    let _e4752 = (_e4747 * vec4<f32>(_e4745.x, _e4745.y, _e4745.z, 1f));
                    let _e4764 = global.member_32[2u];
                    phi_25647_ = 0f;
                    phi_25646_ = vec3<f32>(0f, 0f, 0f);
                    phi_25645_ = 0i;
                    loop {
                        let _e4767 = phi_25647_;
                        let _e4769 = phi_25646_;
                        let _e4771 = phi_25645_;
                        local_65 = _e4769;
                        local_66 = _e4767;
                        if (_e4771 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4773 = f32(_e4771);
                            let _e4778 = (_e4773 * 2.3999631f);
                            let _e4782 = global.member_33[1u];
                            let _e4787 = ((((vec2<f32>(_e4752.x, -(_e4752.y)) / vec2(_e4752.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4778) * _e4782), sin(_e4778)) * (sqrt(((_e4773 + 0.5f) * 0.083333336f)) * (_e4764 * _e4367))));
                            let _e4789 = min(_e4787, (vec2<f32>(1f, 1f) - _e4787));
                            let _e4793 = smoothstep(0f, 0.04f, min(_e4789.x, _e4789.y));
                            let _e4795 = textureSampleLevel(global_24, global_7, clamp(_e4787, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4796 = _e4795.xyz;
                            phi_25647_ = (_e4767 + (_e4795.w * _e4793));
                            phi_25646_ = (_e4769 + ((_e4796 / (vec3<f32>(1f, 1f, 1f) - min(_e4796, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4793));
                            phi_25645_ = (_e4771 + 1i);
                        }
                    }
                    let _e4807 = local_65;
                    let _e4810 = local_66;
                    phi_25648_ = mix(_e4700, ((_e4807 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4700 * (1f - (_e4810 * 0.083333336f)))), vec3(_e4736));
                    break;
                }
            }
            let _e4818 = phi_25648_;
            phi_25672_ = _e4818;
        }
        let _e4820 = phi_25672_;
        let _e4825 = ((_e4372 * _e4698.x) + vec3(_e4698.y));
        let _e4827 = ((vec3<f32>(1f, 1f, 1f) - _e4825) * _e4370);
        let _e4832 = (_e4459 + (((_e4827 * _e4696) + (_e4825 * _e4820)) * _e2177));
        let _e4835 = global.member_34[0u];
        let _e4838 = global.member_34[1u];
        phi_26200_ = _e4832;
        if ((_e4835 + _e4838) > 0.5f) {
            if (_e4838 > 0.5f) {
                phi_25712_ = _e4696;
                phi_25711_ = 0i;
                loop {
                    let _e4845 = phi_25712_;
                    let _e4847 = phi_25711_;
                    local_89 = _e4845;
                    if (_e4847 < i32(_e4838)) {
                        let _e4850 = (8i * (i32(_e4835) + _e4847));
                        let _e4854 = global_5.member[(_e4850 + 3i)];
                        let _e4855 = bitcast<vec4<f32>>(_e4854);
                        let _e4858 = global_5.member[_e4850];
                        let _e4859 = bitcast<vec4<f32>>(_e4858);
                        let _e4863 = global_5.member[(_e4850 + 1i)];
                        let _e4864 = bitcast<vec4<f32>>(_e4863);
                        let _e4868 = global_5.member[(_e4850 + 2i)];
                        let _e4869 = bitcast<vec4<f32>>(_e4868);
                        let _e4870 = _e4859.xyz;
                        let _e4874 = _e4864.xyz;
                        let _e4878 = _e4869.xyz;
                        let _e4882 = vec3<f32>((dot(_e4870, _e1296) + _e4859.w), (dot(_e4874, _e1296) + _e4864.w), (dot(_e4878, _e1296) + _e4869.w));
                        let _e4883 = _e4855.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4887 = (_e4883 - abs(_e4882));
                                let _e4892 = min(_e4887.x, min(_e4887.y, _e4887.z));
                                if (_e4892 <= 0f) {
                                    phi_26242_ = 0f;
                                    break;
                                }
                                if (_e4855.w <= 0f) {
                                    phi_26242_ = 1f;
                                    break;
                                }
                                let _e4896 = min((_e4892 / _e4855.w), 1f);
                                phi_26242_ = ((_e4896 * _e4896) * (3f - (2f * _e4896)));
                                break;
                            }
                        }
                        let _e4902 = phi_26242_;
                        if (_e4902 <= 0f) {
                            phi_26756_ = _e4845;
                            continue;
                        }
                        let _e4907 = global_5.member[(_e4850 + 4i)];
                        let _e4909 = bitcast<vec4<f32>>(_e4907).xyz;
                        let _e4913 = global_5.member[(_e4850 + 5i)];
                        let _e4914 = bitcast<vec4<f32>>(_e4913);
                        let _e4919 = global_5.member[(_e4850 + 6i)][0u];
                        let _e4920 = bitcast<i32>(_e4919);
                        let _e4921 = dot(_e4870, _e1288);
                        let _e4922 = dot(_e4874, _e1288);
                        let _e4923 = dot(_e4878, _e1288);
                        let _e4924 = vec3<f32>(_e4921, _e4922, _e4923);
                        let _e4930 = ((_e1296 + (_e1288 * _e4914.x)) + (_e1298 * _e4914.y));
                        let _e4945 = clamp(((((vec3<f32>((dot(_e4870, _e4930) + _e4859.w), (dot(_e4874, _e4930) + _e4864.w), (dot(_e4878, _e4930) + _e4869.w)) + _e4883) / max((_e4883 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4909) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4909 - vec3<f32>(1f, 1f, 1f)));
                        let _e4946 = vec3<i32>(_e4909);
                        let _e4950 = min(vec3<i32>(_e4945), max((_e4946 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4952 = (_e4945 - vec3<f32>(_e4950));
                        let _e4953 = (0.488603f * _e4922);
                        let _e4954 = (0.488603f * _e4923);
                        let _e4955 = (0.488603f * _e4921);
                        let _e4956 = (1.092548f * _e4921);
                        let _e4957 = (_e4956 * _e4922);
                        let _e4959 = ((1.092548f * _e4922) * _e4923);
                        let _e4963 = (0.315392f * (((3f * _e4923) * _e4923) - 1f));
                        let _e4964 = (_e4956 * _e4923);
                        let _e4968 = (0.546274f * ((_e4921 * _e4921) - (_e4922 * _e4922)));
                        let _e4969 = (_e4946 - vec3<i32>(1i, 1i, 1i));
                        let _e4970 = min(_e4950, _e4969);
                        let _e4981 = (_e4920 + ((_e4970.x + (_e4946.x * (_e4970.y + (_e4946.y * _e4970.z)))) * 4i));
                        let _e4982 = (vec3<f32>(1f, 1f, 1f) - _e4952);
                        let _e4989 = ((((((vec3<f32>(_e4970) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4909) * _e4883) * 2f) - _e4883) - _e4882);
                        let _e4995 = (dot((_e4989 * inverseSqrt(max(dot(_e4989, _e4989), 0.0000000001f))), _e4924) + 1f);
                        let _e4998 = (_e4982.x * _e4982.y);
                        let _e5005 = (_e4981 + 3i);
                        let _e5009 = global_5.member[_e5005][1u];
                        let _e5014 = (((_e4998 * _e4982.z) * ((0.25f * (_e4995 * _e4995)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5009).y > 0.5f)));
                        let _e5017 = global_5.member[_e4981];
                        let _e5021 = global_5.member[(_e4981 + 1i)];
                        let _e5025 = global_5.member[(_e4981 + 2i)];
                        let _e5028 = global_5.member[_e5005];
                        let _e5030 = unpack2x16float(_e5017.x);
                        let _e5032 = unpack2x16float(_e5017.y);
                        let _e5034 = unpack2x16float(_e5017.z);
                        let _e5036 = unpack2x16float(_e5017.w);
                        let _e5038 = unpack2x16float(_e5021.x);
                        let _e5040 = unpack2x16float(_e5021.y);
                        let _e5042 = unpack2x16float(_e5021.z);
                        let _e5044 = unpack2x16float(_e5021.w);
                        let _e5046 = unpack2x16float(_e5025.x);
                        let _e5048 = unpack2x16float(_e5025.y);
                        let _e5050 = unpack2x16float(_e5025.z);
                        let _e5052 = unpack2x16float(_e5025.w);
                        let _e5054 = unpack2x16float(_e5028.x);
                        let _e5110 = ((((((((((vec3<f32>(_e5030.x, _e5030.y, _e5032.x) * 0.282095f) + (vec3<f32>(_e5032.y, _e5034.x, _e5034.y) * _e4953)) + (vec3<f32>(_e5036.x, _e5036.y, _e5038.x) * _e4954)) + (vec3<f32>(_e5038.y, _e5040.x, _e5040.y) * _e4955)) + (vec3<f32>(_e5042.x, _e5042.y, _e5044.x) * _e4957)) + (vec3<f32>(_e5044.y, _e5046.x, _e5046.y) * _e4959)) + (vec3<f32>(_e5048.x, _e5048.y, _e5050.x) * _e4963)) + (vec3<f32>(_e5050.y, _e5052.x, _e5052.y) * _e4964)) + (vec3<f32>(_e5054.x, _e5054.y, unpack2x16float(_e5028.y).x) * _e4968)) * _e5014);
                        let _e5116 = min((_e4950 + vec3<i32>(1i, 0i, 0i)), _e4969);
                        let _e5125 = (_e4920 + ((_e5116.x + (_e4946.x * (_e5116.y + (_e4946.y * _e5116.z)))) * 4i));
                        let _e5132 = ((((((vec3<f32>(_e5116) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4909) * _e4883) * 2f) - _e4883) - _e4882);
                        let _e5138 = (dot((_e5132 * inverseSqrt(max(dot(_e5132, _e5132), 0.0000000001f))), _e4924) + 1f);
                        let _e5140 = (_e4952.x * _e4982.y);
                        let _e5146 = (_e5125 + 3i);
                        let _e5150 = global_5.member[_e5146][1u];
                        let _e5155 = (((_e5140 * _e4982.z) * ((0.25f * (_e5138 * _e5138)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5150).y > 0.5f)));
                        let _e5158 = global_5.member[_e5125];
                        let _e5162 = global_5.member[(_e5125 + 1i)];
                        let _e5166 = global_5.member[(_e5125 + 2i)];
                        let _e5169 = global_5.member[_e5146];
                        let _e5171 = unpack2x16float(_e5158.x);
                        let _e5173 = unpack2x16float(_e5158.y);
                        let _e5175 = unpack2x16float(_e5158.z);
                        let _e5177 = unpack2x16float(_e5158.w);
                        let _e5179 = unpack2x16float(_e5162.x);
                        let _e5181 = unpack2x16float(_e5162.y);
                        let _e5183 = unpack2x16float(_e5162.z);
                        let _e5185 = unpack2x16float(_e5162.w);
                        let _e5187 = unpack2x16float(_e5166.x);
                        let _e5189 = unpack2x16float(_e5166.y);
                        let _e5191 = unpack2x16float(_e5166.z);
                        let _e5193 = unpack2x16float(_e5166.w);
                        let _e5195 = unpack2x16float(_e5169.x);
                        let _e5251 = ((((((((((vec3<f32>(_e5171.x, _e5171.y, _e5173.x) * 0.282095f) + (vec3<f32>(_e5173.y, _e5175.x, _e5175.y) * _e4953)) + (vec3<f32>(_e5177.x, _e5177.y, _e5179.x) * _e4954)) + (vec3<f32>(_e5179.y, _e5181.x, _e5181.y) * _e4955)) + (vec3<f32>(_e5183.x, _e5183.y, _e5185.x) * _e4957)) + (vec3<f32>(_e5185.y, _e5187.x, _e5187.y) * _e4959)) + (vec3<f32>(_e5189.x, _e5189.y, _e5191.x) * _e4963)) + (vec3<f32>(_e5191.y, _e5193.x, _e5193.y) * _e4964)) + (vec3<f32>(_e5195.x, _e5195.y, unpack2x16float(_e5169.y).x) * _e4968)) * _e5155);
                        let _e5258 = min((_e4950 + vec3<i32>(0i, 1i, 0i)), _e4969);
                        let _e5267 = (_e4920 + ((_e5258.x + (_e4946.x * (_e5258.y + (_e4946.y * _e5258.z)))) * 4i));
                        let _e5274 = ((((((vec3<f32>(_e5258) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4909) * _e4883) * 2f) - _e4883) - _e4882);
                        let _e5280 = (dot((_e5274 * inverseSqrt(max(dot(_e5274, _e5274), 0.0000000001f))), _e4924) + 1f);
                        let _e5282 = (_e4982.x * _e4952.y);
                        let _e5288 = (_e5267 + 3i);
                        let _e5292 = global_5.member[_e5288][1u];
                        let _e5297 = (((_e5282 * _e4982.z) * ((0.25f * (_e5280 * _e5280)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5292).y > 0.5f)));
                        let _e5300 = global_5.member[_e5267];
                        let _e5304 = global_5.member[(_e5267 + 1i)];
                        let _e5308 = global_5.member[(_e5267 + 2i)];
                        let _e5311 = global_5.member[_e5288];
                        let _e5313 = unpack2x16float(_e5300.x);
                        let _e5315 = unpack2x16float(_e5300.y);
                        let _e5317 = unpack2x16float(_e5300.z);
                        let _e5319 = unpack2x16float(_e5300.w);
                        let _e5321 = unpack2x16float(_e5304.x);
                        let _e5323 = unpack2x16float(_e5304.y);
                        let _e5325 = unpack2x16float(_e5304.z);
                        let _e5327 = unpack2x16float(_e5304.w);
                        let _e5329 = unpack2x16float(_e5308.x);
                        let _e5331 = unpack2x16float(_e5308.y);
                        let _e5333 = unpack2x16float(_e5308.z);
                        let _e5335 = unpack2x16float(_e5308.w);
                        let _e5337 = unpack2x16float(_e5311.x);
                        let _e5393 = ((((((((((vec3<f32>(_e5313.x, _e5313.y, _e5315.x) * 0.282095f) + (vec3<f32>(_e5315.y, _e5317.x, _e5317.y) * _e4953)) + (vec3<f32>(_e5319.x, _e5319.y, _e5321.x) * _e4954)) + (vec3<f32>(_e5321.y, _e5323.x, _e5323.y) * _e4955)) + (vec3<f32>(_e5325.x, _e5325.y, _e5327.x) * _e4957)) + (vec3<f32>(_e5327.y, _e5329.x, _e5329.y) * _e4959)) + (vec3<f32>(_e5331.x, _e5331.y, _e5333.x) * _e4963)) + (vec3<f32>(_e5333.y, _e5335.x, _e5335.y) * _e4964)) + (vec3<f32>(_e5337.x, _e5337.y, unpack2x16float(_e5311.y).x) * _e4968)) * _e5297);
                        let _e5400 = min((_e4950 + vec3<i32>(1i, 1i, 0i)), _e4969);
                        let _e5409 = (_e4920 + ((_e5400.x + (_e4946.x * (_e5400.y + (_e4946.y * _e5400.z)))) * 4i));
                        let _e5416 = ((((((vec3<f32>(_e5400) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4909) * _e4883) * 2f) - _e4883) - _e4882);
                        let _e5422 = (dot((_e5416 * inverseSqrt(max(dot(_e5416, _e5416), 0.0000000001f))), _e4924) + 1f);
                        let _e5423 = (_e4952.x * _e4952.y);
                        let _e5429 = (_e5409 + 3i);
                        let _e5433 = global_5.member[_e5429][1u];
                        let _e5438 = (((_e5423 * _e4982.z) * ((0.25f * (_e5422 * _e5422)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5433).y > 0.5f)));
                        let _e5441 = global_5.member[_e5409];
                        let _e5445 = global_5.member[(_e5409 + 1i)];
                        let _e5449 = global_5.member[(_e5409 + 2i)];
                        let _e5452 = global_5.member[_e5429];
                        let _e5454 = unpack2x16float(_e5441.x);
                        let _e5456 = unpack2x16float(_e5441.y);
                        let _e5458 = unpack2x16float(_e5441.z);
                        let _e5460 = unpack2x16float(_e5441.w);
                        let _e5462 = unpack2x16float(_e5445.x);
                        let _e5464 = unpack2x16float(_e5445.y);
                        let _e5466 = unpack2x16float(_e5445.z);
                        let _e5468 = unpack2x16float(_e5445.w);
                        let _e5470 = unpack2x16float(_e5449.x);
                        let _e5472 = unpack2x16float(_e5449.y);
                        let _e5474 = unpack2x16float(_e5449.z);
                        let _e5476 = unpack2x16float(_e5449.w);
                        let _e5478 = unpack2x16float(_e5452.x);
                        let _e5534 = ((((((((((vec3<f32>(_e5454.x, _e5454.y, _e5456.x) * 0.282095f) + (vec3<f32>(_e5456.y, _e5458.x, _e5458.y) * _e4953)) + (vec3<f32>(_e5460.x, _e5460.y, _e5462.x) * _e4954)) + (vec3<f32>(_e5462.y, _e5464.x, _e5464.y) * _e4955)) + (vec3<f32>(_e5466.x, _e5466.y, _e5468.x) * _e4957)) + (vec3<f32>(_e5468.y, _e5470.x, _e5470.y) * _e4959)) + (vec3<f32>(_e5472.x, _e5472.y, _e5474.x) * _e4963)) + (vec3<f32>(_e5474.y, _e5476.x, _e5476.y) * _e4964)) + (vec3<f32>(_e5478.x, _e5478.y, unpack2x16float(_e5452.y).x) * _e4968)) * _e5438);
                        let _e5541 = min((_e4950 + vec3<i32>(0i, 0i, 1i)), _e4969);
                        let _e5550 = (_e4920 + ((_e5541.x + (_e4946.x * (_e5541.y + (_e4946.y * _e5541.z)))) * 4i));
                        let _e5557 = ((((((vec3<f32>(_e5541) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4909) * _e4883) * 2f) - _e4883) - _e4882);
                        let _e5563 = (dot((_e5557 * inverseSqrt(max(dot(_e5557, _e5557), 0.0000000001f))), _e4924) + 1f);
                        let _e5570 = (_e5550 + 3i);
                        let _e5574 = global_5.member[_e5570][1u];
                        let _e5579 = (((_e4998 * _e4952.z) * ((0.25f * (_e5563 * _e5563)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5574).y > 0.5f)));
                        let _e5582 = global_5.member[_e5550];
                        let _e5586 = global_5.member[(_e5550 + 1i)];
                        let _e5590 = global_5.member[(_e5550 + 2i)];
                        let _e5593 = global_5.member[_e5570];
                        let _e5595 = unpack2x16float(_e5582.x);
                        let _e5597 = unpack2x16float(_e5582.y);
                        let _e5599 = unpack2x16float(_e5582.z);
                        let _e5601 = unpack2x16float(_e5582.w);
                        let _e5603 = unpack2x16float(_e5586.x);
                        let _e5605 = unpack2x16float(_e5586.y);
                        let _e5607 = unpack2x16float(_e5586.z);
                        let _e5609 = unpack2x16float(_e5586.w);
                        let _e5611 = unpack2x16float(_e5590.x);
                        let _e5613 = unpack2x16float(_e5590.y);
                        let _e5615 = unpack2x16float(_e5590.z);
                        let _e5617 = unpack2x16float(_e5590.w);
                        let _e5619 = unpack2x16float(_e5593.x);
                        let _e5675 = ((((((((((vec3<f32>(_e5595.x, _e5595.y, _e5597.x) * 0.282095f) + (vec3<f32>(_e5597.y, _e5599.x, _e5599.y) * _e4953)) + (vec3<f32>(_e5601.x, _e5601.y, _e5603.x) * _e4954)) + (vec3<f32>(_e5603.y, _e5605.x, _e5605.y) * _e4955)) + (vec3<f32>(_e5607.x, _e5607.y, _e5609.x) * _e4957)) + (vec3<f32>(_e5609.y, _e5611.x, _e5611.y) * _e4959)) + (vec3<f32>(_e5613.x, _e5613.y, _e5615.x) * _e4963)) + (vec3<f32>(_e5615.y, _e5617.x, _e5617.y) * _e4964)) + (vec3<f32>(_e5619.x, _e5619.y, unpack2x16float(_e5593.y).x) * _e4968)) * _e5579);
                        let _e5682 = min((_e4950 + vec3<i32>(1i, 0i, 1i)), _e4969);
                        let _e5691 = (_e4920 + ((_e5682.x + (_e4946.x * (_e5682.y + (_e4946.y * _e5682.z)))) * 4i));
                        let _e5698 = ((((((vec3<f32>(_e5682) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4909) * _e4883) * 2f) - _e4883) - _e4882);
                        let _e5704 = (dot((_e5698 * inverseSqrt(max(dot(_e5698, _e5698), 0.0000000001f))), _e4924) + 1f);
                        let _e5710 = (_e5691 + 3i);
                        let _e5714 = global_5.member[_e5710][1u];
                        let _e5719 = (((_e5140 * _e4952.z) * ((0.25f * (_e5704 * _e5704)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5714).y > 0.5f)));
                        let _e5722 = global_5.member[_e5691];
                        let _e5726 = global_5.member[(_e5691 + 1i)];
                        let _e5730 = global_5.member[(_e5691 + 2i)];
                        let _e5733 = global_5.member[_e5710];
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
                        let _e5815 = ((((((((((vec3<f32>(_e5735.x, _e5735.y, _e5737.x) * 0.282095f) + (vec3<f32>(_e5737.y, _e5739.x, _e5739.y) * _e4953)) + (vec3<f32>(_e5741.x, _e5741.y, _e5743.x) * _e4954)) + (vec3<f32>(_e5743.y, _e5745.x, _e5745.y) * _e4955)) + (vec3<f32>(_e5747.x, _e5747.y, _e5749.x) * _e4957)) + (vec3<f32>(_e5749.y, _e5751.x, _e5751.y) * _e4959)) + (vec3<f32>(_e5753.x, _e5753.y, _e5755.x) * _e4963)) + (vec3<f32>(_e5755.y, _e5757.x, _e5757.y) * _e4964)) + (vec3<f32>(_e5759.x, _e5759.y, unpack2x16float(_e5733.y).x) * _e4968)) * _e5719);
                        let _e5822 = min((_e4950 + vec3<i32>(0i, 1i, 1i)), _e4969);
                        let _e5831 = (_e4920 + ((_e5822.x + (_e4946.x * (_e5822.y + (_e4946.y * _e5822.z)))) * 4i));
                        let _e5838 = ((((((vec3<f32>(_e5822) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4909) * _e4883) * 2f) - _e4883) - _e4882);
                        let _e5844 = (dot((_e5838 * inverseSqrt(max(dot(_e5838, _e5838), 0.0000000001f))), _e4924) + 1f);
                        let _e5850 = (_e5831 + 3i);
                        let _e5854 = global_5.member[_e5850][1u];
                        let _e5859 = (((_e5282 * _e4952.z) * ((0.25f * (_e5844 * _e5844)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5854).y > 0.5f)));
                        let _e5862 = global_5.member[_e5831];
                        let _e5866 = global_5.member[(_e5831 + 1i)];
                        let _e5870 = global_5.member[(_e5831 + 2i)];
                        let _e5873 = global_5.member[_e5850];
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
                        let _e5955 = ((((((((((vec3<f32>(_e5875.x, _e5875.y, _e5877.x) * 0.282095f) + (vec3<f32>(_e5877.y, _e5879.x, _e5879.y) * _e4953)) + (vec3<f32>(_e5881.x, _e5881.y, _e5883.x) * _e4954)) + (vec3<f32>(_e5883.y, _e5885.x, _e5885.y) * _e4955)) + (vec3<f32>(_e5887.x, _e5887.y, _e5889.x) * _e4957)) + (vec3<f32>(_e5889.y, _e5891.x, _e5891.y) * _e4959)) + (vec3<f32>(_e5893.x, _e5893.y, _e5895.x) * _e4963)) + (vec3<f32>(_e5895.y, _e5897.x, _e5897.y) * _e4964)) + (vec3<f32>(_e5899.x, _e5899.y, unpack2x16float(_e5873.y).x) * _e4968)) * _e5859);
                        let _e5962 = min((_e4950 + vec3<i32>(1i, 1i, 1i)), _e4969);
                        let _e5971 = (_e4920 + ((_e5962.x + (_e4946.x * (_e5962.y + (_e4946.y * _e5962.z)))) * 4i));
                        let _e5978 = ((((((vec3<f32>(_e5962) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4909) * _e4883) * 2f) - _e4883) - _e4882);
                        let _e5984 = (dot((_e5978 * inverseSqrt(max(dot(_e5978, _e5978), 0.0000000001f))), _e4924) + 1f);
                        let _e5990 = (_e5971 + 3i);
                        let _e5994 = global_5.member[_e5990][1u];
                        let _e5999 = (((_e5423 * _e4952.z) * ((0.25f * (_e5984 * _e5984)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5994).y > 0.5f)));
                        let _e6002 = global_5.member[_e5971];
                        let _e6006 = global_5.member[(_e5971 + 1i)];
                        let _e6010 = global_5.member[(_e5971 + 2i)];
                        let _e6013 = global_5.member[_e5990];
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
                        let _e6095 = ((((((((((vec3<f32>(_e6015.x, _e6015.y, _e6017.x) * 0.282095f) + (vec3<f32>(_e6017.y, _e6019.x, _e6019.y) * _e4953)) + (vec3<f32>(_e6021.x, _e6021.y, _e6023.x) * _e4954)) + (vec3<f32>(_e6023.y, _e6025.x, _e6025.y) * _e4955)) + (vec3<f32>(_e6027.x, _e6027.y, _e6029.x) * _e4957)) + (vec3<f32>(_e6029.y, _e6031.x, _e6031.y) * _e4959)) + (vec3<f32>(_e6033.x, _e6033.y, _e6035.x) * _e4963)) + (vec3<f32>(_e6035.y, _e6037.x, _e6037.y) * _e4964)) + (vec3<f32>(_e6039.x, _e6039.y, unpack2x16float(_e6013.y).x) * _e4968)) * _e5999);
                        let _e6100 = (((((((vec4<f32>(_e5110.x, _e5110.y, _e5110.z, _e5014) + vec4<f32>(_e5251.x, _e5251.y, _e5251.z, _e5155)) + vec4<f32>(_e5393.x, _e5393.y, _e5393.z, _e5297)) + vec4<f32>(_e5534.x, _e5534.y, _e5534.z, _e5438)) + vec4<f32>(_e5675.x, _e5675.y, _e5675.z, _e5579)) + vec4<f32>(_e5815.x, _e5815.y, _e5815.z, _e5719)) + vec4<f32>(_e5955.x, _e5955.y, _e5955.z, _e5859)) + vec4<f32>(_e6095.x, _e6095.y, _e6095.z, _e5999));
                        phi_26757_ = _e4845;
                        if (_e6100.w > 0.00001f) {
                            phi_26757_ = mix(_e4845, ((max(_e6100.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6100.w)) * _e4914.z), vec3(_e4902));
                        }
                        let _e6112 = phi_26757_;
                        phi_26756_ = _e6112;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6114 = phi_26756_;
                        phi_25712_ = _e6114;
                        phi_25711_ = (_e4847 + 1i);
                    }
                }
                let _e9233 = local_89;
                phi_25713_ = _e9233;
            } else {
                phi_25713_ = _e4696;
            }
            let _e6117 = phi_25713_;
            phi_25941_ = _e4820;
            if (_e4835 > 0.5f) {
                if _e4463 {
                    let _e6120 = reflect(-(_e1298), _e4390);
                    let _e6122 = global.member_29;
                    let _e6141 = vec2<f32>(((atan2(((_e6122.z * _e6120.x) - (_e6122.w * _e6120.z)), -(((_e6122.w * _e6120.x) + (_e6122.z * _e6120.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6120.y, -1f, 1f)) * 0.31830987f));
                    let _e6142 = (_e4367 * 5f);
                    let _e6144 = min(i32(_e6142), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6146 = local_9[_e6144];
                    let _e6150 = ((_e6141 * vec2<f32>(_e6146.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6151 = floor(_e6150);
                    let _e6152 = (_e6150 - _e6151);
                    let _e6154 = i32(_e6151.x);
                    let _e6156 = i32(_e6151.y);
                    phi_25736_ = _e6154;
                    if (_e6154 < 0i) {
                        phi_25736_ = (_e6154 + _e6146.z);
                    }
                    let _e6161 = phi_25736_;
                    phi_25737_ = _e6161;
                    if (_e6161 >= _e6146.z) {
                        phi_25737_ = (_e6161 - _e6146.z);
                    }
                    let _e6166 = phi_25737_;
                    let _e6167 = (_e6166 + 1i);
                    let _e6169 = select(_e6167, 0i, (_e6167 == _e6146.z));
                    let _e6173 = min((_e6156 + 1i), (_e6146.w - 1i));
                    let _e6174 = max(_e6156, 0i);
                    let _e6175 = _e6146.xy;
                    let _e6178 = textureLoad(global_6, (_e6175 + vec2<i32>(_e6166, _e6174)), 0i);
                    let _e6182 = textureLoad(global_6, (_e6175 + vec2<i32>(_e6169, _e6174)), 0i);
                    let _e6186 = textureLoad(global_6, (_e6175 + vec2<i32>(_e6166, _e6173)), 0i);
                    let _e6190 = textureLoad(global_6, (_e6175 + vec2<i32>(_e6169, _e6173)), 0i);
                    let _e6193 = vec3(_e6152.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6201 = local_10[(_e6144 + 1i)];
                    let _e6205 = ((_e6141 * vec2<f32>(_e6201.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6206 = floor(_e6205);
                    let _e6207 = (_e6205 - _e6206);
                    let _e6209 = i32(_e6206.x);
                    let _e6211 = i32(_e6206.y);
                    phi_25743_ = _e6209;
                    if (_e6209 < 0i) {
                        phi_25743_ = (_e6209 + _e6201.z);
                    }
                    let _e6216 = phi_25743_;
                    phi_25744_ = _e6216;
                    if (_e6216 >= _e6201.z) {
                        phi_25744_ = (_e6216 - _e6201.z);
                    }
                    let _e6221 = phi_25744_;
                    let _e6222 = (_e6221 + 1i);
                    let _e6224 = select(_e6222, 0i, (_e6222 == _e6201.z));
                    let _e6228 = min((_e6211 + 1i), (_e6201.w - 1i));
                    let _e6229 = max(_e6211, 0i);
                    let _e6230 = _e6201.xy;
                    let _e6233 = textureLoad(global_6, (_e6230 + vec2<i32>(_e6221, _e6229)), 0i);
                    let _e6237 = textureLoad(global_6, (_e6230 + vec2<i32>(_e6224, _e6229)), 0i);
                    let _e6241 = textureLoad(global_6, (_e6230 + vec2<i32>(_e6221, _e6228)), 0i);
                    let _e6245 = textureLoad(global_6, (_e6230 + vec2<i32>(_e6224, _e6228)), 0i);
                    let _e6248 = vec3(_e6207.x);
                    let _e6260 = global.member_29[1u];
                    phi_25750_ = (mix(mix(mix(_e6178.xyz, _e6182.xyz, _e6193), mix(_e6186.xyz, _e6190.xyz, _e6193), vec3(_e6152.y)), mix(mix(_e6233.xyz, _e6237.xyz, _e6248), mix(_e6241.xyz, _e6245.xyz, _e6248), vec3(_e6207.y)), vec3((_e6142 - f32(_e6144)))) * _e6260);
                } else {
                    let _e6265 = global.member_9;
                    let _e6268 = global.member_8;
                    let _e6277 = global.member_8[3u];
                    phi_25750_ = mix((mix(_e6265.xyz, _e6268.xyz, vec3(((reflect(-(_e1298), _e4390).y * 0.5f) + 0.5f))) * _e6277), _e4696, vec3(_e4367));
                }
                let _e6282 = phi_25750_;
                let _e6284 = reflect(-(_e1298), _e4390);
                phi_25832_ = vec3<f32>(0f, 0f, 0f);
                phi_25766_ = 0f;
                phi_25765_ = 0i;
                loop {
                    let _e6287 = phi_25832_;
                    let _e6289 = phi_25766_;
                    let _e6291 = phi_25765_;
                    local_67 = _e6289;
                    local_68 = _e6287;
                    if (_e6291 < i32(_e4835)) {
                        if (_e6289 > 0.999f) {
                            break;
                        }
                        let _e6294 = (_e6291 * 8i);
                        let _e6297 = global_5.member[_e6294];
                        let _e6298 = bitcast<vec4<f32>>(_e6297);
                        let _e6302 = global_5.member[(_e6294 + 1i)];
                        let _e6303 = bitcast<vec4<f32>>(_e6302);
                        let _e6307 = global_5.member[(_e6294 + 2i)];
                        let _e6308 = bitcast<vec4<f32>>(_e6307);
                        let _e6309 = _e6298.xyz;
                        let _e6313 = _e6303.xyz;
                        let _e6317 = _e6308.xyz;
                        let _e6321 = vec3<f32>((dot(_e6309, _e1296) + _e6298.w), (dot(_e6313, _e1296) + _e6303.w), (dot(_e6317, _e1296) + _e6308.w));
                        let _e6325 = global_5.member[(_e6294 + 3i)];
                        let _e6326 = bitcast<vec4<f32>>(_e6325);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6331 = (_e6326.xyz - abs(_e6321));
                                let _e6336 = min(_e6331.x, min(_e6331.y, _e6331.z));
                                if (_e6336 <= 0f) {
                                    phi_25767_ = 0f;
                                    break;
                                }
                                if (_e6326.w <= 0f) {
                                    phi_25767_ = 1f;
                                    break;
                                }
                                let _e6340 = min((_e6336 / _e6326.w), 1f);
                                phi_25767_ = ((_e6340 * _e6340) * (3f - (2f * _e6340)));
                                break;
                            }
                        }
                        let _e6346 = phi_25767_;
                        if (_e6346 <= 0f) {
                            phi_26771_ = _e6287;
                            phi_26770_ = _e6289;
                            continue;
                        }
                        let _e6351 = global_5.member[(_e6294 + 4i)];
                        let _e6352 = bitcast<vec4<f32>>(_e6351);
                        let _e6356 = global_5.member[(_e6294 + 5i)];
                        let _e6357 = bitcast<vec4<f32>>(_e6356);
                        let _e6361 = vec3<f32>(dot(_e6309, _e6284), dot(_e6313, _e6284), dot(_e6317, _e6284));
                        if (_e6352.w > 0.5f) {
                            let _e6364 = _e6352.xyz;
                            let _e6366 = -(_e6364);
                            let _e6367 = clamp(_e6321, _e6366, _e6364);
                            let _e6371 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6361));
                            let _e6375 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6366, _e6364, step(vec3<f32>(0f, 0f, 0f), _e6361)) - _e6367) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6361, _e6371)), _e6371);
                            let _e6384 = ((_e6367 + (_e6361 * max(min(_e6375.x, min(_e6375.y, _e6375.z)), 0f))) - _e6357.xyz);
                            if (dot(_e6384, _e6384) > 0.000000000001f) {
                                phi_25768_ = normalize(_e6384);
                            } else {
                                phi_25768_ = _e6361;
                            }
                            let _e6389 = phi_25768_;
                            phi_25769_ = _e6389;
                        } else {
                            phi_25769_ = _e6361;
                        }
                        let _e6391 = phi_25769_;
                        let _e6396 = global_5.member[(_e6294 + 6i)][0u];
                        let _e6397 = bitcast<i32>(_e6396);
                        let _e6408 = vec2<f32>(((atan2(_e6391.x, -(_e6391.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6391.y, -1f, 1f)) * 0.31830987f));
                        let _e6409 = (_e4367 * 5f);
                        let _e6411 = min(i32(_e6409), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6413 = local_8[_e6411];
                        let _e6415 = (_e6397 + _e6413.x);
                        let _e6419 = ((_e6408 * vec2<f32>(_e6413.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6420 = floor(_e6419);
                        let _e6421 = (_e6419 - _e6420);
                        let _e6423 = i32(_e6420.x);
                        let _e6425 = i32(_e6420.y);
                        phi_25770_ = _e6423;
                        if (_e6423 < 0i) {
                            phi_25770_ = (_e6423 + _e6413.y);
                        }
                        let _e6430 = phi_25770_;
                        phi_25771_ = _e6430;
                        if (_e6430 >= _e6413.y) {
                            phi_25771_ = (_e6430 - _e6413.y);
                        }
                        let _e6435 = phi_25771_;
                        let _e6436 = (_e6435 + 1i);
                        let _e6438 = select(_e6436, 0i, (_e6436 == _e6413.y));
                        let _e6445 = (_e6415 + (max(_e6425, 0i) * _e6413.y));
                        let _e6446 = (_e6445 + _e6435);
                        let _e6451 = global_5.member[(_e6446 >> bitcast<u32>(1i))];
                        if ((_e6446 & 1i) == 0i) {
                            phi_25777_ = _e6451.xy;
                        } else {
                            phi_25777_ = _e6451.zw;
                        }
                        let _e6457 = phi_25777_;
                        let _e6459 = unpack2x16float(_e6457.x);
                        let _e6466 = (_e6445 + _e6438);
                        let _e6471 = global_5.member[(_e6466 >> bitcast<u32>(1i))];
                        if ((_e6466 & 1i) == 0i) {
                            phi_25779_ = _e6471.xy;
                        } else {
                            phi_25779_ = _e6471.zw;
                        }
                        let _e6477 = phi_25779_;
                        let _e6479 = unpack2x16float(_e6477.x);
                        let _e6487 = (_e6415 + (min((_e6425 + 1i), (_e6413.z - 1i)) * _e6413.y));
                        let _e6488 = (_e6487 + _e6435);
                        let _e6493 = global_5.member[(_e6488 >> bitcast<u32>(1i))];
                        if ((_e6488 & 1i) == 0i) {
                            phi_25782_ = _e6493.xy;
                        } else {
                            phi_25782_ = _e6493.zw;
                        }
                        let _e6499 = phi_25782_;
                        let _e6501 = unpack2x16float(_e6499.x);
                        let _e6508 = (_e6487 + _e6438);
                        let _e6513 = global_5.member[(_e6508 >> bitcast<u32>(1i))];
                        if ((_e6508 & 1i) == 0i) {
                            phi_25783_ = _e6513.xy;
                        } else {
                            phi_25783_ = _e6513.zw;
                        }
                        let _e6519 = phi_25783_;
                        let _e6521 = unpack2x16float(_e6519.x);
                        let _e6529 = vec3(_e6421.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6537 = local_7[(_e6411 + 1i)];
                        let _e6539 = (_e6397 + _e6537.x);
                        let _e6543 = ((_e6408 * vec2<f32>(_e6537.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6544 = floor(_e6543);
                        let _e6545 = (_e6543 - _e6544);
                        let _e6547 = i32(_e6544.x);
                        let _e6549 = i32(_e6544.y);
                        phi_25784_ = _e6547;
                        if (_e6547 < 0i) {
                            phi_25784_ = (_e6547 + _e6537.y);
                        }
                        let _e6554 = phi_25784_;
                        phi_25785_ = _e6554;
                        if (_e6554 >= _e6537.y) {
                            phi_25785_ = (_e6554 - _e6537.y);
                        }
                        let _e6559 = phi_25785_;
                        let _e6560 = (_e6559 + 1i);
                        let _e6562 = select(_e6560, 0i, (_e6560 == _e6537.y));
                        let _e6569 = (_e6539 + (max(_e6549, 0i) * _e6537.y));
                        let _e6570 = (_e6569 + _e6559);
                        let _e6575 = global_5.member[(_e6570 >> bitcast<u32>(1i))];
                        if ((_e6570 & 1i) == 0i) {
                            phi_25791_ = _e6575.xy;
                        } else {
                            phi_25791_ = _e6575.zw;
                        }
                        let _e6581 = phi_25791_;
                        let _e6583 = unpack2x16float(_e6581.x);
                        let _e6590 = (_e6569 + _e6562);
                        let _e6595 = global_5.member[(_e6590 >> bitcast<u32>(1i))];
                        if ((_e6590 & 1i) == 0i) {
                            phi_25793_ = _e6595.xy;
                        } else {
                            phi_25793_ = _e6595.zw;
                        }
                        let _e6601 = phi_25793_;
                        let _e6603 = unpack2x16float(_e6601.x);
                        let _e6611 = (_e6539 + (min((_e6549 + 1i), (_e6537.z - 1i)) * _e6537.y));
                        let _e6612 = (_e6611 + _e6559);
                        let _e6617 = global_5.member[(_e6612 >> bitcast<u32>(1i))];
                        if ((_e6612 & 1i) == 0i) {
                            phi_25796_ = _e6617.xy;
                        } else {
                            phi_25796_ = _e6617.zw;
                        }
                        let _e6623 = phi_25796_;
                        let _e6625 = unpack2x16float(_e6623.x);
                        let _e6632 = (_e6611 + _e6562);
                        let _e6637 = global_5.member[(_e6632 >> bitcast<u32>(1i))];
                        if ((_e6632 & 1i) == 0i) {
                            phi_25797_ = _e6637.xy;
                        } else {
                            phi_25797_ = _e6637.zw;
                        }
                        let _e6643 = phi_25797_;
                        let _e6645 = unpack2x16float(_e6643.x);
                        let _e6653 = vec3(_e6545.x);
                        let _e6666 = (_e6346 * (1f - _e6289));
                        phi_26771_ = (_e6287 + ((mix(mix(mix(vec3<f32>(_e6459.x, _e6459.y, unpack2x16float(_e6457.y).x), vec3<f32>(_e6479.x, _e6479.y, unpack2x16float(_e6477.y).x), _e6529), mix(vec3<f32>(_e6501.x, _e6501.y, unpack2x16float(_e6499.y).x), vec3<f32>(_e6521.x, _e6521.y, unpack2x16float(_e6519.y).x), _e6529), vec3(_e6421.y)), mix(mix(vec3<f32>(_e6583.x, _e6583.y, unpack2x16float(_e6581.y).x), vec3<f32>(_e6603.x, _e6603.y, unpack2x16float(_e6601.y).x), _e6653), mix(vec3<f32>(_e6625.x, _e6625.y, unpack2x16float(_e6623.y).x), vec3<f32>(_e6645.x, _e6645.y, unpack2x16float(_e6643.y).x), _e6653), vec3(_e6545.y)), vec3((_e6409 - f32(_e6411)))) * _e6357.w) * _e6666));
                        phi_26770_ = (_e6289 + _e6666);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6671 = phi_26771_;
                        let _e6673 = phi_26770_;
                        phi_25832_ = _e6671;
                        phi_25766_ = _e6673;
                        phi_25765_ = (_e6291 + 1i);
                    }
                }
                let _e6676 = local_67;
                let _e6680 = local_68;
                let _e6681 = (_e6680 + (_e6282 * (1f - _e6676)));
                phi_5472_ = _e2091;
                if _e2091 {
                    let _e6684 = global.member_33[2u];
                    phi_5472_ = (_e6684 > 0.5f);
                }
                let _e6687 = phi_5472_;
                phi_25942_ = _e6681;
                if _e6687 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6690 = global.member_31;
                            let _e6691 = _e6690.xyz;
                            let _e6694 = global.member_33[0u];
                            let _e6699 = global.member_31[3u];
                            let _e6708 = global.member_32[1u];
                            let _e6714 = global.member_32[0u];
                            let _e6717 = (((_e6714 * (1f - smoothstep((_e6694 * 0.5f), _e6694, abs((dot(_e6691, _e1296) - _e6699))))) * smoothstep(0.5f, 0.9f, dot(_e1303, _e6691))) * (1f - smoothstep((_e6708 * 0.5f), _e6708, _e4367)));
                            if (_e6717 <= 0f) {
                                phi_25908_ = _e6681;
                                break;
                            }
                            let _e6724 = global.member_32[3u];
                            let _e6726 = (_e1296 + ((_e1288 - (_e6691 * dot(_e1288, _e6691))) * _e6724));
                            let _e6728 = global.member_30;
                            let _e6733 = (_e6728 * vec4<f32>(_e6726.x, _e6726.y, _e6726.z, 1f));
                            let _e6745 = global.member_32[2u];
                            phi_25907_ = 0f;
                            phi_25906_ = vec3<f32>(0f, 0f, 0f);
                            phi_25905_ = 0i;
                            loop {
                                let _e6748 = phi_25907_;
                                let _e6750 = phi_25906_;
                                let _e6752 = phi_25905_;
                                local_69 = _e6750;
                                local_70 = _e6748;
                                if (_e6752 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6754 = f32(_e6752);
                                    let _e6759 = (_e6754 * 2.3999631f);
                                    let _e6763 = global.member_33[1u];
                                    let _e6768 = ((((vec2<f32>(_e6733.x, -(_e6733.y)) / vec2(_e6733.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6759) * _e6763), sin(_e6759)) * (sqrt(((_e6754 + 0.5f) * 0.083333336f)) * (_e6745 * _e4367))));
                                    let _e6770 = min(_e6768, (vec2<f32>(1f, 1f) - _e6768));
                                    let _e6774 = smoothstep(0f, 0.04f, min(_e6770.x, _e6770.y));
                                    let _e6776 = textureSampleLevel(global_24, global_7, clamp(_e6768, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6777 = _e6776.xyz;
                                    phi_25907_ = (_e6748 + (_e6776.w * _e6774));
                                    phi_25906_ = (_e6750 + ((_e6777 / (vec3<f32>(1f, 1f, 1f) - min(_e6777, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6774));
                                    phi_25905_ = (_e6752 + 1i);
                                }
                            }
                            let _e6788 = local_69;
                            let _e6791 = local_70;
                            phi_25908_ = mix(_e6681, ((_e6788 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6681 * (1f - (_e6791 * 0.083333336f)))), vec3(_e6717));
                            break;
                        }
                    }
                    let _e6799 = phi_25908_;
                    phi_25942_ = _e6799;
                }
                let _e6801 = phi_25942_;
                phi_25941_ = _e6801;
            }
            let _e6803 = phi_25941_;
            phi_26200_ = (_e4832 + (((_e4827 * (_e6117 - _e4696)) + (_e4825 * (_e6803 - _e4820))) * _e2177));
        }
        let _e6812 = phi_26200_;
        let _e6815 = global.member_13[3u];
        phi_26278_ = _e6812;
        if (_e6815 > 0.5f) {
            let _e6818 = global.member_11;
            let _e6823 = global.member_11[3u];
            let _e6825 = global_3;
            let _e6826 = _e6825.xy;
            let _e6828 = global.member_12;
            let _e6833 = global.member_13;
            let _e6836 = clamp(floor((_e6826 * _e6828.xy)), vec2<f32>(0f, 0f), (_e6833.xy - vec2<f32>(1f, 1f)));
            let _e6841 = global.member_12[2u];
            let _e6845 = global.member_12[3u];
            let _e6850 = global.member_13[2u];
            let _e6855 = global.member_13[1u];
            let _e6861 = global.member_13[0u];
            let _e6865 = u32(((((clamp(floor(((log2(max((dot(_e6818.xyz, _e1296) + _e6823), 0.000001f)) * _e6841) + _e6845)), 0f, (_e6850 - 1f)) * _e6855) + _e6836.y) * _e6861) + _e6836.x));
            let _e6872 = global_22.member[(_e6865 >> bitcast<u32>(2i))][(_e6865 & 3u)];
            let _e6873 = (_e6872 & 65535u);
            phi_26199_ = _e6812;
            phi_26043_ = _e6873;
            loop {
                let _e6877 = phi_26199_;
                let _e6879 = phi_26043_;
                local_93 = _e6877;
                if (_e6879 < (_e6873 + (_e6872 >> bitcast<u32>(16i)))) {
                    let _e6882 = (_e6879 / 3u);
                    let _e6889 = global_23.member[(_e6882 >> bitcast<u32>(2i))][(_e6882 & 3u)];
                    let _e6895 = ((_e6889 >> bitcast<u32>(((_e6879 - (_e6882 * 3u)) * 10u))) & 1023u);
                    let _e6898 = global_18.member[_e6895];
                    let _e6900 = (_e6898.xyz - _e1296);
                    let _e6901 = dot(_e6900, _e6900);
                    let _e6903 = (_e6901 * _e6898.w);
                    let _e6906 = clamp((1f - (_e6903 * _e6903)), 0f, 1f);
                    let _e6909 = (_e6900 * inverseSqrt(max(_e6901, 0.00000001f)));
                    let _e6912 = global_20.member[_e6895];
                    let _e6915 = global_21.member[_e6895];
                    let _e6923 = clamp(((dot(-(_e6909), _e6915.xyz) * _e6912.w) + _e6915.w), 0f, 1f);
                    let _e6930 = (_e6912.xyz * ((((_e6906 * _e6906) * _e6923) * _e6923) / max(_e6901, 0.0001f)));
                    phi_26197_ = _e6930;
                    if _e1306 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6934 = global.member_21[2u];
                                let _e6935 = u32(_e6934);
                                if (_e6895 < _e6935) {
                                    let _e6939 = global.member_26[_e6895];
                                    let _e6942 = global.member_15[_e6895];
                                    let _e6951 = (_e6939.z * max((_e6942 * vec4<f32>(_e1296.x, _e1296.y, _e1296.z, 1f)).w, 0f));
                                    let _e6954 = global.member_25[0u];
                                    let _e6960 = global.member_25[1u];
                                    let _e6963 = ((_e1296 + (_e1303 * (_e6951 * _e6954))) + (_e6909 * (_e6951 * _e6960)));
                                    let _e6968 = (_e6942 * vec4<f32>(_e6963.x, _e6963.y, _e6963.z, 1f));
                                    if (_e6968.w <= 0f) {
                                        phi_26080_ = 1f;
                                        break;
                                    }
                                    let _e6973 = (_e6968.xyz / vec3(_e6968.w));
                                    let _e6975 = (_e6973.x < 0f);
                                    phi_18513_ = _e6975;
                                    if !(_e6975) {
                                        phi_18513_ = (_e6973.x > 1f);
                                    }
                                    let _e6979 = phi_18513_;
                                    phi_18520_ = _e6979;
                                    if !(_e6979) {
                                        phi_18520_ = (_e6973.y < 0f);
                                    }
                                    let _e6984 = phi_18520_;
                                    phi_18527_ = _e6984;
                                    if !(_e6984) {
                                        phi_18527_ = (_e6973.y > 1f);
                                    }
                                    let _e6989 = phi_18527_;
                                    phi_18534_ = _e6989;
                                    if !(_e6989) {
                                        phi_18534_ = (_e6973.z > 1f);
                                    }
                                    let _e6994 = phi_18534_;
                                    if _e6994 {
                                        phi_26080_ = 1f;
                                        break;
                                    }
                                    let _e6997 = _e6939.xy;
                                    let _e6999 = global.member_23;
                                    let _e7000 = _e6999.zw;
                                    let _e7003 = global.member_25[3u];
                                    let _e7005 = (_e6997 + (_e6973.xy * _e7000));
                                    let _e7007 = global.member_22;
                                    let _e7008 = _e7007.xy;
                                    let _e7009 = (_e7008 * 0.5f);
                                    let _e7010 = (_e6997 + _e7009);
                                    let _e7012 = ((_e6997 + _e7000) - _e7009);
                                    let _e7017 = vec4<f32>(_e7010.x, _e7010.y, _e7012.x, _e7012.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7021 = global.member_25[2u];
                                            let _e7022 = i32(_e7021);
                                            if (_e7022 > 0i) {
                                                let _e7027 = global.member_10[3u];
                                                let _e7035 = (fract((52.982918f * fract(dot((_e6826 + vec2((5.588238f * _e7027))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26079_ = vec2<f32>(cos(_e7035), sin(_e7035));
                                                phi_26077_ = 0f;
                                                phi_26076_ = 0f;
                                                phi_26075_ = 0i;
                                                loop {
                                                    let _e7042 = phi_26079_;
                                                    let _e7044 = phi_26077_;
                                                    let _e7046 = phi_26076_;
                                                    let _e7048 = phi_26075_;
                                                    local_71 = _e7046;
                                                    local_72 = _e7044;
                                                    if (_e7048 < _e7022) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7052 = ((f32(_e7048) + 0.5f) * (1f / f32(_e7022)));
                                                        let _e7056 = (1f - (0.5f * _e7052));
                                                        let _e7061 = clamp((_e7005 + ((_e7042 * sqrt(_e7052)) * (_e7008 * _e7003))), _e7017.xy, _e7017.zw);
                                                        let _e7066 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7061.x, _e7061.y, _e6973.z).xy, _e6973.z);
                                                        phi_26079_ = vec2<f32>(((_e7042.x * -0.7373688f) - (_e7042.y * 0.6754903f)), ((_e7042.x * 0.6754903f) + (_e7042.y * -0.7373688f)));
                                                        phi_26077_ = (_e7044 + _e7056);
                                                        phi_26076_ = (_e7046 + (_e7056 * _e7066));
                                                        phi_26075_ = (_e7048 + 1i);
                                                    }
                                                }
                                                let _e7081 = local_71;
                                                let _e7083 = local_72;
                                                phi_26078_ = (_e7081 / _e7083);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7088 = global.member_22[2u];
                                                    let _e7089 = i32(_e7088);
                                                    if (_e7089 <= 0i) {
                                                        let _e7093 = clamp(_e7005, _e7017.xy, _e7017.zw);
                                                        let _e7098 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7093.x, _e7093.y, _e6973.z).xy, _e6973.z);
                                                        phi_26074_ = _e7098;
                                                        break;
                                                    }
                                                    let _e7100 = ((_e7005 / _e7008) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7101 = floor(_e7100);
                                                    let _e7102 = (_e7100 - _e7101);
                                                    let _e7104 = (_e7089 == 1i);
                                                    if _e7104 {
                                                        let _e7105 = (_e7102 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7105);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7105);
                                                        let _e7111 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7102) / _e7111) - vec2<f32>(1f, 1f));
                                                        let _e7115 = local_3[1i];
                                                        local_4[1i] = ((_e7102 / _e7115) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7119 = (_e7102 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7119);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7119);
                                                        let _e7127 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7102 * 2f)) / _e7127) - vec2<f32>(2f, 2f));
                                                        let _e7132 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7102) / _e7132);
                                                        let _e7135 = local_3[2i];
                                                        local_4[2i] = ((_e7102 / _e7135) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7140 = select(3i, 2i, _e7104);
                                                    phi_26067_ = 0f;
                                                    phi_26064_ = 0i;
                                                    loop {
                                                        let _e7142 = phi_26067_;
                                                        let _e7144 = phi_26064_;
                                                        local_73 = _e7142;
                                                        if (_e7144 < _e7140) {
                                                            phi_26073_ = _e7142;
                                                            phi_26070_ = 0i;
                                                            loop {
                                                                let _e7147 = phi_26073_;
                                                                let _e7149 = phi_26070_;
                                                                local_91 = _e7147;
                                                                if (_e7149 < _e7140) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7153 = local_4[_e7149][0u];
                                                                    let _e7156 = local_4[_e7144][1u];
                                                                    let _e7162 = clamp((_e7008 * ((_e7101 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7153, _e7156))), _e7017.xy, _e7017.zw);
                                                                    let _e7165 = local_3[_e7149][0u];
                                                                    let _e7168 = local_3[_e7144][1u];
                                                                    let _e7174 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7162.x, _e7162.y, _e6973.z).xy, _e6973.z);
                                                                    phi_26073_ = (_e7147 + ((_e7165 * _e7168) * _e7174));
                                                                    phi_26070_ = (_e7149 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9287 = local_91;
                                                            phi_26067_ = _e9287;
                                                            phi_26064_ = (_e7144 + 1i);
                                                        }
                                                    }
                                                    let _e7180 = local_73;
                                                    phi_26074_ = (_e7180 * select(0.0069444445f, 0.0625f, _e7104));
                                                    break;
                                                }
                                            }
                                            let _e7183 = phi_26074_;
                                            phi_26078_ = _e7183;
                                            break;
                                        }
                                    }
                                    let _e7185 = phi_26078_;
                                    phi_26080_ = _e7185;
                                    break;
                                }
                                let _e7186 = (_e6895 - _e6935);
                                let _e7189 = global.member_21[3u];
                                if (_e7186 >= u32(_e7189)) {
                                    phi_26080_ = 1f;
                                    break;
                                }
                                let _e7194 = global.member_27[_e7186];
                                let _e7197 = global.member_28[_e7186];
                                let _e7199 = _e7194.xyz;
                                let _e7202 = (_e7194.w * length((_e1296 - _e7199)));
                                let _e7205 = global.member_25[0u];
                                let _e7211 = global.member_25[1u];
                                let _e7215 = (((_e1296 + (_e1303 * (_e7202 * _e7205))) + (_e6909 * (_e7202 * _e7211))) - _e7199);
                                let _e7216 = abs(_e7215);
                                let _e7219 = (_e7216.x >= _e7216.y);
                                phi_18606_ = _e7219;
                                if _e7219 {
                                    phi_18606_ = (_e7216.x >= _e7216.z);
                                }
                                let _e7223 = phi_18606_;
                                if _e7223 {
                                    phi_26046_ = select(1i, 0i, (_e7215.x > 0f));
                                    phi_26044_ = _e7216.x;
                                } else {
                                    let _e7228 = (_e7216.y >= _e7216.z);
                                    if _e7228 {
                                        phi_26047_ = select(3i, 2i, (_e7215.y > 0f));
                                    } else {
                                        phi_26047_ = select(5i, 4i, (_e7215.z > 0f));
                                    }
                                    let _e7236 = phi_26047_;
                                    phi_26046_ = _e7236;
                                    phi_26044_ = select(_e7216.z, _e7216.y, _e7228);
                                }
                                let _e7239 = phi_26046_;
                                let _e7241 = phi_26044_;
                                if (_e7241 <= 0f) {
                                    phi_26080_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7244 = local_5[_e7239];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7247 = local_6[_e7239];
                                let _e7252 = global.member_24[2u];
                                let _e7255 = (vec2<f32>(dot(_e7215, _e7244), dot(_e7215, _e7247)) / vec2((_e7241 * _e7252)));
                                let _e7259 = (_e7197.z + (_e7197.w / _e7241));
                                if (_e7259 > 1f) {
                                    phi_26080_ = 1f;
                                    break;
                                }
                                let _e7274 = global.member_24;
                                let _e7275 = _e7274.xy;
                                let _e7277 = (_e7197.xy + (vec2<f32>(f32((_e7239 - (i32(floor((f32(_e7239) / f32(3i)))) * 3i))), f32((_e7239 / 3i))) * _e7275));
                                let _e7287 = global.member_25[3u];
                                let _e7289 = (_e7277 + (vec2<f32>((0.5f + (0.5f * _e7255.x)), (0.5f - (0.5f * _e7255.y))) * _e7275));
                                let _e7291 = global.member_22;
                                let _e7292 = _e7291.xy;
                                let _e7293 = (_e7292 * 0.5f);
                                let _e7294 = (_e7277 + _e7293);
                                let _e7296 = ((_e7277 + _e7275) - _e7293);
                                let _e7301 = vec4<f32>(_e7294.x, _e7294.y, _e7296.x, _e7296.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7305 = global.member_25[2u];
                                        let _e7306 = i32(_e7305);
                                        if (_e7306 > 0i) {
                                            let _e7311 = global.member_10[3u];
                                            let _e7319 = (fract((52.982918f * fract(dot((_e6826 + vec2((5.588238f * _e7311))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26063_ = vec2<f32>(cos(_e7319), sin(_e7319));
                                            phi_26061_ = 0f;
                                            phi_26060_ = 0f;
                                            phi_26059_ = 0i;
                                            loop {
                                                let _e7326 = phi_26063_;
                                                let _e7328 = phi_26061_;
                                                let _e7330 = phi_26060_;
                                                let _e7332 = phi_26059_;
                                                local_74 = _e7330;
                                                local_75 = _e7328;
                                                if (_e7332 < _e7306) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7336 = ((f32(_e7332) + 0.5f) * (1f / f32(_e7306)));
                                                    let _e7340 = (1f - (0.5f * _e7336));
                                                    let _e7345 = clamp((_e7289 + ((_e7326 * sqrt(_e7336)) * (_e7292 * _e7287))), _e7301.xy, _e7301.zw);
                                                    let _e7350 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7345.x, _e7345.y, _e7259).xy, _e7259);
                                                    phi_26063_ = vec2<f32>(((_e7326.x * -0.7373688f) - (_e7326.y * 0.6754903f)), ((_e7326.x * 0.6754903f) + (_e7326.y * -0.7373688f)));
                                                    phi_26061_ = (_e7328 + _e7340);
                                                    phi_26060_ = (_e7330 + (_e7340 * _e7350));
                                                    phi_26059_ = (_e7332 + 1i);
                                                }
                                            }
                                            let _e7365 = local_74;
                                            let _e7367 = local_75;
                                            phi_26062_ = (_e7365 / _e7367);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7372 = global.member_22[2u];
                                                let _e7373 = i32(_e7372);
                                                if (_e7373 <= 0i) {
                                                    let _e7377 = clamp(_e7289, _e7301.xy, _e7301.zw);
                                                    let _e7382 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7377.x, _e7377.y, _e7259).xy, _e7259);
                                                    phi_26058_ = _e7382;
                                                    break;
                                                }
                                                let _e7384 = ((_e7289 / _e7292) + vec2<f32>(0.5f, 0.5f));
                                                let _e7385 = floor(_e7384);
                                                let _e7386 = (_e7384 - _e7385);
                                                let _e7388 = (_e7373 == 1i);
                                                if _e7388 {
                                                    let _e7389 = (_e7386 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7389);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7389);
                                                    let _e7395 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7386) / _e7395) - vec2<f32>(1f, 1f));
                                                    let _e7399 = local_1[1i];
                                                    local_2[1i] = ((_e7386 / _e7399) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7403 = (_e7386 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7403);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7403);
                                                    let _e7411 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7386 * 2f)) / _e7411) - vec2<f32>(2f, 2f));
                                                    let _e7416 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7386) / _e7416);
                                                    let _e7419 = local_1[2i];
                                                    local_2[2i] = ((_e7386 / _e7419) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7424 = select(3i, 2i, _e7388);
                                                phi_26051_ = 0f;
                                                phi_26048_ = 0i;
                                                loop {
                                                    let _e7426 = phi_26051_;
                                                    let _e7428 = phi_26048_;
                                                    local_76 = _e7426;
                                                    if (_e7428 < _e7424) {
                                                        phi_26057_ = _e7426;
                                                        phi_26054_ = 0i;
                                                        loop {
                                                            let _e7431 = phi_26057_;
                                                            let _e7433 = phi_26054_;
                                                            local_92 = _e7431;
                                                            if (_e7433 < _e7424) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7437 = local_2[_e7433][0u];
                                                                let _e7440 = local_2[_e7428][1u];
                                                                let _e7446 = clamp((_e7292 * ((_e7385 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7437, _e7440))), _e7301.xy, _e7301.zw);
                                                                let _e7449 = local_1[_e7433][0u];
                                                                let _e7452 = local_1[_e7428][1u];
                                                                let _e7458 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7446.x, _e7446.y, _e7259).xy, _e7259);
                                                                phi_26057_ = (_e7431 + ((_e7449 * _e7452) * _e7458));
                                                                phi_26054_ = (_e7433 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9306 = local_92;
                                                        phi_26051_ = _e9306;
                                                        phi_26048_ = (_e7428 + 1i);
                                                    }
                                                }
                                                let _e7464 = local_76;
                                                phi_26058_ = (_e7464 * select(0.0069444445f, 0.0625f, _e7388));
                                                break;
                                            }
                                        }
                                        let _e7467 = phi_26058_;
                                        phi_26062_ = _e7467;
                                        break;
                                    }
                                }
                                let _e7469 = phi_26062_;
                                phi_26080_ = _e7469;
                                break;
                            }
                        }
                        let _e7471 = phi_26080_;
                        phi_26197_ = (_e6930 * _e7471);
                    }
                    let _e7474 = phi_26197_;
                    let _e7476 = normalize((_e6909 + _e1298));
                    let _e7478 = clamp(dot(_e1288, _e6909), 0f, 1f);
                    let _e7480 = clamp(dot(_e1288, _e7476), 0f, 1f);
                    let _e7486 = (_e4372 + (_e4409 * pow((1f - clamp(dot(_e1298, _e7476), 0f, 1f)), 5f)));
                    let _e7489 = (((_e7480 * _e7480) * _e4414) + 1f);
                    local_90 = (_e6877 + (((((vec3<f32>(1f, 1f, 1f) - _e7486) * _e4370) + ((_e7486 * ((_e4412 / ((3.1415927f * _e7489) * _e7489)) * (0.5f / max(((_e7478 * _e4424) + (_e4404 * sqrt((((_e7478 * _e7478) * _e4421) + _e4412)))), 0.00001f)))) * 3.1415927f)) * _e7478) * _e7474));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9273 = local_90;
                    phi_26199_ = _e9273;
                    phi_26043_ = (_e6879 + bitcast<u32>(1i));
                }
            }
            let _e9317 = local_93;
            phi_26278_ = _e9317;
        }
        let _e7514 = phi_26278_;
        phi_26274_ = _e7514;
    }
    let _e7516 = phi_26274_;
    let _e7519 = global_10.member_1[1u];
    let _e7523 = global_10.member_5;
    let _e7525 = textureSample(global_33, global_7, _e310);
    let _e7528 = global_30;
    let _e7533 = global_32[2u];
    let _e7537 = -(length(_e1297));
    let _e7540 = global.member_7[3u];
    let _e7546 = global.member_9[3u];
    phi_26364_ = (1f - exp((_e7537 * _e7540)));
    if (_e7546 != 0f) {
        let _e7550 = (_e7546 * (_e1296 - _e1295).y);
        if (abs(_e7550) < 0.0001f) {
            phi_26361_ = (1f - (0.5f * _e7550));
        } else {
            phi_26361_ = ((1f - exp(min(-(_e7550), 60f))) / _e7550);
        }
        let _e7561 = phi_26361_;
        let _e7565 = global.member_6[1u];
        let _e7568 = global.member_6[3u];
        phi_26364_ = (1f - exp(((_e7537 * (_e7540 * exp(min((-(_e7546) * (_e7565 - _e7568)), 30f)))) * _e7561)));
    }
    let _e7579 = phi_26364_;
    let _e7581 = global.member_7;
    let _e7587 = global.member_34[2u];
    phi_26415_ = mix((mix(_e7516, _e2083, vec3(_e7519)) + (((_e7523.xyz * _e7525.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7528.yzw)) * _e7533)), _e7581.xyz, vec3(_e7579));
    if (_e7587 > 0.5f) {
        let _e7591 = global.member_29[0u];
        if (_e7591 > 0.5f) {
            let _e7594 = global.member_29;
            let _e7601 = ((_e7594.z * _e1288.x) - (_e7594.w * _e1288.z));
            let _e7605 = ((_e7594.w * _e1288.x) + (_e7594.z * _e1288.z));
            let _e7609 = (1.092548f * _e7601);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1288.y), (0.488603f * _e7605), (0.488603f * _e7601), (_e7609 * _e1288.y), ((1.092548f * _e1288.y) * _e7605), (0.315392f * (((3f * _e7605) * _e7605) - 1f)), (_e7609 * _e7605), (0.546274f * ((_e7601 * _e7601) - (_e1288.y * _e1288.y))));
            phi_26374_ = vec3<f32>(0f, 0f, 0f);
            phi_26373_ = 0i;
            loop {
                let _e7624 = phi_26374_;
                let _e7626 = phi_26373_;
                local_77 = _e7624;
                if (_e7626 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7630 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e7626, 0i)), 0i);
                    let _e7633 = local[_e7626];
                    phi_26374_ = (_e7624 + (_e7630.xyz * _e7633));
                    phi_26373_ = (_e7626 + 1i);
                }
            }
            let _e7638 = local_77;
            let _e7642 = global.member_29[1u];
            phi_26375_ = (max(_e7638, vec3<f32>(0f, 0f, 0f)) * _e7642);
        } else {
            let _e7645 = global.member_9;
            let _e7648 = global.member_8;
            let _e7657 = global.member_8[3u];
            phi_26375_ = (mix(_e7645.xyz, _e7648.xyz, vec3(((_e1288.y * 0.5f) + 0.5f))) * _e7657);
        }
        let _e7660 = phi_26375_;
        let _e7663 = global.member_34[1u];
        phi_26380_ = _e7660;
        if (_e7663 > 0.5f) {
            let _e7668 = global.member_34[0u];
            phi_26379_ = _e7660;
            phi_26378_ = 0i;
            loop {
                let _e7671 = phi_26379_;
                let _e7673 = phi_26378_;
                local_94 = _e7671;
                if (_e7673 < i32(_e7663)) {
                    let _e7676 = (8i * (i32(_e7668) + _e7673));
                    let _e7680 = global_5.member[(_e7676 + 3i)];
                    let _e7681 = bitcast<vec4<f32>>(_e7680);
                    let _e7684 = global_5.member[_e7676];
                    let _e7685 = bitcast<vec4<f32>>(_e7684);
                    let _e7689 = global_5.member[(_e7676 + 1i)];
                    let _e7690 = bitcast<vec4<f32>>(_e7689);
                    let _e7694 = global_5.member[(_e7676 + 2i)];
                    let _e7695 = bitcast<vec4<f32>>(_e7694);
                    let _e7696 = _e7685.xyz;
                    let _e7700 = _e7690.xyz;
                    let _e7704 = _e7695.xyz;
                    let _e7708 = vec3<f32>((dot(_e7696, _e1296) + _e7685.w), (dot(_e7700, _e1296) + _e7690.w), (dot(_e7704, _e1296) + _e7695.w));
                    let _e7709 = _e7681.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7713 = (_e7709 - abs(_e7708));
                            let _e7718 = min(_e7713.x, min(_e7713.y, _e7713.z));
                            if (_e7718 <= 0f) {
                                phi_26589_ = 0f;
                                break;
                            }
                            if (_e7681.w <= 0f) {
                                phi_26589_ = 1f;
                                break;
                            }
                            let _e7722 = min((_e7718 / _e7681.w), 1f);
                            phi_26589_ = ((_e7722 * _e7722) * (3f - (2f * _e7722)));
                            break;
                        }
                    }
                    let _e7728 = phi_26589_;
                    if (_e7728 <= 0f) {
                        phi_26800_ = _e7671;
                        continue;
                    }
                    let _e7733 = global_5.member[(_e7676 + 4i)];
                    let _e7735 = bitcast<vec4<f32>>(_e7733).xyz;
                    let _e7739 = global_5.member[(_e7676 + 5i)];
                    let _e7740 = bitcast<vec4<f32>>(_e7739);
                    let _e7745 = global_5.member[(_e7676 + 6i)][0u];
                    let _e7746 = bitcast<i32>(_e7745);
                    let _e7747 = dot(_e7696, _e1288);
                    let _e7748 = dot(_e7700, _e1288);
                    let _e7749 = dot(_e7704, _e1288);
                    let _e7750 = vec3<f32>(_e7747, _e7748, _e7749);
                    let _e7756 = ((_e1296 + (_e1288 * _e7740.x)) + (_e1298 * _e7740.y));
                    let _e7771 = clamp(((((vec3<f32>((dot(_e7696, _e7756) + _e7685.w), (dot(_e7700, _e7756) + _e7690.w), (dot(_e7704, _e7756) + _e7695.w)) + _e7709) / max((_e7709 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7735) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7735 - vec3<f32>(1f, 1f, 1f)));
                    let _e7772 = vec3<i32>(_e7735);
                    let _e7776 = min(vec3<i32>(_e7771), max((_e7772 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7778 = (_e7771 - vec3<f32>(_e7776));
                    let _e7779 = (0.488603f * _e7748);
                    let _e7780 = (0.488603f * _e7749);
                    let _e7781 = (0.488603f * _e7747);
                    let _e7782 = (1.092548f * _e7747);
                    let _e7783 = (_e7782 * _e7748);
                    let _e7785 = ((1.092548f * _e7748) * _e7749);
                    let _e7789 = (0.315392f * (((3f * _e7749) * _e7749) - 1f));
                    let _e7790 = (_e7782 * _e7749);
                    let _e7794 = (0.546274f * ((_e7747 * _e7747) - (_e7748 * _e7748)));
                    let _e7795 = (_e7772 - vec3<i32>(1i, 1i, 1i));
                    let _e7796 = min(_e7776, _e7795);
                    let _e7807 = (_e7746 + ((_e7796.x + (_e7772.x * (_e7796.y + (_e7772.y * _e7796.z)))) * 4i));
                    let _e7808 = (vec3<f32>(1f, 1f, 1f) - _e7778);
                    let _e7815 = ((((((vec3<f32>(_e7796) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7735) * _e7709) * 2f) - _e7709) - _e7708);
                    let _e7821 = (dot((_e7815 * inverseSqrt(max(dot(_e7815, _e7815), 0.0000000001f))), _e7750) + 1f);
                    let _e7824 = (_e7808.x * _e7808.y);
                    let _e7831 = (_e7807 + 3i);
                    let _e7835 = global_5.member[_e7831][1u];
                    let _e7840 = (((_e7824 * _e7808.z) * ((0.25f * (_e7821 * _e7821)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7835).y > 0.5f)));
                    let _e7843 = global_5.member[_e7807];
                    let _e7847 = global_5.member[(_e7807 + 1i)];
                    let _e7851 = global_5.member[(_e7807 + 2i)];
                    let _e7854 = global_5.member[_e7831];
                    let _e7856 = unpack2x16float(_e7843.x);
                    let _e7858 = unpack2x16float(_e7843.y);
                    let _e7860 = unpack2x16float(_e7843.z);
                    let _e7862 = unpack2x16float(_e7843.w);
                    let _e7864 = unpack2x16float(_e7847.x);
                    let _e7866 = unpack2x16float(_e7847.y);
                    let _e7868 = unpack2x16float(_e7847.z);
                    let _e7870 = unpack2x16float(_e7847.w);
                    let _e7872 = unpack2x16float(_e7851.x);
                    let _e7874 = unpack2x16float(_e7851.y);
                    let _e7876 = unpack2x16float(_e7851.z);
                    let _e7878 = unpack2x16float(_e7851.w);
                    let _e7880 = unpack2x16float(_e7854.x);
                    let _e7936 = ((((((((((vec3<f32>(_e7856.x, _e7856.y, _e7858.x) * 0.282095f) + (vec3<f32>(_e7858.y, _e7860.x, _e7860.y) * _e7779)) + (vec3<f32>(_e7862.x, _e7862.y, _e7864.x) * _e7780)) + (vec3<f32>(_e7864.y, _e7866.x, _e7866.y) * _e7781)) + (vec3<f32>(_e7868.x, _e7868.y, _e7870.x) * _e7783)) + (vec3<f32>(_e7870.y, _e7872.x, _e7872.y) * _e7785)) + (vec3<f32>(_e7874.x, _e7874.y, _e7876.x) * _e7789)) + (vec3<f32>(_e7876.y, _e7878.x, _e7878.y) * _e7790)) + (vec3<f32>(_e7880.x, _e7880.y, unpack2x16float(_e7854.y).x) * _e7794)) * _e7840);
                    let _e7942 = min((_e7776 + vec3<i32>(1i, 0i, 0i)), _e7795);
                    let _e7951 = (_e7746 + ((_e7942.x + (_e7772.x * (_e7942.y + (_e7772.y * _e7942.z)))) * 4i));
                    let _e7958 = ((((((vec3<f32>(_e7942) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7735) * _e7709) * 2f) - _e7709) - _e7708);
                    let _e7964 = (dot((_e7958 * inverseSqrt(max(dot(_e7958, _e7958), 0.0000000001f))), _e7750) + 1f);
                    let _e7966 = (_e7778.x * _e7808.y);
                    let _e7972 = (_e7951 + 3i);
                    let _e7976 = global_5.member[_e7972][1u];
                    let _e7981 = (((_e7966 * _e7808.z) * ((0.25f * (_e7964 * _e7964)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7976).y > 0.5f)));
                    let _e7984 = global_5.member[_e7951];
                    let _e7988 = global_5.member[(_e7951 + 1i)];
                    let _e7992 = global_5.member[(_e7951 + 2i)];
                    let _e7995 = global_5.member[_e7972];
                    let _e7997 = unpack2x16float(_e7984.x);
                    let _e7999 = unpack2x16float(_e7984.y);
                    let _e8001 = unpack2x16float(_e7984.z);
                    let _e8003 = unpack2x16float(_e7984.w);
                    let _e8005 = unpack2x16float(_e7988.x);
                    let _e8007 = unpack2x16float(_e7988.y);
                    let _e8009 = unpack2x16float(_e7988.z);
                    let _e8011 = unpack2x16float(_e7988.w);
                    let _e8013 = unpack2x16float(_e7992.x);
                    let _e8015 = unpack2x16float(_e7992.y);
                    let _e8017 = unpack2x16float(_e7992.z);
                    let _e8019 = unpack2x16float(_e7992.w);
                    let _e8021 = unpack2x16float(_e7995.x);
                    let _e8077 = ((((((((((vec3<f32>(_e7997.x, _e7997.y, _e7999.x) * 0.282095f) + (vec3<f32>(_e7999.y, _e8001.x, _e8001.y) * _e7779)) + (vec3<f32>(_e8003.x, _e8003.y, _e8005.x) * _e7780)) + (vec3<f32>(_e8005.y, _e8007.x, _e8007.y) * _e7781)) + (vec3<f32>(_e8009.x, _e8009.y, _e8011.x) * _e7783)) + (vec3<f32>(_e8011.y, _e8013.x, _e8013.y) * _e7785)) + (vec3<f32>(_e8015.x, _e8015.y, _e8017.x) * _e7789)) + (vec3<f32>(_e8017.y, _e8019.x, _e8019.y) * _e7790)) + (vec3<f32>(_e8021.x, _e8021.y, unpack2x16float(_e7995.y).x) * _e7794)) * _e7981);
                    let _e8084 = min((_e7776 + vec3<i32>(0i, 1i, 0i)), _e7795);
                    let _e8093 = (_e7746 + ((_e8084.x + (_e7772.x * (_e8084.y + (_e7772.y * _e8084.z)))) * 4i));
                    let _e8100 = ((((((vec3<f32>(_e8084) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7735) * _e7709) * 2f) - _e7709) - _e7708);
                    let _e8106 = (dot((_e8100 * inverseSqrt(max(dot(_e8100, _e8100), 0.0000000001f))), _e7750) + 1f);
                    let _e8108 = (_e7808.x * _e7778.y);
                    let _e8114 = (_e8093 + 3i);
                    let _e8118 = global_5.member[_e8114][1u];
                    let _e8123 = (((_e8108 * _e7808.z) * ((0.25f * (_e8106 * _e8106)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8118).y > 0.5f)));
                    let _e8126 = global_5.member[_e8093];
                    let _e8130 = global_5.member[(_e8093 + 1i)];
                    let _e8134 = global_5.member[(_e8093 + 2i)];
                    let _e8137 = global_5.member[_e8114];
                    let _e8139 = unpack2x16float(_e8126.x);
                    let _e8141 = unpack2x16float(_e8126.y);
                    let _e8143 = unpack2x16float(_e8126.z);
                    let _e8145 = unpack2x16float(_e8126.w);
                    let _e8147 = unpack2x16float(_e8130.x);
                    let _e8149 = unpack2x16float(_e8130.y);
                    let _e8151 = unpack2x16float(_e8130.z);
                    let _e8153 = unpack2x16float(_e8130.w);
                    let _e8155 = unpack2x16float(_e8134.x);
                    let _e8157 = unpack2x16float(_e8134.y);
                    let _e8159 = unpack2x16float(_e8134.z);
                    let _e8161 = unpack2x16float(_e8134.w);
                    let _e8163 = unpack2x16float(_e8137.x);
                    let _e8219 = ((((((((((vec3<f32>(_e8139.x, _e8139.y, _e8141.x) * 0.282095f) + (vec3<f32>(_e8141.y, _e8143.x, _e8143.y) * _e7779)) + (vec3<f32>(_e8145.x, _e8145.y, _e8147.x) * _e7780)) + (vec3<f32>(_e8147.y, _e8149.x, _e8149.y) * _e7781)) + (vec3<f32>(_e8151.x, _e8151.y, _e8153.x) * _e7783)) + (vec3<f32>(_e8153.y, _e8155.x, _e8155.y) * _e7785)) + (vec3<f32>(_e8157.x, _e8157.y, _e8159.x) * _e7789)) + (vec3<f32>(_e8159.y, _e8161.x, _e8161.y) * _e7790)) + (vec3<f32>(_e8163.x, _e8163.y, unpack2x16float(_e8137.y).x) * _e7794)) * _e8123);
                    let _e8226 = min((_e7776 + vec3<i32>(1i, 1i, 0i)), _e7795);
                    let _e8235 = (_e7746 + ((_e8226.x + (_e7772.x * (_e8226.y + (_e7772.y * _e8226.z)))) * 4i));
                    let _e8242 = ((((((vec3<f32>(_e8226) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7735) * _e7709) * 2f) - _e7709) - _e7708);
                    let _e8248 = (dot((_e8242 * inverseSqrt(max(dot(_e8242, _e8242), 0.0000000001f))), _e7750) + 1f);
                    let _e8249 = (_e7778.x * _e7778.y);
                    let _e8255 = (_e8235 + 3i);
                    let _e8259 = global_5.member[_e8255][1u];
                    let _e8264 = (((_e8249 * _e7808.z) * ((0.25f * (_e8248 * _e8248)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8259).y > 0.5f)));
                    let _e8267 = global_5.member[_e8235];
                    let _e8271 = global_5.member[(_e8235 + 1i)];
                    let _e8275 = global_5.member[(_e8235 + 2i)];
                    let _e8278 = global_5.member[_e8255];
                    let _e8280 = unpack2x16float(_e8267.x);
                    let _e8282 = unpack2x16float(_e8267.y);
                    let _e8284 = unpack2x16float(_e8267.z);
                    let _e8286 = unpack2x16float(_e8267.w);
                    let _e8288 = unpack2x16float(_e8271.x);
                    let _e8290 = unpack2x16float(_e8271.y);
                    let _e8292 = unpack2x16float(_e8271.z);
                    let _e8294 = unpack2x16float(_e8271.w);
                    let _e8296 = unpack2x16float(_e8275.x);
                    let _e8298 = unpack2x16float(_e8275.y);
                    let _e8300 = unpack2x16float(_e8275.z);
                    let _e8302 = unpack2x16float(_e8275.w);
                    let _e8304 = unpack2x16float(_e8278.x);
                    let _e8360 = ((((((((((vec3<f32>(_e8280.x, _e8280.y, _e8282.x) * 0.282095f) + (vec3<f32>(_e8282.y, _e8284.x, _e8284.y) * _e7779)) + (vec3<f32>(_e8286.x, _e8286.y, _e8288.x) * _e7780)) + (vec3<f32>(_e8288.y, _e8290.x, _e8290.y) * _e7781)) + (vec3<f32>(_e8292.x, _e8292.y, _e8294.x) * _e7783)) + (vec3<f32>(_e8294.y, _e8296.x, _e8296.y) * _e7785)) + (vec3<f32>(_e8298.x, _e8298.y, _e8300.x) * _e7789)) + (vec3<f32>(_e8300.y, _e8302.x, _e8302.y) * _e7790)) + (vec3<f32>(_e8304.x, _e8304.y, unpack2x16float(_e8278.y).x) * _e7794)) * _e8264);
                    let _e8367 = min((_e7776 + vec3<i32>(0i, 0i, 1i)), _e7795);
                    let _e8376 = (_e7746 + ((_e8367.x + (_e7772.x * (_e8367.y + (_e7772.y * _e8367.z)))) * 4i));
                    let _e8383 = ((((((vec3<f32>(_e8367) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7735) * _e7709) * 2f) - _e7709) - _e7708);
                    let _e8389 = (dot((_e8383 * inverseSqrt(max(dot(_e8383, _e8383), 0.0000000001f))), _e7750) + 1f);
                    let _e8396 = (_e8376 + 3i);
                    let _e8400 = global_5.member[_e8396][1u];
                    let _e8405 = (((_e7824 * _e7778.z) * ((0.25f * (_e8389 * _e8389)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8400).y > 0.5f)));
                    let _e8408 = global_5.member[_e8376];
                    let _e8412 = global_5.member[(_e8376 + 1i)];
                    let _e8416 = global_5.member[(_e8376 + 2i)];
                    let _e8419 = global_5.member[_e8396];
                    let _e8421 = unpack2x16float(_e8408.x);
                    let _e8423 = unpack2x16float(_e8408.y);
                    let _e8425 = unpack2x16float(_e8408.z);
                    let _e8427 = unpack2x16float(_e8408.w);
                    let _e8429 = unpack2x16float(_e8412.x);
                    let _e8431 = unpack2x16float(_e8412.y);
                    let _e8433 = unpack2x16float(_e8412.z);
                    let _e8435 = unpack2x16float(_e8412.w);
                    let _e8437 = unpack2x16float(_e8416.x);
                    let _e8439 = unpack2x16float(_e8416.y);
                    let _e8441 = unpack2x16float(_e8416.z);
                    let _e8443 = unpack2x16float(_e8416.w);
                    let _e8445 = unpack2x16float(_e8419.x);
                    let _e8501 = ((((((((((vec3<f32>(_e8421.x, _e8421.y, _e8423.x) * 0.282095f) + (vec3<f32>(_e8423.y, _e8425.x, _e8425.y) * _e7779)) + (vec3<f32>(_e8427.x, _e8427.y, _e8429.x) * _e7780)) + (vec3<f32>(_e8429.y, _e8431.x, _e8431.y) * _e7781)) + (vec3<f32>(_e8433.x, _e8433.y, _e8435.x) * _e7783)) + (vec3<f32>(_e8435.y, _e8437.x, _e8437.y) * _e7785)) + (vec3<f32>(_e8439.x, _e8439.y, _e8441.x) * _e7789)) + (vec3<f32>(_e8441.y, _e8443.x, _e8443.y) * _e7790)) + (vec3<f32>(_e8445.x, _e8445.y, unpack2x16float(_e8419.y).x) * _e7794)) * _e8405);
                    let _e8508 = min((_e7776 + vec3<i32>(1i, 0i, 1i)), _e7795);
                    let _e8517 = (_e7746 + ((_e8508.x + (_e7772.x * (_e8508.y + (_e7772.y * _e8508.z)))) * 4i));
                    let _e8524 = ((((((vec3<f32>(_e8508) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7735) * _e7709) * 2f) - _e7709) - _e7708);
                    let _e8530 = (dot((_e8524 * inverseSqrt(max(dot(_e8524, _e8524), 0.0000000001f))), _e7750) + 1f);
                    let _e8536 = (_e8517 + 3i);
                    let _e8540 = global_5.member[_e8536][1u];
                    let _e8545 = (((_e7966 * _e7778.z) * ((0.25f * (_e8530 * _e8530)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8540).y > 0.5f)));
                    let _e8548 = global_5.member[_e8517];
                    let _e8552 = global_5.member[(_e8517 + 1i)];
                    let _e8556 = global_5.member[(_e8517 + 2i)];
                    let _e8559 = global_5.member[_e8536];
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
                    let _e8641 = ((((((((((vec3<f32>(_e8561.x, _e8561.y, _e8563.x) * 0.282095f) + (vec3<f32>(_e8563.y, _e8565.x, _e8565.y) * _e7779)) + (vec3<f32>(_e8567.x, _e8567.y, _e8569.x) * _e7780)) + (vec3<f32>(_e8569.y, _e8571.x, _e8571.y) * _e7781)) + (vec3<f32>(_e8573.x, _e8573.y, _e8575.x) * _e7783)) + (vec3<f32>(_e8575.y, _e8577.x, _e8577.y) * _e7785)) + (vec3<f32>(_e8579.x, _e8579.y, _e8581.x) * _e7789)) + (vec3<f32>(_e8581.y, _e8583.x, _e8583.y) * _e7790)) + (vec3<f32>(_e8585.x, _e8585.y, unpack2x16float(_e8559.y).x) * _e7794)) * _e8545);
                    let _e8648 = min((_e7776 + vec3<i32>(0i, 1i, 1i)), _e7795);
                    let _e8657 = (_e7746 + ((_e8648.x + (_e7772.x * (_e8648.y + (_e7772.y * _e8648.z)))) * 4i));
                    let _e8664 = ((((((vec3<f32>(_e8648) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7735) * _e7709) * 2f) - _e7709) - _e7708);
                    let _e8670 = (dot((_e8664 * inverseSqrt(max(dot(_e8664, _e8664), 0.0000000001f))), _e7750) + 1f);
                    let _e8676 = (_e8657 + 3i);
                    let _e8680 = global_5.member[_e8676][1u];
                    let _e8685 = (((_e8108 * _e7778.z) * ((0.25f * (_e8670 * _e8670)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8680).y > 0.5f)));
                    let _e8688 = global_5.member[_e8657];
                    let _e8692 = global_5.member[(_e8657 + 1i)];
                    let _e8696 = global_5.member[(_e8657 + 2i)];
                    let _e8699 = global_5.member[_e8676];
                    let _e8701 = unpack2x16float(_e8688.x);
                    let _e8703 = unpack2x16float(_e8688.y);
                    let _e8705 = unpack2x16float(_e8688.z);
                    let _e8707 = unpack2x16float(_e8688.w);
                    let _e8709 = unpack2x16float(_e8692.x);
                    let _e8711 = unpack2x16float(_e8692.y);
                    let _e8713 = unpack2x16float(_e8692.z);
                    let _e8715 = unpack2x16float(_e8692.w);
                    let _e8717 = unpack2x16float(_e8696.x);
                    let _e8719 = unpack2x16float(_e8696.y);
                    let _e8721 = unpack2x16float(_e8696.z);
                    let _e8723 = unpack2x16float(_e8696.w);
                    let _e8725 = unpack2x16float(_e8699.x);
                    let _e8781 = ((((((((((vec3<f32>(_e8701.x, _e8701.y, _e8703.x) * 0.282095f) + (vec3<f32>(_e8703.y, _e8705.x, _e8705.y) * _e7779)) + (vec3<f32>(_e8707.x, _e8707.y, _e8709.x) * _e7780)) + (vec3<f32>(_e8709.y, _e8711.x, _e8711.y) * _e7781)) + (vec3<f32>(_e8713.x, _e8713.y, _e8715.x) * _e7783)) + (vec3<f32>(_e8715.y, _e8717.x, _e8717.y) * _e7785)) + (vec3<f32>(_e8719.x, _e8719.y, _e8721.x) * _e7789)) + (vec3<f32>(_e8721.y, _e8723.x, _e8723.y) * _e7790)) + (vec3<f32>(_e8725.x, _e8725.y, unpack2x16float(_e8699.y).x) * _e7794)) * _e8685);
                    let _e8788 = min((_e7776 + vec3<i32>(1i, 1i, 1i)), _e7795);
                    let _e8797 = (_e7746 + ((_e8788.x + (_e7772.x * (_e8788.y + (_e7772.y * _e8788.z)))) * 4i));
                    let _e8804 = ((((((vec3<f32>(_e8788) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7735) * _e7709) * 2f) - _e7709) - _e7708);
                    let _e8810 = (dot((_e8804 * inverseSqrt(max(dot(_e8804, _e8804), 0.0000000001f))), _e7750) + 1f);
                    let _e8816 = (_e8797 + 3i);
                    let _e8820 = global_5.member[_e8816][1u];
                    let _e8825 = (((_e8249 * _e7778.z) * ((0.25f * (_e8810 * _e8810)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8820).y > 0.5f)));
                    let _e8828 = global_5.member[_e8797];
                    let _e8832 = global_5.member[(_e8797 + 1i)];
                    let _e8836 = global_5.member[(_e8797 + 2i)];
                    let _e8839 = global_5.member[_e8816];
                    let _e8841 = unpack2x16float(_e8828.x);
                    let _e8843 = unpack2x16float(_e8828.y);
                    let _e8845 = unpack2x16float(_e8828.z);
                    let _e8847 = unpack2x16float(_e8828.w);
                    let _e8849 = unpack2x16float(_e8832.x);
                    let _e8851 = unpack2x16float(_e8832.y);
                    let _e8853 = unpack2x16float(_e8832.z);
                    let _e8855 = unpack2x16float(_e8832.w);
                    let _e8857 = unpack2x16float(_e8836.x);
                    let _e8859 = unpack2x16float(_e8836.y);
                    let _e8861 = unpack2x16float(_e8836.z);
                    let _e8863 = unpack2x16float(_e8836.w);
                    let _e8865 = unpack2x16float(_e8839.x);
                    let _e8921 = ((((((((((vec3<f32>(_e8841.x, _e8841.y, _e8843.x) * 0.282095f) + (vec3<f32>(_e8843.y, _e8845.x, _e8845.y) * _e7779)) + (vec3<f32>(_e8847.x, _e8847.y, _e8849.x) * _e7780)) + (vec3<f32>(_e8849.y, _e8851.x, _e8851.y) * _e7781)) + (vec3<f32>(_e8853.x, _e8853.y, _e8855.x) * _e7783)) + (vec3<f32>(_e8855.y, _e8857.x, _e8857.y) * _e7785)) + (vec3<f32>(_e8859.x, _e8859.y, _e8861.x) * _e7789)) + (vec3<f32>(_e8861.y, _e8863.x, _e8863.y) * _e7790)) + (vec3<f32>(_e8865.x, _e8865.y, unpack2x16float(_e8839.y).x) * _e7794)) * _e8825);
                    let _e8926 = (((((((vec4<f32>(_e7936.x, _e7936.y, _e7936.z, _e7840) + vec4<f32>(_e8077.x, _e8077.y, _e8077.z, _e7981)) + vec4<f32>(_e8219.x, _e8219.y, _e8219.z, _e8123)) + vec4<f32>(_e8360.x, _e8360.y, _e8360.z, _e8264)) + vec4<f32>(_e8501.x, _e8501.y, _e8501.z, _e8405)) + vec4<f32>(_e8641.x, _e8641.y, _e8641.z, _e8545)) + vec4<f32>(_e8781.x, _e8781.y, _e8781.z, _e8685)) + vec4<f32>(_e8921.x, _e8921.y, _e8921.z, _e8825));
                    phi_26801_ = _e7671;
                    if (_e8926.w > 0.00001f) {
                        phi_26801_ = mix(_e7671, ((max(_e8926.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8926.w)) * _e7740.z), vec3(_e7728));
                    }
                    let _e8938 = phi_26801_;
                    phi_26800_ = _e8938;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8940 = phi_26800_;
                    phi_26379_ = _e8940;
                    phi_26378_ = (_e7673 + 1i);
                }
            }
            let _e9332 = local_94;
            phi_26380_ = _e9332;
        }
        let _e8943 = phi_26380_;
        phi_26415_ = (_e8943 * _e2177);
    }
    let _e8946 = phi_26415_;
    let _e8949 = global.member_33[3u];
    phi_26416_ = _e8946;
    if (_e8949 > 0.5f) {
        phi_26416_ = (_e8946 / (vec3<f32>(1f, 1f, 1f) + _e8946));
    }
    let _e8954 = phi_26416_;
    global_34 = vec4<f32>(_e8954.x, _e8954.y, _e8954.z, (_e487 * _e492));
    let _e8959 = global_36;
    let _e8960 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8960.w <= 0f) {
                phi_26588_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_26588_ = (((_e8960.xy / vec2(_e8960.w)) - (_e8959.xy / vec2(_e8959.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8974 = phi_26588_;
    global_35 = _e8974;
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
