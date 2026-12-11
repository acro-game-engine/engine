// Generated from mesh_paint_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: d3cf1f04075b6d4e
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
    var phi_24405_: vec2<f32>;
    var phi_24406_: vec2<f32>;
    var phi_24407_: vec2<f32>;
    var phi_24408_: vec2<f32>;
    var phi_24409_: vec2<f32>;
    var phi_24410_: vec2<f32>;
    var phi_24411_: vec2<f32>;
    var phi_24412_: vec2<f32>;
    var phi_24413_: vec2<f32>;
    var phi_24414_: vec4<f32>;
    var phi_24415_: vec4<f32>;
    var phi_24416_: vec4<f32>;
    var phi_24587_: vec4<f32>;
    var phi_24565_: vec2<f32>;
    var phi_24538_: vec4<f32>;
    var phi_24518_: vec2<f32>;
    var phi_24493_: vec4<f32>;
    var phi_24474_: vec2<f32>;
    var phi_24455_: vec3<f32>;
    var phi_24435_: vec3<f32>;
    var phi_24417_: vec4<f32>;
    var phi_24420_: vec3<f32>;
    var phi_24418_: f32;
    var local_28: vec3<f32>;
    var phi_25455_: vec2<f32>;
    var phi_25381_: f32;
    var phi_24792_: vec3<f32>;
    var phi_24423_: vec3<f32>;
    var phi_24450_: vec3<f32>;
    var phi_25264_: vec4<f32>;
    var phi_24432_: vec3<f32>;
    var phi_24424_: vec3<f32>;
    var phi_24505_: vec2<f32>;
    var phi_24506_: vec3<f32>;
    var phi_24556_: vec3<f32>;
    var phi_24549_: vec2<f32>;
    var phi_24550_: vec3<f32>;
    var phi_24605_: vec3<f32>;
    var phi_24598_: vec2<f32>;
    var phi_24599_: vec3<f32>;
    var phi_24606_: vec3<f32>;
    var phi_24426_: vec2<f32>;
    var phi_24427_: vec3<f32>;
    var phi_24612_: vec3<f32>;
    var phi_24611_: vec3<f32>;
    var phi_24610_: vec3<f32>;
    var phi_24607_: f32;
    var phi_4772_: bool;
    var phi_24722_: vec3<f32>;
    var phi_24613_: i32;
    var phi_7455_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24615_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7645_: bool;
    var phi_7652_: bool;
    var phi_7659_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24632_: vec2<f32>;
    var phi_24630_: f32;
    var phi_24629_: f32;
    var phi_24628_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24620_: f32;
    var phi_24617_: i32;
    var phi_24626_: f32;
    var phi_24623_: i32;
    var local_39: f32;
    var phi_24627_: f32;
    var phi_24631_: f32;
    var phi_24633_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24644_: f32;
    var phi_8131_: bool;
    var phi_8138_: bool;
    var phi_8145_: bool;
    var local_44: f32;
    var phi_24662_: vec2<f32>;
    var phi_24660_: f32;
    var phi_24659_: f32;
    var phi_24658_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24650_: f32;
    var phi_24647_: i32;
    var phi_24656_: f32;
    var phi_24653_: i32;
    var local_47: f32;
    var phi_24657_: f32;
    var phi_24661_: f32;
    var phi_24663_: f32;
    var phi_24689_: f32;
    var phi_24686_: vec3<f32>;
    var phi_24688_: f32;
    var phi_24685_: vec3<f32>;
    var phi_24691_: vec3<f32>;
    var phi_24690_: f32;
    var local_48: f32;
    var local_49: f32;
    var phi_24751_: f32;
    var phi_24750_: f32;
    var phi_24749_: f32;
    var phi_24748_: i32;
    var phi_24758_: f32;
    var phi_24766_: f32;
    var phi_24762_: f32;
    var phi_24757_: f32;
    var phi_24753_: i32;
    var phi_26558_: f32;
    var phi_8634_: bool;
    var phi_8642_: bool;
    var local_50: f32;
    var phi_26562_: f32;
    var phi_26570_: f32;
    var phi_26569_: f32;
    var phi_26567_: f32;
    var phi_26559_: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var phi_24752_: f32;
    var phi_24771_: f32;
    var phi_25575_: f32;
    var phi_25574_: f32;
    var phi_25522_: vec3<f32>;
    var phi_25104_: vec4<f32>;
    var phi_25208_: vec4<f32>;
    var phi_25209_: vec4<f32>;
    var phi_25210_: vec4<f32>;
    var phi_25211_: f32;
    var phi_25236_: vec4<f32>;
    var phi_25248_: vec4<f32>;
    var phi_25249_: vec4<f32>;
    var phi_25250_: vec4<f32>;
    var phi_25318_: f32;
    var phi_25677_: f32;
    var phi_26234_: vec3<f32>;
    var phi_26233_: i32;
    var local_55: vec3<f32>;
    var phi_26235_: vec3<f32>;
    var phi_26245_: vec3<f32>;
    var phi_26244_: i32;
    var local_56: vec3<f32>;
    var phi_26246_: vec3<f32>;
    var phi_26252_: vec3<f32>;
    var phi_26251_: i32;
    var phi_26551_: f32;
    var phi_26602_: vec3<f32>;
    var phi_26601_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_26262_: vec3<f32>;
    var phi_26263_: vec3<f32>;
    var phi_26259_: u32;
    var phi_12156_: bool;
    var phi_12163_: bool;
    var phi_12170_: bool;
    var phi_12177_: bool;
    var phi_26444_: vec2<f32>;
    var phi_26442_: f32;
    var phi_26441_: f32;
    var phi_26440_: i32;
    var local_58: f32;
    var local_59: f32;
    var phi_26432_: f32;
    var phi_26429_: i32;
    var phi_26438_: f32;
    var phi_26435_: i32;
    var local_60: f32;
    var phi_26439_: f32;
    var phi_26443_: f32;
    var phi_12249_: bool;
    var phi_26412_: i32;
    var phi_26411_: i32;
    var phi_26409_: f32;
    var phi_26428_: vec2<f32>;
    var phi_26426_: f32;
    var phi_26425_: f32;
    var phi_26424_: i32;
    var local_61: f32;
    var local_62: f32;
    var phi_26416_: f32;
    var phi_26413_: i32;
    var phi_26422_: f32;
    var phi_26419_: i32;
    var local_63: f32;
    var phi_26423_: f32;
    var phi_26427_: f32;
    var phi_26445_: f32;
    var phi_26508_: vec3<f32>;
    var phi_26261_: vec3<f32>;
    var phi_25348_: vec4<f32>;
    var phi_25362_: vec4<f32>;
    var phi_25363_: vec4<f32>;
    var phi_25364_: vec4<f32>;
    var phi_25531_: f32;
    var phi_25513_: f32;
    var phi_25559_: vec3<f32>;
    var phi_25558_: vec3<f32>;
    var phi_25563_: f32;
    var phi_25562_: f32;
    var phi_25691_: vec3<f32>;
    var phi_25595_: vec3<f32>;
    var phi_25594_: i32;
    var local_64: vec3<f32>;
    var phi_25598_: i32;
    var phi_25599_: i32;
    var phi_25605_: i32;
    var phi_25606_: i32;
    var phi_25649_: vec3<f32>;
    var phi_25637_: vec2<f32>;
    var phi_25613_: vec3<f32>;
    var phi_5341_: bool;
    var phi_25633_: f32;
    var phi_25632_: vec3<f32>;
    var phi_25631_: i32;
    var local_65: vec3<f32>;
    var local_66: f32;
    var phi_25634_: vec3<f32>;
    var phi_25658_: vec3<f32>;
    var phi_25698_: vec3<f32>;
    var phi_25697_: i32;
    var phi_26228_: f32;
    var phi_26572_: vec3<f32>;
    var phi_26571_: vec3<f32>;
    var phi_25699_: vec3<f32>;
    var phi_25722_: i32;
    var phi_25723_: i32;
    var phi_25729_: i32;
    var phi_25730_: i32;
    var phi_25736_: vec3<f32>;
    var phi_25818_: vec3<f32>;
    var phi_25752_: f32;
    var phi_25751_: i32;
    var phi_25753_: f32;
    var phi_25754_: vec3<f32>;
    var phi_25755_: vec3<f32>;
    var phi_25756_: i32;
    var phi_25757_: i32;
    var phi_25763_: vec2<u32>;
    var phi_25765_: vec2<u32>;
    var phi_25768_: vec2<u32>;
    var phi_25769_: vec2<u32>;
    var phi_25770_: i32;
    var phi_25771_: i32;
    var phi_25777_: vec2<u32>;
    var phi_25779_: vec2<u32>;
    var phi_25782_: vec2<u32>;
    var phi_25783_: vec2<u32>;
    var phi_26586_: vec3<f32>;
    var phi_26585_: f32;
    var local_67: f32;
    var local_68: vec3<f32>;
    var phi_5459_: bool;
    var phi_25893_: f32;
    var phi_25892_: vec3<f32>;
    var phi_25891_: i32;
    var local_69: vec3<f32>;
    var local_70: f32;
    var phi_25894_: vec3<f32>;
    var phi_25928_: vec3<f32>;
    var phi_25927_: vec3<f32>;
    var phi_26186_: vec3<f32>;
    var phi_26185_: vec3<f32>;
    var phi_26029_: u32;
    var phi_18500_: bool;
    var phi_18507_: bool;
    var phi_18514_: bool;
    var phi_18521_: bool;
    var phi_26065_: vec2<f32>;
    var phi_26063_: f32;
    var phi_26062_: f32;
    var phi_26061_: i32;
    var local_71: f32;
    var local_72: f32;
    var phi_26053_: f32;
    var phi_26050_: i32;
    var phi_26059_: f32;
    var phi_26056_: i32;
    var local_73: f32;
    var phi_26060_: f32;
    var phi_26064_: f32;
    var phi_18593_: bool;
    var phi_26033_: i32;
    var phi_26032_: i32;
    var phi_26030_: f32;
    var phi_26049_: vec2<f32>;
    var phi_26047_: f32;
    var phi_26046_: f32;
    var phi_26045_: i32;
    var local_74: f32;
    var local_75: f32;
    var phi_26037_: f32;
    var phi_26034_: i32;
    var phi_26043_: f32;
    var phi_26040_: i32;
    var local_76: f32;
    var phi_26044_: f32;
    var phi_26048_: f32;
    var phi_26066_: f32;
    var phi_26183_: vec3<f32>;
    var phi_26264_: vec3<f32>;
    var phi_26260_: vec3<f32>;
    var phi_26347_: f32;
    var phi_26350_: f32;
    var phi_26360_: vec3<f32>;
    var phi_26359_: i32;
    var local_77: vec3<f32>;
    var phi_26361_: vec3<f32>;
    var phi_26365_: vec3<f32>;
    var phi_26364_: i32;
    var phi_26404_: f32;
    var phi_26616_: vec3<f32>;
    var phi_26615_: vec3<f32>;
    var phi_26366_: vec3<f32>;
    var phi_26401_: vec3<f32>;
    var phi_26402_: vec3<f32>;
    var phi_26403_: vec2<f32>;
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
            phi_24405_ = _e340.yz;
        } else {
            phi_24405_ = vec2<f32>(_e340.z, -(_e340.y));
        }
        let _e357 = phi_24405_;
        let _e358 = (_e357 + _e347);
        let _e359 = (_e317 > 1.5f);
        if _e359 {
            phi_24406_ = _e340.zx;
        } else {
            phi_24406_ = _e340.xz;
        }
        let _e363 = phi_24406_;
        let _e364 = (_e363 + _e347);
        if _e350 {
            phi_24407_ = _e340.yx;
        } else {
            phi_24407_ = vec2<f32>(_e340.x, -(_e340.y));
        }
        let _e371 = phi_24407_;
        let _e372 = (_e371 + _e347);
        if _e350 {
            phi_24408_ = _e342.yz;
        } else {
            phi_24408_ = vec2<f32>(_e342.z, -(_e342.y));
        }
        let _e379 = phi_24408_;
        if _e350 {
            phi_24409_ = _e344.yz;
        } else {
            phi_24409_ = vec2<f32>(_e344.z, -(_e344.y));
        }
        let _e386 = phi_24409_;
        let _e391 = vec4<f32>(_e379.x, _e379.y, _e386.x, _e386.y);
        if _e359 {
            phi_24410_ = _e342.zx;
        } else {
            phi_24410_ = _e342.xz;
        }
        let _e395 = phi_24410_;
        if _e359 {
            phi_24411_ = _e344.zx;
        } else {
            phi_24411_ = _e344.xz;
        }
        let _e399 = phi_24411_;
        let _e404 = vec4<f32>(_e395.x, _e395.y, _e399.x, _e399.y);
        if _e350 {
            phi_24412_ = _e342.yx;
        } else {
            phi_24412_ = vec2<f32>(_e342.x, -(_e342.y));
        }
        let _e411 = phi_24412_;
        if _e350 {
            phi_24413_ = _e344.yx;
        } else {
            phi_24413_ = vec2<f32>(_e344.x, -(_e344.y));
        }
        let _e418 = phi_24413_;
        let _e423 = vec4<f32>(_e411.x, _e411.y, _e418.x, _e418.y);
        phi_24414_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e338.x > 0f) {
            let _e428 = textureSampleGrad(global_26, global_7, _e358, _e391.xy, _e391.zw);
            phi_24414_ = (_e428 * _e338.x);
        }
        let _e431 = phi_24414_;
        phi_24415_ = _e431;
        if (_e338.y > 0f) {
            let _e436 = textureSampleGrad(global_26, global_7, _e364, _e404.xy, _e404.zw);
            phi_24415_ = (_e431 + (_e436 * _e338.y));
        }
        let _e440 = phi_24415_;
        phi_24416_ = _e440;
        if (_e338.z > 0f) {
            let _e445 = textureSampleGrad(global_26, global_7, _e372, _e423.xy, _e423.zw);
            phi_24416_ = (_e440 + (_e445 * _e338.z));
        }
        let _e449 = phi_24416_;
        phi_24587_ = _e423;
        phi_24565_ = _e372;
        phi_24538_ = _e404;
        phi_24518_ = _e364;
        phi_24493_ = _e391;
        phi_24474_ = _e358;
        phi_24455_ = _e338;
        phi_24435_ = _e326;
        phi_24417_ = _e449;
    } else {
        let _e450 = textureSample(global_26, global_7, _e310);
        phi_24587_ = vec4<f32>();
        phi_24565_ = vec2<f32>();
        phi_24538_ = vec4<f32>();
        phi_24518_ = vec2<f32>();
        phi_24493_ = vec4<f32>();
        phi_24474_ = vec2<f32>();
        phi_24455_ = vec3<f32>();
        phi_24435_ = vec3<f32>();
        phi_24417_ = _e450;
    }
    let _e452 = phi_24587_;
    let _e454 = phi_24565_;
    let _e456 = phi_24538_;
    let _e458 = phi_24518_;
    let _e460 = phi_24493_;
    let _e462 = phi_24474_;
    let _e464 = phi_24455_;
    let _e466 = phi_24435_;
    let _e468 = phi_24417_;
    let _e469 = global_27;
    let _e470 = _e469.xyz;
    let _e472 = global_10.member;
    let _e475 = _e468.xyz;
    let _e478 = global_27[3u];
    let _e481 = global_10.member[3u];
    let _e485 = global_28;
    let _e487 = (((_e470 * _e472.xyz) * _e475) * _e485.xyz);
    let _e489 = global_28[3u];
    let _e493 = global_10.member_1[0u];
    phi_24420_ = _e487;
    if (_e493 > 0.5f) {
        let _e495 = global_19;
        let _e498 = floor((_e495.xz * vec2<f32>(0.5f, 0.5f)));
        let _e502 = abs((_e498.x + _e498.y));
        phi_24420_ = (_e487 * select(0.75f, 1f, ((_e502 - (floor((_e502 / 2f)) * 2f)) < 0.5f)));
    }
    let _e511 = phi_24420_;
    let _e514 = global_10.member_3[3u];
    phi_25455_ = vec2<f32>(0f, 0f);
    phi_25381_ = 0f;
    phi_24792_ = _e511;
    if (_e514 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e519 = global_10.member_2[3u];
                let _e521 = vec4<f32>(_e519, _e514, 0f, 0f).xyy;
                let _e523 = floor((_e521 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e525 = (_e521 - (_e523 * 65536f));
                let _e527 = floor((_e525 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e529 = (_e525 - (_e527 * 256f));
                let _e541 = (_e523.y - 128f);
                let _e548 = (floor((_e541 * 0.03125f)) * 0.33333334f);
                let _e552 = global_11;
                let _e553 = normalize(_e552);
                let _e554 = global_12;
                let _e555 = _e554.xyz;
                let _e556 = dot(_e553, _e555);
                let _e562 = ((_e556 / max(length((_e555 - (_e553 * _e556))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e529.x, _e527.x, _e523.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_78 = (vec2<f32>(_e529.y, _e527.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e562) < -2f) {
                    phi_24418_ = 0f;
                    break;
                }
                let _e565 = global_13;
                let _e566 = (_e565 * (4f * exp2(((_e541 - (floor((_e541 / 32f)) * 32f)) * 0.33333334f))));
                let _e567 = floor(_e566);
                let _e568 = (_e566 - _e567);
                let _e572 = ((_e568 * _e568) * (vec3<f32>(3f, 3f, 3f) - (_e568 * 2f)));
                let _e574 = bitcast<vec3<u32>>(vec3<i32>(_e567));
                let _e583 = ((((_e574.x * 1597334677u) ^ (_e574.y * 3812015801u)) ^ (_e574.z * 2798796415u)) * 1597334677u);
                let _e592 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(1f, 0f, 0f))));
                let _e601 = ((((_e592.x * 1597334677u) ^ (_e592.y * 3812015801u)) ^ (_e592.z * 2798796415u)) * 1597334677u);
                let _e612 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(0f, 1f, 0f))));
                let _e621 = ((((_e612.x * 1597334677u) ^ (_e612.y * 3812015801u)) ^ (_e612.z * 2798796415u)) * 1597334677u);
                let _e630 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(1f, 1f, 0f))));
                let _e639 = ((((_e630.x * 1597334677u) ^ (_e630.y * 3812015801u)) ^ (_e630.z * 2798796415u)) * 1597334677u);
                let _e651 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(0f, 0f, 1f))));
                let _e660 = ((((_e651.x * 1597334677u) ^ (_e651.y * 3812015801u)) ^ (_e651.z * 2798796415u)) * 1597334677u);
                let _e669 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(1f, 0f, 1f))));
                let _e678 = ((((_e669.x * 1597334677u) ^ (_e669.y * 3812015801u)) ^ (_e669.z * 2798796415u)) * 1597334677u);
                let _e688 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(0f, 1f, 1f))));
                let _e697 = ((((_e688.x * 1597334677u) ^ (_e688.y * 3812015801u)) ^ (_e688.z * 2798796415u)) * 1597334677u);
                let _e706 = bitcast<vec3<u32>>(vec3<i32>((_e567 + vec3<f32>(1f, 1f, 1f))));
                let _e715 = ((((_e706.x * 1597334677u) ^ (_e706.y * 3812015801u)) ^ (_e706.z * 2798796415u)) * 1597334677u);
                let _e728 = ((_e566 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e729 = floor(_e728);
                let _e730 = (_e728 - _e729);
                let _e734 = ((_e730 * _e730) * (vec3<f32>(3f, 3f, 3f) - (_e730 * 2f)));
                let _e736 = bitcast<vec3<u32>>(vec3<i32>(_e729));
                let _e745 = ((((_e736.x * 1597334677u) ^ (_e736.y * 3812015801u)) ^ (_e736.z * 2798796415u)) * 1597334677u);
                let _e754 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(1f, 0f, 0f))));
                let _e763 = ((((_e754.x * 1597334677u) ^ (_e754.y * 3812015801u)) ^ (_e754.z * 2798796415u)) * 1597334677u);
                let _e774 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(0f, 1f, 0f))));
                let _e783 = ((((_e774.x * 1597334677u) ^ (_e774.y * 3812015801u)) ^ (_e774.z * 2798796415u)) * 1597334677u);
                let _e792 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(1f, 1f, 0f))));
                let _e801 = ((((_e792.x * 1597334677u) ^ (_e792.y * 3812015801u)) ^ (_e792.z * 2798796415u)) * 1597334677u);
                let _e813 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(0f, 0f, 1f))));
                let _e822 = ((((_e813.x * 1597334677u) ^ (_e813.y * 3812015801u)) ^ (_e813.z * 2798796415u)) * 1597334677u);
                let _e831 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(1f, 0f, 1f))));
                let _e840 = ((((_e831.x * 1597334677u) ^ (_e831.y * 3812015801u)) ^ (_e831.z * 2798796415u)) * 1597334677u);
                let _e850 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(0f, 1f, 1f))));
                let _e859 = ((((_e850.x * 1597334677u) ^ (_e850.y * 3812015801u)) ^ (_e850.z * 2798796415u)) * 1597334677u);
                let _e868 = bitcast<vec3<u32>>(vec3<i32>((_e729 + vec3<f32>(1f, 1f, 1f))));
                let _e877 = ((((_e868.x * 1597334677u) ^ (_e868.y * 3812015801u)) ^ (_e868.z * 2798796415u)) * 1597334677u);
                let _e890 = mix(0.45f, 0.05f, _e548);
                phi_24418_ = smoothstep(-(_e890), _e890, ((_e562 + -24.45f) + ((((mix(mix(mix((f32(((_e583 ^ (_e583 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e601 ^ (_e601 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e572.x), mix((f32(((_e621 ^ (_e621 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e639 ^ (_e639 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e572.x), _e572.y), mix(mix((f32(((_e660 ^ (_e660 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e678 ^ (_e678 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e572.x), mix((f32(((_e697 ^ (_e697 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e715 ^ (_e715 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e572.x), _e572.y), _e572.z) * 0.65f) + (mix(mix(mix((f32(((_e745 ^ (_e745 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e763 ^ (_e763 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e734.x), mix((f32(((_e783 ^ (_e783 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e801 ^ (_e801 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e734.x), _e734.y), mix(mix((f32(((_e822 ^ (_e822 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e840 ^ (_e840 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e734.x), mix((f32(((_e859 ^ (_e859 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e877 ^ (_e877 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e734.x), _e734.y), _e734.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e548))));
                break;
            }
        }
        let _e899 = phi_24418_;
        let _e901 = local_28;
        let _e8998 = local_78;
        phi_25455_ = _e8998;
        phi_25381_ = _e899;
        phi_24792_ = mix(_e511, ((_e470 * _e901) * mix(vec3<f32>(1f, 1f, 1f), (_e475 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e899));
    }
    let _e909 = phi_25455_;
    let _e911 = phi_25381_;
    let _e913 = phi_24792_;
    let _e914 = global_11;
    let _e915 = normalize(_e914);
    let _e918 = global_10.member_6[3u];
    let _e919 = (_e918 < -0.5f);
    phi_25264_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_24432_ = _e466;
    phi_24424_ = _e915;
    if _e919 {
        let _e920 = textureSample(global_24, global_7, _e296);
        let _e921 = global_12;
        let _e922 = _e921.xyz;
        let _e925 = (_e922 - (_e915 * dot(_e915, _e922)));
        phi_24423_ = _e915;
        if (dot(_e925, _e925) > 0.000000000001f) {
            let _e928 = normalize(_e925);
            let _e931 = global_12[3u];
            phi_24423_ = normalize((((_e928 * ((_e920.x * 2f) - 1f)) + ((cross(_e915, _e928) * select(1f, -1f, (_e931 < 0f))) * ((_e920.y * 2f) - 1f))) + (_e915 * ((_e920.z * 2f) - 1f))));
        }
        let _e951 = phi_24423_;
        phi_24450_ = _e466;
        if _e314 {
            let _e952 = global_14;
            let _e953 = global_15;
            let _e954 = global_16;
            phi_24450_ = normalize((transpose(mat3x3<f32>(_e952, _e953, _e954)) * _e951));
        }
        let _e960 = phi_24450_;
        phi_25264_ = _e920;
        phi_24432_ = _e960;
        phi_24424_ = _e951;
    }
    let _e962 = phi_25264_;
    let _e964 = phi_24432_;
    let _e966 = phi_24424_;
    let _e969 = global_10.member_6[1u];
    let _e970 = (_e969 > 0.5f);
    if (_e970 && _e314) {
        let _e974 = global_10.member_7[1u];
        let _e977 = ((_e974 > 0.5f) && (_e974 < 1.5f));
        let _e979 = sign((_e964 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24556_ = vec3<f32>(0f, 0f, 0f);
        if (_e464.x > 0f) {
            let _e982 = vec3(_e977);
            let _e983 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e982);
            let _e984 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e982);
            let _e986 = vec3<f32>(_e979.x, 0f, 0f);
            let _e989 = textureSampleGrad(global_17, global_7, _e462, _e460.xy, _e460.zw);
            let _e992 = global_10.member_6[2u];
            if (_e992 > 0.5f) {
                if (_e992 > 1.5f) {
                    phi_24505_ = _e989.xw;
                } else {
                    phi_24505_ = _e989.xy;
                }
                let _e998 = phi_24505_;
                let _e1000 = ((_e998 * 2f) - vec2<f32>(1f, 1f));
                phi_24506_ = vec3<f32>(_e1000.x, _e1000.y, sqrt(clamp((1f - dot(_e1000, _e1000)), 0f, 1f)));
            } else {
                phi_24506_ = ((_e989.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1012 = phi_24506_;
            let _e1015 = global_10.member_4[2u];
            let _e1017 = (_e1012.xy * _e1015);
            let _e1022 = vec3<f32>(_e1017.x, _e1012.y, _e1012.z);
            let _e1032 = (vec3<f32>(dot(_e964, _e983), dot(_e964, _e984), dot(_e964, _e986)) + vec3<f32>(0f, 0f, 1f));
            let _e1033 = (vec3<f32>(_e1022.x, _e1017.y, _e1022.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1039 = (((_e1032 * dot(_e1032, _e1033)) / vec3(_e1032.z)) - _e1033);
            phi_24556_ = ((((_e983 * _e1039.x) + (_e984 * _e1039.y)) + (_e986 * _e1039.z)) * _e464.x);
        }
        let _e1050 = phi_24556_;
        phi_24605_ = _e1050;
        if (_e464.y > 0f) {
            let _e1054 = vec3((_e974 > 1.5f));
            let _e1055 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1054);
            let _e1056 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1054);
            let _e1058 = vec3<f32>(0f, _e979.y, 0f);
            let _e1061 = textureSampleGrad(global_17, global_7, _e458, _e456.xy, _e456.zw);
            let _e1064 = global_10.member_6[2u];
            if (_e1064 > 0.5f) {
                if (_e1064 > 1.5f) {
                    phi_24549_ = _e1061.xw;
                } else {
                    phi_24549_ = _e1061.xy;
                }
                let _e1070 = phi_24549_;
                let _e1072 = ((_e1070 * 2f) - vec2<f32>(1f, 1f));
                phi_24550_ = vec3<f32>(_e1072.x, _e1072.y, sqrt(clamp((1f - dot(_e1072, _e1072)), 0f, 1f)));
            } else {
                phi_24550_ = ((_e1061.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1084 = phi_24550_;
            let _e1087 = global_10.member_4[2u];
            let _e1089 = (_e1084.xy * _e1087);
            let _e1094 = vec3<f32>(_e1089.x, _e1084.y, _e1084.z);
            let _e1104 = (vec3<f32>(dot(_e964, _e1055), dot(_e964, _e1056), dot(_e964, _e1058)) + vec3<f32>(0f, 0f, 1f));
            let _e1105 = (vec3<f32>(_e1094.x, _e1089.y, _e1094.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1111 = (((_e1104 * dot(_e1104, _e1105)) / vec3(_e1104.z)) - _e1105);
            phi_24605_ = (_e1050 + ((((_e1055 * _e1111.x) + (_e1056 * _e1111.y)) + (_e1058 * _e1111.z)) * _e464.y));
        }
        let _e1123 = phi_24605_;
        phi_24606_ = _e1123;
        if (_e464.z > 0f) {
            let _e1126 = vec3(_e977);
            let _e1127 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1126);
            let _e1128 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1126);
            let _e1130 = vec3<f32>(0f, 0f, _e979.z);
            let _e1133 = textureSampleGrad(global_17, global_7, _e454, _e452.xy, _e452.zw);
            let _e1136 = global_10.member_6[2u];
            if (_e1136 > 0.5f) {
                if (_e1136 > 1.5f) {
                    phi_24598_ = _e1133.xw;
                } else {
                    phi_24598_ = _e1133.xy;
                }
                let _e1142 = phi_24598_;
                let _e1144 = ((_e1142 * 2f) - vec2<f32>(1f, 1f));
                phi_24599_ = vec3<f32>(_e1144.x, _e1144.y, sqrt(clamp((1f - dot(_e1144, _e1144)), 0f, 1f)));
            } else {
                phi_24599_ = ((_e1133.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1156 = phi_24599_;
            let _e1159 = global_10.member_4[2u];
            let _e1161 = (_e1156.xy * _e1159);
            let _e1166 = vec3<f32>(_e1161.x, _e1156.y, _e1156.z);
            let _e1176 = (vec3<f32>(dot(_e964, _e1127), dot(_e964, _e1128), dot(_e964, _e1130)) + vec3<f32>(0f, 0f, 1f));
            let _e1177 = (vec3<f32>(_e1166.x, _e1161.y, _e1166.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1183 = (((_e1176 * dot(_e1176, _e1177)) / vec3(_e1176.z)) - _e1177);
            phi_24606_ = (_e1123 + ((((_e1127 * _e1183.x) + (_e1128 * _e1183.y)) + (_e1130 * _e1183.z)) * _e464.z));
        }
        let _e1195 = phi_24606_;
        let _e1196 = global_14;
        let _e1197 = global_15;
        let _e1198 = global_16;
        let _e1201 = cross(_e1196, _e1197);
        phi_24610_ = normalize(((mat3x3<f32>(cross(_e1197, _e1198), cross(_e1198, _e1196), _e1201) * _e1195) * select(1f, -1f, (dot(_e1201, _e1198) < 0f))));
    } else {
        phi_24611_ = _e966;
        if _e970 {
            let _e1209 = global_12;
            let _e1210 = _e1209.xyz;
            let _e1213 = (_e1210 - (_e966 * dot(_e966, _e1210)));
            phi_24612_ = _e966;
            if (dot(_e1213, _e1213) > 0.000000000001f) {
                let _e1216 = normalize(_e1213);
                let _e1219 = global_12[3u];
                let _e1223 = textureSample(global_17, global_7, _e310);
                let _e1226 = global_10.member_6[2u];
                if (_e1226 > 0.5f) {
                    if (_e1226 > 1.5f) {
                        phi_24426_ = _e1223.xw;
                    } else {
                        phi_24426_ = _e1223.xy;
                    }
                    let _e1232 = phi_24426_;
                    let _e1234 = ((_e1232 * 2f) - vec2<f32>(1f, 1f));
                    phi_24427_ = vec3<f32>(_e1234.x, _e1234.y, sqrt(clamp((1f - dot(_e1234, _e1234)), 0f, 1f)));
                } else {
                    phi_24427_ = ((_e1223.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1246 = phi_24427_;
                let _e1249 = global_10.member_4[2u];
                let _e1251 = (_e1246.xy * _e1249);
                phi_24612_ = normalize((((_e1216 * _e1251.x) + ((cross(_e966, _e1216) * select(1f, -1f, (_e1219 < 0f))) * _e1251.y)) + (_e966 * _e1246.z)));
            }
            let _e1262 = phi_24612_;
            phi_24611_ = _e1262;
        }
        let _e1264 = phi_24611_;
        phi_24610_ = _e1264;
    }
    let _e1266 = phi_24610_;
    let _e1269 = global_10.member_5[3u];
    let _e1270 = (_e1269 > 0.5f);
    if _e1270 {
        let _e1273 = global_10.member_1[2u];
        phi_24607_ = clamp(_e1273, 0f, 1f);
    } else {
        phi_24607_ = 0f;
    }
    let _e1276 = phi_24607_;
    phi_4772_ = _e1270;
    if _e1270 {
        let _e1277 = global_29;
        phi_4772_ = !(_e1277);
    }
    let _e1280 = phi_4772_;
    phi_24722_ = _e1266;
    if (_e1280 && (_e1276 <= 0f)) {
        phi_24722_ = -(_e1266);
    }
    let _e1285 = phi_24722_;
    let _e1287 = global.member_4;
    let _e1289 = normalize(_e1287.xyz);
    let _e1291 = global.member_6;
    let _e1292 = _e1291.xyz;
    let _e1293 = global_19;
    let _e1294 = (_e1292 - _e1293);
    let _e1295 = normalize(_e1294);
    let _e1297 = normalize((_e1289 + _e1295));
    let _e1298 = global_29;
    let _e1300 = (_e915 * select(-1f, 1f, _e1298));
    let _e1302 = global_30[0u];
    let _e1303 = (_e1302 > 0.5f);
    let _e1306 = global.member_5[3u];
    phi_25574_ = 1f;
    phi_25522_ = _e913;
    if ((_e1306 > 0.5f) && _e1303) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1312 = global.member_21[0u];
                let _e1313 = i32(_e1312);
                let _e1315 = global.member_20;
                let _e1320 = global.member_20[3u];
                let _e1321 = (dot(_e1315.xyz, _e1293) + _e1320);
                phi_24613_ = 0i;
                local_48 = _e1321;
                local_49 = _e1321;
                local_50 = _e1321;
                loop {
                    let _e1323 = phi_24613_;
                    local_29 = _e1323;
                    local_30 = _e1323;
                    local_31 = _e1323;
                    local_32 = _e1323;
                    local_33 = _e1323;
                    local_34 = _e1323;
                    local_35 = _e1323;
                    local_40 = _e1323;
                    local_41 = _e1323;
                    local_42 = _e1323;
                    let _e1325 = (_e1323 < (_e1313 - 1i));
                    phi_7455_ = _e1325;
                    if _e1325 {
                        let _e1328 = global.member_16[_e1323];
                        phi_7455_ = (_e1321 > _e1328);
                    }
                    let _e1331 = phi_7455_;
                    if _e1331 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24613_ = (_e1323 + 1i);
                    }
                }
                let _e1335 = local_29;
                let _e1337 = global.member_16[_e1335];
                if (_e1321 > _e1337) {
                    phi_24691_ = vec3<f32>(1f, 1f, 1f);
                    phi_24690_ = 1f;
                    break;
                }
                let _e1339 = dot(_e1300, _e1289);
                let _e1343 = sqrt(max((1f - (_e1339 * _e1339)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1347 = global.member_25[2u];
                        let _e1348 = (_e1347 <= 0f);
                        local_36 = _e1347;
                        local_43 = _e1348;
                        local_44 = _e1347;
                        if _e1348 {
                            let _e1351 = global.member_22[2u];
                            phi_24615_ = _e1351;
                            break;
                        }
                        let _e1354 = global.member_14[0i];
                        let _e1357 = local_30;
                        let _e1359 = global.member_14[_e1357];
                        let _e1379 = global.member_25[3u];
                        phi_24615_ = max((_e1379 * (length(vec3<f32>(_e1359[0].x, _e1359[1].x, _e1359[2].x)) / length(vec3<f32>(_e1354[0].x, _e1354[1].x, _e1354[2].x)))), min(_e1379, 1f));
                        break;
                    }
                }
                let _e1384 = phi_24615_;
                let _e1387 = local_31;
                let _e1389 = global.member_18[_e1387];
                let _e1394 = (_e1293 + (_e1300 * (_e1389 * (1f + (_e1384 * _e1343)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1398 = local_32;
                        let _e1400 = global.member_14[_e1398];
                        let _e1405 = (_e1400 * vec4<f32>(_e1394.x, _e1394.y, _e1394.z, 1f));
                        let _e1407 = (_e1405.x < 0f);
                        phi_7645_ = _e1407;
                        if !(_e1407) {
                            phi_7645_ = (_e1405.x > 1f);
                        }
                        let _e1411 = phi_7645_;
                        phi_7652_ = _e1411;
                        if !(_e1411) {
                            phi_7652_ = (_e1405.y < 0f);
                        }
                        let _e1416 = phi_7652_;
                        phi_7659_ = _e1416;
                        if !(_e1416) {
                            phi_7659_ = (_e1405.y > 1f);
                        }
                        let _e1421 = phi_7659_;
                        if _e1421 {
                            phi_24633_ = 1f;
                            break;
                        }
                        let _e1423 = local_33;
                        let _e1427 = local_34;
                        let _e1433 = global.member_23;
                        let _e1434 = _e1433.xy;
                        let _e1435 = (vec2<f32>(f32((_e1423 & 1i)), f32((_e1427 >> bitcast<u32>(1i)))) * _e1434);
                        let _e1440 = local_35;
                        let _e1442 = global.member_19[_e1440];
                        let _e1443 = (min(_e1405.z, 1f) - _e1442);
                        let _e1446 = (_e1435 + (_e1405.xy * _e1434));
                        let _e1448 = global.member_22;
                        let _e1449 = _e1448.xy;
                        let _e1450 = (_e1449 * 0.5f);
                        let _e1451 = (_e1435 + _e1450);
                        let _e1453 = ((_e1435 + _e1434) - _e1450);
                        let _e1458 = vec4<f32>(_e1451.x, _e1451.y, _e1453.x, _e1453.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1461 = local_36;
                                let _e1462 = i32(_e1461);
                                if (_e1462 > 0i) {
                                    let _e1465 = global_3;
                                    let _e1469 = global.member_10[3u];
                                    let _e1477 = (fract((52.982918f * fract(dot((_e1465.xy + vec2((5.588238f * _e1469))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24632_ = vec2<f32>(cos(_e1477), sin(_e1477));
                                    phi_24630_ = 0f;
                                    phi_24629_ = 0f;
                                    phi_24628_ = 0i;
                                    loop {
                                        let _e1484 = phi_24632_;
                                        let _e1486 = phi_24630_;
                                        let _e1488 = phi_24629_;
                                        let _e1490 = phi_24628_;
                                        local_37 = _e1488;
                                        local_38 = _e1486;
                                        if (_e1490 < _e1462) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1494 = ((f32(_e1490) + 0.5f) * (1f / f32(_e1462)));
                                            let _e1498 = (1f - (0.5f * _e1494));
                                            let _e1503 = clamp((_e1446 + ((_e1484 * sqrt(_e1494)) * (_e1449 * _e1384))), _e1458.xy, _e1458.zw);
                                            let _e1508 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1503.x, _e1503.y, _e1443).xy, _e1443);
                                            phi_24632_ = vec2<f32>(((_e1484.x * -0.7373688f) - (_e1484.y * 0.6754903f)), ((_e1484.x * 0.6754903f) + (_e1484.y * -0.7373688f)));
                                            phi_24630_ = (_e1486 + _e1498);
                                            phi_24629_ = (_e1488 + (_e1498 * _e1508));
                                            phi_24628_ = (_e1490 + 1i);
                                        }
                                    }
                                    let _e1523 = local_37;
                                    let _e1525 = local_38;
                                    phi_24631_ = (_e1523 / _e1525);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1530 = global.member_22[2u];
                                        let _e1531 = i32(_e1530);
                                        if (_e1531 <= 0i) {
                                            let _e1535 = clamp(_e1446, _e1458.xy, _e1458.zw);
                                            let _e1540 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1535.x, _e1535.y, _e1443).xy, _e1443);
                                            phi_24627_ = _e1540;
                                            break;
                                        }
                                        let _e1542 = ((_e1446 / _e1449) + vec2<f32>(0.5f, 0.5f));
                                        let _e1543 = floor(_e1542);
                                        let _e1544 = (_e1542 - _e1543);
                                        let _e1546 = (_e1531 == 1i);
                                        if _e1546 {
                                            let _e1547 = (_e1544 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1547);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1547);
                                            let _e1553 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1544) / _e1553) - vec2<f32>(1f, 1f));
                                            let _e1557 = local_24[1i];
                                            local_25[1i] = ((_e1544 / _e1557) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1561 = (_e1544 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1561);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1561);
                                            let _e1569 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1544 * 2f)) / _e1569) - vec2<f32>(2f, 2f));
                                            let _e1574 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1544) / _e1574);
                                            let _e1577 = local_24[2i];
                                            local_25[2i] = ((_e1544 / _e1577) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1582 = select(3i, 2i, _e1546);
                                        phi_24620_ = 0f;
                                        phi_24617_ = 0i;
                                        loop {
                                            let _e1584 = phi_24620_;
                                            let _e1586 = phi_24617_;
                                            local_39 = _e1584;
                                            if (_e1586 < _e1582) {
                                                phi_24626_ = _e1584;
                                                phi_24623_ = 0i;
                                                loop {
                                                    let _e1589 = phi_24626_;
                                                    let _e1591 = phi_24623_;
                                                    local_79 = _e1589;
                                                    if (_e1591 < _e1582) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1595 = local_25[_e1591][0u];
                                                        let _e1598 = local_25[_e1586][1u];
                                                        let _e1604 = clamp((_e1449 * ((_e1543 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1595, _e1598))), _e1458.xy, _e1458.zw);
                                                        let _e1607 = local_24[_e1591][0u];
                                                        let _e1610 = local_24[_e1586][1u];
                                                        let _e1616 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1604.x, _e1604.y, _e1443).xy, _e1443);
                                                        phi_24626_ = (_e1589 + ((_e1607 * _e1610) * _e1616));
                                                        phi_24623_ = (_e1591 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9045 = local_79;
                                                phi_24620_ = _e9045;
                                                phi_24617_ = (_e1586 + 1i);
                                            }
                                        }
                                        let _e1622 = local_39;
                                        phi_24627_ = (_e1622 * select(0.0069444445f, 0.0625f, _e1546));
                                        break;
                                    }
                                }
                                let _e1625 = phi_24627_;
                                phi_24631_ = _e1625;
                                break;
                            }
                        }
                        let _e1627 = phi_24631_;
                        phi_24633_ = _e1627;
                        break;
                    }
                }
                let _e1629 = phi_24633_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1631 = local_40;
                let _e1633 = local_26[_e1631];
                let _e1636 = local_41;
                let _e1638 = global.member_17[_e1636];
                phi_24688_ = _e1629;
                phi_24685_ = _e1633;
                if (_e1321 > _e1638) {
                    let _e1642 = ((_e1321 - _e1638) / (_e1337 - _e1638));
                    let _e1644 = local_42;
                    let _e1645 = (_e1644 + 1i);
                    if (_e1645 < _e1313) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1649 = local_43;
                                if _e1649 {
                                    let _e1652 = global.member_22[2u];
                                    phi_24644_ = _e1652;
                                    break;
                                }
                                let _e1655 = global.member_14[0i];
                                let _e1658 = global.member_14[_e1645];
                                let _e1678 = global.member_25[3u];
                                phi_24644_ = max((_e1678 * (length(vec3<f32>(_e1658[0].x, _e1658[1].x, _e1658[2].x)) / length(vec3<f32>(_e1655[0].x, _e1655[1].x, _e1655[2].x)))), min(_e1678, 1f));
                                break;
                            }
                        }
                        let _e1683 = phi_24644_;
                        let _e1686 = global.member_18[_e1645];
                        let _e1691 = (_e1293 + (_e1300 * (_e1686 * (1f + (_e1683 * _e1343)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1695 = global.member_14[_e1645];
                                let _e1700 = (_e1695 * vec4<f32>(_e1691.x, _e1691.y, _e1691.z, 1f));
                                let _e1702 = (_e1700.x < 0f);
                                phi_8131_ = _e1702;
                                if !(_e1702) {
                                    phi_8131_ = (_e1700.x > 1f);
                                }
                                let _e1706 = phi_8131_;
                                phi_8138_ = _e1706;
                                if !(_e1706) {
                                    phi_8138_ = (_e1700.y < 0f);
                                }
                                let _e1711 = phi_8138_;
                                phi_8145_ = _e1711;
                                if !(_e1711) {
                                    phi_8145_ = (_e1700.y > 1f);
                                }
                                let _e1716 = phi_8145_;
                                if _e1716 {
                                    phi_24663_ = 1f;
                                    break;
                                }
                                let _e1724 = global.member_23;
                                let _e1725 = _e1724.xy;
                                let _e1726 = (vec2<f32>(f32((_e1645 & 1i)), f32((_e1645 >> bitcast<u32>(1i)))) * _e1725);
                                let _e1731 = global.member_19[_e1645];
                                let _e1732 = (min(_e1700.z, 1f) - _e1731);
                                let _e1735 = (_e1726 + (_e1700.xy * _e1725));
                                let _e1737 = global.member_22;
                                let _e1738 = _e1737.xy;
                                let _e1739 = (_e1738 * 0.5f);
                                let _e1740 = (_e1726 + _e1739);
                                let _e1742 = ((_e1726 + _e1725) - _e1739);
                                let _e1747 = vec4<f32>(_e1740.x, _e1740.y, _e1742.x, _e1742.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1750 = local_44;
                                        let _e1751 = i32(_e1750);
                                        if (_e1751 > 0i) {
                                            let _e1754 = global_3;
                                            let _e1758 = global.member_10[3u];
                                            let _e1766 = (fract((52.982918f * fract(dot((_e1754.xy + vec2((5.588238f * _e1758))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24662_ = vec2<f32>(cos(_e1766), sin(_e1766));
                                            phi_24660_ = 0f;
                                            phi_24659_ = 0f;
                                            phi_24658_ = 0i;
                                            loop {
                                                let _e1773 = phi_24662_;
                                                let _e1775 = phi_24660_;
                                                let _e1777 = phi_24659_;
                                                let _e1779 = phi_24658_;
                                                local_45 = _e1777;
                                                local_46 = _e1775;
                                                if (_e1779 < _e1751) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1783 = ((f32(_e1779) + 0.5f) * (1f / f32(_e1751)));
                                                    let _e1787 = (1f - (0.5f * _e1783));
                                                    let _e1792 = clamp((_e1735 + ((_e1773 * sqrt(_e1783)) * (_e1738 * _e1683))), _e1747.xy, _e1747.zw);
                                                    let _e1797 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1792.x, _e1792.y, _e1732).xy, _e1732);
                                                    phi_24662_ = vec2<f32>(((_e1773.x * -0.7373688f) - (_e1773.y * 0.6754903f)), ((_e1773.x * 0.6754903f) + (_e1773.y * -0.7373688f)));
                                                    phi_24660_ = (_e1775 + _e1787);
                                                    phi_24659_ = (_e1777 + (_e1787 * _e1797));
                                                    phi_24658_ = (_e1779 + 1i);
                                                }
                                            }
                                            let _e1812 = local_45;
                                            let _e1814 = local_46;
                                            phi_24661_ = (_e1812 / _e1814);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1819 = global.member_22[2u];
                                                let _e1820 = i32(_e1819);
                                                if (_e1820 <= 0i) {
                                                    let _e1824 = clamp(_e1735, _e1747.xy, _e1747.zw);
                                                    let _e1829 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1824.x, _e1824.y, _e1732).xy, _e1732);
                                                    phi_24657_ = _e1829;
                                                    break;
                                                }
                                                let _e1831 = ((_e1735 / _e1738) + vec2<f32>(0.5f, 0.5f));
                                                let _e1832 = floor(_e1831);
                                                let _e1833 = (_e1831 - _e1832);
                                                let _e1835 = (_e1820 == 1i);
                                                if _e1835 {
                                                    let _e1836 = (_e1833 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1836);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1836);
                                                    let _e1842 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1833) / _e1842) - vec2<f32>(1f, 1f));
                                                    let _e1846 = local_22[1i];
                                                    local_23[1i] = ((_e1833 / _e1846) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1850 = (_e1833 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1850);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1850);
                                                    let _e1858 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1833 * 2f)) / _e1858) - vec2<f32>(2f, 2f));
                                                    let _e1863 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1833) / _e1863);
                                                    let _e1866 = local_22[2i];
                                                    local_23[2i] = ((_e1833 / _e1866) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1871 = select(3i, 2i, _e1835);
                                                phi_24650_ = 0f;
                                                phi_24647_ = 0i;
                                                loop {
                                                    let _e1873 = phi_24650_;
                                                    let _e1875 = phi_24647_;
                                                    local_47 = _e1873;
                                                    if (_e1875 < _e1871) {
                                                        phi_24656_ = _e1873;
                                                        phi_24653_ = 0i;
                                                        loop {
                                                            let _e1878 = phi_24656_;
                                                            let _e1880 = phi_24653_;
                                                            local_80 = _e1878;
                                                            if (_e1880 < _e1871) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1884 = local_23[_e1880][0u];
                                                                let _e1887 = local_23[_e1875][1u];
                                                                let _e1893 = clamp((_e1738 * ((_e1832 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1884, _e1887))), _e1747.xy, _e1747.zw);
                                                                let _e1896 = local_22[_e1880][0u];
                                                                let _e1899 = local_22[_e1875][1u];
                                                                let _e1905 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1893.x, _e1893.y, _e1732).xy, _e1732);
                                                                phi_24656_ = (_e1878 + ((_e1896 * _e1899) * _e1905));
                                                                phi_24653_ = (_e1880 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9070 = local_80;
                                                        phi_24650_ = _e9070;
                                                        phi_24647_ = (_e1875 + 1i);
                                                    }
                                                }
                                                let _e1911 = local_47;
                                                phi_24657_ = (_e1911 * select(0.0069444445f, 0.0625f, _e1835));
                                                break;
                                            }
                                        }
                                        let _e1914 = phi_24657_;
                                        phi_24661_ = _e1914;
                                        break;
                                    }
                                }
                                let _e1916 = phi_24661_;
                                phi_24663_ = _e1916;
                                break;
                            }
                        }
                        let _e1918 = phi_24663_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1921 = local_27[_e1645];
                        phi_24689_ = mix(_e1629, _e1918, _e1642);
                        phi_24686_ = mix(_e1633, _e1921, vec3(_e1642));
                    } else {
                        phi_24689_ = mix(_e1629, 1f, _e1642);
                        phi_24686_ = _e1633;
                    }
                    let _e1926 = phi_24689_;
                    let _e1928 = phi_24686_;
                    phi_24688_ = _e1926;
                    phi_24685_ = _e1928;
                }
                let _e1930 = phi_24688_;
                let _e1932 = phi_24685_;
                let _e1935 = global.member_22[3u];
                phi_24691_ = select(vec3<f32>(1f, 1f, 1f), _e1932, vec3((_e1935 > 0.5f)));
                phi_24690_ = _e1930;
                break;
            }
        }
        let _e1940 = phi_24691_;
        let _e1942 = phi_24690_;
        phi_25575_ = _e1942;
        if (_e1942 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1946 = smoothstep(0f, 0.05f, dot(_e1285, _e1289));
                    let _e1949 = global.member_21[1u];
                    if ((_e1949 < 0.5f) || (_e1946 <= 0f)) {
                        phi_24771_ = 1f;
                        break;
                    }
                    let _e1955 = global.member_24[3u];
                    let _e1956 = i32(_e1955);
                    let _e1957 = global_3;
                    let _e1959 = vec2<i32>(_e1957.xy);
                    let _e1969 = i32(_e1949);
                    let _e1971 = local_48;
                    let _e1975 = local_49;
                    phi_24751_ = 0f;
                    phi_24750_ = 255f;
                    phi_24749_ = 0f;
                    phi_24748_ = -1i;
                    phi_24758_ = (0.1f * _e1975);
                    loop {
                        let _e1978 = phi_24751_;
                        let _e1980 = phi_24750_;
                        let _e1982 = phi_24749_;
                        let _e1984 = phi_24748_;
                        let _e1986 = phi_24758_;
                        local_51 = _e1982;
                        local_52 = _e1982;
                        local_53 = _e1978;
                        local_54 = _e1980;
                        if (_e1984 <= 1i) {
                            phi_24766_ = _e1982;
                            phi_24762_ = _e1978;
                            phi_24757_ = _e1986;
                            phi_24753_ = -1i;
                            phi_26558_ = _e1980;
                            loop {
                                let _e1989 = phi_24766_;
                                let _e1991 = phi_24762_;
                                let _e1993 = phi_24757_;
                                let _e1995 = phi_24753_;
                                let _e1997 = phi_26558_;
                                local_81 = _e1991;
                                local_82 = _e1997;
                                local_83 = _e1989;
                                local_84 = _e1993;
                                if (_e1995 <= 1i) {
                                    let _e2000 = ((_e1959 >> bitcast<vec2<u32>>(vec2(_e1956))) + vec2<i32>(_e1995, _e1984));
                                    let _e2002 = (_e2000.x < 0i);
                                    phi_8634_ = _e2002;
                                    if !(_e2002) {
                                        phi_8634_ = (_e2000.y < 0i);
                                    }
                                    let _e2007 = phi_8634_;
                                    phi_8642_ = _e2007;
                                    if !(_e2007) {
                                        phi_8642_ = (_e2000.x >= _e1969);
                                    }
                                    let _e2011 = phi_8642_;
                                    if _e2011 {
                                        phi_26570_ = _e1989;
                                        phi_26569_ = _e1991;
                                        phi_26567_ = _e1993;
                                        phi_26559_ = _e1997;
                                        continue;
                                    }
                                    let _e2016 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1959) / vec2(f32((1i << bitcast<u32>(_e1956))))) - vec2<f32>(_e2000)))), vec2<f32>(0f, 0f));
                                    let _e2019 = (_e2016.x * _e2016.y);
                                    let _e2025 = global_4.member[((_e2000.y * _e1969) + _e2000.x)];
                                    let _e2029 = local_50;
                                    let _e2031 = abs((bitcast<f32>((_e2025 & 4294967040u)) - _e2029));
                                    let _e2032 = (_e2031 < _e1993);
                                    phi_26562_ = _e1997;
                                    if _e2032 {
                                        phi_26562_ = f32((_e2025 & 255u));
                                    }
                                    let _e2036 = phi_26562_;
                                    let _e2037 = select(_e1993, _e2031, _e2032);
                                    if ((_e2019 <= 0f) || (_e2031 > ((0.005f * _e1971) + 0.001f))) {
                                        phi_26570_ = _e1989;
                                        phi_26569_ = _e1991;
                                        phi_26567_ = _e2037;
                                        phi_26559_ = _e2036;
                                        continue;
                                    }
                                    phi_26570_ = (_e1989 + _e2019);
                                    phi_26569_ = (_e1991 + (_e2019 * f32((_e2025 & 255u))));
                                    phi_26567_ = _e2037;
                                    phi_26559_ = _e2036;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2047 = phi_26570_;
                                    let _e2049 = phi_26569_;
                                    let _e2051 = phi_26567_;
                                    let _e2053 = phi_26559_;
                                    phi_24766_ = _e2047;
                                    phi_24762_ = _e2049;
                                    phi_24757_ = _e2051;
                                    phi_24753_ = (_e1995 + 1i);
                                    phi_26558_ = _e2053;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9088 = local_81;
                            phi_24751_ = _e9088;
                            let _e9091 = local_82;
                            phi_24750_ = _e9091;
                            let _e9094 = local_83;
                            phi_24749_ = _e9094;
                            phi_24748_ = (_e1984 + 1i);
                            let _e9098 = local_84;
                            phi_24758_ = _e9098;
                        }
                    }
                    let _e2057 = local_51;
                    if (_e2057 > 0f) {
                        let _e2060 = local_52;
                        let _e2063 = local_53;
                        phi_24752_ = (_e2063 / (255f * _e2060));
                    } else {
                        let _e2066 = local_54;
                        phi_24752_ = (_e2066 * 0.003921569f);
                    }
                    let _e2069 = phi_24752_;
                    phi_24771_ = mix(1f, _e2069, _e1946);
                    break;
                }
            }
            let _e2072 = phi_24771_;
            phi_25575_ = (_e1942 * _e2072);
        }
        let _e2075 = phi_25575_;
        phi_25574_ = _e2075;
        phi_25522_ = (_e913 * _e1940);
    }
    let _e2078 = phi_25574_;
    let _e2080 = phi_25522_;
    let _e2082 = global.member_5;
    let _e2086 = global.member_4[3u];
    let _e2087 = (_e2082.xyz * _e2086);
    let _e2088 = (_e918 > 0.5f);
    if _e2088 {
        phi_25211_ = 1f;
    } else {
        let _e2091 = global_10.member_4[3u];
        if _e314 {
            phi_25104_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e2096 = textureSampleGrad(global_24, global_7, _e462, _e460.xy, _e460.zw);
                phi_25104_ = (_e2096 * _e464.x);
            }
            let _e2099 = phi_25104_;
            phi_25208_ = _e2099;
            if (_e464.y > 0f) {
                let _e2104 = textureSampleGrad(global_24, global_7, _e458, _e456.xy, _e456.zw);
                phi_25208_ = (_e2099 + (_e2104 * _e464.y));
            }
            let _e2108 = phi_25208_;
            phi_25209_ = _e2108;
            if (_e464.z > 0f) {
                let _e2113 = textureSampleGrad(global_24, global_7, _e454, _e452.xy, _e452.zw);
                phi_25209_ = (_e2108 + (_e2113 * _e464.z));
            }
            let _e2117 = phi_25209_;
            phi_25210_ = _e2117;
        } else {
            let _e2118 = textureSample(global_24, global_7, _e310);
            phi_25210_ = _e2118;
        }
        let _e2120 = phi_25210_;
        phi_25211_ = (1f + (_e2091 * (_e2120.x - 1f)));
    }
    let _e2126 = phi_25211_;
    phi_25318_ = _e2126;
    if _e919 {
        let _e2129 = global_10.member_4[3u];
        if _e314 {
            phi_25236_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e2134 = textureSampleGrad(global_31, global_7, _e462, _e460.xy, _e460.zw);
                phi_25236_ = (_e2134 * _e464.x);
            }
            let _e2137 = phi_25236_;
            phi_25248_ = _e2137;
            if (_e464.y > 0f) {
                let _e2142 = textureSampleGrad(global_31, global_7, _e458, _e456.xy, _e456.zw);
                phi_25248_ = (_e2137 + (_e2142 * _e464.y));
            }
            let _e2146 = phi_25248_;
            phi_25249_ = _e2146;
            if (_e464.z > 0f) {
                let _e2151 = textureSampleGrad(global_31, global_7, _e454, _e452.xy, _e452.zw);
                phi_25249_ = (_e2146 + (_e2151 * _e464.z));
            }
            let _e2155 = phi_25249_;
            phi_25250_ = _e2155;
        } else {
            let _e2156 = textureSample(global_31, global_7, _e310);
            phi_25250_ = _e2156;
        }
        let _e2158 = phi_25250_;
        phi_25318_ = ((1f + (_e2129 * (_e2158.x - 1f))) * _e962.w);
    }
    let _e2166 = phi_25318_;
    let _e2168 = global_12[3u];
    let _e2169 = abs(_e2168);
    phi_25677_ = _e2166;
    if (_e2169 > 0f) {
        phi_25677_ = (_e2166 * min(_e2169, 1f));
    }
    let _e2174 = phi_25677_;
    if !(_e1270) {
        let _e2176 = dot(_e1285, _e1289);
        let _e2183 = global_10.member_1[3u];
        let _e2187 = global_10.member_1[2u];
        let _e2194 = global.member_29[0u];
        let _e2195 = (_e2194 > 0.5f);
        if _e2195 {
            let _e2197 = global.member_29;
            let _e2204 = ((_e2197.z * _e1285.x) - (_e2197.w * _e1285.z));
            let _e2208 = ((_e2197.w * _e1285.x) + (_e2197.z * _e1285.z));
            let _e2212 = (1.092548f * _e2204);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1285.y), (0.488603f * _e2208), (0.488603f * _e2204), (_e2212 * _e1285.y), ((1.092548f * _e1285.y) * _e2208), (0.315392f * (((3f * _e2208) * _e2208) - 1f)), (_e2212 * _e2208), (0.546274f * ((_e2204 * _e2204) - (_e1285.y * _e1285.y))));
            phi_26234_ = vec3<f32>(0f, 0f, 0f);
            phi_26233_ = 0i;
            loop {
                let _e2227 = phi_26234_;
                let _e2229 = phi_26233_;
                local_55 = _e2227;
                if (_e2229 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2233 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2229, 0i)), 0i);
                    let _e2236 = local_21[_e2229];
                    phi_26234_ = (_e2227 + (_e2233.xyz * _e2236));
                    phi_26233_ = (_e2229 + 1i);
                }
            }
            let _e2241 = local_55;
            let _e2245 = global.member_29[1u];
            phi_26235_ = (max(_e2241, vec3<f32>(0f, 0f, 0f)) * _e2245);
        } else {
            let _e2248 = global.member_9;
            let _e2251 = global.member_8;
            let _e2260 = global.member_8[3u];
            phi_26235_ = (mix(_e2248.xyz, _e2251.xyz, vec3(((_e1285.y * 0.5f) + 0.5f))) * _e2260);
        }
        let _e2263 = phi_26235_;
        let _e2269 = ((_e2080 * ((_e2263 * _e2174) + ((_e2087 * max(_e2176, 0f)) * _e2078))) + ((_e2087 * ((pow(max(dot(_e1285, _e1297), 0f), _e2183) * _e2187) * step(0f, _e2176))) * _e2078));
        let _e2272 = global.member_34[1u];
        phi_26262_ = _e2269;
        if (_e2272 > 0.5f) {
            if _e2195 {
                let _e2275 = global.member_29;
                let _e2282 = ((_e2275.z * _e1285.x) - (_e2275.w * _e1285.z));
                let _e2286 = ((_e2275.w * _e1285.x) + (_e2275.z * _e1285.z));
                let _e2290 = (1.092548f * _e2282);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1285.y), (0.488603f * _e2286), (0.488603f * _e2282), (_e2290 * _e1285.y), ((1.092548f * _e1285.y) * _e2286), (0.315392f * (((3f * _e2286) * _e2286) - 1f)), (_e2290 * _e2286), (0.546274f * ((_e2282 * _e2282) - (_e1285.y * _e1285.y))));
                phi_26245_ = vec3<f32>(0f, 0f, 0f);
                phi_26244_ = 0i;
                loop {
                    let _e2305 = phi_26245_;
                    let _e2307 = phi_26244_;
                    local_56 = _e2305;
                    if (_e2307 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2311 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2307, 0i)), 0i);
                        let _e2314 = local_20[_e2307];
                        phi_26245_ = (_e2305 + (_e2311.xyz * _e2314));
                        phi_26244_ = (_e2307 + 1i);
                    }
                }
                let _e2319 = local_56;
                let _e2323 = global.member_29[1u];
                phi_26246_ = (max(_e2319, vec3<f32>(0f, 0f, 0f)) * _e2323);
            } else {
                let _e2326 = global.member_9;
                let _e2329 = global.member_8;
                let _e2338 = global.member_8[3u];
                phi_26246_ = (mix(_e2326.xyz, _e2329.xyz, vec3(((_e1285.y * 0.5f) + 0.5f))) * _e2338);
            }
            let _e2341 = phi_26246_;
            let _e2345 = global.member_34[0u];
            phi_26252_ = _e2341;
            phi_26251_ = 0i;
            loop {
                let _e2348 = phi_26252_;
                let _e2350 = phi_26251_;
                local_57 = _e2348;
                if (_e2350 < i32(_e2272)) {
                    let _e2353 = (8i * (i32(_e2345) + _e2350));
                    let _e2357 = global_5.member[(_e2353 + 3i)];
                    let _e2358 = bitcast<vec4<f32>>(_e2357);
                    let _e2361 = global_5.member[_e2353];
                    let _e2362 = bitcast<vec4<f32>>(_e2361);
                    let _e2366 = global_5.member[(_e2353 + 1i)];
                    let _e2367 = bitcast<vec4<f32>>(_e2366);
                    let _e2371 = global_5.member[(_e2353 + 2i)];
                    let _e2372 = bitcast<vec4<f32>>(_e2371);
                    let _e2373 = _e2362.xyz;
                    let _e2377 = _e2367.xyz;
                    let _e2381 = _e2372.xyz;
                    let _e2385 = vec3<f32>((dot(_e2373, _e1293) + _e2362.w), (dot(_e2377, _e1293) + _e2367.w), (dot(_e2381, _e1293) + _e2372.w));
                    let _e2386 = _e2358.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2390 = (_e2386 - abs(_e2385));
                            let _e2395 = min(_e2390.x, min(_e2390.y, _e2390.z));
                            if (_e2395 <= 0f) {
                                phi_26551_ = 0f;
                                break;
                            }
                            if (_e2358.w <= 0f) {
                                phi_26551_ = 1f;
                                break;
                            }
                            let _e2399 = min((_e2395 / _e2358.w), 1f);
                            phi_26551_ = ((_e2399 * _e2399) * (3f - (2f * _e2399)));
                            break;
                        }
                    }
                    let _e2405 = phi_26551_;
                    if (_e2405 <= 0f) {
                        phi_26601_ = _e2348;
                        continue;
                    }
                    let _e2410 = global_5.member[(_e2353 + 4i)];
                    let _e2412 = bitcast<vec4<f32>>(_e2410).xyz;
                    let _e2416 = global_5.member[(_e2353 + 5i)];
                    let _e2417 = bitcast<vec4<f32>>(_e2416);
                    let _e2422 = global_5.member[(_e2353 + 6i)][0u];
                    let _e2423 = bitcast<i32>(_e2422);
                    let _e2424 = dot(_e2373, _e1285);
                    let _e2425 = dot(_e2377, _e1285);
                    let _e2426 = dot(_e2381, _e1285);
                    let _e2427 = vec3<f32>(_e2424, _e2425, _e2426);
                    let _e2433 = ((_e1293 + (_e1285 * _e2417.x)) + (_e1295 * _e2417.y));
                    let _e2448 = clamp(((((vec3<f32>((dot(_e2373, _e2433) + _e2362.w), (dot(_e2377, _e2433) + _e2367.w), (dot(_e2381, _e2433) + _e2372.w)) + _e2386) / max((_e2386 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2412) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2412 - vec3<f32>(1f, 1f, 1f)));
                    let _e2449 = vec3<i32>(_e2412);
                    let _e2453 = min(vec3<i32>(_e2448), max((_e2449 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2455 = (_e2448 - vec3<f32>(_e2453));
                    let _e2456 = (0.488603f * _e2425);
                    let _e2457 = (0.488603f * _e2426);
                    let _e2458 = (0.488603f * _e2424);
                    let _e2459 = (1.092548f * _e2424);
                    let _e2460 = (_e2459 * _e2425);
                    let _e2462 = ((1.092548f * _e2425) * _e2426);
                    let _e2466 = (0.315392f * (((3f * _e2426) * _e2426) - 1f));
                    let _e2467 = (_e2459 * _e2426);
                    let _e2471 = (0.546274f * ((_e2424 * _e2424) - (_e2425 * _e2425)));
                    let _e2472 = (_e2449 - vec3<i32>(1i, 1i, 1i));
                    let _e2473 = min(_e2453, _e2472);
                    let _e2484 = (_e2423 + ((_e2473.x + (_e2449.x * (_e2473.y + (_e2449.y * _e2473.z)))) * 4i));
                    let _e2485 = (vec3<f32>(1f, 1f, 1f) - _e2455);
                    let _e2492 = ((((((vec3<f32>(_e2473) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2412) * _e2386) * 2f) - _e2386) - _e2385);
                    let _e2498 = (dot((_e2492 * inverseSqrt(max(dot(_e2492, _e2492), 0.0000000001f))), _e2427) + 1f);
                    let _e2501 = (_e2485.x * _e2485.y);
                    let _e2508 = (_e2484 + 3i);
                    let _e2512 = global_5.member[_e2508][1u];
                    let _e2517 = (((_e2501 * _e2485.z) * ((0.25f * (_e2498 * _e2498)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2512).y > 0.5f)));
                    let _e2520 = global_5.member[_e2484];
                    let _e2524 = global_5.member[(_e2484 + 1i)];
                    let _e2528 = global_5.member[(_e2484 + 2i)];
                    let _e2531 = global_5.member[_e2508];
                    let _e2533 = unpack2x16float(_e2520.x);
                    let _e2535 = unpack2x16float(_e2520.y);
                    let _e2537 = unpack2x16float(_e2520.z);
                    let _e2539 = unpack2x16float(_e2520.w);
                    let _e2541 = unpack2x16float(_e2524.x);
                    let _e2543 = unpack2x16float(_e2524.y);
                    let _e2545 = unpack2x16float(_e2524.z);
                    let _e2547 = unpack2x16float(_e2524.w);
                    let _e2549 = unpack2x16float(_e2528.x);
                    let _e2551 = unpack2x16float(_e2528.y);
                    let _e2553 = unpack2x16float(_e2528.z);
                    let _e2555 = unpack2x16float(_e2528.w);
                    let _e2557 = unpack2x16float(_e2531.x);
                    let _e2613 = ((((((((((vec3<f32>(_e2533.x, _e2533.y, _e2535.x) * 0.282095f) + (vec3<f32>(_e2535.y, _e2537.x, _e2537.y) * _e2456)) + (vec3<f32>(_e2539.x, _e2539.y, _e2541.x) * _e2457)) + (vec3<f32>(_e2541.y, _e2543.x, _e2543.y) * _e2458)) + (vec3<f32>(_e2545.x, _e2545.y, _e2547.x) * _e2460)) + (vec3<f32>(_e2547.y, _e2549.x, _e2549.y) * _e2462)) + (vec3<f32>(_e2551.x, _e2551.y, _e2553.x) * _e2466)) + (vec3<f32>(_e2553.y, _e2555.x, _e2555.y) * _e2467)) + (vec3<f32>(_e2557.x, _e2557.y, unpack2x16float(_e2531.y).x) * _e2471)) * _e2517);
                    let _e2619 = min((_e2453 + vec3<i32>(1i, 0i, 0i)), _e2472);
                    let _e2628 = (_e2423 + ((_e2619.x + (_e2449.x * (_e2619.y + (_e2449.y * _e2619.z)))) * 4i));
                    let _e2635 = ((((((vec3<f32>(_e2619) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2412) * _e2386) * 2f) - _e2386) - _e2385);
                    let _e2641 = (dot((_e2635 * inverseSqrt(max(dot(_e2635, _e2635), 0.0000000001f))), _e2427) + 1f);
                    let _e2643 = (_e2455.x * _e2485.y);
                    let _e2649 = (_e2628 + 3i);
                    let _e2653 = global_5.member[_e2649][1u];
                    let _e2658 = (((_e2643 * _e2485.z) * ((0.25f * (_e2641 * _e2641)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2653).y > 0.5f)));
                    let _e2661 = global_5.member[_e2628];
                    let _e2665 = global_5.member[(_e2628 + 1i)];
                    let _e2669 = global_5.member[(_e2628 + 2i)];
                    let _e2672 = global_5.member[_e2649];
                    let _e2674 = unpack2x16float(_e2661.x);
                    let _e2676 = unpack2x16float(_e2661.y);
                    let _e2678 = unpack2x16float(_e2661.z);
                    let _e2680 = unpack2x16float(_e2661.w);
                    let _e2682 = unpack2x16float(_e2665.x);
                    let _e2684 = unpack2x16float(_e2665.y);
                    let _e2686 = unpack2x16float(_e2665.z);
                    let _e2688 = unpack2x16float(_e2665.w);
                    let _e2690 = unpack2x16float(_e2669.x);
                    let _e2692 = unpack2x16float(_e2669.y);
                    let _e2694 = unpack2x16float(_e2669.z);
                    let _e2696 = unpack2x16float(_e2669.w);
                    let _e2698 = unpack2x16float(_e2672.x);
                    let _e2754 = ((((((((((vec3<f32>(_e2674.x, _e2674.y, _e2676.x) * 0.282095f) + (vec3<f32>(_e2676.y, _e2678.x, _e2678.y) * _e2456)) + (vec3<f32>(_e2680.x, _e2680.y, _e2682.x) * _e2457)) + (vec3<f32>(_e2682.y, _e2684.x, _e2684.y) * _e2458)) + (vec3<f32>(_e2686.x, _e2686.y, _e2688.x) * _e2460)) + (vec3<f32>(_e2688.y, _e2690.x, _e2690.y) * _e2462)) + (vec3<f32>(_e2692.x, _e2692.y, _e2694.x) * _e2466)) + (vec3<f32>(_e2694.y, _e2696.x, _e2696.y) * _e2467)) + (vec3<f32>(_e2698.x, _e2698.y, unpack2x16float(_e2672.y).x) * _e2471)) * _e2658);
                    let _e2761 = min((_e2453 + vec3<i32>(0i, 1i, 0i)), _e2472);
                    let _e2770 = (_e2423 + ((_e2761.x + (_e2449.x * (_e2761.y + (_e2449.y * _e2761.z)))) * 4i));
                    let _e2777 = ((((((vec3<f32>(_e2761) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2412) * _e2386) * 2f) - _e2386) - _e2385);
                    let _e2783 = (dot((_e2777 * inverseSqrt(max(dot(_e2777, _e2777), 0.0000000001f))), _e2427) + 1f);
                    let _e2785 = (_e2485.x * _e2455.y);
                    let _e2791 = (_e2770 + 3i);
                    let _e2795 = global_5.member[_e2791][1u];
                    let _e2800 = (((_e2785 * _e2485.z) * ((0.25f * (_e2783 * _e2783)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2795).y > 0.5f)));
                    let _e2803 = global_5.member[_e2770];
                    let _e2807 = global_5.member[(_e2770 + 1i)];
                    let _e2811 = global_5.member[(_e2770 + 2i)];
                    let _e2814 = global_5.member[_e2791];
                    let _e2816 = unpack2x16float(_e2803.x);
                    let _e2818 = unpack2x16float(_e2803.y);
                    let _e2820 = unpack2x16float(_e2803.z);
                    let _e2822 = unpack2x16float(_e2803.w);
                    let _e2824 = unpack2x16float(_e2807.x);
                    let _e2826 = unpack2x16float(_e2807.y);
                    let _e2828 = unpack2x16float(_e2807.z);
                    let _e2830 = unpack2x16float(_e2807.w);
                    let _e2832 = unpack2x16float(_e2811.x);
                    let _e2834 = unpack2x16float(_e2811.y);
                    let _e2836 = unpack2x16float(_e2811.z);
                    let _e2838 = unpack2x16float(_e2811.w);
                    let _e2840 = unpack2x16float(_e2814.x);
                    let _e2896 = ((((((((((vec3<f32>(_e2816.x, _e2816.y, _e2818.x) * 0.282095f) + (vec3<f32>(_e2818.y, _e2820.x, _e2820.y) * _e2456)) + (vec3<f32>(_e2822.x, _e2822.y, _e2824.x) * _e2457)) + (vec3<f32>(_e2824.y, _e2826.x, _e2826.y) * _e2458)) + (vec3<f32>(_e2828.x, _e2828.y, _e2830.x) * _e2460)) + (vec3<f32>(_e2830.y, _e2832.x, _e2832.y) * _e2462)) + (vec3<f32>(_e2834.x, _e2834.y, _e2836.x) * _e2466)) + (vec3<f32>(_e2836.y, _e2838.x, _e2838.y) * _e2467)) + (vec3<f32>(_e2840.x, _e2840.y, unpack2x16float(_e2814.y).x) * _e2471)) * _e2800);
                    let _e2903 = min((_e2453 + vec3<i32>(1i, 1i, 0i)), _e2472);
                    let _e2912 = (_e2423 + ((_e2903.x + (_e2449.x * (_e2903.y + (_e2449.y * _e2903.z)))) * 4i));
                    let _e2919 = ((((((vec3<f32>(_e2903) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2412) * _e2386) * 2f) - _e2386) - _e2385);
                    let _e2925 = (dot((_e2919 * inverseSqrt(max(dot(_e2919, _e2919), 0.0000000001f))), _e2427) + 1f);
                    let _e2926 = (_e2455.x * _e2455.y);
                    let _e2932 = (_e2912 + 3i);
                    let _e2936 = global_5.member[_e2932][1u];
                    let _e2941 = (((_e2926 * _e2485.z) * ((0.25f * (_e2925 * _e2925)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2936).y > 0.5f)));
                    let _e2944 = global_5.member[_e2912];
                    let _e2948 = global_5.member[(_e2912 + 1i)];
                    let _e2952 = global_5.member[(_e2912 + 2i)];
                    let _e2955 = global_5.member[_e2932];
                    let _e2957 = unpack2x16float(_e2944.x);
                    let _e2959 = unpack2x16float(_e2944.y);
                    let _e2961 = unpack2x16float(_e2944.z);
                    let _e2963 = unpack2x16float(_e2944.w);
                    let _e2965 = unpack2x16float(_e2948.x);
                    let _e2967 = unpack2x16float(_e2948.y);
                    let _e2969 = unpack2x16float(_e2948.z);
                    let _e2971 = unpack2x16float(_e2948.w);
                    let _e2973 = unpack2x16float(_e2952.x);
                    let _e2975 = unpack2x16float(_e2952.y);
                    let _e2977 = unpack2x16float(_e2952.z);
                    let _e2979 = unpack2x16float(_e2952.w);
                    let _e2981 = unpack2x16float(_e2955.x);
                    let _e3037 = ((((((((((vec3<f32>(_e2957.x, _e2957.y, _e2959.x) * 0.282095f) + (vec3<f32>(_e2959.y, _e2961.x, _e2961.y) * _e2456)) + (vec3<f32>(_e2963.x, _e2963.y, _e2965.x) * _e2457)) + (vec3<f32>(_e2965.y, _e2967.x, _e2967.y) * _e2458)) + (vec3<f32>(_e2969.x, _e2969.y, _e2971.x) * _e2460)) + (vec3<f32>(_e2971.y, _e2973.x, _e2973.y) * _e2462)) + (vec3<f32>(_e2975.x, _e2975.y, _e2977.x) * _e2466)) + (vec3<f32>(_e2977.y, _e2979.x, _e2979.y) * _e2467)) + (vec3<f32>(_e2981.x, _e2981.y, unpack2x16float(_e2955.y).x) * _e2471)) * _e2941);
                    let _e3044 = min((_e2453 + vec3<i32>(0i, 0i, 1i)), _e2472);
                    let _e3053 = (_e2423 + ((_e3044.x + (_e2449.x * (_e3044.y + (_e2449.y * _e3044.z)))) * 4i));
                    let _e3060 = ((((((vec3<f32>(_e3044) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2412) * _e2386) * 2f) - _e2386) - _e2385);
                    let _e3066 = (dot((_e3060 * inverseSqrt(max(dot(_e3060, _e3060), 0.0000000001f))), _e2427) + 1f);
                    let _e3073 = (_e3053 + 3i);
                    let _e3077 = global_5.member[_e3073][1u];
                    let _e3082 = (((_e2501 * _e2455.z) * ((0.25f * (_e3066 * _e3066)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3077).y > 0.5f)));
                    let _e3085 = global_5.member[_e3053];
                    let _e3089 = global_5.member[(_e3053 + 1i)];
                    let _e3093 = global_5.member[(_e3053 + 2i)];
                    let _e3096 = global_5.member[_e3073];
                    let _e3098 = unpack2x16float(_e3085.x);
                    let _e3100 = unpack2x16float(_e3085.y);
                    let _e3102 = unpack2x16float(_e3085.z);
                    let _e3104 = unpack2x16float(_e3085.w);
                    let _e3106 = unpack2x16float(_e3089.x);
                    let _e3108 = unpack2x16float(_e3089.y);
                    let _e3110 = unpack2x16float(_e3089.z);
                    let _e3112 = unpack2x16float(_e3089.w);
                    let _e3114 = unpack2x16float(_e3093.x);
                    let _e3116 = unpack2x16float(_e3093.y);
                    let _e3118 = unpack2x16float(_e3093.z);
                    let _e3120 = unpack2x16float(_e3093.w);
                    let _e3122 = unpack2x16float(_e3096.x);
                    let _e3178 = ((((((((((vec3<f32>(_e3098.x, _e3098.y, _e3100.x) * 0.282095f) + (vec3<f32>(_e3100.y, _e3102.x, _e3102.y) * _e2456)) + (vec3<f32>(_e3104.x, _e3104.y, _e3106.x) * _e2457)) + (vec3<f32>(_e3106.y, _e3108.x, _e3108.y) * _e2458)) + (vec3<f32>(_e3110.x, _e3110.y, _e3112.x) * _e2460)) + (vec3<f32>(_e3112.y, _e3114.x, _e3114.y) * _e2462)) + (vec3<f32>(_e3116.x, _e3116.y, _e3118.x) * _e2466)) + (vec3<f32>(_e3118.y, _e3120.x, _e3120.y) * _e2467)) + (vec3<f32>(_e3122.x, _e3122.y, unpack2x16float(_e3096.y).x) * _e2471)) * _e3082);
                    let _e3185 = min((_e2453 + vec3<i32>(1i, 0i, 1i)), _e2472);
                    let _e3194 = (_e2423 + ((_e3185.x + (_e2449.x * (_e3185.y + (_e2449.y * _e3185.z)))) * 4i));
                    let _e3201 = ((((((vec3<f32>(_e3185) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2412) * _e2386) * 2f) - _e2386) - _e2385);
                    let _e3207 = (dot((_e3201 * inverseSqrt(max(dot(_e3201, _e3201), 0.0000000001f))), _e2427) + 1f);
                    let _e3213 = (_e3194 + 3i);
                    let _e3217 = global_5.member[_e3213][1u];
                    let _e3222 = (((_e2643 * _e2455.z) * ((0.25f * (_e3207 * _e3207)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3217).y > 0.5f)));
                    let _e3225 = global_5.member[_e3194];
                    let _e3229 = global_5.member[(_e3194 + 1i)];
                    let _e3233 = global_5.member[(_e3194 + 2i)];
                    let _e3236 = global_5.member[_e3213];
                    let _e3238 = unpack2x16float(_e3225.x);
                    let _e3240 = unpack2x16float(_e3225.y);
                    let _e3242 = unpack2x16float(_e3225.z);
                    let _e3244 = unpack2x16float(_e3225.w);
                    let _e3246 = unpack2x16float(_e3229.x);
                    let _e3248 = unpack2x16float(_e3229.y);
                    let _e3250 = unpack2x16float(_e3229.z);
                    let _e3252 = unpack2x16float(_e3229.w);
                    let _e3254 = unpack2x16float(_e3233.x);
                    let _e3256 = unpack2x16float(_e3233.y);
                    let _e3258 = unpack2x16float(_e3233.z);
                    let _e3260 = unpack2x16float(_e3233.w);
                    let _e3262 = unpack2x16float(_e3236.x);
                    let _e3318 = ((((((((((vec3<f32>(_e3238.x, _e3238.y, _e3240.x) * 0.282095f) + (vec3<f32>(_e3240.y, _e3242.x, _e3242.y) * _e2456)) + (vec3<f32>(_e3244.x, _e3244.y, _e3246.x) * _e2457)) + (vec3<f32>(_e3246.y, _e3248.x, _e3248.y) * _e2458)) + (vec3<f32>(_e3250.x, _e3250.y, _e3252.x) * _e2460)) + (vec3<f32>(_e3252.y, _e3254.x, _e3254.y) * _e2462)) + (vec3<f32>(_e3256.x, _e3256.y, _e3258.x) * _e2466)) + (vec3<f32>(_e3258.y, _e3260.x, _e3260.y) * _e2467)) + (vec3<f32>(_e3262.x, _e3262.y, unpack2x16float(_e3236.y).x) * _e2471)) * _e3222);
                    let _e3325 = min((_e2453 + vec3<i32>(0i, 1i, 1i)), _e2472);
                    let _e3334 = (_e2423 + ((_e3325.x + (_e2449.x * (_e3325.y + (_e2449.y * _e3325.z)))) * 4i));
                    let _e3341 = ((((((vec3<f32>(_e3325) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2412) * _e2386) * 2f) - _e2386) - _e2385);
                    let _e3347 = (dot((_e3341 * inverseSqrt(max(dot(_e3341, _e3341), 0.0000000001f))), _e2427) + 1f);
                    let _e3353 = (_e3334 + 3i);
                    let _e3357 = global_5.member[_e3353][1u];
                    let _e3362 = (((_e2785 * _e2455.z) * ((0.25f * (_e3347 * _e3347)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3357).y > 0.5f)));
                    let _e3365 = global_5.member[_e3334];
                    let _e3369 = global_5.member[(_e3334 + 1i)];
                    let _e3373 = global_5.member[(_e3334 + 2i)];
                    let _e3376 = global_5.member[_e3353];
                    let _e3378 = unpack2x16float(_e3365.x);
                    let _e3380 = unpack2x16float(_e3365.y);
                    let _e3382 = unpack2x16float(_e3365.z);
                    let _e3384 = unpack2x16float(_e3365.w);
                    let _e3386 = unpack2x16float(_e3369.x);
                    let _e3388 = unpack2x16float(_e3369.y);
                    let _e3390 = unpack2x16float(_e3369.z);
                    let _e3392 = unpack2x16float(_e3369.w);
                    let _e3394 = unpack2x16float(_e3373.x);
                    let _e3396 = unpack2x16float(_e3373.y);
                    let _e3398 = unpack2x16float(_e3373.z);
                    let _e3400 = unpack2x16float(_e3373.w);
                    let _e3402 = unpack2x16float(_e3376.x);
                    let _e3458 = ((((((((((vec3<f32>(_e3378.x, _e3378.y, _e3380.x) * 0.282095f) + (vec3<f32>(_e3380.y, _e3382.x, _e3382.y) * _e2456)) + (vec3<f32>(_e3384.x, _e3384.y, _e3386.x) * _e2457)) + (vec3<f32>(_e3386.y, _e3388.x, _e3388.y) * _e2458)) + (vec3<f32>(_e3390.x, _e3390.y, _e3392.x) * _e2460)) + (vec3<f32>(_e3392.y, _e3394.x, _e3394.y) * _e2462)) + (vec3<f32>(_e3396.x, _e3396.y, _e3398.x) * _e2466)) + (vec3<f32>(_e3398.y, _e3400.x, _e3400.y) * _e2467)) + (vec3<f32>(_e3402.x, _e3402.y, unpack2x16float(_e3376.y).x) * _e2471)) * _e3362);
                    let _e3465 = min((_e2453 + vec3<i32>(1i, 1i, 1i)), _e2472);
                    let _e3474 = (_e2423 + ((_e3465.x + (_e2449.x * (_e3465.y + (_e2449.y * _e3465.z)))) * 4i));
                    let _e3481 = ((((((vec3<f32>(_e3465) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2412) * _e2386) * 2f) - _e2386) - _e2385);
                    let _e3487 = (dot((_e3481 * inverseSqrt(max(dot(_e3481, _e3481), 0.0000000001f))), _e2427) + 1f);
                    let _e3493 = (_e3474 + 3i);
                    let _e3497 = global_5.member[_e3493][1u];
                    let _e3502 = (((_e2926 * _e2455.z) * ((0.25f * (_e3487 * _e3487)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3497).y > 0.5f)));
                    let _e3505 = global_5.member[_e3474];
                    let _e3509 = global_5.member[(_e3474 + 1i)];
                    let _e3513 = global_5.member[(_e3474 + 2i)];
                    let _e3516 = global_5.member[_e3493];
                    let _e3518 = unpack2x16float(_e3505.x);
                    let _e3520 = unpack2x16float(_e3505.y);
                    let _e3522 = unpack2x16float(_e3505.z);
                    let _e3524 = unpack2x16float(_e3505.w);
                    let _e3526 = unpack2x16float(_e3509.x);
                    let _e3528 = unpack2x16float(_e3509.y);
                    let _e3530 = unpack2x16float(_e3509.z);
                    let _e3532 = unpack2x16float(_e3509.w);
                    let _e3534 = unpack2x16float(_e3513.x);
                    let _e3536 = unpack2x16float(_e3513.y);
                    let _e3538 = unpack2x16float(_e3513.z);
                    let _e3540 = unpack2x16float(_e3513.w);
                    let _e3542 = unpack2x16float(_e3516.x);
                    let _e3598 = ((((((((((vec3<f32>(_e3518.x, _e3518.y, _e3520.x) * 0.282095f) + (vec3<f32>(_e3520.y, _e3522.x, _e3522.y) * _e2456)) + (vec3<f32>(_e3524.x, _e3524.y, _e3526.x) * _e2457)) + (vec3<f32>(_e3526.y, _e3528.x, _e3528.y) * _e2458)) + (vec3<f32>(_e3530.x, _e3530.y, _e3532.x) * _e2460)) + (vec3<f32>(_e3532.y, _e3534.x, _e3534.y) * _e2462)) + (vec3<f32>(_e3536.x, _e3536.y, _e3538.x) * _e2466)) + (vec3<f32>(_e3538.y, _e3540.x, _e3540.y) * _e2467)) + (vec3<f32>(_e3542.x, _e3542.y, unpack2x16float(_e3516.y).x) * _e2471)) * _e3502);
                    let _e3603 = (((((((vec4<f32>(_e2613.x, _e2613.y, _e2613.z, _e2517) + vec4<f32>(_e2754.x, _e2754.y, _e2754.z, _e2658)) + vec4<f32>(_e2896.x, _e2896.y, _e2896.z, _e2800)) + vec4<f32>(_e3037.x, _e3037.y, _e3037.z, _e2941)) + vec4<f32>(_e3178.x, _e3178.y, _e3178.z, _e3082)) + vec4<f32>(_e3318.x, _e3318.y, _e3318.z, _e3222)) + vec4<f32>(_e3458.x, _e3458.y, _e3458.z, _e3362)) + vec4<f32>(_e3598.x, _e3598.y, _e3598.z, _e3502));
                    phi_26602_ = _e2348;
                    if (_e3603.w > 0.00001f) {
                        phi_26602_ = mix(_e2348, ((max(_e3603.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3603.w)) * _e2417.z), vec3(_e2405));
                    }
                    let _e3615 = phi_26602_;
                    phi_26601_ = _e3615;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3617 = phi_26601_;
                    phi_26252_ = _e3617;
                    phi_26251_ = (_e2350 + 1i);
                }
            }
            let _e3620 = local_57;
            phi_26262_ = (_e2269 + ((_e2080 * (_e3620 - _e2341)) * _e2174));
        }
        let _e3626 = phi_26262_;
        let _e3629 = global.member_13[3u];
        phi_26261_ = _e3626;
        if (_e3629 > 0.5f) {
            let _e3632 = global.member_11;
            let _e3637 = global.member_11[3u];
            let _e3639 = global_3;
            let _e3640 = _e3639.xy;
            let _e3642 = global.member_12;
            let _e3647 = global.member_13;
            let _e3650 = clamp(floor((_e3640 * _e3642.xy)), vec2<f32>(0f, 0f), (_e3647.xy - vec2<f32>(1f, 1f)));
            let _e3655 = global.member_12[2u];
            let _e3659 = global.member_12[3u];
            let _e3664 = global.member_13[2u];
            let _e3669 = global.member_13[1u];
            let _e3675 = global.member_13[0u];
            let _e3679 = u32(((((clamp(floor(((log2(max((dot(_e3632.xyz, _e1293) + _e3637), 0.000001f)) * _e3655) + _e3659)), 0f, (_e3664 - 1f)) * _e3669) + _e3650.y) * _e3675) + _e3650.x));
            let _e3686 = global_22.member[(_e3679 >> bitcast<u32>(2i))][(_e3679 & 3u)];
            let _e3687 = (_e3686 & 65535u);
            phi_26263_ = _e3626;
            phi_26259_ = _e3687;
            loop {
                let _e3691 = phi_26263_;
                let _e3693 = phi_26259_;
                local_88 = _e3691;
                if (_e3693 < (_e3687 + (_e3686 >> bitcast<u32>(16i)))) {
                    let _e3696 = (_e3693 / 3u);
                    let _e3703 = global_23.member[(_e3696 >> bitcast<u32>(2i))][(_e3696 & 3u)];
                    let _e3709 = ((_e3703 >> bitcast<u32>(((_e3693 - (_e3696 * 3u)) * 10u))) & 1023u);
                    let _e3712 = global_18.member[_e3709];
                    let _e3714 = (_e3712.xyz - _e1293);
                    let _e3715 = dot(_e3714, _e3714);
                    let _e3717 = (_e3715 * _e3712.w);
                    let _e3720 = clamp((1f - (_e3717 * _e3717)), 0f, 1f);
                    let _e3723 = (_e3714 * inverseSqrt(max(_e3715, 0.00000001f)));
                    let _e3726 = global_20.member[_e3709];
                    let _e3729 = global_21.member[_e3709];
                    let _e3737 = clamp(((dot(-(_e3723), _e3729.xyz) * _e3726.w) + _e3729.w), 0f, 1f);
                    let _e3744 = (_e3726.xyz * ((((_e3720 * _e3720) * _e3737) * _e3737) / max(_e3715, 0.0001f)));
                    phi_26508_ = _e3744;
                    if _e1303 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3748 = global.member_21[2u];
                                let _e3749 = u32(_e3748);
                                if (_e3709 < _e3749) {
                                    let _e3753 = global.member_26[_e3709];
                                    let _e3756 = global.member_15[_e3709];
                                    let _e3765 = (_e3753.z * max((_e3756 * vec4<f32>(_e1293.x, _e1293.y, _e1293.z, 1f)).w, 0f));
                                    let _e3768 = global.member_25[0u];
                                    let _e3774 = global.member_25[1u];
                                    let _e3777 = ((_e1293 + (_e1300 * (_e3765 * _e3768))) + (_e3723 * (_e3765 * _e3774)));
                                    let _e3782 = (_e3756 * vec4<f32>(_e3777.x, _e3777.y, _e3777.z, 1f));
                                    if (_e3782.w <= 0f) {
                                        phi_26445_ = 1f;
                                        break;
                                    }
                                    let _e3787 = (_e3782.xyz / vec3(_e3782.w));
                                    let _e3789 = (_e3787.x < 0f);
                                    phi_12156_ = _e3789;
                                    if !(_e3789) {
                                        phi_12156_ = (_e3787.x > 1f);
                                    }
                                    let _e3793 = phi_12156_;
                                    phi_12163_ = _e3793;
                                    if !(_e3793) {
                                        phi_12163_ = (_e3787.y < 0f);
                                    }
                                    let _e3798 = phi_12163_;
                                    phi_12170_ = _e3798;
                                    if !(_e3798) {
                                        phi_12170_ = (_e3787.y > 1f);
                                    }
                                    let _e3803 = phi_12170_;
                                    phi_12177_ = _e3803;
                                    if !(_e3803) {
                                        phi_12177_ = (_e3787.z > 1f);
                                    }
                                    let _e3808 = phi_12177_;
                                    if _e3808 {
                                        phi_26445_ = 1f;
                                        break;
                                    }
                                    let _e3811 = _e3753.xy;
                                    let _e3813 = global.member_23;
                                    let _e3814 = _e3813.zw;
                                    let _e3817 = global.member_25[3u];
                                    let _e3819 = (_e3811 + (_e3787.xy * _e3814));
                                    let _e3821 = global.member_22;
                                    let _e3822 = _e3821.xy;
                                    let _e3823 = (_e3822 * 0.5f);
                                    let _e3824 = (_e3811 + _e3823);
                                    let _e3826 = ((_e3811 + _e3814) - _e3823);
                                    let _e3831 = vec4<f32>(_e3824.x, _e3824.y, _e3826.x, _e3826.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3835 = global.member_25[2u];
                                            let _e3836 = i32(_e3835);
                                            if (_e3836 > 0i) {
                                                let _e3841 = global.member_10[3u];
                                                let _e3849 = (fract((52.982918f * fract(dot((_e3640 + vec2((5.588238f * _e3841))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26444_ = vec2<f32>(cos(_e3849), sin(_e3849));
                                                phi_26442_ = 0f;
                                                phi_26441_ = 0f;
                                                phi_26440_ = 0i;
                                                loop {
                                                    let _e3856 = phi_26444_;
                                                    let _e3858 = phi_26442_;
                                                    let _e3860 = phi_26441_;
                                                    let _e3862 = phi_26440_;
                                                    local_58 = _e3860;
                                                    local_59 = _e3858;
                                                    if (_e3862 < _e3836) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3866 = ((f32(_e3862) + 0.5f) * (1f / f32(_e3836)));
                                                        let _e3870 = (1f - (0.5f * _e3866));
                                                        let _e3875 = clamp((_e3819 + ((_e3856 * sqrt(_e3866)) * (_e3822 * _e3817))), _e3831.xy, _e3831.zw);
                                                        let _e3880 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3875.x, _e3875.y, _e3787.z).xy, _e3787.z);
                                                        phi_26444_ = vec2<f32>(((_e3856.x * -0.7373688f) - (_e3856.y * 0.6754903f)), ((_e3856.x * 0.6754903f) + (_e3856.y * -0.7373688f)));
                                                        phi_26442_ = (_e3858 + _e3870);
                                                        phi_26441_ = (_e3860 + (_e3870 * _e3880));
                                                        phi_26440_ = (_e3862 + 1i);
                                                    }
                                                }
                                                let _e3895 = local_58;
                                                let _e3897 = local_59;
                                                phi_26443_ = (_e3895 / _e3897);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3902 = global.member_22[2u];
                                                    let _e3903 = i32(_e3902);
                                                    if (_e3903 <= 0i) {
                                                        let _e3907 = clamp(_e3819, _e3831.xy, _e3831.zw);
                                                        let _e3912 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3907.x, _e3907.y, _e3787.z).xy, _e3787.z);
                                                        phi_26439_ = _e3912;
                                                        break;
                                                    }
                                                    let _e3914 = ((_e3819 / _e3822) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3915 = floor(_e3914);
                                                    let _e3916 = (_e3914 - _e3915);
                                                    let _e3918 = (_e3903 == 1i);
                                                    if _e3918 {
                                                        let _e3919 = (_e3916 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3919);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3919);
                                                        let _e3925 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3916) / _e3925) - vec2<f32>(1f, 1f));
                                                        let _e3929 = local_16[1i];
                                                        local_17[1i] = ((_e3916 / _e3929) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3933 = (_e3916 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3933);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3933);
                                                        let _e3941 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3916 * 2f)) / _e3941) - vec2<f32>(2f, 2f));
                                                        let _e3946 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3916) / _e3946);
                                                        let _e3949 = local_16[2i];
                                                        local_17[2i] = ((_e3916 / _e3949) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3954 = select(3i, 2i, _e3918);
                                                    phi_26432_ = 0f;
                                                    phi_26429_ = 0i;
                                                    loop {
                                                        let _e3956 = phi_26432_;
                                                        let _e3958 = phi_26429_;
                                                        local_60 = _e3956;
                                                        if (_e3958 < _e3954) {
                                                            phi_26438_ = _e3956;
                                                            phi_26435_ = 0i;
                                                            loop {
                                                                let _e3961 = phi_26438_;
                                                                let _e3963 = phi_26435_;
                                                                local_86 = _e3961;
                                                                if (_e3963 < _e3954) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3967 = local_17[_e3963][0u];
                                                                    let _e3970 = local_17[_e3958][1u];
                                                                    let _e3976 = clamp((_e3822 * ((_e3915 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3967, _e3970))), _e3831.xy, _e3831.zw);
                                                                    let _e3979 = local_16[_e3963][0u];
                                                                    let _e3982 = local_16[_e3958][1u];
                                                                    let _e3988 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3976.x, _e3976.y, _e3787.z).xy, _e3787.z);
                                                                    phi_26438_ = (_e3961 + ((_e3979 * _e3982) * _e3988));
                                                                    phi_26435_ = (_e3963 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9163 = local_86;
                                                            phi_26432_ = _e9163;
                                                            phi_26429_ = (_e3958 + 1i);
                                                        }
                                                    }
                                                    let _e3994 = local_60;
                                                    phi_26439_ = (_e3994 * select(0.0069444445f, 0.0625f, _e3918));
                                                    break;
                                                }
                                            }
                                            let _e3997 = phi_26439_;
                                            phi_26443_ = _e3997;
                                            break;
                                        }
                                    }
                                    let _e3999 = phi_26443_;
                                    phi_26445_ = _e3999;
                                    break;
                                }
                                let _e4000 = (_e3709 - _e3749);
                                let _e4003 = global.member_21[3u];
                                if (_e4000 >= u32(_e4003)) {
                                    phi_26445_ = 1f;
                                    break;
                                }
                                let _e4008 = global.member_27[_e4000];
                                let _e4011 = global.member_28[_e4000];
                                let _e4013 = _e4008.xyz;
                                let _e4016 = (_e4008.w * length((_e1293 - _e4013)));
                                let _e4019 = global.member_25[0u];
                                let _e4025 = global.member_25[1u];
                                let _e4029 = (((_e1293 + (_e1300 * (_e4016 * _e4019))) + (_e3723 * (_e4016 * _e4025))) - _e4013);
                                let _e4030 = abs(_e4029);
                                let _e4033 = (_e4030.x >= _e4030.y);
                                phi_12249_ = _e4033;
                                if _e4033 {
                                    phi_12249_ = (_e4030.x >= _e4030.z);
                                }
                                let _e4037 = phi_12249_;
                                if _e4037 {
                                    phi_26411_ = select(1i, 0i, (_e4029.x > 0f));
                                    phi_26409_ = _e4030.x;
                                } else {
                                    let _e4042 = (_e4030.y >= _e4030.z);
                                    if _e4042 {
                                        phi_26412_ = select(3i, 2i, (_e4029.y > 0f));
                                    } else {
                                        phi_26412_ = select(5i, 4i, (_e4029.z > 0f));
                                    }
                                    let _e4050 = phi_26412_;
                                    phi_26411_ = _e4050;
                                    phi_26409_ = select(_e4030.z, _e4030.y, _e4042);
                                }
                                let _e4053 = phi_26411_;
                                let _e4055 = phi_26409_;
                                if (_e4055 <= 0f) {
                                    phi_26445_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4058 = local_18[_e4053];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4061 = local_19[_e4053];
                                let _e4066 = global.member_24[2u];
                                let _e4069 = (vec2<f32>(dot(_e4029, _e4058), dot(_e4029, _e4061)) / vec2((_e4055 * _e4066)));
                                let _e4073 = (_e4011.z + (_e4011.w / _e4055));
                                if (_e4073 > 1f) {
                                    phi_26445_ = 1f;
                                    break;
                                }
                                let _e4088 = global.member_24;
                                let _e4089 = _e4088.xy;
                                let _e4091 = (_e4011.xy + (vec2<f32>(f32((_e4053 - (i32(floor((f32(_e4053) / f32(3i)))) * 3i))), f32((_e4053 / 3i))) * _e4089));
                                let _e4101 = global.member_25[3u];
                                let _e4103 = (_e4091 + (vec2<f32>((0.5f + (0.5f * _e4069.x)), (0.5f - (0.5f * _e4069.y))) * _e4089));
                                let _e4105 = global.member_22;
                                let _e4106 = _e4105.xy;
                                let _e4107 = (_e4106 * 0.5f);
                                let _e4108 = (_e4091 + _e4107);
                                let _e4110 = ((_e4091 + _e4089) - _e4107);
                                let _e4115 = vec4<f32>(_e4108.x, _e4108.y, _e4110.x, _e4110.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4119 = global.member_25[2u];
                                        let _e4120 = i32(_e4119);
                                        if (_e4120 > 0i) {
                                            let _e4125 = global.member_10[3u];
                                            let _e4133 = (fract((52.982918f * fract(dot((_e3640 + vec2((5.588238f * _e4125))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26428_ = vec2<f32>(cos(_e4133), sin(_e4133));
                                            phi_26426_ = 0f;
                                            phi_26425_ = 0f;
                                            phi_26424_ = 0i;
                                            loop {
                                                let _e4140 = phi_26428_;
                                                let _e4142 = phi_26426_;
                                                let _e4144 = phi_26425_;
                                                let _e4146 = phi_26424_;
                                                local_61 = _e4144;
                                                local_62 = _e4142;
                                                if (_e4146 < _e4120) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4150 = ((f32(_e4146) + 0.5f) * (1f / f32(_e4120)));
                                                    let _e4154 = (1f - (0.5f * _e4150));
                                                    let _e4159 = clamp((_e4103 + ((_e4140 * sqrt(_e4150)) * (_e4106 * _e4101))), _e4115.xy, _e4115.zw);
                                                    let _e4164 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4159.x, _e4159.y, _e4073).xy, _e4073);
                                                    phi_26428_ = vec2<f32>(((_e4140.x * -0.7373688f) - (_e4140.y * 0.6754903f)), ((_e4140.x * 0.6754903f) + (_e4140.y * -0.7373688f)));
                                                    phi_26426_ = (_e4142 + _e4154);
                                                    phi_26425_ = (_e4144 + (_e4154 * _e4164));
                                                    phi_26424_ = (_e4146 + 1i);
                                                }
                                            }
                                            let _e4179 = local_61;
                                            let _e4181 = local_62;
                                            phi_26427_ = (_e4179 / _e4181);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4186 = global.member_22[2u];
                                                let _e4187 = i32(_e4186);
                                                if (_e4187 <= 0i) {
                                                    let _e4191 = clamp(_e4103, _e4115.xy, _e4115.zw);
                                                    let _e4196 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4191.x, _e4191.y, _e4073).xy, _e4073);
                                                    phi_26423_ = _e4196;
                                                    break;
                                                }
                                                let _e4198 = ((_e4103 / _e4106) + vec2<f32>(0.5f, 0.5f));
                                                let _e4199 = floor(_e4198);
                                                let _e4200 = (_e4198 - _e4199);
                                                let _e4202 = (_e4187 == 1i);
                                                if _e4202 {
                                                    let _e4203 = (_e4200 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4203);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4203);
                                                    let _e4209 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4200) / _e4209) - vec2<f32>(1f, 1f));
                                                    let _e4213 = local_14[1i];
                                                    local_15[1i] = ((_e4200 / _e4213) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4217 = (_e4200 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4217);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4217);
                                                    let _e4225 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4200 * 2f)) / _e4225) - vec2<f32>(2f, 2f));
                                                    let _e4230 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4200) / _e4230);
                                                    let _e4233 = local_14[2i];
                                                    local_15[2i] = ((_e4200 / _e4233) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4238 = select(3i, 2i, _e4202);
                                                phi_26416_ = 0f;
                                                phi_26413_ = 0i;
                                                loop {
                                                    let _e4240 = phi_26416_;
                                                    let _e4242 = phi_26413_;
                                                    local_63 = _e4240;
                                                    if (_e4242 < _e4238) {
                                                        phi_26422_ = _e4240;
                                                        phi_26419_ = 0i;
                                                        loop {
                                                            let _e4245 = phi_26422_;
                                                            let _e4247 = phi_26419_;
                                                            local_87 = _e4245;
                                                            if (_e4247 < _e4238) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4251 = local_15[_e4247][0u];
                                                                let _e4254 = local_15[_e4242][1u];
                                                                let _e4260 = clamp((_e4106 * ((_e4199 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4251, _e4254))), _e4115.xy, _e4115.zw);
                                                                let _e4263 = local_14[_e4247][0u];
                                                                let _e4266 = local_14[_e4242][1u];
                                                                let _e4272 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4260.x, _e4260.y, _e4073).xy, _e4073);
                                                                phi_26422_ = (_e4245 + ((_e4263 * _e4266) * _e4272));
                                                                phi_26419_ = (_e4247 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9182 = local_87;
                                                        phi_26416_ = _e9182;
                                                        phi_26413_ = (_e4242 + 1i);
                                                    }
                                                }
                                                let _e4278 = local_63;
                                                phi_26423_ = (_e4278 * select(0.0069444445f, 0.0625f, _e4202));
                                                break;
                                            }
                                        }
                                        let _e4281 = phi_26423_;
                                        phi_26427_ = _e4281;
                                        break;
                                    }
                                }
                                let _e4283 = phi_26427_;
                                phi_26445_ = _e4283;
                                break;
                            }
                        }
                        let _e4285 = phi_26445_;
                        phi_26508_ = (_e3744 * _e4285);
                    }
                    let _e4288 = phi_26508_;
                    let _e4289 = dot(_e1285, _e3723);
                    local_85 = (_e3691 + (((_e2080 * max(_e4289, 0f)) * _e4288) + (_e4288 * ((pow(max(dot(_e1285, normalize((_e3723 + _e1295))), 0f), _e2183) * _e2187) * step(0f, _e4289)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9149 = local_85;
                    phi_26263_ = _e9149;
                    phi_26259_ = (_e3693 + bitcast<u32>(1i));
                }
            }
            let _e9193 = local_88;
            phi_26261_ = _e9193;
        }
        let _e4307 = phi_26261_;
        phi_26260_ = _e4307;
    } else {
        if _e314 {
            phi_25348_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e464.x > 0f) {
                let _e4312 = textureSampleGrad(global_31, global_7, _e462, _e460.xy, _e460.zw);
                phi_25348_ = (_e4312 * _e464.x);
            }
            let _e4315 = phi_25348_;
            phi_25362_ = _e4315;
            if (_e464.y > 0f) {
                let _e4320 = textureSampleGrad(global_31, global_7, _e458, _e456.xy, _e456.zw);
                phi_25362_ = (_e4315 + (_e4320 * _e464.y));
            }
            let _e4324 = phi_25362_;
            phi_25363_ = _e4324;
            if (_e464.z > 0f) {
                let _e4329 = textureSampleGrad(global_31, global_7, _e454, _e452.xy, _e452.zw);
                phi_25363_ = (_e4324 + (_e4329 * _e464.z));
            }
            let _e4333 = phi_25363_;
            phi_25364_ = _e4333;
        } else {
            let _e4334 = textureSample(global_31, global_7, _e310);
            phi_25364_ = _e4334;
        }
        let _e4336 = phi_25364_;
        let _e4339 = global_10.member_4[0u];
        let _e4343 = global_32[1u];
        let _e4345 = clamp(((_e4339 * _e4336.z) * _e4343), 0f, 1f);
        let _e4348 = global_10.member_4[1u];
        let _e4352 = global_32[0u];
        let _e4354 = clamp(((_e4348 * _e4336.y) * _e4352), 0.045f, 1f);
        phi_25531_ = _e4345;
        phi_25513_ = _e4354;
        if (_e911 > 0f) {
            phi_25531_ = mix(_e4345, _e909.y, _e911);
            phi_25513_ = mix(_e4354, max(_e909.x, 0.045f), _e911);
        }
        let _e4362 = phi_25531_;
        let _e4364 = phi_25513_;
        let _e4365 = (_e4364 * _e4364);
        let _e4367 = (_e2080 * (1f - _e4362));
        let _e4369 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2080, vec3(_e4362));
        let _e4370 = (_e1276 > 0f);
        phi_25558_ = _e1285;
        if _e4370 {
            let _e4371 = dpdx(_e1293);
            let _e4372 = dpdy(_e1293);
            let _e4373 = cross(_e4371, _e4372);
            phi_25559_ = _e1285;
            if (dot(_e4373, _e4373) > 0.00000000000000000001f) {
                phi_25559_ = normalize(((normalize(_e4373) * select(1f, -1f, (dot(_e4373, _e1295) < 0f))) + (_e1285 - _e915)));
            }
            let _e4385 = phi_25559_;
            phi_25558_ = _e4385;
        }
        let _e4387 = phi_25558_;
        let _e4389 = max(dot(_e4387, _e1295), 0.0001f);
        let _e4392 = dot(_e4387, _e1289);
        let _e4393 = clamp(_e4392, 0f, 1f);
        let _e4395 = clamp(dot(_e4387, _e1297), 0f, 1f);
        let _e4397 = clamp(dot(_e1295, _e1297), 0f, 1f);
        phi_25563_ = _e4389;
        phi_25562_ = _e4397;
        if _e4370 {
            phi_25563_ = max(_e4389, 0.5f);
            phi_25562_ = max(_e4397, 0.5f);
        }
        let _e4401 = phi_25563_;
        let _e4403 = phi_25562_;
        let _e4406 = (vec3<f32>(1f, 1f, 1f) - _e4369);
        let _e4408 = (_e4369 + (_e4406 * pow((1f - _e4403), 5f)));
        let _e4409 = (_e4365 * _e4365);
        let _e4411 = (_e4409 - 1f);
        let _e4413 = (((_e4395 * _e4395) * _e4411) + 1f);
        let _e4418 = (1f - _e4409);
        let _e4421 = sqrt((((_e4401 * _e4401) * _e4418) + _e4409));
        let _e4440 = ((((((vec3<f32>(1f, 1f, 1f) - _e4408) * _e4367) * clamp(dot(_e1285, _e1289), 0f, 1f)) + (((_e4408 * ((_e4409 / ((3.1415927f * _e4413) * _e4413)) * (0.5f / max(((_e4393 * _e4421) + (_e4401 * sqrt((((_e4393 * _e4393) * _e4418) + _e4409)))), 0.00001f)))) * 3.1415927f) * _e4393)) * _e2087) * _e2078);
        phi_25691_ = _e4440;
        if _e4370 {
            phi_25691_ = (_e4440 + (((((_e4367 * _e2087) * _e2078) * _e1276) * clamp(-(_e4392), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1295), _e1289), 0f, 1f), 3f)))));
        }
        let _e4456 = phi_25691_;
        let _e4459 = global.member_29[0u];
        let _e4460 = (_e4459 > 0.5f);
        if _e4460 {
            let _e4465 = textureSample(global_8, global_9, (((vec2<f32>(_e4401, _e4364) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4468 = global.member_29;
            let _e4475 = ((_e4468.z * _e1285.x) - (_e4468.w * _e1285.z));
            let _e4479 = ((_e4468.w * _e1285.x) + (_e4468.z * _e1285.z));
            let _e4483 = (1.092548f * _e4475);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1285.y), (0.488603f * _e4479), (0.488603f * _e4475), (_e4483 * _e1285.y), ((1.092548f * _e1285.y) * _e4479), (0.315392f * (((3f * _e4479) * _e4479) - 1f)), (_e4483 * _e4479), (0.546274f * ((_e4475 * _e4475) - (_e1285.y * _e1285.y))));
            phi_25595_ = vec3<f32>(0f, 0f, 0f);
            phi_25594_ = 0i;
            loop {
                let _e4498 = phi_25595_;
                let _e4500 = phi_25594_;
                local_64 = _e4498;
                if (_e4500 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4504 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e4500, 0i)), 0i);
                    let _e4507 = local_13[_e4500];
                    phi_25595_ = (_e4498 + (_e4504.xyz * _e4507));
                    phi_25594_ = (_e4500 + 1i);
                }
            }
            let _e4512 = local_64;
            let _e4516 = global.member_29[1u];
            let _e4519 = reflect(-(_e1295), _e4387);
            let _e4536 = vec2<f32>(((atan2(((_e4468.z * _e4519.x) - (_e4468.w * _e4519.z)), -(((_e4468.w * _e4519.x) + (_e4468.z * _e4519.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4519.y, -1f, 1f)) * 0.31830987f));
            let _e4537 = (_e4364 * 5f);
            let _e4539 = min(i32(_e4537), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4541 = local_11[_e4539];
            let _e4545 = ((_e4536 * vec2<f32>(_e4541.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4546 = floor(_e4545);
            let _e4547 = (_e4545 - _e4546);
            let _e4549 = i32(_e4546.x);
            let _e4551 = i32(_e4546.y);
            phi_25598_ = _e4549;
            if (_e4549 < 0i) {
                phi_25598_ = (_e4549 + _e4541.z);
            }
            let _e4556 = phi_25598_;
            phi_25599_ = _e4556;
            if (_e4556 >= _e4541.z) {
                phi_25599_ = (_e4556 - _e4541.z);
            }
            let _e4561 = phi_25599_;
            let _e4562 = (_e4561 + 1i);
            let _e4564 = select(_e4562, 0i, (_e4562 == _e4541.z));
            let _e4568 = min((_e4551 + 1i), (_e4541.w - 1i));
            let _e4569 = max(_e4551, 0i);
            let _e4570 = _e4541.xy;
            let _e4573 = textureLoad(global_6, (_e4570 + vec2<i32>(_e4561, _e4569)), 0i);
            let _e4577 = textureLoad(global_6, (_e4570 + vec2<i32>(_e4564, _e4569)), 0i);
            let _e4581 = textureLoad(global_6, (_e4570 + vec2<i32>(_e4561, _e4568)), 0i);
            let _e4585 = textureLoad(global_6, (_e4570 + vec2<i32>(_e4564, _e4568)), 0i);
            let _e4588 = vec3(_e4547.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4596 = local_12[(_e4539 + 1i)];
            let _e4600 = ((_e4536 * vec2<f32>(_e4596.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4601 = floor(_e4600);
            let _e4602 = (_e4600 - _e4601);
            let _e4604 = i32(_e4601.x);
            let _e4606 = i32(_e4601.y);
            phi_25605_ = _e4604;
            if (_e4604 < 0i) {
                phi_25605_ = (_e4604 + _e4596.z);
            }
            let _e4611 = phi_25605_;
            phi_25606_ = _e4611;
            if (_e4611 >= _e4596.z) {
                phi_25606_ = (_e4611 - _e4596.z);
            }
            let _e4616 = phi_25606_;
            let _e4617 = (_e4616 + 1i);
            let _e4619 = select(_e4617, 0i, (_e4617 == _e4596.z));
            let _e4623 = min((_e4606 + 1i), (_e4596.w - 1i));
            let _e4624 = max(_e4606, 0i);
            let _e4625 = _e4596.xy;
            let _e4628 = textureLoad(global_6, (_e4625 + vec2<i32>(_e4616, _e4624)), 0i);
            let _e4632 = textureLoad(global_6, (_e4625 + vec2<i32>(_e4619, _e4624)), 0i);
            let _e4636 = textureLoad(global_6, (_e4625 + vec2<i32>(_e4616, _e4623)), 0i);
            let _e4640 = textureLoad(global_6, (_e4625 + vec2<i32>(_e4619, _e4623)), 0i);
            let _e4643 = vec3(_e4602.x);
            phi_25649_ = (max(_e4512, vec3<f32>(0f, 0f, 0f)) * _e4516);
            phi_25637_ = _e4465.xy;
            phi_25613_ = (mix(mix(mix(_e4573.xyz, _e4577.xyz, _e4588), mix(_e4581.xyz, _e4585.xyz, _e4588), vec3(_e4547.y)), mix(mix(_e4628.xyz, _e4632.xyz, _e4643), mix(_e4636.xyz, _e4640.xyz, _e4643), vec3(_e4602.y)), vec3((_e4537 - f32(_e4539)))) * _e4516);
        } else {
            let _e4655 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4364) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4668 = global.member_9;
            let _e4669 = _e4668.xyz;
            let _e4671 = global.member_8;
            let _e4672 = _e4671.xyz;
            let _e4680 = global.member_8[3u];
            let _e4681 = (mix(_e4669, _e4672, vec3(((_e1285.y * 0.5f) + 0.5f))) * _e4680);
            phi_25649_ = _e4681;
            phi_25637_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4655.x * _e4655.x), exp2((-9.28f * _e4401))) * _e4655.x) + _e4655.y)) + _e4655.zw);
            phi_25613_ = mix((mix(_e4669, _e4672, vec3(((reflect(-(_e1295), _e4387).y * 0.5f) + 0.5f))) * _e4680), _e4681, vec3(_e4364));
        }
        let _e4693 = phi_25649_;
        let _e4695 = phi_25637_;
        let _e4697 = phi_25613_;
        phi_5341_ = _e2088;
        if _e2088 {
            let _e4700 = global.member_33[2u];
            phi_5341_ = (_e4700 > 0.5f);
        }
        let _e4703 = phi_5341_;
        phi_25658_ = _e4697;
        if _e4703 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4706 = global.member_31;
                    let _e4707 = _e4706.xyz;
                    let _e4710 = global.member_33[0u];
                    let _e4715 = global.member_31[3u];
                    let _e4724 = global.member_32[1u];
                    let _e4730 = global.member_32[0u];
                    let _e4733 = (((_e4730 * (1f - smoothstep((_e4710 * 0.5f), _e4710, abs((dot(_e4707, _e1293) - _e4715))))) * smoothstep(0.5f, 0.9f, dot(_e1300, _e4707))) * (1f - smoothstep((_e4724 * 0.5f), _e4724, _e4364)));
                    if (_e4733 <= 0f) {
                        phi_25634_ = _e4697;
                        break;
                    }
                    let _e4740 = global.member_32[3u];
                    let _e4742 = (_e1293 + ((_e1285 - (_e4707 * dot(_e1285, _e4707))) * _e4740));
                    let _e4744 = global.member_30;
                    let _e4749 = (_e4744 * vec4<f32>(_e4742.x, _e4742.y, _e4742.z, 1f));
                    let _e4761 = global.member_32[2u];
                    phi_25633_ = 0f;
                    phi_25632_ = vec3<f32>(0f, 0f, 0f);
                    phi_25631_ = 0i;
                    loop {
                        let _e4764 = phi_25633_;
                        let _e4766 = phi_25632_;
                        let _e4768 = phi_25631_;
                        local_65 = _e4766;
                        local_66 = _e4764;
                        if (_e4768 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4770 = f32(_e4768);
                            let _e4775 = (_e4770 * 2.3999631f);
                            let _e4779 = global.member_33[1u];
                            let _e4784 = ((((vec2<f32>(_e4749.x, -(_e4749.y)) / vec2(_e4749.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4775) * _e4779), sin(_e4775)) * (sqrt(((_e4770 + 0.5f) * 0.083333336f)) * (_e4761 * _e4364))));
                            let _e4786 = min(_e4784, (vec2<f32>(1f, 1f) - _e4784));
                            let _e4790 = smoothstep(0f, 0.04f, min(_e4786.x, _e4786.y));
                            let _e4792 = textureSampleLevel(global_24, global_7, clamp(_e4784, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4793 = _e4792.xyz;
                            phi_25633_ = (_e4764 + (_e4792.w * _e4790));
                            phi_25632_ = (_e4766 + ((_e4793 / (vec3<f32>(1f, 1f, 1f) - min(_e4793, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4790));
                            phi_25631_ = (_e4768 + 1i);
                        }
                    }
                    let _e4804 = local_65;
                    let _e4807 = local_66;
                    phi_25634_ = mix(_e4697, ((_e4804 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4697 * (1f - (_e4807 * 0.083333336f)))), vec3(_e4733));
                    break;
                }
            }
            let _e4815 = phi_25634_;
            phi_25658_ = _e4815;
        }
        let _e4817 = phi_25658_;
        let _e4822 = ((_e4369 * _e4695.x) + vec3(_e4695.y));
        let _e4824 = ((vec3<f32>(1f, 1f, 1f) - _e4822) * _e4367);
        let _e4829 = (_e4456 + (((_e4824 * _e4693) + (_e4822 * _e4817)) * _e2174));
        let _e4832 = global.member_34[0u];
        let _e4835 = global.member_34[1u];
        phi_26186_ = _e4829;
        if ((_e4832 + _e4835) > 0.5f) {
            if (_e4835 > 0.5f) {
                phi_25698_ = _e4693;
                phi_25697_ = 0i;
                loop {
                    let _e4842 = phi_25698_;
                    let _e4844 = phi_25697_;
                    local_89 = _e4842;
                    if (_e4844 < i32(_e4835)) {
                        let _e4847 = (8i * (i32(_e4832) + _e4844));
                        let _e4851 = global_5.member[(_e4847 + 3i)];
                        let _e4852 = bitcast<vec4<f32>>(_e4851);
                        let _e4855 = global_5.member[_e4847];
                        let _e4856 = bitcast<vec4<f32>>(_e4855);
                        let _e4860 = global_5.member[(_e4847 + 1i)];
                        let _e4861 = bitcast<vec4<f32>>(_e4860);
                        let _e4865 = global_5.member[(_e4847 + 2i)];
                        let _e4866 = bitcast<vec4<f32>>(_e4865);
                        let _e4867 = _e4856.xyz;
                        let _e4871 = _e4861.xyz;
                        let _e4875 = _e4866.xyz;
                        let _e4879 = vec3<f32>((dot(_e4867, _e1293) + _e4856.w), (dot(_e4871, _e1293) + _e4861.w), (dot(_e4875, _e1293) + _e4866.w));
                        let _e4880 = _e4852.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4884 = (_e4880 - abs(_e4879));
                                let _e4889 = min(_e4884.x, min(_e4884.y, _e4884.z));
                                if (_e4889 <= 0f) {
                                    phi_26228_ = 0f;
                                    break;
                                }
                                if (_e4852.w <= 0f) {
                                    phi_26228_ = 1f;
                                    break;
                                }
                                let _e4893 = min((_e4889 / _e4852.w), 1f);
                                phi_26228_ = ((_e4893 * _e4893) * (3f - (2f * _e4893)));
                                break;
                            }
                        }
                        let _e4899 = phi_26228_;
                        if (_e4899 <= 0f) {
                            phi_26571_ = _e4842;
                            continue;
                        }
                        let _e4904 = global_5.member[(_e4847 + 4i)];
                        let _e4906 = bitcast<vec4<f32>>(_e4904).xyz;
                        let _e4910 = global_5.member[(_e4847 + 5i)];
                        let _e4911 = bitcast<vec4<f32>>(_e4910);
                        let _e4916 = global_5.member[(_e4847 + 6i)][0u];
                        let _e4917 = bitcast<i32>(_e4916);
                        let _e4918 = dot(_e4867, _e1285);
                        let _e4919 = dot(_e4871, _e1285);
                        let _e4920 = dot(_e4875, _e1285);
                        let _e4921 = vec3<f32>(_e4918, _e4919, _e4920);
                        let _e4927 = ((_e1293 + (_e1285 * _e4911.x)) + (_e1295 * _e4911.y));
                        let _e4942 = clamp(((((vec3<f32>((dot(_e4867, _e4927) + _e4856.w), (dot(_e4871, _e4927) + _e4861.w), (dot(_e4875, _e4927) + _e4866.w)) + _e4880) / max((_e4880 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4906) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4906 - vec3<f32>(1f, 1f, 1f)));
                        let _e4943 = vec3<i32>(_e4906);
                        let _e4947 = min(vec3<i32>(_e4942), max((_e4943 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4949 = (_e4942 - vec3<f32>(_e4947));
                        let _e4950 = (0.488603f * _e4919);
                        let _e4951 = (0.488603f * _e4920);
                        let _e4952 = (0.488603f * _e4918);
                        let _e4953 = (1.092548f * _e4918);
                        let _e4954 = (_e4953 * _e4919);
                        let _e4956 = ((1.092548f * _e4919) * _e4920);
                        let _e4960 = (0.315392f * (((3f * _e4920) * _e4920) - 1f));
                        let _e4961 = (_e4953 * _e4920);
                        let _e4965 = (0.546274f * ((_e4918 * _e4918) - (_e4919 * _e4919)));
                        let _e4966 = (_e4943 - vec3<i32>(1i, 1i, 1i));
                        let _e4967 = min(_e4947, _e4966);
                        let _e4978 = (_e4917 + ((_e4967.x + (_e4943.x * (_e4967.y + (_e4943.y * _e4967.z)))) * 4i));
                        let _e4979 = (vec3<f32>(1f, 1f, 1f) - _e4949);
                        let _e4986 = ((((((vec3<f32>(_e4967) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4906) * _e4880) * 2f) - _e4880) - _e4879);
                        let _e4992 = (dot((_e4986 * inverseSqrt(max(dot(_e4986, _e4986), 0.0000000001f))), _e4921) + 1f);
                        let _e4995 = (_e4979.x * _e4979.y);
                        let _e5002 = (_e4978 + 3i);
                        let _e5006 = global_5.member[_e5002][1u];
                        let _e5011 = (((_e4995 * _e4979.z) * ((0.25f * (_e4992 * _e4992)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5006).y > 0.5f)));
                        let _e5014 = global_5.member[_e4978];
                        let _e5018 = global_5.member[(_e4978 + 1i)];
                        let _e5022 = global_5.member[(_e4978 + 2i)];
                        let _e5025 = global_5.member[_e5002];
                        let _e5027 = unpack2x16float(_e5014.x);
                        let _e5029 = unpack2x16float(_e5014.y);
                        let _e5031 = unpack2x16float(_e5014.z);
                        let _e5033 = unpack2x16float(_e5014.w);
                        let _e5035 = unpack2x16float(_e5018.x);
                        let _e5037 = unpack2x16float(_e5018.y);
                        let _e5039 = unpack2x16float(_e5018.z);
                        let _e5041 = unpack2x16float(_e5018.w);
                        let _e5043 = unpack2x16float(_e5022.x);
                        let _e5045 = unpack2x16float(_e5022.y);
                        let _e5047 = unpack2x16float(_e5022.z);
                        let _e5049 = unpack2x16float(_e5022.w);
                        let _e5051 = unpack2x16float(_e5025.x);
                        let _e5107 = ((((((((((vec3<f32>(_e5027.x, _e5027.y, _e5029.x) * 0.282095f) + (vec3<f32>(_e5029.y, _e5031.x, _e5031.y) * _e4950)) + (vec3<f32>(_e5033.x, _e5033.y, _e5035.x) * _e4951)) + (vec3<f32>(_e5035.y, _e5037.x, _e5037.y) * _e4952)) + (vec3<f32>(_e5039.x, _e5039.y, _e5041.x) * _e4954)) + (vec3<f32>(_e5041.y, _e5043.x, _e5043.y) * _e4956)) + (vec3<f32>(_e5045.x, _e5045.y, _e5047.x) * _e4960)) + (vec3<f32>(_e5047.y, _e5049.x, _e5049.y) * _e4961)) + (vec3<f32>(_e5051.x, _e5051.y, unpack2x16float(_e5025.y).x) * _e4965)) * _e5011);
                        let _e5113 = min((_e4947 + vec3<i32>(1i, 0i, 0i)), _e4966);
                        let _e5122 = (_e4917 + ((_e5113.x + (_e4943.x * (_e5113.y + (_e4943.y * _e5113.z)))) * 4i));
                        let _e5129 = ((((((vec3<f32>(_e5113) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4906) * _e4880) * 2f) - _e4880) - _e4879);
                        let _e5135 = (dot((_e5129 * inverseSqrt(max(dot(_e5129, _e5129), 0.0000000001f))), _e4921) + 1f);
                        let _e5137 = (_e4949.x * _e4979.y);
                        let _e5143 = (_e5122 + 3i);
                        let _e5147 = global_5.member[_e5143][1u];
                        let _e5152 = (((_e5137 * _e4979.z) * ((0.25f * (_e5135 * _e5135)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5147).y > 0.5f)));
                        let _e5155 = global_5.member[_e5122];
                        let _e5159 = global_5.member[(_e5122 + 1i)];
                        let _e5163 = global_5.member[(_e5122 + 2i)];
                        let _e5166 = global_5.member[_e5143];
                        let _e5168 = unpack2x16float(_e5155.x);
                        let _e5170 = unpack2x16float(_e5155.y);
                        let _e5172 = unpack2x16float(_e5155.z);
                        let _e5174 = unpack2x16float(_e5155.w);
                        let _e5176 = unpack2x16float(_e5159.x);
                        let _e5178 = unpack2x16float(_e5159.y);
                        let _e5180 = unpack2x16float(_e5159.z);
                        let _e5182 = unpack2x16float(_e5159.w);
                        let _e5184 = unpack2x16float(_e5163.x);
                        let _e5186 = unpack2x16float(_e5163.y);
                        let _e5188 = unpack2x16float(_e5163.z);
                        let _e5190 = unpack2x16float(_e5163.w);
                        let _e5192 = unpack2x16float(_e5166.x);
                        let _e5248 = ((((((((((vec3<f32>(_e5168.x, _e5168.y, _e5170.x) * 0.282095f) + (vec3<f32>(_e5170.y, _e5172.x, _e5172.y) * _e4950)) + (vec3<f32>(_e5174.x, _e5174.y, _e5176.x) * _e4951)) + (vec3<f32>(_e5176.y, _e5178.x, _e5178.y) * _e4952)) + (vec3<f32>(_e5180.x, _e5180.y, _e5182.x) * _e4954)) + (vec3<f32>(_e5182.y, _e5184.x, _e5184.y) * _e4956)) + (vec3<f32>(_e5186.x, _e5186.y, _e5188.x) * _e4960)) + (vec3<f32>(_e5188.y, _e5190.x, _e5190.y) * _e4961)) + (vec3<f32>(_e5192.x, _e5192.y, unpack2x16float(_e5166.y).x) * _e4965)) * _e5152);
                        let _e5255 = min((_e4947 + vec3<i32>(0i, 1i, 0i)), _e4966);
                        let _e5264 = (_e4917 + ((_e5255.x + (_e4943.x * (_e5255.y + (_e4943.y * _e5255.z)))) * 4i));
                        let _e5271 = ((((((vec3<f32>(_e5255) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4906) * _e4880) * 2f) - _e4880) - _e4879);
                        let _e5277 = (dot((_e5271 * inverseSqrt(max(dot(_e5271, _e5271), 0.0000000001f))), _e4921) + 1f);
                        let _e5279 = (_e4979.x * _e4949.y);
                        let _e5285 = (_e5264 + 3i);
                        let _e5289 = global_5.member[_e5285][1u];
                        let _e5294 = (((_e5279 * _e4979.z) * ((0.25f * (_e5277 * _e5277)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5289).y > 0.5f)));
                        let _e5297 = global_5.member[_e5264];
                        let _e5301 = global_5.member[(_e5264 + 1i)];
                        let _e5305 = global_5.member[(_e5264 + 2i)];
                        let _e5308 = global_5.member[_e5285];
                        let _e5310 = unpack2x16float(_e5297.x);
                        let _e5312 = unpack2x16float(_e5297.y);
                        let _e5314 = unpack2x16float(_e5297.z);
                        let _e5316 = unpack2x16float(_e5297.w);
                        let _e5318 = unpack2x16float(_e5301.x);
                        let _e5320 = unpack2x16float(_e5301.y);
                        let _e5322 = unpack2x16float(_e5301.z);
                        let _e5324 = unpack2x16float(_e5301.w);
                        let _e5326 = unpack2x16float(_e5305.x);
                        let _e5328 = unpack2x16float(_e5305.y);
                        let _e5330 = unpack2x16float(_e5305.z);
                        let _e5332 = unpack2x16float(_e5305.w);
                        let _e5334 = unpack2x16float(_e5308.x);
                        let _e5390 = ((((((((((vec3<f32>(_e5310.x, _e5310.y, _e5312.x) * 0.282095f) + (vec3<f32>(_e5312.y, _e5314.x, _e5314.y) * _e4950)) + (vec3<f32>(_e5316.x, _e5316.y, _e5318.x) * _e4951)) + (vec3<f32>(_e5318.y, _e5320.x, _e5320.y) * _e4952)) + (vec3<f32>(_e5322.x, _e5322.y, _e5324.x) * _e4954)) + (vec3<f32>(_e5324.y, _e5326.x, _e5326.y) * _e4956)) + (vec3<f32>(_e5328.x, _e5328.y, _e5330.x) * _e4960)) + (vec3<f32>(_e5330.y, _e5332.x, _e5332.y) * _e4961)) + (vec3<f32>(_e5334.x, _e5334.y, unpack2x16float(_e5308.y).x) * _e4965)) * _e5294);
                        let _e5397 = min((_e4947 + vec3<i32>(1i, 1i, 0i)), _e4966);
                        let _e5406 = (_e4917 + ((_e5397.x + (_e4943.x * (_e5397.y + (_e4943.y * _e5397.z)))) * 4i));
                        let _e5413 = ((((((vec3<f32>(_e5397) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4906) * _e4880) * 2f) - _e4880) - _e4879);
                        let _e5419 = (dot((_e5413 * inverseSqrt(max(dot(_e5413, _e5413), 0.0000000001f))), _e4921) + 1f);
                        let _e5420 = (_e4949.x * _e4949.y);
                        let _e5426 = (_e5406 + 3i);
                        let _e5430 = global_5.member[_e5426][1u];
                        let _e5435 = (((_e5420 * _e4979.z) * ((0.25f * (_e5419 * _e5419)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5430).y > 0.5f)));
                        let _e5438 = global_5.member[_e5406];
                        let _e5442 = global_5.member[(_e5406 + 1i)];
                        let _e5446 = global_5.member[(_e5406 + 2i)];
                        let _e5449 = global_5.member[_e5426];
                        let _e5451 = unpack2x16float(_e5438.x);
                        let _e5453 = unpack2x16float(_e5438.y);
                        let _e5455 = unpack2x16float(_e5438.z);
                        let _e5457 = unpack2x16float(_e5438.w);
                        let _e5459 = unpack2x16float(_e5442.x);
                        let _e5461 = unpack2x16float(_e5442.y);
                        let _e5463 = unpack2x16float(_e5442.z);
                        let _e5465 = unpack2x16float(_e5442.w);
                        let _e5467 = unpack2x16float(_e5446.x);
                        let _e5469 = unpack2x16float(_e5446.y);
                        let _e5471 = unpack2x16float(_e5446.z);
                        let _e5473 = unpack2x16float(_e5446.w);
                        let _e5475 = unpack2x16float(_e5449.x);
                        let _e5531 = ((((((((((vec3<f32>(_e5451.x, _e5451.y, _e5453.x) * 0.282095f) + (vec3<f32>(_e5453.y, _e5455.x, _e5455.y) * _e4950)) + (vec3<f32>(_e5457.x, _e5457.y, _e5459.x) * _e4951)) + (vec3<f32>(_e5459.y, _e5461.x, _e5461.y) * _e4952)) + (vec3<f32>(_e5463.x, _e5463.y, _e5465.x) * _e4954)) + (vec3<f32>(_e5465.y, _e5467.x, _e5467.y) * _e4956)) + (vec3<f32>(_e5469.x, _e5469.y, _e5471.x) * _e4960)) + (vec3<f32>(_e5471.y, _e5473.x, _e5473.y) * _e4961)) + (vec3<f32>(_e5475.x, _e5475.y, unpack2x16float(_e5449.y).x) * _e4965)) * _e5435);
                        let _e5538 = min((_e4947 + vec3<i32>(0i, 0i, 1i)), _e4966);
                        let _e5547 = (_e4917 + ((_e5538.x + (_e4943.x * (_e5538.y + (_e4943.y * _e5538.z)))) * 4i));
                        let _e5554 = ((((((vec3<f32>(_e5538) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4906) * _e4880) * 2f) - _e4880) - _e4879);
                        let _e5560 = (dot((_e5554 * inverseSqrt(max(dot(_e5554, _e5554), 0.0000000001f))), _e4921) + 1f);
                        let _e5567 = (_e5547 + 3i);
                        let _e5571 = global_5.member[_e5567][1u];
                        let _e5576 = (((_e4995 * _e4949.z) * ((0.25f * (_e5560 * _e5560)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5571).y > 0.5f)));
                        let _e5579 = global_5.member[_e5547];
                        let _e5583 = global_5.member[(_e5547 + 1i)];
                        let _e5587 = global_5.member[(_e5547 + 2i)];
                        let _e5590 = global_5.member[_e5567];
                        let _e5592 = unpack2x16float(_e5579.x);
                        let _e5594 = unpack2x16float(_e5579.y);
                        let _e5596 = unpack2x16float(_e5579.z);
                        let _e5598 = unpack2x16float(_e5579.w);
                        let _e5600 = unpack2x16float(_e5583.x);
                        let _e5602 = unpack2x16float(_e5583.y);
                        let _e5604 = unpack2x16float(_e5583.z);
                        let _e5606 = unpack2x16float(_e5583.w);
                        let _e5608 = unpack2x16float(_e5587.x);
                        let _e5610 = unpack2x16float(_e5587.y);
                        let _e5612 = unpack2x16float(_e5587.z);
                        let _e5614 = unpack2x16float(_e5587.w);
                        let _e5616 = unpack2x16float(_e5590.x);
                        let _e5672 = ((((((((((vec3<f32>(_e5592.x, _e5592.y, _e5594.x) * 0.282095f) + (vec3<f32>(_e5594.y, _e5596.x, _e5596.y) * _e4950)) + (vec3<f32>(_e5598.x, _e5598.y, _e5600.x) * _e4951)) + (vec3<f32>(_e5600.y, _e5602.x, _e5602.y) * _e4952)) + (vec3<f32>(_e5604.x, _e5604.y, _e5606.x) * _e4954)) + (vec3<f32>(_e5606.y, _e5608.x, _e5608.y) * _e4956)) + (vec3<f32>(_e5610.x, _e5610.y, _e5612.x) * _e4960)) + (vec3<f32>(_e5612.y, _e5614.x, _e5614.y) * _e4961)) + (vec3<f32>(_e5616.x, _e5616.y, unpack2x16float(_e5590.y).x) * _e4965)) * _e5576);
                        let _e5679 = min((_e4947 + vec3<i32>(1i, 0i, 1i)), _e4966);
                        let _e5688 = (_e4917 + ((_e5679.x + (_e4943.x * (_e5679.y + (_e4943.y * _e5679.z)))) * 4i));
                        let _e5695 = ((((((vec3<f32>(_e5679) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4906) * _e4880) * 2f) - _e4880) - _e4879);
                        let _e5701 = (dot((_e5695 * inverseSqrt(max(dot(_e5695, _e5695), 0.0000000001f))), _e4921) + 1f);
                        let _e5707 = (_e5688 + 3i);
                        let _e5711 = global_5.member[_e5707][1u];
                        let _e5716 = (((_e5137 * _e4949.z) * ((0.25f * (_e5701 * _e5701)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5711).y > 0.5f)));
                        let _e5719 = global_5.member[_e5688];
                        let _e5723 = global_5.member[(_e5688 + 1i)];
                        let _e5727 = global_5.member[(_e5688 + 2i)];
                        let _e5730 = global_5.member[_e5707];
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
                        let _e5812 = ((((((((((vec3<f32>(_e5732.x, _e5732.y, _e5734.x) * 0.282095f) + (vec3<f32>(_e5734.y, _e5736.x, _e5736.y) * _e4950)) + (vec3<f32>(_e5738.x, _e5738.y, _e5740.x) * _e4951)) + (vec3<f32>(_e5740.y, _e5742.x, _e5742.y) * _e4952)) + (vec3<f32>(_e5744.x, _e5744.y, _e5746.x) * _e4954)) + (vec3<f32>(_e5746.y, _e5748.x, _e5748.y) * _e4956)) + (vec3<f32>(_e5750.x, _e5750.y, _e5752.x) * _e4960)) + (vec3<f32>(_e5752.y, _e5754.x, _e5754.y) * _e4961)) + (vec3<f32>(_e5756.x, _e5756.y, unpack2x16float(_e5730.y).x) * _e4965)) * _e5716);
                        let _e5819 = min((_e4947 + vec3<i32>(0i, 1i, 1i)), _e4966);
                        let _e5828 = (_e4917 + ((_e5819.x + (_e4943.x * (_e5819.y + (_e4943.y * _e5819.z)))) * 4i));
                        let _e5835 = ((((((vec3<f32>(_e5819) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4906) * _e4880) * 2f) - _e4880) - _e4879);
                        let _e5841 = (dot((_e5835 * inverseSqrt(max(dot(_e5835, _e5835), 0.0000000001f))), _e4921) + 1f);
                        let _e5847 = (_e5828 + 3i);
                        let _e5851 = global_5.member[_e5847][1u];
                        let _e5856 = (((_e5279 * _e4949.z) * ((0.25f * (_e5841 * _e5841)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5851).y > 0.5f)));
                        let _e5859 = global_5.member[_e5828];
                        let _e5863 = global_5.member[(_e5828 + 1i)];
                        let _e5867 = global_5.member[(_e5828 + 2i)];
                        let _e5870 = global_5.member[_e5847];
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
                        let _e5952 = ((((((((((vec3<f32>(_e5872.x, _e5872.y, _e5874.x) * 0.282095f) + (vec3<f32>(_e5874.y, _e5876.x, _e5876.y) * _e4950)) + (vec3<f32>(_e5878.x, _e5878.y, _e5880.x) * _e4951)) + (vec3<f32>(_e5880.y, _e5882.x, _e5882.y) * _e4952)) + (vec3<f32>(_e5884.x, _e5884.y, _e5886.x) * _e4954)) + (vec3<f32>(_e5886.y, _e5888.x, _e5888.y) * _e4956)) + (vec3<f32>(_e5890.x, _e5890.y, _e5892.x) * _e4960)) + (vec3<f32>(_e5892.y, _e5894.x, _e5894.y) * _e4961)) + (vec3<f32>(_e5896.x, _e5896.y, unpack2x16float(_e5870.y).x) * _e4965)) * _e5856);
                        let _e5959 = min((_e4947 + vec3<i32>(1i, 1i, 1i)), _e4966);
                        let _e5968 = (_e4917 + ((_e5959.x + (_e4943.x * (_e5959.y + (_e4943.y * _e5959.z)))) * 4i));
                        let _e5975 = ((((((vec3<f32>(_e5959) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4906) * _e4880) * 2f) - _e4880) - _e4879);
                        let _e5981 = (dot((_e5975 * inverseSqrt(max(dot(_e5975, _e5975), 0.0000000001f))), _e4921) + 1f);
                        let _e5987 = (_e5968 + 3i);
                        let _e5991 = global_5.member[_e5987][1u];
                        let _e5996 = (((_e5420 * _e4949.z) * ((0.25f * (_e5981 * _e5981)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5991).y > 0.5f)));
                        let _e5999 = global_5.member[_e5968];
                        let _e6003 = global_5.member[(_e5968 + 1i)];
                        let _e6007 = global_5.member[(_e5968 + 2i)];
                        let _e6010 = global_5.member[_e5987];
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
                        let _e6092 = ((((((((((vec3<f32>(_e6012.x, _e6012.y, _e6014.x) * 0.282095f) + (vec3<f32>(_e6014.y, _e6016.x, _e6016.y) * _e4950)) + (vec3<f32>(_e6018.x, _e6018.y, _e6020.x) * _e4951)) + (vec3<f32>(_e6020.y, _e6022.x, _e6022.y) * _e4952)) + (vec3<f32>(_e6024.x, _e6024.y, _e6026.x) * _e4954)) + (vec3<f32>(_e6026.y, _e6028.x, _e6028.y) * _e4956)) + (vec3<f32>(_e6030.x, _e6030.y, _e6032.x) * _e4960)) + (vec3<f32>(_e6032.y, _e6034.x, _e6034.y) * _e4961)) + (vec3<f32>(_e6036.x, _e6036.y, unpack2x16float(_e6010.y).x) * _e4965)) * _e5996);
                        let _e6097 = (((((((vec4<f32>(_e5107.x, _e5107.y, _e5107.z, _e5011) + vec4<f32>(_e5248.x, _e5248.y, _e5248.z, _e5152)) + vec4<f32>(_e5390.x, _e5390.y, _e5390.z, _e5294)) + vec4<f32>(_e5531.x, _e5531.y, _e5531.z, _e5435)) + vec4<f32>(_e5672.x, _e5672.y, _e5672.z, _e5576)) + vec4<f32>(_e5812.x, _e5812.y, _e5812.z, _e5716)) + vec4<f32>(_e5952.x, _e5952.y, _e5952.z, _e5856)) + vec4<f32>(_e6092.x, _e6092.y, _e6092.z, _e5996));
                        phi_26572_ = _e4842;
                        if (_e6097.w > 0.00001f) {
                            phi_26572_ = mix(_e4842, ((max(_e6097.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6097.w)) * _e4911.z), vec3(_e4899));
                        }
                        let _e6109 = phi_26572_;
                        phi_26571_ = _e6109;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6111 = phi_26571_;
                        phi_25698_ = _e6111;
                        phi_25697_ = (_e4844 + 1i);
                    }
                }
                let _e9230 = local_89;
                phi_25699_ = _e9230;
            } else {
                phi_25699_ = _e4693;
            }
            let _e6114 = phi_25699_;
            phi_25927_ = _e4817;
            if (_e4832 > 0.5f) {
                if _e4460 {
                    let _e6117 = reflect(-(_e1295), _e4387);
                    let _e6119 = global.member_29;
                    let _e6138 = vec2<f32>(((atan2(((_e6119.z * _e6117.x) - (_e6119.w * _e6117.z)), -(((_e6119.w * _e6117.x) + (_e6119.z * _e6117.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6117.y, -1f, 1f)) * 0.31830987f));
                    let _e6139 = (_e4364 * 5f);
                    let _e6141 = min(i32(_e6139), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6143 = local_9[_e6141];
                    let _e6147 = ((_e6138 * vec2<f32>(_e6143.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6148 = floor(_e6147);
                    let _e6149 = (_e6147 - _e6148);
                    let _e6151 = i32(_e6148.x);
                    let _e6153 = i32(_e6148.y);
                    phi_25722_ = _e6151;
                    if (_e6151 < 0i) {
                        phi_25722_ = (_e6151 + _e6143.z);
                    }
                    let _e6158 = phi_25722_;
                    phi_25723_ = _e6158;
                    if (_e6158 >= _e6143.z) {
                        phi_25723_ = (_e6158 - _e6143.z);
                    }
                    let _e6163 = phi_25723_;
                    let _e6164 = (_e6163 + 1i);
                    let _e6166 = select(_e6164, 0i, (_e6164 == _e6143.z));
                    let _e6170 = min((_e6153 + 1i), (_e6143.w - 1i));
                    let _e6171 = max(_e6153, 0i);
                    let _e6172 = _e6143.xy;
                    let _e6175 = textureLoad(global_6, (_e6172 + vec2<i32>(_e6163, _e6171)), 0i);
                    let _e6179 = textureLoad(global_6, (_e6172 + vec2<i32>(_e6166, _e6171)), 0i);
                    let _e6183 = textureLoad(global_6, (_e6172 + vec2<i32>(_e6163, _e6170)), 0i);
                    let _e6187 = textureLoad(global_6, (_e6172 + vec2<i32>(_e6166, _e6170)), 0i);
                    let _e6190 = vec3(_e6149.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6198 = local_10[(_e6141 + 1i)];
                    let _e6202 = ((_e6138 * vec2<f32>(_e6198.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6203 = floor(_e6202);
                    let _e6204 = (_e6202 - _e6203);
                    let _e6206 = i32(_e6203.x);
                    let _e6208 = i32(_e6203.y);
                    phi_25729_ = _e6206;
                    if (_e6206 < 0i) {
                        phi_25729_ = (_e6206 + _e6198.z);
                    }
                    let _e6213 = phi_25729_;
                    phi_25730_ = _e6213;
                    if (_e6213 >= _e6198.z) {
                        phi_25730_ = (_e6213 - _e6198.z);
                    }
                    let _e6218 = phi_25730_;
                    let _e6219 = (_e6218 + 1i);
                    let _e6221 = select(_e6219, 0i, (_e6219 == _e6198.z));
                    let _e6225 = min((_e6208 + 1i), (_e6198.w - 1i));
                    let _e6226 = max(_e6208, 0i);
                    let _e6227 = _e6198.xy;
                    let _e6230 = textureLoad(global_6, (_e6227 + vec2<i32>(_e6218, _e6226)), 0i);
                    let _e6234 = textureLoad(global_6, (_e6227 + vec2<i32>(_e6221, _e6226)), 0i);
                    let _e6238 = textureLoad(global_6, (_e6227 + vec2<i32>(_e6218, _e6225)), 0i);
                    let _e6242 = textureLoad(global_6, (_e6227 + vec2<i32>(_e6221, _e6225)), 0i);
                    let _e6245 = vec3(_e6204.x);
                    let _e6257 = global.member_29[1u];
                    phi_25736_ = (mix(mix(mix(_e6175.xyz, _e6179.xyz, _e6190), mix(_e6183.xyz, _e6187.xyz, _e6190), vec3(_e6149.y)), mix(mix(_e6230.xyz, _e6234.xyz, _e6245), mix(_e6238.xyz, _e6242.xyz, _e6245), vec3(_e6204.y)), vec3((_e6139 - f32(_e6141)))) * _e6257);
                } else {
                    let _e6262 = global.member_9;
                    let _e6265 = global.member_8;
                    let _e6274 = global.member_8[3u];
                    phi_25736_ = mix((mix(_e6262.xyz, _e6265.xyz, vec3(((reflect(-(_e1295), _e4387).y * 0.5f) + 0.5f))) * _e6274), _e4693, vec3(_e4364));
                }
                let _e6279 = phi_25736_;
                let _e6281 = reflect(-(_e1295), _e4387);
                phi_25818_ = vec3<f32>(0f, 0f, 0f);
                phi_25752_ = 0f;
                phi_25751_ = 0i;
                loop {
                    let _e6284 = phi_25818_;
                    let _e6286 = phi_25752_;
                    let _e6288 = phi_25751_;
                    local_67 = _e6286;
                    local_68 = _e6284;
                    if (_e6288 < i32(_e4832)) {
                        if (_e6286 > 0.999f) {
                            break;
                        }
                        let _e6291 = (_e6288 * 8i);
                        let _e6294 = global_5.member[_e6291];
                        let _e6295 = bitcast<vec4<f32>>(_e6294);
                        let _e6299 = global_5.member[(_e6291 + 1i)];
                        let _e6300 = bitcast<vec4<f32>>(_e6299);
                        let _e6304 = global_5.member[(_e6291 + 2i)];
                        let _e6305 = bitcast<vec4<f32>>(_e6304);
                        let _e6306 = _e6295.xyz;
                        let _e6310 = _e6300.xyz;
                        let _e6314 = _e6305.xyz;
                        let _e6318 = vec3<f32>((dot(_e6306, _e1293) + _e6295.w), (dot(_e6310, _e1293) + _e6300.w), (dot(_e6314, _e1293) + _e6305.w));
                        let _e6322 = global_5.member[(_e6291 + 3i)];
                        let _e6323 = bitcast<vec4<f32>>(_e6322);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6328 = (_e6323.xyz - abs(_e6318));
                                let _e6333 = min(_e6328.x, min(_e6328.y, _e6328.z));
                                if (_e6333 <= 0f) {
                                    phi_25753_ = 0f;
                                    break;
                                }
                                if (_e6323.w <= 0f) {
                                    phi_25753_ = 1f;
                                    break;
                                }
                                let _e6337 = min((_e6333 / _e6323.w), 1f);
                                phi_25753_ = ((_e6337 * _e6337) * (3f - (2f * _e6337)));
                                break;
                            }
                        }
                        let _e6343 = phi_25753_;
                        if (_e6343 <= 0f) {
                            phi_26586_ = _e6284;
                            phi_26585_ = _e6286;
                            continue;
                        }
                        let _e6348 = global_5.member[(_e6291 + 4i)];
                        let _e6349 = bitcast<vec4<f32>>(_e6348);
                        let _e6353 = global_5.member[(_e6291 + 5i)];
                        let _e6354 = bitcast<vec4<f32>>(_e6353);
                        let _e6358 = vec3<f32>(dot(_e6306, _e6281), dot(_e6310, _e6281), dot(_e6314, _e6281));
                        if (_e6349.w > 0.5f) {
                            let _e6361 = _e6349.xyz;
                            let _e6363 = -(_e6361);
                            let _e6364 = clamp(_e6318, _e6363, _e6361);
                            let _e6368 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6358));
                            let _e6372 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6363, _e6361, step(vec3<f32>(0f, 0f, 0f), _e6358)) - _e6364) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6358, _e6368)), _e6368);
                            let _e6381 = ((_e6364 + (_e6358 * max(min(_e6372.x, min(_e6372.y, _e6372.z)), 0f))) - _e6354.xyz);
                            if (dot(_e6381, _e6381) > 0.000000000001f) {
                                phi_25754_ = normalize(_e6381);
                            } else {
                                phi_25754_ = _e6358;
                            }
                            let _e6386 = phi_25754_;
                            phi_25755_ = _e6386;
                        } else {
                            phi_25755_ = _e6358;
                        }
                        let _e6388 = phi_25755_;
                        let _e6393 = global_5.member[(_e6291 + 6i)][0u];
                        let _e6394 = bitcast<i32>(_e6393);
                        let _e6405 = vec2<f32>(((atan2(_e6388.x, -(_e6388.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6388.y, -1f, 1f)) * 0.31830987f));
                        let _e6406 = (_e4364 * 5f);
                        let _e6408 = min(i32(_e6406), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6410 = local_8[_e6408];
                        let _e6412 = (_e6394 + _e6410.x);
                        let _e6416 = ((_e6405 * vec2<f32>(_e6410.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6417 = floor(_e6416);
                        let _e6418 = (_e6416 - _e6417);
                        let _e6420 = i32(_e6417.x);
                        let _e6422 = i32(_e6417.y);
                        phi_25756_ = _e6420;
                        if (_e6420 < 0i) {
                            phi_25756_ = (_e6420 + _e6410.y);
                        }
                        let _e6427 = phi_25756_;
                        phi_25757_ = _e6427;
                        if (_e6427 >= _e6410.y) {
                            phi_25757_ = (_e6427 - _e6410.y);
                        }
                        let _e6432 = phi_25757_;
                        let _e6433 = (_e6432 + 1i);
                        let _e6435 = select(_e6433, 0i, (_e6433 == _e6410.y));
                        let _e6442 = (_e6412 + (max(_e6422, 0i) * _e6410.y));
                        let _e6443 = (_e6442 + _e6432);
                        let _e6448 = global_5.member[(_e6443 >> bitcast<u32>(1i))];
                        if ((_e6443 & 1i) == 0i) {
                            phi_25763_ = _e6448.xy;
                        } else {
                            phi_25763_ = _e6448.zw;
                        }
                        let _e6454 = phi_25763_;
                        let _e6456 = unpack2x16float(_e6454.x);
                        let _e6463 = (_e6442 + _e6435);
                        let _e6468 = global_5.member[(_e6463 >> bitcast<u32>(1i))];
                        if ((_e6463 & 1i) == 0i) {
                            phi_25765_ = _e6468.xy;
                        } else {
                            phi_25765_ = _e6468.zw;
                        }
                        let _e6474 = phi_25765_;
                        let _e6476 = unpack2x16float(_e6474.x);
                        let _e6484 = (_e6412 + (min((_e6422 + 1i), (_e6410.z - 1i)) * _e6410.y));
                        let _e6485 = (_e6484 + _e6432);
                        let _e6490 = global_5.member[(_e6485 >> bitcast<u32>(1i))];
                        if ((_e6485 & 1i) == 0i) {
                            phi_25768_ = _e6490.xy;
                        } else {
                            phi_25768_ = _e6490.zw;
                        }
                        let _e6496 = phi_25768_;
                        let _e6498 = unpack2x16float(_e6496.x);
                        let _e6505 = (_e6484 + _e6435);
                        let _e6510 = global_5.member[(_e6505 >> bitcast<u32>(1i))];
                        if ((_e6505 & 1i) == 0i) {
                            phi_25769_ = _e6510.xy;
                        } else {
                            phi_25769_ = _e6510.zw;
                        }
                        let _e6516 = phi_25769_;
                        let _e6518 = unpack2x16float(_e6516.x);
                        let _e6526 = vec3(_e6418.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6534 = local_7[(_e6408 + 1i)];
                        let _e6536 = (_e6394 + _e6534.x);
                        let _e6540 = ((_e6405 * vec2<f32>(_e6534.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6541 = floor(_e6540);
                        let _e6542 = (_e6540 - _e6541);
                        let _e6544 = i32(_e6541.x);
                        let _e6546 = i32(_e6541.y);
                        phi_25770_ = _e6544;
                        if (_e6544 < 0i) {
                            phi_25770_ = (_e6544 + _e6534.y);
                        }
                        let _e6551 = phi_25770_;
                        phi_25771_ = _e6551;
                        if (_e6551 >= _e6534.y) {
                            phi_25771_ = (_e6551 - _e6534.y);
                        }
                        let _e6556 = phi_25771_;
                        let _e6557 = (_e6556 + 1i);
                        let _e6559 = select(_e6557, 0i, (_e6557 == _e6534.y));
                        let _e6566 = (_e6536 + (max(_e6546, 0i) * _e6534.y));
                        let _e6567 = (_e6566 + _e6556);
                        let _e6572 = global_5.member[(_e6567 >> bitcast<u32>(1i))];
                        if ((_e6567 & 1i) == 0i) {
                            phi_25777_ = _e6572.xy;
                        } else {
                            phi_25777_ = _e6572.zw;
                        }
                        let _e6578 = phi_25777_;
                        let _e6580 = unpack2x16float(_e6578.x);
                        let _e6587 = (_e6566 + _e6559);
                        let _e6592 = global_5.member[(_e6587 >> bitcast<u32>(1i))];
                        if ((_e6587 & 1i) == 0i) {
                            phi_25779_ = _e6592.xy;
                        } else {
                            phi_25779_ = _e6592.zw;
                        }
                        let _e6598 = phi_25779_;
                        let _e6600 = unpack2x16float(_e6598.x);
                        let _e6608 = (_e6536 + (min((_e6546 + 1i), (_e6534.z - 1i)) * _e6534.y));
                        let _e6609 = (_e6608 + _e6556);
                        let _e6614 = global_5.member[(_e6609 >> bitcast<u32>(1i))];
                        if ((_e6609 & 1i) == 0i) {
                            phi_25782_ = _e6614.xy;
                        } else {
                            phi_25782_ = _e6614.zw;
                        }
                        let _e6620 = phi_25782_;
                        let _e6622 = unpack2x16float(_e6620.x);
                        let _e6629 = (_e6608 + _e6559);
                        let _e6634 = global_5.member[(_e6629 >> bitcast<u32>(1i))];
                        if ((_e6629 & 1i) == 0i) {
                            phi_25783_ = _e6634.xy;
                        } else {
                            phi_25783_ = _e6634.zw;
                        }
                        let _e6640 = phi_25783_;
                        let _e6642 = unpack2x16float(_e6640.x);
                        let _e6650 = vec3(_e6542.x);
                        let _e6663 = (_e6343 * (1f - _e6286));
                        phi_26586_ = (_e6284 + ((mix(mix(mix(vec3<f32>(_e6456.x, _e6456.y, unpack2x16float(_e6454.y).x), vec3<f32>(_e6476.x, _e6476.y, unpack2x16float(_e6474.y).x), _e6526), mix(vec3<f32>(_e6498.x, _e6498.y, unpack2x16float(_e6496.y).x), vec3<f32>(_e6518.x, _e6518.y, unpack2x16float(_e6516.y).x), _e6526), vec3(_e6418.y)), mix(mix(vec3<f32>(_e6580.x, _e6580.y, unpack2x16float(_e6578.y).x), vec3<f32>(_e6600.x, _e6600.y, unpack2x16float(_e6598.y).x), _e6650), mix(vec3<f32>(_e6622.x, _e6622.y, unpack2x16float(_e6620.y).x), vec3<f32>(_e6642.x, _e6642.y, unpack2x16float(_e6640.y).x), _e6650), vec3(_e6542.y)), vec3((_e6406 - f32(_e6408)))) * _e6354.w) * _e6663));
                        phi_26585_ = (_e6286 + _e6663);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6668 = phi_26586_;
                        let _e6670 = phi_26585_;
                        phi_25818_ = _e6668;
                        phi_25752_ = _e6670;
                        phi_25751_ = (_e6288 + 1i);
                    }
                }
                let _e6673 = local_67;
                let _e6677 = local_68;
                let _e6678 = (_e6677 + (_e6279 * (1f - _e6673)));
                phi_5459_ = _e2088;
                if _e2088 {
                    let _e6681 = global.member_33[2u];
                    phi_5459_ = (_e6681 > 0.5f);
                }
                let _e6684 = phi_5459_;
                phi_25928_ = _e6678;
                if _e6684 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6687 = global.member_31;
                            let _e6688 = _e6687.xyz;
                            let _e6691 = global.member_33[0u];
                            let _e6696 = global.member_31[3u];
                            let _e6705 = global.member_32[1u];
                            let _e6711 = global.member_32[0u];
                            let _e6714 = (((_e6711 * (1f - smoothstep((_e6691 * 0.5f), _e6691, abs((dot(_e6688, _e1293) - _e6696))))) * smoothstep(0.5f, 0.9f, dot(_e1300, _e6688))) * (1f - smoothstep((_e6705 * 0.5f), _e6705, _e4364)));
                            if (_e6714 <= 0f) {
                                phi_25894_ = _e6678;
                                break;
                            }
                            let _e6721 = global.member_32[3u];
                            let _e6723 = (_e1293 + ((_e1285 - (_e6688 * dot(_e1285, _e6688))) * _e6721));
                            let _e6725 = global.member_30;
                            let _e6730 = (_e6725 * vec4<f32>(_e6723.x, _e6723.y, _e6723.z, 1f));
                            let _e6742 = global.member_32[2u];
                            phi_25893_ = 0f;
                            phi_25892_ = vec3<f32>(0f, 0f, 0f);
                            phi_25891_ = 0i;
                            loop {
                                let _e6745 = phi_25893_;
                                let _e6747 = phi_25892_;
                                let _e6749 = phi_25891_;
                                local_69 = _e6747;
                                local_70 = _e6745;
                                if (_e6749 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6751 = f32(_e6749);
                                    let _e6756 = (_e6751 * 2.3999631f);
                                    let _e6760 = global.member_33[1u];
                                    let _e6765 = ((((vec2<f32>(_e6730.x, -(_e6730.y)) / vec2(_e6730.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6756) * _e6760), sin(_e6756)) * (sqrt(((_e6751 + 0.5f) * 0.083333336f)) * (_e6742 * _e4364))));
                                    let _e6767 = min(_e6765, (vec2<f32>(1f, 1f) - _e6765));
                                    let _e6771 = smoothstep(0f, 0.04f, min(_e6767.x, _e6767.y));
                                    let _e6773 = textureSampleLevel(global_24, global_7, clamp(_e6765, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6774 = _e6773.xyz;
                                    phi_25893_ = (_e6745 + (_e6773.w * _e6771));
                                    phi_25892_ = (_e6747 + ((_e6774 / (vec3<f32>(1f, 1f, 1f) - min(_e6774, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6771));
                                    phi_25891_ = (_e6749 + 1i);
                                }
                            }
                            let _e6785 = local_69;
                            let _e6788 = local_70;
                            phi_25894_ = mix(_e6678, ((_e6785 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6678 * (1f - (_e6788 * 0.083333336f)))), vec3(_e6714));
                            break;
                        }
                    }
                    let _e6796 = phi_25894_;
                    phi_25928_ = _e6796;
                }
                let _e6798 = phi_25928_;
                phi_25927_ = _e6798;
            }
            let _e6800 = phi_25927_;
            phi_26186_ = (_e4829 + (((_e4824 * (_e6114 - _e4693)) + (_e4822 * (_e6800 - _e4817))) * _e2174));
        }
        let _e6809 = phi_26186_;
        let _e6812 = global.member_13[3u];
        phi_26264_ = _e6809;
        if (_e6812 > 0.5f) {
            let _e6815 = global.member_11;
            let _e6820 = global.member_11[3u];
            let _e6822 = global_3;
            let _e6823 = _e6822.xy;
            let _e6825 = global.member_12;
            let _e6830 = global.member_13;
            let _e6833 = clamp(floor((_e6823 * _e6825.xy)), vec2<f32>(0f, 0f), (_e6830.xy - vec2<f32>(1f, 1f)));
            let _e6838 = global.member_12[2u];
            let _e6842 = global.member_12[3u];
            let _e6847 = global.member_13[2u];
            let _e6852 = global.member_13[1u];
            let _e6858 = global.member_13[0u];
            let _e6862 = u32(((((clamp(floor(((log2(max((dot(_e6815.xyz, _e1293) + _e6820), 0.000001f)) * _e6838) + _e6842)), 0f, (_e6847 - 1f)) * _e6852) + _e6833.y) * _e6858) + _e6833.x));
            let _e6869 = global_22.member[(_e6862 >> bitcast<u32>(2i))][(_e6862 & 3u)];
            let _e6870 = (_e6869 & 65535u);
            phi_26185_ = _e6809;
            phi_26029_ = _e6870;
            loop {
                let _e6874 = phi_26185_;
                let _e6876 = phi_26029_;
                local_93 = _e6874;
                if (_e6876 < (_e6870 + (_e6869 >> bitcast<u32>(16i)))) {
                    let _e6879 = (_e6876 / 3u);
                    let _e6886 = global_23.member[(_e6879 >> bitcast<u32>(2i))][(_e6879 & 3u)];
                    let _e6892 = ((_e6886 >> bitcast<u32>(((_e6876 - (_e6879 * 3u)) * 10u))) & 1023u);
                    let _e6895 = global_18.member[_e6892];
                    let _e6897 = (_e6895.xyz - _e1293);
                    let _e6898 = dot(_e6897, _e6897);
                    let _e6900 = (_e6898 * _e6895.w);
                    let _e6903 = clamp((1f - (_e6900 * _e6900)), 0f, 1f);
                    let _e6906 = (_e6897 * inverseSqrt(max(_e6898, 0.00000001f)));
                    let _e6909 = global_20.member[_e6892];
                    let _e6912 = global_21.member[_e6892];
                    let _e6920 = clamp(((dot(-(_e6906), _e6912.xyz) * _e6909.w) + _e6912.w), 0f, 1f);
                    let _e6927 = (_e6909.xyz * ((((_e6903 * _e6903) * _e6920) * _e6920) / max(_e6898, 0.0001f)));
                    phi_26183_ = _e6927;
                    if _e1303 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6931 = global.member_21[2u];
                                let _e6932 = u32(_e6931);
                                if (_e6892 < _e6932) {
                                    let _e6936 = global.member_26[_e6892];
                                    let _e6939 = global.member_15[_e6892];
                                    let _e6948 = (_e6936.z * max((_e6939 * vec4<f32>(_e1293.x, _e1293.y, _e1293.z, 1f)).w, 0f));
                                    let _e6951 = global.member_25[0u];
                                    let _e6957 = global.member_25[1u];
                                    let _e6960 = ((_e1293 + (_e1300 * (_e6948 * _e6951))) + (_e6906 * (_e6948 * _e6957)));
                                    let _e6965 = (_e6939 * vec4<f32>(_e6960.x, _e6960.y, _e6960.z, 1f));
                                    if (_e6965.w <= 0f) {
                                        phi_26066_ = 1f;
                                        break;
                                    }
                                    let _e6970 = (_e6965.xyz / vec3(_e6965.w));
                                    let _e6972 = (_e6970.x < 0f);
                                    phi_18500_ = _e6972;
                                    if !(_e6972) {
                                        phi_18500_ = (_e6970.x > 1f);
                                    }
                                    let _e6976 = phi_18500_;
                                    phi_18507_ = _e6976;
                                    if !(_e6976) {
                                        phi_18507_ = (_e6970.y < 0f);
                                    }
                                    let _e6981 = phi_18507_;
                                    phi_18514_ = _e6981;
                                    if !(_e6981) {
                                        phi_18514_ = (_e6970.y > 1f);
                                    }
                                    let _e6986 = phi_18514_;
                                    phi_18521_ = _e6986;
                                    if !(_e6986) {
                                        phi_18521_ = (_e6970.z > 1f);
                                    }
                                    let _e6991 = phi_18521_;
                                    if _e6991 {
                                        phi_26066_ = 1f;
                                        break;
                                    }
                                    let _e6994 = _e6936.xy;
                                    let _e6996 = global.member_23;
                                    let _e6997 = _e6996.zw;
                                    let _e7000 = global.member_25[3u];
                                    let _e7002 = (_e6994 + (_e6970.xy * _e6997));
                                    let _e7004 = global.member_22;
                                    let _e7005 = _e7004.xy;
                                    let _e7006 = (_e7005 * 0.5f);
                                    let _e7007 = (_e6994 + _e7006);
                                    let _e7009 = ((_e6994 + _e6997) - _e7006);
                                    let _e7014 = vec4<f32>(_e7007.x, _e7007.y, _e7009.x, _e7009.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7018 = global.member_25[2u];
                                            let _e7019 = i32(_e7018);
                                            if (_e7019 > 0i) {
                                                let _e7024 = global.member_10[3u];
                                                let _e7032 = (fract((52.982918f * fract(dot((_e6823 + vec2((5.588238f * _e7024))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26065_ = vec2<f32>(cos(_e7032), sin(_e7032));
                                                phi_26063_ = 0f;
                                                phi_26062_ = 0f;
                                                phi_26061_ = 0i;
                                                loop {
                                                    let _e7039 = phi_26065_;
                                                    let _e7041 = phi_26063_;
                                                    let _e7043 = phi_26062_;
                                                    let _e7045 = phi_26061_;
                                                    local_71 = _e7043;
                                                    local_72 = _e7041;
                                                    if (_e7045 < _e7019) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7049 = ((f32(_e7045) + 0.5f) * (1f / f32(_e7019)));
                                                        let _e7053 = (1f - (0.5f * _e7049));
                                                        let _e7058 = clamp((_e7002 + ((_e7039 * sqrt(_e7049)) * (_e7005 * _e7000))), _e7014.xy, _e7014.zw);
                                                        let _e7063 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7058.x, _e7058.y, _e6970.z).xy, _e6970.z);
                                                        phi_26065_ = vec2<f32>(((_e7039.x * -0.7373688f) - (_e7039.y * 0.6754903f)), ((_e7039.x * 0.6754903f) + (_e7039.y * -0.7373688f)));
                                                        phi_26063_ = (_e7041 + _e7053);
                                                        phi_26062_ = (_e7043 + (_e7053 * _e7063));
                                                        phi_26061_ = (_e7045 + 1i);
                                                    }
                                                }
                                                let _e7078 = local_71;
                                                let _e7080 = local_72;
                                                phi_26064_ = (_e7078 / _e7080);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7085 = global.member_22[2u];
                                                    let _e7086 = i32(_e7085);
                                                    if (_e7086 <= 0i) {
                                                        let _e7090 = clamp(_e7002, _e7014.xy, _e7014.zw);
                                                        let _e7095 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7090.x, _e7090.y, _e6970.z).xy, _e6970.z);
                                                        phi_26060_ = _e7095;
                                                        break;
                                                    }
                                                    let _e7097 = ((_e7002 / _e7005) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7098 = floor(_e7097);
                                                    let _e7099 = (_e7097 - _e7098);
                                                    let _e7101 = (_e7086 == 1i);
                                                    if _e7101 {
                                                        let _e7102 = (_e7099 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7102);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7102);
                                                        let _e7108 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7099) / _e7108) - vec2<f32>(1f, 1f));
                                                        let _e7112 = local_3[1i];
                                                        local_4[1i] = ((_e7099 / _e7112) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7116 = (_e7099 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7116);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7116);
                                                        let _e7124 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7099 * 2f)) / _e7124) - vec2<f32>(2f, 2f));
                                                        let _e7129 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7099) / _e7129);
                                                        let _e7132 = local_3[2i];
                                                        local_4[2i] = ((_e7099 / _e7132) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7137 = select(3i, 2i, _e7101);
                                                    phi_26053_ = 0f;
                                                    phi_26050_ = 0i;
                                                    loop {
                                                        let _e7139 = phi_26053_;
                                                        let _e7141 = phi_26050_;
                                                        local_73 = _e7139;
                                                        if (_e7141 < _e7137) {
                                                            phi_26059_ = _e7139;
                                                            phi_26056_ = 0i;
                                                            loop {
                                                                let _e7144 = phi_26059_;
                                                                let _e7146 = phi_26056_;
                                                                local_91 = _e7144;
                                                                if (_e7146 < _e7137) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7150 = local_4[_e7146][0u];
                                                                    let _e7153 = local_4[_e7141][1u];
                                                                    let _e7159 = clamp((_e7005 * ((_e7098 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7150, _e7153))), _e7014.xy, _e7014.zw);
                                                                    let _e7162 = local_3[_e7146][0u];
                                                                    let _e7165 = local_3[_e7141][1u];
                                                                    let _e7171 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7159.x, _e7159.y, _e6970.z).xy, _e6970.z);
                                                                    phi_26059_ = (_e7144 + ((_e7162 * _e7165) * _e7171));
                                                                    phi_26056_ = (_e7146 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9284 = local_91;
                                                            phi_26053_ = _e9284;
                                                            phi_26050_ = (_e7141 + 1i);
                                                        }
                                                    }
                                                    let _e7177 = local_73;
                                                    phi_26060_ = (_e7177 * select(0.0069444445f, 0.0625f, _e7101));
                                                    break;
                                                }
                                            }
                                            let _e7180 = phi_26060_;
                                            phi_26064_ = _e7180;
                                            break;
                                        }
                                    }
                                    let _e7182 = phi_26064_;
                                    phi_26066_ = _e7182;
                                    break;
                                }
                                let _e7183 = (_e6892 - _e6932);
                                let _e7186 = global.member_21[3u];
                                if (_e7183 >= u32(_e7186)) {
                                    phi_26066_ = 1f;
                                    break;
                                }
                                let _e7191 = global.member_27[_e7183];
                                let _e7194 = global.member_28[_e7183];
                                let _e7196 = _e7191.xyz;
                                let _e7199 = (_e7191.w * length((_e1293 - _e7196)));
                                let _e7202 = global.member_25[0u];
                                let _e7208 = global.member_25[1u];
                                let _e7212 = (((_e1293 + (_e1300 * (_e7199 * _e7202))) + (_e6906 * (_e7199 * _e7208))) - _e7196);
                                let _e7213 = abs(_e7212);
                                let _e7216 = (_e7213.x >= _e7213.y);
                                phi_18593_ = _e7216;
                                if _e7216 {
                                    phi_18593_ = (_e7213.x >= _e7213.z);
                                }
                                let _e7220 = phi_18593_;
                                if _e7220 {
                                    phi_26032_ = select(1i, 0i, (_e7212.x > 0f));
                                    phi_26030_ = _e7213.x;
                                } else {
                                    let _e7225 = (_e7213.y >= _e7213.z);
                                    if _e7225 {
                                        phi_26033_ = select(3i, 2i, (_e7212.y > 0f));
                                    } else {
                                        phi_26033_ = select(5i, 4i, (_e7212.z > 0f));
                                    }
                                    let _e7233 = phi_26033_;
                                    phi_26032_ = _e7233;
                                    phi_26030_ = select(_e7213.z, _e7213.y, _e7225);
                                }
                                let _e7236 = phi_26032_;
                                let _e7238 = phi_26030_;
                                if (_e7238 <= 0f) {
                                    phi_26066_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7241 = local_5[_e7236];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7244 = local_6[_e7236];
                                let _e7249 = global.member_24[2u];
                                let _e7252 = (vec2<f32>(dot(_e7212, _e7241), dot(_e7212, _e7244)) / vec2((_e7238 * _e7249)));
                                let _e7256 = (_e7194.z + (_e7194.w / _e7238));
                                if (_e7256 > 1f) {
                                    phi_26066_ = 1f;
                                    break;
                                }
                                let _e7271 = global.member_24;
                                let _e7272 = _e7271.xy;
                                let _e7274 = (_e7194.xy + (vec2<f32>(f32((_e7236 - (i32(floor((f32(_e7236) / f32(3i)))) * 3i))), f32((_e7236 / 3i))) * _e7272));
                                let _e7284 = global.member_25[3u];
                                let _e7286 = (_e7274 + (vec2<f32>((0.5f + (0.5f * _e7252.x)), (0.5f - (0.5f * _e7252.y))) * _e7272));
                                let _e7288 = global.member_22;
                                let _e7289 = _e7288.xy;
                                let _e7290 = (_e7289 * 0.5f);
                                let _e7291 = (_e7274 + _e7290);
                                let _e7293 = ((_e7274 + _e7272) - _e7290);
                                let _e7298 = vec4<f32>(_e7291.x, _e7291.y, _e7293.x, _e7293.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7302 = global.member_25[2u];
                                        let _e7303 = i32(_e7302);
                                        if (_e7303 > 0i) {
                                            let _e7308 = global.member_10[3u];
                                            let _e7316 = (fract((52.982918f * fract(dot((_e6823 + vec2((5.588238f * _e7308))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26049_ = vec2<f32>(cos(_e7316), sin(_e7316));
                                            phi_26047_ = 0f;
                                            phi_26046_ = 0f;
                                            phi_26045_ = 0i;
                                            loop {
                                                let _e7323 = phi_26049_;
                                                let _e7325 = phi_26047_;
                                                let _e7327 = phi_26046_;
                                                let _e7329 = phi_26045_;
                                                local_74 = _e7327;
                                                local_75 = _e7325;
                                                if (_e7329 < _e7303) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7333 = ((f32(_e7329) + 0.5f) * (1f / f32(_e7303)));
                                                    let _e7337 = (1f - (0.5f * _e7333));
                                                    let _e7342 = clamp((_e7286 + ((_e7323 * sqrt(_e7333)) * (_e7289 * _e7284))), _e7298.xy, _e7298.zw);
                                                    let _e7347 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7342.x, _e7342.y, _e7256).xy, _e7256);
                                                    phi_26049_ = vec2<f32>(((_e7323.x * -0.7373688f) - (_e7323.y * 0.6754903f)), ((_e7323.x * 0.6754903f) + (_e7323.y * -0.7373688f)));
                                                    phi_26047_ = (_e7325 + _e7337);
                                                    phi_26046_ = (_e7327 + (_e7337 * _e7347));
                                                    phi_26045_ = (_e7329 + 1i);
                                                }
                                            }
                                            let _e7362 = local_74;
                                            let _e7364 = local_75;
                                            phi_26048_ = (_e7362 / _e7364);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7369 = global.member_22[2u];
                                                let _e7370 = i32(_e7369);
                                                if (_e7370 <= 0i) {
                                                    let _e7374 = clamp(_e7286, _e7298.xy, _e7298.zw);
                                                    let _e7379 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7374.x, _e7374.y, _e7256).xy, _e7256);
                                                    phi_26044_ = _e7379;
                                                    break;
                                                }
                                                let _e7381 = ((_e7286 / _e7289) + vec2<f32>(0.5f, 0.5f));
                                                let _e7382 = floor(_e7381);
                                                let _e7383 = (_e7381 - _e7382);
                                                let _e7385 = (_e7370 == 1i);
                                                if _e7385 {
                                                    let _e7386 = (_e7383 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7386);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7386);
                                                    let _e7392 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7383) / _e7392) - vec2<f32>(1f, 1f));
                                                    let _e7396 = local_1[1i];
                                                    local_2[1i] = ((_e7383 / _e7396) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7400 = (_e7383 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7400);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7400);
                                                    let _e7408 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7383 * 2f)) / _e7408) - vec2<f32>(2f, 2f));
                                                    let _e7413 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7383) / _e7413);
                                                    let _e7416 = local_1[2i];
                                                    local_2[2i] = ((_e7383 / _e7416) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7421 = select(3i, 2i, _e7385);
                                                phi_26037_ = 0f;
                                                phi_26034_ = 0i;
                                                loop {
                                                    let _e7423 = phi_26037_;
                                                    let _e7425 = phi_26034_;
                                                    local_76 = _e7423;
                                                    if (_e7425 < _e7421) {
                                                        phi_26043_ = _e7423;
                                                        phi_26040_ = 0i;
                                                        loop {
                                                            let _e7428 = phi_26043_;
                                                            let _e7430 = phi_26040_;
                                                            local_92 = _e7428;
                                                            if (_e7430 < _e7421) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7434 = local_2[_e7430][0u];
                                                                let _e7437 = local_2[_e7425][1u];
                                                                let _e7443 = clamp((_e7289 * ((_e7382 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7434, _e7437))), _e7298.xy, _e7298.zw);
                                                                let _e7446 = local_1[_e7430][0u];
                                                                let _e7449 = local_1[_e7425][1u];
                                                                let _e7455 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7443.x, _e7443.y, _e7256).xy, _e7256);
                                                                phi_26043_ = (_e7428 + ((_e7446 * _e7449) * _e7455));
                                                                phi_26040_ = (_e7430 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9303 = local_92;
                                                        phi_26037_ = _e9303;
                                                        phi_26034_ = (_e7425 + 1i);
                                                    }
                                                }
                                                let _e7461 = local_76;
                                                phi_26044_ = (_e7461 * select(0.0069444445f, 0.0625f, _e7385));
                                                break;
                                            }
                                        }
                                        let _e7464 = phi_26044_;
                                        phi_26048_ = _e7464;
                                        break;
                                    }
                                }
                                let _e7466 = phi_26048_;
                                phi_26066_ = _e7466;
                                break;
                            }
                        }
                        let _e7468 = phi_26066_;
                        phi_26183_ = (_e6927 * _e7468);
                    }
                    let _e7471 = phi_26183_;
                    let _e7473 = normalize((_e6906 + _e1295));
                    let _e7475 = clamp(dot(_e1285, _e6906), 0f, 1f);
                    let _e7477 = clamp(dot(_e1285, _e7473), 0f, 1f);
                    let _e7483 = (_e4369 + (_e4406 * pow((1f - clamp(dot(_e1295, _e7473), 0f, 1f)), 5f)));
                    let _e7486 = (((_e7477 * _e7477) * _e4411) + 1f);
                    local_90 = (_e6874 + (((((vec3<f32>(1f, 1f, 1f) - _e7483) * _e4367) + ((_e7483 * ((_e4409 / ((3.1415927f * _e7486) * _e7486)) * (0.5f / max(((_e7475 * _e4421) + (_e4401 * sqrt((((_e7475 * _e7475) * _e4418) + _e4409)))), 0.00001f)))) * 3.1415927f)) * _e7475) * _e7471));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9270 = local_90;
                    phi_26185_ = _e9270;
                    phi_26029_ = (_e6876 + bitcast<u32>(1i));
                }
            }
            let _e9314 = local_93;
            phi_26264_ = _e9314;
        }
        let _e7511 = phi_26264_;
        phi_26260_ = _e7511;
    }
    let _e7513 = phi_26260_;
    let _e7516 = global_10.member_1[1u];
    let _e7520 = global_10.member_5;
    let _e7522 = textureSample(global_33, global_7, _e310);
    let _e7525 = global_30;
    let _e7530 = global_32[2u];
    let _e7534 = -(length(_e1294));
    let _e7537 = global.member_7[3u];
    let _e7543 = global.member_9[3u];
    phi_26350_ = (1f - exp((_e7534 * _e7537)));
    if (_e7543 != 0f) {
        let _e7547 = (_e7543 * (_e1293 - _e1292).y);
        if (abs(_e7547) < 0.0001f) {
            phi_26347_ = (1f - (0.5f * _e7547));
        } else {
            phi_26347_ = ((1f - exp(min(-(_e7547), 60f))) / _e7547);
        }
        let _e7558 = phi_26347_;
        let _e7562 = global.member_6[1u];
        let _e7565 = global.member_6[3u];
        phi_26350_ = (1f - exp(((_e7534 * (_e7537 * exp(min((-(_e7543) * (_e7562 - _e7565)), 30f)))) * _e7558)));
    }
    let _e7576 = phi_26350_;
    let _e7578 = global.member_7;
    let _e7584 = global.member_34[2u];
    phi_26401_ = mix((mix(_e7513, _e2080, vec3(_e7516)) + (((_e7520.xyz * _e7522.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7525.yzw)) * _e7530)), _e7578.xyz, vec3(_e7576));
    if (_e7584 > 0.5f) {
        let _e7588 = global.member_29[0u];
        if (_e7588 > 0.5f) {
            let _e7591 = global.member_29;
            let _e7598 = ((_e7591.z * _e1285.x) - (_e7591.w * _e1285.z));
            let _e7602 = ((_e7591.w * _e1285.x) + (_e7591.z * _e1285.z));
            let _e7606 = (1.092548f * _e7598);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1285.y), (0.488603f * _e7602), (0.488603f * _e7598), (_e7606 * _e1285.y), ((1.092548f * _e1285.y) * _e7602), (0.315392f * (((3f * _e7602) * _e7602) - 1f)), (_e7606 * _e7602), (0.546274f * ((_e7598 * _e7598) - (_e1285.y * _e1285.y))));
            phi_26360_ = vec3<f32>(0f, 0f, 0f);
            phi_26359_ = 0i;
            loop {
                let _e7621 = phi_26360_;
                let _e7623 = phi_26359_;
                local_77 = _e7621;
                if (_e7623 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7627 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e7623, 0i)), 0i);
                    let _e7630 = local[_e7623];
                    phi_26360_ = (_e7621 + (_e7627.xyz * _e7630));
                    phi_26359_ = (_e7623 + 1i);
                }
            }
            let _e7635 = local_77;
            let _e7639 = global.member_29[1u];
            phi_26361_ = (max(_e7635, vec3<f32>(0f, 0f, 0f)) * _e7639);
        } else {
            let _e7642 = global.member_9;
            let _e7645 = global.member_8;
            let _e7654 = global.member_8[3u];
            phi_26361_ = (mix(_e7642.xyz, _e7645.xyz, vec3(((_e1285.y * 0.5f) + 0.5f))) * _e7654);
        }
        let _e7657 = phi_26361_;
        let _e7660 = global.member_34[1u];
        phi_26366_ = _e7657;
        if (_e7660 > 0.5f) {
            let _e7665 = global.member_34[0u];
            phi_26365_ = _e7657;
            phi_26364_ = 0i;
            loop {
                let _e7668 = phi_26365_;
                let _e7670 = phi_26364_;
                local_94 = _e7668;
                if (_e7670 < i32(_e7660)) {
                    let _e7673 = (8i * (i32(_e7665) + _e7670));
                    let _e7677 = global_5.member[(_e7673 + 3i)];
                    let _e7678 = bitcast<vec4<f32>>(_e7677);
                    let _e7681 = global_5.member[_e7673];
                    let _e7682 = bitcast<vec4<f32>>(_e7681);
                    let _e7686 = global_5.member[(_e7673 + 1i)];
                    let _e7687 = bitcast<vec4<f32>>(_e7686);
                    let _e7691 = global_5.member[(_e7673 + 2i)];
                    let _e7692 = bitcast<vec4<f32>>(_e7691);
                    let _e7693 = _e7682.xyz;
                    let _e7697 = _e7687.xyz;
                    let _e7701 = _e7692.xyz;
                    let _e7705 = vec3<f32>((dot(_e7693, _e1293) + _e7682.w), (dot(_e7697, _e1293) + _e7687.w), (dot(_e7701, _e1293) + _e7692.w));
                    let _e7706 = _e7678.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7710 = (_e7706 - abs(_e7705));
                            let _e7715 = min(_e7710.x, min(_e7710.y, _e7710.z));
                            if (_e7715 <= 0f) {
                                phi_26404_ = 0f;
                                break;
                            }
                            if (_e7678.w <= 0f) {
                                phi_26404_ = 1f;
                                break;
                            }
                            let _e7719 = min((_e7715 / _e7678.w), 1f);
                            phi_26404_ = ((_e7719 * _e7719) * (3f - (2f * _e7719)));
                            break;
                        }
                    }
                    let _e7725 = phi_26404_;
                    if (_e7725 <= 0f) {
                        phi_26615_ = _e7668;
                        continue;
                    }
                    let _e7730 = global_5.member[(_e7673 + 4i)];
                    let _e7732 = bitcast<vec4<f32>>(_e7730).xyz;
                    let _e7736 = global_5.member[(_e7673 + 5i)];
                    let _e7737 = bitcast<vec4<f32>>(_e7736);
                    let _e7742 = global_5.member[(_e7673 + 6i)][0u];
                    let _e7743 = bitcast<i32>(_e7742);
                    let _e7744 = dot(_e7693, _e1285);
                    let _e7745 = dot(_e7697, _e1285);
                    let _e7746 = dot(_e7701, _e1285);
                    let _e7747 = vec3<f32>(_e7744, _e7745, _e7746);
                    let _e7753 = ((_e1293 + (_e1285 * _e7737.x)) + (_e1295 * _e7737.y));
                    let _e7768 = clamp(((((vec3<f32>((dot(_e7693, _e7753) + _e7682.w), (dot(_e7697, _e7753) + _e7687.w), (dot(_e7701, _e7753) + _e7692.w)) + _e7706) / max((_e7706 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7732) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7732 - vec3<f32>(1f, 1f, 1f)));
                    let _e7769 = vec3<i32>(_e7732);
                    let _e7773 = min(vec3<i32>(_e7768), max((_e7769 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7775 = (_e7768 - vec3<f32>(_e7773));
                    let _e7776 = (0.488603f * _e7745);
                    let _e7777 = (0.488603f * _e7746);
                    let _e7778 = (0.488603f * _e7744);
                    let _e7779 = (1.092548f * _e7744);
                    let _e7780 = (_e7779 * _e7745);
                    let _e7782 = ((1.092548f * _e7745) * _e7746);
                    let _e7786 = (0.315392f * (((3f * _e7746) * _e7746) - 1f));
                    let _e7787 = (_e7779 * _e7746);
                    let _e7791 = (0.546274f * ((_e7744 * _e7744) - (_e7745 * _e7745)));
                    let _e7792 = (_e7769 - vec3<i32>(1i, 1i, 1i));
                    let _e7793 = min(_e7773, _e7792);
                    let _e7804 = (_e7743 + ((_e7793.x + (_e7769.x * (_e7793.y + (_e7769.y * _e7793.z)))) * 4i));
                    let _e7805 = (vec3<f32>(1f, 1f, 1f) - _e7775);
                    let _e7812 = ((((((vec3<f32>(_e7793) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7732) * _e7706) * 2f) - _e7706) - _e7705);
                    let _e7818 = (dot((_e7812 * inverseSqrt(max(dot(_e7812, _e7812), 0.0000000001f))), _e7747) + 1f);
                    let _e7821 = (_e7805.x * _e7805.y);
                    let _e7828 = (_e7804 + 3i);
                    let _e7832 = global_5.member[_e7828][1u];
                    let _e7837 = (((_e7821 * _e7805.z) * ((0.25f * (_e7818 * _e7818)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7832).y > 0.5f)));
                    let _e7840 = global_5.member[_e7804];
                    let _e7844 = global_5.member[(_e7804 + 1i)];
                    let _e7848 = global_5.member[(_e7804 + 2i)];
                    let _e7851 = global_5.member[_e7828];
                    let _e7853 = unpack2x16float(_e7840.x);
                    let _e7855 = unpack2x16float(_e7840.y);
                    let _e7857 = unpack2x16float(_e7840.z);
                    let _e7859 = unpack2x16float(_e7840.w);
                    let _e7861 = unpack2x16float(_e7844.x);
                    let _e7863 = unpack2x16float(_e7844.y);
                    let _e7865 = unpack2x16float(_e7844.z);
                    let _e7867 = unpack2x16float(_e7844.w);
                    let _e7869 = unpack2x16float(_e7848.x);
                    let _e7871 = unpack2x16float(_e7848.y);
                    let _e7873 = unpack2x16float(_e7848.z);
                    let _e7875 = unpack2x16float(_e7848.w);
                    let _e7877 = unpack2x16float(_e7851.x);
                    let _e7933 = ((((((((((vec3<f32>(_e7853.x, _e7853.y, _e7855.x) * 0.282095f) + (vec3<f32>(_e7855.y, _e7857.x, _e7857.y) * _e7776)) + (vec3<f32>(_e7859.x, _e7859.y, _e7861.x) * _e7777)) + (vec3<f32>(_e7861.y, _e7863.x, _e7863.y) * _e7778)) + (vec3<f32>(_e7865.x, _e7865.y, _e7867.x) * _e7780)) + (vec3<f32>(_e7867.y, _e7869.x, _e7869.y) * _e7782)) + (vec3<f32>(_e7871.x, _e7871.y, _e7873.x) * _e7786)) + (vec3<f32>(_e7873.y, _e7875.x, _e7875.y) * _e7787)) + (vec3<f32>(_e7877.x, _e7877.y, unpack2x16float(_e7851.y).x) * _e7791)) * _e7837);
                    let _e7939 = min((_e7773 + vec3<i32>(1i, 0i, 0i)), _e7792);
                    let _e7948 = (_e7743 + ((_e7939.x + (_e7769.x * (_e7939.y + (_e7769.y * _e7939.z)))) * 4i));
                    let _e7955 = ((((((vec3<f32>(_e7939) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7732) * _e7706) * 2f) - _e7706) - _e7705);
                    let _e7961 = (dot((_e7955 * inverseSqrt(max(dot(_e7955, _e7955), 0.0000000001f))), _e7747) + 1f);
                    let _e7963 = (_e7775.x * _e7805.y);
                    let _e7969 = (_e7948 + 3i);
                    let _e7973 = global_5.member[_e7969][1u];
                    let _e7978 = (((_e7963 * _e7805.z) * ((0.25f * (_e7961 * _e7961)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7973).y > 0.5f)));
                    let _e7981 = global_5.member[_e7948];
                    let _e7985 = global_5.member[(_e7948 + 1i)];
                    let _e7989 = global_5.member[(_e7948 + 2i)];
                    let _e7992 = global_5.member[_e7969];
                    let _e7994 = unpack2x16float(_e7981.x);
                    let _e7996 = unpack2x16float(_e7981.y);
                    let _e7998 = unpack2x16float(_e7981.z);
                    let _e8000 = unpack2x16float(_e7981.w);
                    let _e8002 = unpack2x16float(_e7985.x);
                    let _e8004 = unpack2x16float(_e7985.y);
                    let _e8006 = unpack2x16float(_e7985.z);
                    let _e8008 = unpack2x16float(_e7985.w);
                    let _e8010 = unpack2x16float(_e7989.x);
                    let _e8012 = unpack2x16float(_e7989.y);
                    let _e8014 = unpack2x16float(_e7989.z);
                    let _e8016 = unpack2x16float(_e7989.w);
                    let _e8018 = unpack2x16float(_e7992.x);
                    let _e8074 = ((((((((((vec3<f32>(_e7994.x, _e7994.y, _e7996.x) * 0.282095f) + (vec3<f32>(_e7996.y, _e7998.x, _e7998.y) * _e7776)) + (vec3<f32>(_e8000.x, _e8000.y, _e8002.x) * _e7777)) + (vec3<f32>(_e8002.y, _e8004.x, _e8004.y) * _e7778)) + (vec3<f32>(_e8006.x, _e8006.y, _e8008.x) * _e7780)) + (vec3<f32>(_e8008.y, _e8010.x, _e8010.y) * _e7782)) + (vec3<f32>(_e8012.x, _e8012.y, _e8014.x) * _e7786)) + (vec3<f32>(_e8014.y, _e8016.x, _e8016.y) * _e7787)) + (vec3<f32>(_e8018.x, _e8018.y, unpack2x16float(_e7992.y).x) * _e7791)) * _e7978);
                    let _e8081 = min((_e7773 + vec3<i32>(0i, 1i, 0i)), _e7792);
                    let _e8090 = (_e7743 + ((_e8081.x + (_e7769.x * (_e8081.y + (_e7769.y * _e8081.z)))) * 4i));
                    let _e8097 = ((((((vec3<f32>(_e8081) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7732) * _e7706) * 2f) - _e7706) - _e7705);
                    let _e8103 = (dot((_e8097 * inverseSqrt(max(dot(_e8097, _e8097), 0.0000000001f))), _e7747) + 1f);
                    let _e8105 = (_e7805.x * _e7775.y);
                    let _e8111 = (_e8090 + 3i);
                    let _e8115 = global_5.member[_e8111][1u];
                    let _e8120 = (((_e8105 * _e7805.z) * ((0.25f * (_e8103 * _e8103)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8115).y > 0.5f)));
                    let _e8123 = global_5.member[_e8090];
                    let _e8127 = global_5.member[(_e8090 + 1i)];
                    let _e8131 = global_5.member[(_e8090 + 2i)];
                    let _e8134 = global_5.member[_e8111];
                    let _e8136 = unpack2x16float(_e8123.x);
                    let _e8138 = unpack2x16float(_e8123.y);
                    let _e8140 = unpack2x16float(_e8123.z);
                    let _e8142 = unpack2x16float(_e8123.w);
                    let _e8144 = unpack2x16float(_e8127.x);
                    let _e8146 = unpack2x16float(_e8127.y);
                    let _e8148 = unpack2x16float(_e8127.z);
                    let _e8150 = unpack2x16float(_e8127.w);
                    let _e8152 = unpack2x16float(_e8131.x);
                    let _e8154 = unpack2x16float(_e8131.y);
                    let _e8156 = unpack2x16float(_e8131.z);
                    let _e8158 = unpack2x16float(_e8131.w);
                    let _e8160 = unpack2x16float(_e8134.x);
                    let _e8216 = ((((((((((vec3<f32>(_e8136.x, _e8136.y, _e8138.x) * 0.282095f) + (vec3<f32>(_e8138.y, _e8140.x, _e8140.y) * _e7776)) + (vec3<f32>(_e8142.x, _e8142.y, _e8144.x) * _e7777)) + (vec3<f32>(_e8144.y, _e8146.x, _e8146.y) * _e7778)) + (vec3<f32>(_e8148.x, _e8148.y, _e8150.x) * _e7780)) + (vec3<f32>(_e8150.y, _e8152.x, _e8152.y) * _e7782)) + (vec3<f32>(_e8154.x, _e8154.y, _e8156.x) * _e7786)) + (vec3<f32>(_e8156.y, _e8158.x, _e8158.y) * _e7787)) + (vec3<f32>(_e8160.x, _e8160.y, unpack2x16float(_e8134.y).x) * _e7791)) * _e8120);
                    let _e8223 = min((_e7773 + vec3<i32>(1i, 1i, 0i)), _e7792);
                    let _e8232 = (_e7743 + ((_e8223.x + (_e7769.x * (_e8223.y + (_e7769.y * _e8223.z)))) * 4i));
                    let _e8239 = ((((((vec3<f32>(_e8223) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7732) * _e7706) * 2f) - _e7706) - _e7705);
                    let _e8245 = (dot((_e8239 * inverseSqrt(max(dot(_e8239, _e8239), 0.0000000001f))), _e7747) + 1f);
                    let _e8246 = (_e7775.x * _e7775.y);
                    let _e8252 = (_e8232 + 3i);
                    let _e8256 = global_5.member[_e8252][1u];
                    let _e8261 = (((_e8246 * _e7805.z) * ((0.25f * (_e8245 * _e8245)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8256).y > 0.5f)));
                    let _e8264 = global_5.member[_e8232];
                    let _e8268 = global_5.member[(_e8232 + 1i)];
                    let _e8272 = global_5.member[(_e8232 + 2i)];
                    let _e8275 = global_5.member[_e8252];
                    let _e8277 = unpack2x16float(_e8264.x);
                    let _e8279 = unpack2x16float(_e8264.y);
                    let _e8281 = unpack2x16float(_e8264.z);
                    let _e8283 = unpack2x16float(_e8264.w);
                    let _e8285 = unpack2x16float(_e8268.x);
                    let _e8287 = unpack2x16float(_e8268.y);
                    let _e8289 = unpack2x16float(_e8268.z);
                    let _e8291 = unpack2x16float(_e8268.w);
                    let _e8293 = unpack2x16float(_e8272.x);
                    let _e8295 = unpack2x16float(_e8272.y);
                    let _e8297 = unpack2x16float(_e8272.z);
                    let _e8299 = unpack2x16float(_e8272.w);
                    let _e8301 = unpack2x16float(_e8275.x);
                    let _e8357 = ((((((((((vec3<f32>(_e8277.x, _e8277.y, _e8279.x) * 0.282095f) + (vec3<f32>(_e8279.y, _e8281.x, _e8281.y) * _e7776)) + (vec3<f32>(_e8283.x, _e8283.y, _e8285.x) * _e7777)) + (vec3<f32>(_e8285.y, _e8287.x, _e8287.y) * _e7778)) + (vec3<f32>(_e8289.x, _e8289.y, _e8291.x) * _e7780)) + (vec3<f32>(_e8291.y, _e8293.x, _e8293.y) * _e7782)) + (vec3<f32>(_e8295.x, _e8295.y, _e8297.x) * _e7786)) + (vec3<f32>(_e8297.y, _e8299.x, _e8299.y) * _e7787)) + (vec3<f32>(_e8301.x, _e8301.y, unpack2x16float(_e8275.y).x) * _e7791)) * _e8261);
                    let _e8364 = min((_e7773 + vec3<i32>(0i, 0i, 1i)), _e7792);
                    let _e8373 = (_e7743 + ((_e8364.x + (_e7769.x * (_e8364.y + (_e7769.y * _e8364.z)))) * 4i));
                    let _e8380 = ((((((vec3<f32>(_e8364) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7732) * _e7706) * 2f) - _e7706) - _e7705);
                    let _e8386 = (dot((_e8380 * inverseSqrt(max(dot(_e8380, _e8380), 0.0000000001f))), _e7747) + 1f);
                    let _e8393 = (_e8373 + 3i);
                    let _e8397 = global_5.member[_e8393][1u];
                    let _e8402 = (((_e7821 * _e7775.z) * ((0.25f * (_e8386 * _e8386)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8397).y > 0.5f)));
                    let _e8405 = global_5.member[_e8373];
                    let _e8409 = global_5.member[(_e8373 + 1i)];
                    let _e8413 = global_5.member[(_e8373 + 2i)];
                    let _e8416 = global_5.member[_e8393];
                    let _e8418 = unpack2x16float(_e8405.x);
                    let _e8420 = unpack2x16float(_e8405.y);
                    let _e8422 = unpack2x16float(_e8405.z);
                    let _e8424 = unpack2x16float(_e8405.w);
                    let _e8426 = unpack2x16float(_e8409.x);
                    let _e8428 = unpack2x16float(_e8409.y);
                    let _e8430 = unpack2x16float(_e8409.z);
                    let _e8432 = unpack2x16float(_e8409.w);
                    let _e8434 = unpack2x16float(_e8413.x);
                    let _e8436 = unpack2x16float(_e8413.y);
                    let _e8438 = unpack2x16float(_e8413.z);
                    let _e8440 = unpack2x16float(_e8413.w);
                    let _e8442 = unpack2x16float(_e8416.x);
                    let _e8498 = ((((((((((vec3<f32>(_e8418.x, _e8418.y, _e8420.x) * 0.282095f) + (vec3<f32>(_e8420.y, _e8422.x, _e8422.y) * _e7776)) + (vec3<f32>(_e8424.x, _e8424.y, _e8426.x) * _e7777)) + (vec3<f32>(_e8426.y, _e8428.x, _e8428.y) * _e7778)) + (vec3<f32>(_e8430.x, _e8430.y, _e8432.x) * _e7780)) + (vec3<f32>(_e8432.y, _e8434.x, _e8434.y) * _e7782)) + (vec3<f32>(_e8436.x, _e8436.y, _e8438.x) * _e7786)) + (vec3<f32>(_e8438.y, _e8440.x, _e8440.y) * _e7787)) + (vec3<f32>(_e8442.x, _e8442.y, unpack2x16float(_e8416.y).x) * _e7791)) * _e8402);
                    let _e8505 = min((_e7773 + vec3<i32>(1i, 0i, 1i)), _e7792);
                    let _e8514 = (_e7743 + ((_e8505.x + (_e7769.x * (_e8505.y + (_e7769.y * _e8505.z)))) * 4i));
                    let _e8521 = ((((((vec3<f32>(_e8505) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7732) * _e7706) * 2f) - _e7706) - _e7705);
                    let _e8527 = (dot((_e8521 * inverseSqrt(max(dot(_e8521, _e8521), 0.0000000001f))), _e7747) + 1f);
                    let _e8533 = (_e8514 + 3i);
                    let _e8537 = global_5.member[_e8533][1u];
                    let _e8542 = (((_e7963 * _e7775.z) * ((0.25f * (_e8527 * _e8527)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8537).y > 0.5f)));
                    let _e8545 = global_5.member[_e8514];
                    let _e8549 = global_5.member[(_e8514 + 1i)];
                    let _e8553 = global_5.member[(_e8514 + 2i)];
                    let _e8556 = global_5.member[_e8533];
                    let _e8558 = unpack2x16float(_e8545.x);
                    let _e8560 = unpack2x16float(_e8545.y);
                    let _e8562 = unpack2x16float(_e8545.z);
                    let _e8564 = unpack2x16float(_e8545.w);
                    let _e8566 = unpack2x16float(_e8549.x);
                    let _e8568 = unpack2x16float(_e8549.y);
                    let _e8570 = unpack2x16float(_e8549.z);
                    let _e8572 = unpack2x16float(_e8549.w);
                    let _e8574 = unpack2x16float(_e8553.x);
                    let _e8576 = unpack2x16float(_e8553.y);
                    let _e8578 = unpack2x16float(_e8553.z);
                    let _e8580 = unpack2x16float(_e8553.w);
                    let _e8582 = unpack2x16float(_e8556.x);
                    let _e8638 = ((((((((((vec3<f32>(_e8558.x, _e8558.y, _e8560.x) * 0.282095f) + (vec3<f32>(_e8560.y, _e8562.x, _e8562.y) * _e7776)) + (vec3<f32>(_e8564.x, _e8564.y, _e8566.x) * _e7777)) + (vec3<f32>(_e8566.y, _e8568.x, _e8568.y) * _e7778)) + (vec3<f32>(_e8570.x, _e8570.y, _e8572.x) * _e7780)) + (vec3<f32>(_e8572.y, _e8574.x, _e8574.y) * _e7782)) + (vec3<f32>(_e8576.x, _e8576.y, _e8578.x) * _e7786)) + (vec3<f32>(_e8578.y, _e8580.x, _e8580.y) * _e7787)) + (vec3<f32>(_e8582.x, _e8582.y, unpack2x16float(_e8556.y).x) * _e7791)) * _e8542);
                    let _e8645 = min((_e7773 + vec3<i32>(0i, 1i, 1i)), _e7792);
                    let _e8654 = (_e7743 + ((_e8645.x + (_e7769.x * (_e8645.y + (_e7769.y * _e8645.z)))) * 4i));
                    let _e8661 = ((((((vec3<f32>(_e8645) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7732) * _e7706) * 2f) - _e7706) - _e7705);
                    let _e8667 = (dot((_e8661 * inverseSqrt(max(dot(_e8661, _e8661), 0.0000000001f))), _e7747) + 1f);
                    let _e8673 = (_e8654 + 3i);
                    let _e8677 = global_5.member[_e8673][1u];
                    let _e8682 = (((_e8105 * _e7775.z) * ((0.25f * (_e8667 * _e8667)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8677).y > 0.5f)));
                    let _e8685 = global_5.member[_e8654];
                    let _e8689 = global_5.member[(_e8654 + 1i)];
                    let _e8693 = global_5.member[(_e8654 + 2i)];
                    let _e8696 = global_5.member[_e8673];
                    let _e8698 = unpack2x16float(_e8685.x);
                    let _e8700 = unpack2x16float(_e8685.y);
                    let _e8702 = unpack2x16float(_e8685.z);
                    let _e8704 = unpack2x16float(_e8685.w);
                    let _e8706 = unpack2x16float(_e8689.x);
                    let _e8708 = unpack2x16float(_e8689.y);
                    let _e8710 = unpack2x16float(_e8689.z);
                    let _e8712 = unpack2x16float(_e8689.w);
                    let _e8714 = unpack2x16float(_e8693.x);
                    let _e8716 = unpack2x16float(_e8693.y);
                    let _e8718 = unpack2x16float(_e8693.z);
                    let _e8720 = unpack2x16float(_e8693.w);
                    let _e8722 = unpack2x16float(_e8696.x);
                    let _e8778 = ((((((((((vec3<f32>(_e8698.x, _e8698.y, _e8700.x) * 0.282095f) + (vec3<f32>(_e8700.y, _e8702.x, _e8702.y) * _e7776)) + (vec3<f32>(_e8704.x, _e8704.y, _e8706.x) * _e7777)) + (vec3<f32>(_e8706.y, _e8708.x, _e8708.y) * _e7778)) + (vec3<f32>(_e8710.x, _e8710.y, _e8712.x) * _e7780)) + (vec3<f32>(_e8712.y, _e8714.x, _e8714.y) * _e7782)) + (vec3<f32>(_e8716.x, _e8716.y, _e8718.x) * _e7786)) + (vec3<f32>(_e8718.y, _e8720.x, _e8720.y) * _e7787)) + (vec3<f32>(_e8722.x, _e8722.y, unpack2x16float(_e8696.y).x) * _e7791)) * _e8682);
                    let _e8785 = min((_e7773 + vec3<i32>(1i, 1i, 1i)), _e7792);
                    let _e8794 = (_e7743 + ((_e8785.x + (_e7769.x * (_e8785.y + (_e7769.y * _e8785.z)))) * 4i));
                    let _e8801 = ((((((vec3<f32>(_e8785) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7732) * _e7706) * 2f) - _e7706) - _e7705);
                    let _e8807 = (dot((_e8801 * inverseSqrt(max(dot(_e8801, _e8801), 0.0000000001f))), _e7747) + 1f);
                    let _e8813 = (_e8794 + 3i);
                    let _e8817 = global_5.member[_e8813][1u];
                    let _e8822 = (((_e8246 * _e7775.z) * ((0.25f * (_e8807 * _e8807)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8817).y > 0.5f)));
                    let _e8825 = global_5.member[_e8794];
                    let _e8829 = global_5.member[(_e8794 + 1i)];
                    let _e8833 = global_5.member[(_e8794 + 2i)];
                    let _e8836 = global_5.member[_e8813];
                    let _e8838 = unpack2x16float(_e8825.x);
                    let _e8840 = unpack2x16float(_e8825.y);
                    let _e8842 = unpack2x16float(_e8825.z);
                    let _e8844 = unpack2x16float(_e8825.w);
                    let _e8846 = unpack2x16float(_e8829.x);
                    let _e8848 = unpack2x16float(_e8829.y);
                    let _e8850 = unpack2x16float(_e8829.z);
                    let _e8852 = unpack2x16float(_e8829.w);
                    let _e8854 = unpack2x16float(_e8833.x);
                    let _e8856 = unpack2x16float(_e8833.y);
                    let _e8858 = unpack2x16float(_e8833.z);
                    let _e8860 = unpack2x16float(_e8833.w);
                    let _e8862 = unpack2x16float(_e8836.x);
                    let _e8918 = ((((((((((vec3<f32>(_e8838.x, _e8838.y, _e8840.x) * 0.282095f) + (vec3<f32>(_e8840.y, _e8842.x, _e8842.y) * _e7776)) + (vec3<f32>(_e8844.x, _e8844.y, _e8846.x) * _e7777)) + (vec3<f32>(_e8846.y, _e8848.x, _e8848.y) * _e7778)) + (vec3<f32>(_e8850.x, _e8850.y, _e8852.x) * _e7780)) + (vec3<f32>(_e8852.y, _e8854.x, _e8854.y) * _e7782)) + (vec3<f32>(_e8856.x, _e8856.y, _e8858.x) * _e7786)) + (vec3<f32>(_e8858.y, _e8860.x, _e8860.y) * _e7787)) + (vec3<f32>(_e8862.x, _e8862.y, unpack2x16float(_e8836.y).x) * _e7791)) * _e8822);
                    let _e8923 = (((((((vec4<f32>(_e7933.x, _e7933.y, _e7933.z, _e7837) + vec4<f32>(_e8074.x, _e8074.y, _e8074.z, _e7978)) + vec4<f32>(_e8216.x, _e8216.y, _e8216.z, _e8120)) + vec4<f32>(_e8357.x, _e8357.y, _e8357.z, _e8261)) + vec4<f32>(_e8498.x, _e8498.y, _e8498.z, _e8402)) + vec4<f32>(_e8638.x, _e8638.y, _e8638.z, _e8542)) + vec4<f32>(_e8778.x, _e8778.y, _e8778.z, _e8682)) + vec4<f32>(_e8918.x, _e8918.y, _e8918.z, _e8822));
                    phi_26616_ = _e7668;
                    if (_e8923.w > 0.00001f) {
                        phi_26616_ = mix(_e7668, ((max(_e8923.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8923.w)) * _e7737.z), vec3(_e7725));
                    }
                    let _e8935 = phi_26616_;
                    phi_26615_ = _e8935;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8937 = phi_26615_;
                    phi_26365_ = _e8937;
                    phi_26364_ = (_e7670 + 1i);
                }
            }
            let _e9329 = local_94;
            phi_26366_ = _e9329;
        }
        let _e8940 = phi_26366_;
        phi_26401_ = (_e8940 * _e2174);
    }
    let _e8943 = phi_26401_;
    let _e8946 = global.member_33[3u];
    phi_26402_ = _e8943;
    if (_e8946 > 0.5f) {
        phi_26402_ = (_e8943 / (vec3<f32>(1f, 1f, 1f) + _e8943));
    }
    let _e8951 = phi_26402_;
    global_34 = vec4<f32>(_e8951.x, _e8951.y, _e8951.z, (((_e478 * _e481) * _e468.w) * _e489));
    let _e8956 = global_36;
    let _e8957 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8957.w <= 0f) {
                phi_26403_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_26403_ = (((_e8957.xy / vec2(_e8957.w)) - (_e8956.xy / vec2(_e8956.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8971 = phi_26403_;
    global_35 = _e8971;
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
