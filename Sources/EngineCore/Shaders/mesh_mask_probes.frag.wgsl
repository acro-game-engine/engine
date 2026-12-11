// Generated from mesh_mask_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 7a5d5df68356b7d3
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
    var phi_24400_: vec2<f32>;
    var phi_24401_: vec2<f32>;
    var phi_24402_: vec2<f32>;
    var phi_24403_: vec2<f32>;
    var phi_24404_: vec2<f32>;
    var phi_24405_: vec2<f32>;
    var phi_24406_: vec2<f32>;
    var phi_24407_: vec2<f32>;
    var phi_24408_: vec2<f32>;
    var phi_24409_: vec4<f32>;
    var phi_24410_: vec4<f32>;
    var phi_24411_: vec4<f32>;
    var phi_24582_: vec4<f32>;
    var phi_24560_: vec2<f32>;
    var phi_24533_: vec4<f32>;
    var phi_24513_: vec2<f32>;
    var phi_24488_: vec4<f32>;
    var phi_24469_: vec2<f32>;
    var phi_24450_: vec3<f32>;
    var phi_24430_: vec3<f32>;
    var phi_24412_: vec4<f32>;
    var phi_24415_: vec3<f32>;
    var phi_24413_: f32;
    var local_28: vec3<f32>;
    var phi_25450_: vec2<f32>;
    var phi_25376_: f32;
    var phi_24787_: vec3<f32>;
    var phi_24418_: vec3<f32>;
    var phi_24445_: vec3<f32>;
    var phi_25259_: vec4<f32>;
    var phi_24427_: vec3<f32>;
    var phi_24419_: vec3<f32>;
    var phi_24500_: vec2<f32>;
    var phi_24501_: vec3<f32>;
    var phi_24551_: vec3<f32>;
    var phi_24544_: vec2<f32>;
    var phi_24545_: vec3<f32>;
    var phi_24600_: vec3<f32>;
    var phi_24593_: vec2<f32>;
    var phi_24594_: vec3<f32>;
    var phi_24601_: vec3<f32>;
    var phi_24421_: vec2<f32>;
    var phi_24422_: vec3<f32>;
    var phi_24607_: vec3<f32>;
    var phi_24606_: vec3<f32>;
    var phi_24605_: vec3<f32>;
    var phi_24602_: f32;
    var phi_4776_: bool;
    var phi_24717_: vec3<f32>;
    var phi_24608_: i32;
    var phi_7449_: bool;
    var local_29: i32;
    var local_30: i32;
    var phi_24610_: f32;
    var local_31: i32;
    var local_32: i32;
    var phi_7639_: bool;
    var phi_7646_: bool;
    var phi_7653_: bool;
    var local_33: i32;
    var local_34: i32;
    var local_35: i32;
    var local_36: f32;
    var phi_24627_: vec2<f32>;
    var phi_24625_: f32;
    var phi_24624_: f32;
    var phi_24623_: i32;
    var local_37: f32;
    var local_38: f32;
    var phi_24615_: f32;
    var phi_24612_: i32;
    var phi_24621_: f32;
    var phi_24618_: i32;
    var local_39: f32;
    var phi_24622_: f32;
    var phi_24626_: f32;
    var phi_24628_: f32;
    var local_40: i32;
    var local_41: i32;
    var local_42: i32;
    var local_43: bool;
    var phi_24639_: f32;
    var phi_8125_: bool;
    var phi_8132_: bool;
    var phi_8139_: bool;
    var local_44: f32;
    var phi_24657_: vec2<f32>;
    var phi_24655_: f32;
    var phi_24654_: f32;
    var phi_24653_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_24645_: f32;
    var phi_24642_: i32;
    var phi_24651_: f32;
    var phi_24648_: i32;
    var local_47: f32;
    var phi_24652_: f32;
    var phi_24656_: f32;
    var phi_24658_: f32;
    var phi_24684_: f32;
    var phi_24681_: vec3<f32>;
    var phi_24683_: f32;
    var phi_24680_: vec3<f32>;
    var phi_24686_: vec3<f32>;
    var phi_24685_: f32;
    var local_48: f32;
    var local_49: f32;
    var phi_24746_: f32;
    var phi_24745_: f32;
    var phi_24744_: f32;
    var phi_24743_: i32;
    var phi_24753_: f32;
    var phi_24761_: f32;
    var phi_24757_: f32;
    var phi_24752_: f32;
    var phi_24748_: i32;
    var phi_26724_: f32;
    var phi_8628_: bool;
    var phi_8636_: bool;
    var local_50: f32;
    var phi_26728_: f32;
    var phi_26736_: f32;
    var phi_26735_: f32;
    var phi_26733_: f32;
    var phi_26725_: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var phi_24747_: f32;
    var phi_24766_: f32;
    var phi_25570_: f32;
    var phi_25569_: f32;
    var phi_25517_: vec3<f32>;
    var phi_25099_: vec4<f32>;
    var phi_25203_: vec4<f32>;
    var phi_25204_: vec4<f32>;
    var phi_25205_: vec4<f32>;
    var phi_25206_: f32;
    var phi_25231_: vec4<f32>;
    var phi_25243_: vec4<f32>;
    var phi_25244_: vec4<f32>;
    var phi_25245_: vec4<f32>;
    var phi_25313_: f32;
    var phi_25672_: f32;
    var phi_26229_: vec3<f32>;
    var phi_26228_: i32;
    var local_55: vec3<f32>;
    var phi_26230_: vec3<f32>;
    var phi_26240_: vec3<f32>;
    var phi_26239_: i32;
    var local_56: vec3<f32>;
    var phi_26241_: vec3<f32>;
    var phi_26247_: vec3<f32>;
    var phi_26246_: i32;
    var phi_26717_: f32;
    var phi_26768_: vec3<f32>;
    var phi_26767_: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_26257_: vec3<f32>;
    var phi_26258_: vec3<f32>;
    var phi_26254_: u32;
    var phi_12150_: bool;
    var phi_12157_: bool;
    var phi_12164_: bool;
    var phi_12171_: bool;
    var phi_26610_: vec2<f32>;
    var phi_26608_: f32;
    var phi_26607_: f32;
    var phi_26606_: i32;
    var local_58: f32;
    var local_59: f32;
    var phi_26598_: f32;
    var phi_26595_: i32;
    var phi_26604_: f32;
    var phi_26601_: i32;
    var local_60: f32;
    var phi_26605_: f32;
    var phi_26609_: f32;
    var phi_12243_: bool;
    var phi_26578_: i32;
    var phi_26577_: i32;
    var phi_26575_: f32;
    var phi_26594_: vec2<f32>;
    var phi_26592_: f32;
    var phi_26591_: f32;
    var phi_26590_: i32;
    var local_61: f32;
    var local_62: f32;
    var phi_26582_: f32;
    var phi_26579_: i32;
    var phi_26588_: f32;
    var phi_26585_: i32;
    var local_63: f32;
    var phi_26589_: f32;
    var phi_26593_: f32;
    var phi_26611_: f32;
    var phi_26674_: vec3<f32>;
    var phi_26256_: vec3<f32>;
    var phi_25343_: vec4<f32>;
    var phi_25357_: vec4<f32>;
    var phi_25358_: vec4<f32>;
    var phi_25359_: vec4<f32>;
    var phi_25526_: f32;
    var phi_25508_: f32;
    var phi_25554_: vec3<f32>;
    var phi_25553_: vec3<f32>;
    var phi_25558_: f32;
    var phi_25557_: f32;
    var phi_25686_: vec3<f32>;
    var phi_25590_: vec3<f32>;
    var phi_25589_: i32;
    var local_64: vec3<f32>;
    var phi_25593_: i32;
    var phi_25594_: i32;
    var phi_25600_: i32;
    var phi_25601_: i32;
    var phi_25644_: vec3<f32>;
    var phi_25632_: vec2<f32>;
    var phi_25608_: vec3<f32>;
    var phi_5338_: bool;
    var phi_25628_: f32;
    var phi_25627_: vec3<f32>;
    var phi_25626_: i32;
    var local_65: vec3<f32>;
    var local_66: f32;
    var phi_25629_: vec3<f32>;
    var phi_25653_: vec3<f32>;
    var phi_25693_: vec3<f32>;
    var phi_25692_: i32;
    var phi_26223_: f32;
    var phi_26738_: vec3<f32>;
    var phi_26737_: vec3<f32>;
    var phi_25694_: vec3<f32>;
    var phi_25717_: i32;
    var phi_25718_: i32;
    var phi_25724_: i32;
    var phi_25725_: i32;
    var phi_25731_: vec3<f32>;
    var phi_25813_: vec3<f32>;
    var phi_25747_: f32;
    var phi_25746_: i32;
    var phi_25748_: f32;
    var phi_25749_: vec3<f32>;
    var phi_25750_: vec3<f32>;
    var phi_25751_: i32;
    var phi_25752_: i32;
    var phi_25758_: vec2<u32>;
    var phi_25760_: vec2<u32>;
    var phi_25763_: vec2<u32>;
    var phi_25764_: vec2<u32>;
    var phi_25765_: i32;
    var phi_25766_: i32;
    var phi_25772_: vec2<u32>;
    var phi_25774_: vec2<u32>;
    var phi_25777_: vec2<u32>;
    var phi_25778_: vec2<u32>;
    var phi_26752_: vec3<f32>;
    var phi_26751_: f32;
    var local_67: f32;
    var local_68: vec3<f32>;
    var phi_5456_: bool;
    var phi_25888_: f32;
    var phi_25887_: vec3<f32>;
    var phi_25886_: i32;
    var local_69: vec3<f32>;
    var local_70: f32;
    var phi_25889_: vec3<f32>;
    var phi_25923_: vec3<f32>;
    var phi_25922_: vec3<f32>;
    var phi_26181_: vec3<f32>;
    var phi_26180_: vec3<f32>;
    var phi_26024_: u32;
    var phi_18494_: bool;
    var phi_18501_: bool;
    var phi_18508_: bool;
    var phi_18515_: bool;
    var phi_26060_: vec2<f32>;
    var phi_26058_: f32;
    var phi_26057_: f32;
    var phi_26056_: i32;
    var local_71: f32;
    var local_72: f32;
    var phi_26048_: f32;
    var phi_26045_: i32;
    var phi_26054_: f32;
    var phi_26051_: i32;
    var local_73: f32;
    var phi_26055_: f32;
    var phi_26059_: f32;
    var phi_18587_: bool;
    var phi_26028_: i32;
    var phi_26027_: i32;
    var phi_26025_: f32;
    var phi_26044_: vec2<f32>;
    var phi_26042_: f32;
    var phi_26041_: f32;
    var phi_26040_: i32;
    var local_74: f32;
    var local_75: f32;
    var phi_26032_: f32;
    var phi_26029_: i32;
    var phi_26038_: f32;
    var phi_26035_: i32;
    var local_76: f32;
    var phi_26039_: f32;
    var phi_26043_: f32;
    var phi_26061_: f32;
    var phi_26178_: vec3<f32>;
    var phi_26259_: vec3<f32>;
    var phi_26255_: vec3<f32>;
    var phi_26342_: f32;
    var phi_26345_: f32;
    var phi_26355_: vec3<f32>;
    var phi_26354_: i32;
    var local_77: vec3<f32>;
    var phi_26356_: vec3<f32>;
    var phi_26360_: vec3<f32>;
    var phi_26359_: i32;
    var phi_26570_: f32;
    var phi_26782_: vec3<f32>;
    var phi_26781_: vec3<f32>;
    var phi_26361_: vec3<f32>;
    var phi_26396_: vec3<f32>;
    var phi_26397_: vec3<f32>;
    var phi_26569_: vec2<f32>;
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

    let _e292 = global_10.member_2;
    let _e294 = global_25;
    let _e298 = global_10.member_2[2u];
    let _e301 = global_10.member_3;
    let _e306 = global_10.member_3[2u];
    let _e308 = vec2<f32>((dot(_e292.xy, _e294) + _e298), (dot(_e301.xy, _e294) + _e306));
    let _e311 = global_10.member_7[0u];
    let _e312 = (_e311 > 0f);
    if _e312 {
        let _e315 = global_10.member_7[1u];
        let _e316 = global_14;
        let _e317 = global_15;
        let _e318 = global_16;
        let _e321 = global_11;
        let _e324 = normalize((transpose(mat3x3<f32>(_e316, _e317, _e318)) * normalize(_e321)));
        let _e327 = max((abs(_e324) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e328 = (_e327 * _e327);
        let _e336 = (_e328 / vec3(max(((_e328.x + _e328.y) + _e328.z), 0.00000001f)));
        let _e337 = global_13;
        let _e338 = (_e337 * _e311);
        let _e339 = dpdx(_e337);
        let _e340 = (_e339 * _e311);
        let _e341 = dpdy(_e337);
        let _e342 = (_e341 * _e311);
        let _e344 = global_10.member_7;
        let _e345 = _e344.zw;
        let _e348 = ((_e315 > 0.5f) && (_e315 < 1.5f));
        if _e348 {
            phi_24400_ = _e338.yz;
        } else {
            phi_24400_ = vec2<f32>(_e338.z, -(_e338.y));
        }
        let _e355 = phi_24400_;
        let _e356 = (_e355 + _e345);
        let _e357 = (_e315 > 1.5f);
        if _e357 {
            phi_24401_ = _e338.zx;
        } else {
            phi_24401_ = _e338.xz;
        }
        let _e361 = phi_24401_;
        let _e362 = (_e361 + _e345);
        if _e348 {
            phi_24402_ = _e338.yx;
        } else {
            phi_24402_ = vec2<f32>(_e338.x, -(_e338.y));
        }
        let _e369 = phi_24402_;
        let _e370 = (_e369 + _e345);
        if _e348 {
            phi_24403_ = _e340.yz;
        } else {
            phi_24403_ = vec2<f32>(_e340.z, -(_e340.y));
        }
        let _e377 = phi_24403_;
        if _e348 {
            phi_24404_ = _e342.yz;
        } else {
            phi_24404_ = vec2<f32>(_e342.z, -(_e342.y));
        }
        let _e384 = phi_24404_;
        let _e389 = vec4<f32>(_e377.x, _e377.y, _e384.x, _e384.y);
        if _e357 {
            phi_24405_ = _e340.zx;
        } else {
            phi_24405_ = _e340.xz;
        }
        let _e393 = phi_24405_;
        if _e357 {
            phi_24406_ = _e342.zx;
        } else {
            phi_24406_ = _e342.xz;
        }
        let _e397 = phi_24406_;
        let _e402 = vec4<f32>(_e393.x, _e393.y, _e397.x, _e397.y);
        if _e348 {
            phi_24407_ = _e340.yx;
        } else {
            phi_24407_ = vec2<f32>(_e340.x, -(_e340.y));
        }
        let _e409 = phi_24407_;
        if _e348 {
            phi_24408_ = _e342.yx;
        } else {
            phi_24408_ = vec2<f32>(_e342.x, -(_e342.y));
        }
        let _e416 = phi_24408_;
        let _e421 = vec4<f32>(_e409.x, _e409.y, _e416.x, _e416.y);
        phi_24409_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e336.x > 0f) {
            let _e426 = textureSampleGrad(global_26, global_7, _e356, _e389.xy, _e389.zw);
            phi_24409_ = (_e426 * _e336.x);
        }
        let _e429 = phi_24409_;
        phi_24410_ = _e429;
        if (_e336.y > 0f) {
            let _e434 = textureSampleGrad(global_26, global_7, _e362, _e402.xy, _e402.zw);
            phi_24410_ = (_e429 + (_e434 * _e336.y));
        }
        let _e438 = phi_24410_;
        phi_24411_ = _e438;
        if (_e336.z > 0f) {
            let _e443 = textureSampleGrad(global_26, global_7, _e370, _e421.xy, _e421.zw);
            phi_24411_ = (_e438 + (_e443 * _e336.z));
        }
        let _e447 = phi_24411_;
        phi_24582_ = _e421;
        phi_24560_ = _e370;
        phi_24533_ = _e402;
        phi_24513_ = _e362;
        phi_24488_ = _e389;
        phi_24469_ = _e356;
        phi_24450_ = _e336;
        phi_24430_ = _e324;
        phi_24412_ = _e447;
    } else {
        let _e448 = textureSample(global_26, global_7, _e308);
        phi_24582_ = vec4<f32>();
        phi_24560_ = vec2<f32>();
        phi_24533_ = vec4<f32>();
        phi_24513_ = vec2<f32>();
        phi_24488_ = vec4<f32>();
        phi_24469_ = vec2<f32>();
        phi_24450_ = vec3<f32>();
        phi_24430_ = vec3<f32>();
        phi_24412_ = _e448;
    }
    let _e450 = phi_24582_;
    let _e452 = phi_24560_;
    let _e454 = phi_24533_;
    let _e456 = phi_24513_;
    let _e458 = phi_24488_;
    let _e460 = phi_24469_;
    let _e462 = phi_24450_;
    let _e464 = phi_24430_;
    let _e466 = phi_24412_;
    let _e467 = global_27;
    let _e468 = _e467.xyz;
    let _e470 = global_10.member;
    let _e473 = _e466.xyz;
    let _e474 = ((_e468 * _e470.xyz) * _e473);
    let _e477 = global_10.member[3u];
    let _e482 = global_10.member_6[0u];
    if ((_e477 * _e466.w) < _e482) {
        discard;
    }
    let _e485 = global_27[3u];
    let _e488 = global_10.member_1[0u];
    phi_24415_ = _e474;
    if (_e488 > 0.5f) {
        let _e490 = global_19;
        let _e493 = floor((_e490.xz * vec2<f32>(0.5f, 0.5f)));
        let _e497 = abs((_e493.x + _e493.y));
        phi_24415_ = (_e474 * select(0.75f, 1f, ((_e497 - (floor((_e497 / 2f)) * 2f)) < 0.5f)));
    }
    let _e506 = phi_24415_;
    let _e509 = global_10.member_3[3u];
    phi_25450_ = vec2<f32>(0f, 0f);
    phi_25376_ = 0f;
    phi_24787_ = _e506;
    if (_e509 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e514 = global_10.member_2[3u];
                let _e516 = vec4<f32>(_e514, _e509, 0f, 0f).xyy;
                let _e518 = floor((_e516 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e520 = (_e516 - (_e518 * 65536f));
                let _e522 = floor((_e520 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e524 = (_e520 - (_e522 * 256f));
                let _e536 = (_e518.y - 128f);
                let _e543 = (floor((_e536 * 0.03125f)) * 0.33333334f);
                let _e547 = global_11;
                let _e548 = normalize(_e547);
                let _e549 = global_12;
                let _e550 = _e549.xyz;
                let _e551 = dot(_e548, _e550);
                let _e557 = ((_e551 / max(length((_e550 - (_e548 * _e551))), 0.000001f)) * 25.5f);
                local_28 = ((vec3<f32>(_e524.x, _e522.x, _e518.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_78 = (vec2<f32>(_e524.y, _e522.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e557) < -2f) {
                    phi_24413_ = 0f;
                    break;
                }
                let _e560 = global_13;
                let _e561 = (_e560 * (4f * exp2(((_e536 - (floor((_e536 / 32f)) * 32f)) * 0.33333334f))));
                let _e562 = floor(_e561);
                let _e563 = (_e561 - _e562);
                let _e567 = ((_e563 * _e563) * (vec3<f32>(3f, 3f, 3f) - (_e563 * 2f)));
                let _e569 = bitcast<vec3<u32>>(vec3<i32>(_e562));
                let _e578 = ((((_e569.x * 1597334677u) ^ (_e569.y * 3812015801u)) ^ (_e569.z * 2798796415u)) * 1597334677u);
                let _e587 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(1f, 0f, 0f))));
                let _e596 = ((((_e587.x * 1597334677u) ^ (_e587.y * 3812015801u)) ^ (_e587.z * 2798796415u)) * 1597334677u);
                let _e607 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(0f, 1f, 0f))));
                let _e616 = ((((_e607.x * 1597334677u) ^ (_e607.y * 3812015801u)) ^ (_e607.z * 2798796415u)) * 1597334677u);
                let _e625 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(1f, 1f, 0f))));
                let _e634 = ((((_e625.x * 1597334677u) ^ (_e625.y * 3812015801u)) ^ (_e625.z * 2798796415u)) * 1597334677u);
                let _e646 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(0f, 0f, 1f))));
                let _e655 = ((((_e646.x * 1597334677u) ^ (_e646.y * 3812015801u)) ^ (_e646.z * 2798796415u)) * 1597334677u);
                let _e664 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(1f, 0f, 1f))));
                let _e673 = ((((_e664.x * 1597334677u) ^ (_e664.y * 3812015801u)) ^ (_e664.z * 2798796415u)) * 1597334677u);
                let _e683 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(0f, 1f, 1f))));
                let _e692 = ((((_e683.x * 1597334677u) ^ (_e683.y * 3812015801u)) ^ (_e683.z * 2798796415u)) * 1597334677u);
                let _e701 = bitcast<vec3<u32>>(vec3<i32>((_e562 + vec3<f32>(1f, 1f, 1f))));
                let _e710 = ((((_e701.x * 1597334677u) ^ (_e701.y * 3812015801u)) ^ (_e701.z * 2798796415u)) * 1597334677u);
                let _e723 = ((_e561 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e724 = floor(_e723);
                let _e725 = (_e723 - _e724);
                let _e729 = ((_e725 * _e725) * (vec3<f32>(3f, 3f, 3f) - (_e725 * 2f)));
                let _e731 = bitcast<vec3<u32>>(vec3<i32>(_e724));
                let _e740 = ((((_e731.x * 1597334677u) ^ (_e731.y * 3812015801u)) ^ (_e731.z * 2798796415u)) * 1597334677u);
                let _e749 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(1f, 0f, 0f))));
                let _e758 = ((((_e749.x * 1597334677u) ^ (_e749.y * 3812015801u)) ^ (_e749.z * 2798796415u)) * 1597334677u);
                let _e769 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(0f, 1f, 0f))));
                let _e778 = ((((_e769.x * 1597334677u) ^ (_e769.y * 3812015801u)) ^ (_e769.z * 2798796415u)) * 1597334677u);
                let _e787 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(1f, 1f, 0f))));
                let _e796 = ((((_e787.x * 1597334677u) ^ (_e787.y * 3812015801u)) ^ (_e787.z * 2798796415u)) * 1597334677u);
                let _e808 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(0f, 0f, 1f))));
                let _e817 = ((((_e808.x * 1597334677u) ^ (_e808.y * 3812015801u)) ^ (_e808.z * 2798796415u)) * 1597334677u);
                let _e826 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(1f, 0f, 1f))));
                let _e835 = ((((_e826.x * 1597334677u) ^ (_e826.y * 3812015801u)) ^ (_e826.z * 2798796415u)) * 1597334677u);
                let _e845 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(0f, 1f, 1f))));
                let _e854 = ((((_e845.x * 1597334677u) ^ (_e845.y * 3812015801u)) ^ (_e845.z * 2798796415u)) * 1597334677u);
                let _e863 = bitcast<vec3<u32>>(vec3<i32>((_e724 + vec3<f32>(1f, 1f, 1f))));
                let _e872 = ((((_e863.x * 1597334677u) ^ (_e863.y * 3812015801u)) ^ (_e863.z * 2798796415u)) * 1597334677u);
                let _e885 = mix(0.45f, 0.05f, _e543);
                phi_24413_ = smoothstep(-(_e885), _e885, ((_e557 + -24.45f) + ((((mix(mix(mix((f32(((_e578 ^ (_e578 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e596 ^ (_e596 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e567.x), mix((f32(((_e616 ^ (_e616 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e634 ^ (_e634 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e567.x), _e567.y), mix(mix((f32(((_e655 ^ (_e655 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e673 ^ (_e673 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e567.x), mix((f32(((_e692 ^ (_e692 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e710 ^ (_e710 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e567.x), _e567.y), _e567.z) * 0.65f) + (mix(mix(mix((f32(((_e740 ^ (_e740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e758 ^ (_e758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e729.x), mix((f32(((_e778 ^ (_e778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e796 ^ (_e796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e729.x), _e729.y), mix(mix((f32(((_e817 ^ (_e817 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e835 ^ (_e835 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e729.x), mix((f32(((_e854 ^ (_e854 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e872 ^ (_e872 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e729.x), _e729.y), _e729.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e543))));
                break;
            }
        }
        let _e894 = phi_24413_;
        let _e896 = local_28;
        let _e8984 = local_78;
        phi_25450_ = _e8984;
        phi_25376_ = _e894;
        phi_24787_ = mix(_e506, ((_e468 * _e896) * mix(vec3<f32>(1f, 1f, 1f), (_e473 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e894));
    }
    let _e904 = phi_25450_;
    let _e906 = phi_25376_;
    let _e908 = phi_24787_;
    let _e909 = global_11;
    let _e910 = normalize(_e909);
    let _e913 = global_10.member_6[3u];
    let _e914 = (_e913 < -0.5f);
    phi_25259_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_24427_ = _e464;
    phi_24419_ = _e910;
    if _e914 {
        let _e915 = textureSample(global_24, global_7, _e294);
        let _e916 = global_12;
        let _e917 = _e916.xyz;
        let _e920 = (_e917 - (_e910 * dot(_e910, _e917)));
        phi_24418_ = _e910;
        if (dot(_e920, _e920) > 0.000000000001f) {
            let _e923 = normalize(_e920);
            let _e926 = global_12[3u];
            phi_24418_ = normalize((((_e923 * ((_e915.x * 2f) - 1f)) + ((cross(_e910, _e923) * select(1f, -1f, (_e926 < 0f))) * ((_e915.y * 2f) - 1f))) + (_e910 * ((_e915.z * 2f) - 1f))));
        }
        let _e946 = phi_24418_;
        phi_24445_ = _e464;
        if _e312 {
            let _e947 = global_14;
            let _e948 = global_15;
            let _e949 = global_16;
            phi_24445_ = normalize((transpose(mat3x3<f32>(_e947, _e948, _e949)) * _e946));
        }
        let _e955 = phi_24445_;
        phi_25259_ = _e915;
        phi_24427_ = _e955;
        phi_24419_ = _e946;
    }
    let _e957 = phi_25259_;
    let _e959 = phi_24427_;
    let _e961 = phi_24419_;
    let _e964 = global_10.member_6[1u];
    let _e965 = (_e964 > 0.5f);
    if (_e965 && _e312) {
        let _e969 = global_10.member_7[1u];
        let _e972 = ((_e969 > 0.5f) && (_e969 < 1.5f));
        let _e974 = sign((_e959 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_24551_ = vec3<f32>(0f, 0f, 0f);
        if (_e462.x > 0f) {
            let _e977 = vec3(_e972);
            let _e978 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e977);
            let _e979 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e977);
            let _e981 = vec3<f32>(_e974.x, 0f, 0f);
            let _e984 = textureSampleGrad(global_17, global_7, _e460, _e458.xy, _e458.zw);
            let _e987 = global_10.member_6[2u];
            if (_e987 > 0.5f) {
                if (_e987 > 1.5f) {
                    phi_24500_ = _e984.xw;
                } else {
                    phi_24500_ = _e984.xy;
                }
                let _e993 = phi_24500_;
                let _e995 = ((_e993 * 2f) - vec2<f32>(1f, 1f));
                phi_24501_ = vec3<f32>(_e995.x, _e995.y, sqrt(clamp((1f - dot(_e995, _e995)), 0f, 1f)));
            } else {
                phi_24501_ = ((_e984.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1007 = phi_24501_;
            let _e1010 = global_10.member_4[2u];
            let _e1012 = (_e1007.xy * _e1010);
            let _e1017 = vec3<f32>(_e1012.x, _e1007.y, _e1007.z);
            let _e1027 = (vec3<f32>(dot(_e959, _e978), dot(_e959, _e979), dot(_e959, _e981)) + vec3<f32>(0f, 0f, 1f));
            let _e1028 = (vec3<f32>(_e1017.x, _e1012.y, _e1017.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1034 = (((_e1027 * dot(_e1027, _e1028)) / vec3(_e1027.z)) - _e1028);
            phi_24551_ = ((((_e978 * _e1034.x) + (_e979 * _e1034.y)) + (_e981 * _e1034.z)) * _e462.x);
        }
        let _e1045 = phi_24551_;
        phi_24600_ = _e1045;
        if (_e462.y > 0f) {
            let _e1049 = vec3((_e969 > 1.5f));
            let _e1050 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1049);
            let _e1051 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1049);
            let _e1053 = vec3<f32>(0f, _e974.y, 0f);
            let _e1056 = textureSampleGrad(global_17, global_7, _e456, _e454.xy, _e454.zw);
            let _e1059 = global_10.member_6[2u];
            if (_e1059 > 0.5f) {
                if (_e1059 > 1.5f) {
                    phi_24544_ = _e1056.xw;
                } else {
                    phi_24544_ = _e1056.xy;
                }
                let _e1065 = phi_24544_;
                let _e1067 = ((_e1065 * 2f) - vec2<f32>(1f, 1f));
                phi_24545_ = vec3<f32>(_e1067.x, _e1067.y, sqrt(clamp((1f - dot(_e1067, _e1067)), 0f, 1f)));
            } else {
                phi_24545_ = ((_e1056.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1079 = phi_24545_;
            let _e1082 = global_10.member_4[2u];
            let _e1084 = (_e1079.xy * _e1082);
            let _e1089 = vec3<f32>(_e1084.x, _e1079.y, _e1079.z);
            let _e1099 = (vec3<f32>(dot(_e959, _e1050), dot(_e959, _e1051), dot(_e959, _e1053)) + vec3<f32>(0f, 0f, 1f));
            let _e1100 = (vec3<f32>(_e1089.x, _e1084.y, _e1089.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1106 = (((_e1099 * dot(_e1099, _e1100)) / vec3(_e1099.z)) - _e1100);
            phi_24600_ = (_e1045 + ((((_e1050 * _e1106.x) + (_e1051 * _e1106.y)) + (_e1053 * _e1106.z)) * _e462.y));
        }
        let _e1118 = phi_24600_;
        phi_24601_ = _e1118;
        if (_e462.z > 0f) {
            let _e1121 = vec3(_e972);
            let _e1122 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1121);
            let _e1123 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1121);
            let _e1125 = vec3<f32>(0f, 0f, _e974.z);
            let _e1128 = textureSampleGrad(global_17, global_7, _e452, _e450.xy, _e450.zw);
            let _e1131 = global_10.member_6[2u];
            if (_e1131 > 0.5f) {
                if (_e1131 > 1.5f) {
                    phi_24593_ = _e1128.xw;
                } else {
                    phi_24593_ = _e1128.xy;
                }
                let _e1137 = phi_24593_;
                let _e1139 = ((_e1137 * 2f) - vec2<f32>(1f, 1f));
                phi_24594_ = vec3<f32>(_e1139.x, _e1139.y, sqrt(clamp((1f - dot(_e1139, _e1139)), 0f, 1f)));
            } else {
                phi_24594_ = ((_e1128.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1151 = phi_24594_;
            let _e1154 = global_10.member_4[2u];
            let _e1156 = (_e1151.xy * _e1154);
            let _e1161 = vec3<f32>(_e1156.x, _e1151.y, _e1151.z);
            let _e1171 = (vec3<f32>(dot(_e959, _e1122), dot(_e959, _e1123), dot(_e959, _e1125)) + vec3<f32>(0f, 0f, 1f));
            let _e1172 = (vec3<f32>(_e1161.x, _e1156.y, _e1161.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1178 = (((_e1171 * dot(_e1171, _e1172)) / vec3(_e1171.z)) - _e1172);
            phi_24601_ = (_e1118 + ((((_e1122 * _e1178.x) + (_e1123 * _e1178.y)) + (_e1125 * _e1178.z)) * _e462.z));
        }
        let _e1190 = phi_24601_;
        let _e1191 = global_14;
        let _e1192 = global_15;
        let _e1193 = global_16;
        let _e1196 = cross(_e1191, _e1192);
        phi_24605_ = normalize(((mat3x3<f32>(cross(_e1192, _e1193), cross(_e1193, _e1191), _e1196) * _e1190) * select(1f, -1f, (dot(_e1196, _e1193) < 0f))));
    } else {
        phi_24606_ = _e961;
        if _e965 {
            let _e1204 = global_12;
            let _e1205 = _e1204.xyz;
            let _e1208 = (_e1205 - (_e961 * dot(_e961, _e1205)));
            phi_24607_ = _e961;
            if (dot(_e1208, _e1208) > 0.000000000001f) {
                let _e1211 = normalize(_e1208);
                let _e1214 = global_12[3u];
                let _e1218 = textureSample(global_17, global_7, _e308);
                let _e1221 = global_10.member_6[2u];
                if (_e1221 > 0.5f) {
                    if (_e1221 > 1.5f) {
                        phi_24421_ = _e1218.xw;
                    } else {
                        phi_24421_ = _e1218.xy;
                    }
                    let _e1227 = phi_24421_;
                    let _e1229 = ((_e1227 * 2f) - vec2<f32>(1f, 1f));
                    phi_24422_ = vec3<f32>(_e1229.x, _e1229.y, sqrt(clamp((1f - dot(_e1229, _e1229)), 0f, 1f)));
                } else {
                    phi_24422_ = ((_e1218.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1241 = phi_24422_;
                let _e1244 = global_10.member_4[2u];
                let _e1246 = (_e1241.xy * _e1244);
                phi_24607_ = normalize((((_e1211 * _e1246.x) + ((cross(_e961, _e1211) * select(1f, -1f, (_e1214 < 0f))) * _e1246.y)) + (_e961 * _e1241.z)));
            }
            let _e1257 = phi_24607_;
            phi_24606_ = _e1257;
        }
        let _e1259 = phi_24606_;
        phi_24605_ = _e1259;
    }
    let _e1261 = phi_24605_;
    let _e1264 = global_10.member_5[3u];
    let _e1265 = (_e1264 > 0.5f);
    if _e1265 {
        let _e1268 = global_10.member_1[2u];
        phi_24602_ = clamp(_e1268, 0f, 1f);
    } else {
        phi_24602_ = 0f;
    }
    let _e1271 = phi_24602_;
    phi_4776_ = _e1265;
    if _e1265 {
        let _e1272 = global_28;
        phi_4776_ = !(_e1272);
    }
    let _e1275 = phi_4776_;
    phi_24717_ = _e1261;
    if (_e1275 && (_e1271 <= 0f)) {
        phi_24717_ = -(_e1261);
    }
    let _e1280 = phi_24717_;
    let _e1282 = global.member_4;
    let _e1284 = normalize(_e1282.xyz);
    let _e1286 = global.member_6;
    let _e1287 = _e1286.xyz;
    let _e1288 = global_19;
    let _e1289 = (_e1287 - _e1288);
    let _e1290 = normalize(_e1289);
    let _e1292 = normalize((_e1284 + _e1290));
    let _e1293 = global_28;
    let _e1295 = (_e910 * select(-1f, 1f, _e1293));
    let _e1297 = global_29[0u];
    let _e1298 = (_e1297 > 0.5f);
    let _e1301 = global.member_5[3u];
    phi_25569_ = 1f;
    phi_25517_ = _e908;
    if ((_e1301 > 0.5f) && _e1298) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1307 = global.member_21[0u];
                let _e1308 = i32(_e1307);
                let _e1310 = global.member_20;
                let _e1315 = global.member_20[3u];
                let _e1316 = (dot(_e1310.xyz, _e1288) + _e1315);
                phi_24608_ = 0i;
                local_48 = _e1316;
                local_49 = _e1316;
                local_50 = _e1316;
                loop {
                    let _e1318 = phi_24608_;
                    local_29 = _e1318;
                    local_30 = _e1318;
                    local_31 = _e1318;
                    local_32 = _e1318;
                    local_33 = _e1318;
                    local_34 = _e1318;
                    local_35 = _e1318;
                    local_40 = _e1318;
                    local_41 = _e1318;
                    local_42 = _e1318;
                    let _e1320 = (_e1318 < (_e1308 - 1i));
                    phi_7449_ = _e1320;
                    if _e1320 {
                        let _e1323 = global.member_16[_e1318];
                        phi_7449_ = (_e1316 > _e1323);
                    }
                    let _e1326 = phi_7449_;
                    if _e1326 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_24608_ = (_e1318 + 1i);
                    }
                }
                let _e1330 = local_29;
                let _e1332 = global.member_16[_e1330];
                if (_e1316 > _e1332) {
                    phi_24686_ = vec3<f32>(1f, 1f, 1f);
                    phi_24685_ = 1f;
                    break;
                }
                let _e1334 = dot(_e1295, _e1284);
                let _e1338 = sqrt(max((1f - (_e1334 * _e1334)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1342 = global.member_25[2u];
                        let _e1343 = (_e1342 <= 0f);
                        local_36 = _e1342;
                        local_43 = _e1343;
                        local_44 = _e1342;
                        if _e1343 {
                            let _e1346 = global.member_22[2u];
                            phi_24610_ = _e1346;
                            break;
                        }
                        let _e1349 = global.member_14[0i];
                        let _e1352 = local_30;
                        let _e1354 = global.member_14[_e1352];
                        let _e1374 = global.member_25[3u];
                        phi_24610_ = max((_e1374 * (length(vec3<f32>(_e1354[0].x, _e1354[1].x, _e1354[2].x)) / length(vec3<f32>(_e1349[0].x, _e1349[1].x, _e1349[2].x)))), min(_e1374, 1f));
                        break;
                    }
                }
                let _e1379 = phi_24610_;
                let _e1382 = local_31;
                let _e1384 = global.member_18[_e1382];
                let _e1389 = (_e1288 + (_e1295 * (_e1384 * (1f + (_e1379 * _e1338)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1393 = local_32;
                        let _e1395 = global.member_14[_e1393];
                        let _e1400 = (_e1395 * vec4<f32>(_e1389.x, _e1389.y, _e1389.z, 1f));
                        let _e1402 = (_e1400.x < 0f);
                        phi_7639_ = _e1402;
                        if !(_e1402) {
                            phi_7639_ = (_e1400.x > 1f);
                        }
                        let _e1406 = phi_7639_;
                        phi_7646_ = _e1406;
                        if !(_e1406) {
                            phi_7646_ = (_e1400.y < 0f);
                        }
                        let _e1411 = phi_7646_;
                        phi_7653_ = _e1411;
                        if !(_e1411) {
                            phi_7653_ = (_e1400.y > 1f);
                        }
                        let _e1416 = phi_7653_;
                        if _e1416 {
                            phi_24628_ = 1f;
                            break;
                        }
                        let _e1418 = local_33;
                        let _e1422 = local_34;
                        let _e1428 = global.member_23;
                        let _e1429 = _e1428.xy;
                        let _e1430 = (vec2<f32>(f32((_e1418 & 1i)), f32((_e1422 >> bitcast<u32>(1i)))) * _e1429);
                        let _e1435 = local_35;
                        let _e1437 = global.member_19[_e1435];
                        let _e1438 = (min(_e1400.z, 1f) - _e1437);
                        let _e1441 = (_e1430 + (_e1400.xy * _e1429));
                        let _e1443 = global.member_22;
                        let _e1444 = _e1443.xy;
                        let _e1445 = (_e1444 * 0.5f);
                        let _e1446 = (_e1430 + _e1445);
                        let _e1448 = ((_e1430 + _e1429) - _e1445);
                        let _e1453 = vec4<f32>(_e1446.x, _e1446.y, _e1448.x, _e1448.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1456 = local_36;
                                let _e1457 = i32(_e1456);
                                if (_e1457 > 0i) {
                                    let _e1460 = global_3;
                                    let _e1464 = global.member_10[3u];
                                    let _e1472 = (fract((52.982918f * fract(dot((_e1460.xy + vec2((5.588238f * _e1464))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_24627_ = vec2<f32>(cos(_e1472), sin(_e1472));
                                    phi_24625_ = 0f;
                                    phi_24624_ = 0f;
                                    phi_24623_ = 0i;
                                    loop {
                                        let _e1479 = phi_24627_;
                                        let _e1481 = phi_24625_;
                                        let _e1483 = phi_24624_;
                                        let _e1485 = phi_24623_;
                                        local_37 = _e1483;
                                        local_38 = _e1481;
                                        if (_e1485 < _e1457) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1489 = ((f32(_e1485) + 0.5f) * (1f / f32(_e1457)));
                                            let _e1493 = (1f - (0.5f * _e1489));
                                            let _e1498 = clamp((_e1441 + ((_e1479 * sqrt(_e1489)) * (_e1444 * _e1379))), _e1453.xy, _e1453.zw);
                                            let _e1503 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1498.x, _e1498.y, _e1438).xy, _e1438);
                                            phi_24627_ = vec2<f32>(((_e1479.x * -0.7373688f) - (_e1479.y * 0.6754903f)), ((_e1479.x * 0.6754903f) + (_e1479.y * -0.7373688f)));
                                            phi_24625_ = (_e1481 + _e1493);
                                            phi_24624_ = (_e1483 + (_e1493 * _e1503));
                                            phi_24623_ = (_e1485 + 1i);
                                        }
                                    }
                                    let _e1518 = local_37;
                                    let _e1520 = local_38;
                                    phi_24626_ = (_e1518 / _e1520);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1525 = global.member_22[2u];
                                        let _e1526 = i32(_e1525);
                                        if (_e1526 <= 0i) {
                                            let _e1530 = clamp(_e1441, _e1453.xy, _e1453.zw);
                                            let _e1535 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1530.x, _e1530.y, _e1438).xy, _e1438);
                                            phi_24622_ = _e1535;
                                            break;
                                        }
                                        let _e1537 = ((_e1441 / _e1444) + vec2<f32>(0.5f, 0.5f));
                                        let _e1538 = floor(_e1537);
                                        let _e1539 = (_e1537 - _e1538);
                                        let _e1541 = (_e1526 == 1i);
                                        if _e1541 {
                                            let _e1542 = (_e1539 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e1542);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e1542);
                                            let _e1548 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e1539) / _e1548) - vec2<f32>(1f, 1f));
                                            let _e1552 = local_24[1i];
                                            local_25[1i] = ((_e1539 / _e1552) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1556 = (_e1539 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e1556);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e1556);
                                            let _e1564 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e1539 * 2f)) / _e1564) - vec2<f32>(2f, 2f));
                                            let _e1569 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e1539) / _e1569);
                                            let _e1572 = local_24[2i];
                                            local_25[2i] = ((_e1539 / _e1572) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1577 = select(3i, 2i, _e1541);
                                        phi_24615_ = 0f;
                                        phi_24612_ = 0i;
                                        loop {
                                            let _e1579 = phi_24615_;
                                            let _e1581 = phi_24612_;
                                            local_39 = _e1579;
                                            if (_e1581 < _e1577) {
                                                phi_24621_ = _e1579;
                                                phi_24618_ = 0i;
                                                loop {
                                                    let _e1584 = phi_24621_;
                                                    let _e1586 = phi_24618_;
                                                    local_79 = _e1584;
                                                    if (_e1586 < _e1577) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1590 = local_25[_e1586][0u];
                                                        let _e1593 = local_25[_e1581][1u];
                                                        let _e1599 = clamp((_e1444 * ((_e1538 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1590, _e1593))), _e1453.xy, _e1453.zw);
                                                        let _e1602 = local_24[_e1586][0u];
                                                        let _e1605 = local_24[_e1581][1u];
                                                        let _e1611 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1599.x, _e1599.y, _e1438).xy, _e1438);
                                                        phi_24621_ = (_e1584 + ((_e1602 * _e1605) * _e1611));
                                                        phi_24618_ = (_e1586 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9031 = local_79;
                                                phi_24615_ = _e9031;
                                                phi_24612_ = (_e1581 + 1i);
                                            }
                                        }
                                        let _e1617 = local_39;
                                        phi_24622_ = (_e1617 * select(0.0069444445f, 0.0625f, _e1541));
                                        break;
                                    }
                                }
                                let _e1620 = phi_24622_;
                                phi_24626_ = _e1620;
                                break;
                            }
                        }
                        let _e1622 = phi_24626_;
                        phi_24628_ = _e1622;
                        break;
                    }
                }
                let _e1624 = phi_24628_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1626 = local_40;
                let _e1628 = local_26[_e1626];
                let _e1631 = local_41;
                let _e1633 = global.member_17[_e1631];
                phi_24683_ = _e1624;
                phi_24680_ = _e1628;
                if (_e1316 > _e1633) {
                    let _e1637 = ((_e1316 - _e1633) / (_e1332 - _e1633));
                    let _e1639 = local_42;
                    let _e1640 = (_e1639 + 1i);
                    if (_e1640 < _e1308) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1644 = local_43;
                                if _e1644 {
                                    let _e1647 = global.member_22[2u];
                                    phi_24639_ = _e1647;
                                    break;
                                }
                                let _e1650 = global.member_14[0i];
                                let _e1653 = global.member_14[_e1640];
                                let _e1673 = global.member_25[3u];
                                phi_24639_ = max((_e1673 * (length(vec3<f32>(_e1653[0].x, _e1653[1].x, _e1653[2].x)) / length(vec3<f32>(_e1650[0].x, _e1650[1].x, _e1650[2].x)))), min(_e1673, 1f));
                                break;
                            }
                        }
                        let _e1678 = phi_24639_;
                        let _e1681 = global.member_18[_e1640];
                        let _e1686 = (_e1288 + (_e1295 * (_e1681 * (1f + (_e1678 * _e1338)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1690 = global.member_14[_e1640];
                                let _e1695 = (_e1690 * vec4<f32>(_e1686.x, _e1686.y, _e1686.z, 1f));
                                let _e1697 = (_e1695.x < 0f);
                                phi_8125_ = _e1697;
                                if !(_e1697) {
                                    phi_8125_ = (_e1695.x > 1f);
                                }
                                let _e1701 = phi_8125_;
                                phi_8132_ = _e1701;
                                if !(_e1701) {
                                    phi_8132_ = (_e1695.y < 0f);
                                }
                                let _e1706 = phi_8132_;
                                phi_8139_ = _e1706;
                                if !(_e1706) {
                                    phi_8139_ = (_e1695.y > 1f);
                                }
                                let _e1711 = phi_8139_;
                                if _e1711 {
                                    phi_24658_ = 1f;
                                    break;
                                }
                                let _e1719 = global.member_23;
                                let _e1720 = _e1719.xy;
                                let _e1721 = (vec2<f32>(f32((_e1640 & 1i)), f32((_e1640 >> bitcast<u32>(1i)))) * _e1720);
                                let _e1726 = global.member_19[_e1640];
                                let _e1727 = (min(_e1695.z, 1f) - _e1726);
                                let _e1730 = (_e1721 + (_e1695.xy * _e1720));
                                let _e1732 = global.member_22;
                                let _e1733 = _e1732.xy;
                                let _e1734 = (_e1733 * 0.5f);
                                let _e1735 = (_e1721 + _e1734);
                                let _e1737 = ((_e1721 + _e1720) - _e1734);
                                let _e1742 = vec4<f32>(_e1735.x, _e1735.y, _e1737.x, _e1737.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1745 = local_44;
                                        let _e1746 = i32(_e1745);
                                        if (_e1746 > 0i) {
                                            let _e1749 = global_3;
                                            let _e1753 = global.member_10[3u];
                                            let _e1761 = (fract((52.982918f * fract(dot((_e1749.xy + vec2((5.588238f * _e1753))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_24657_ = vec2<f32>(cos(_e1761), sin(_e1761));
                                            phi_24655_ = 0f;
                                            phi_24654_ = 0f;
                                            phi_24653_ = 0i;
                                            loop {
                                                let _e1768 = phi_24657_;
                                                let _e1770 = phi_24655_;
                                                let _e1772 = phi_24654_;
                                                let _e1774 = phi_24653_;
                                                local_45 = _e1772;
                                                local_46 = _e1770;
                                                if (_e1774 < _e1746) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1778 = ((f32(_e1774) + 0.5f) * (1f / f32(_e1746)));
                                                    let _e1782 = (1f - (0.5f * _e1778));
                                                    let _e1787 = clamp((_e1730 + ((_e1768 * sqrt(_e1778)) * (_e1733 * _e1678))), _e1742.xy, _e1742.zw);
                                                    let _e1792 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1787.x, _e1787.y, _e1727).xy, _e1727);
                                                    phi_24657_ = vec2<f32>(((_e1768.x * -0.7373688f) - (_e1768.y * 0.6754903f)), ((_e1768.x * 0.6754903f) + (_e1768.y * -0.7373688f)));
                                                    phi_24655_ = (_e1770 + _e1782);
                                                    phi_24654_ = (_e1772 + (_e1782 * _e1792));
                                                    phi_24653_ = (_e1774 + 1i);
                                                }
                                            }
                                            let _e1807 = local_45;
                                            let _e1809 = local_46;
                                            phi_24656_ = (_e1807 / _e1809);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1814 = global.member_22[2u];
                                                let _e1815 = i32(_e1814);
                                                if (_e1815 <= 0i) {
                                                    let _e1819 = clamp(_e1730, _e1742.xy, _e1742.zw);
                                                    let _e1824 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1819.x, _e1819.y, _e1727).xy, _e1727);
                                                    phi_24652_ = _e1824;
                                                    break;
                                                }
                                                let _e1826 = ((_e1730 / _e1733) + vec2<f32>(0.5f, 0.5f));
                                                let _e1827 = floor(_e1826);
                                                let _e1828 = (_e1826 - _e1827);
                                                let _e1830 = (_e1815 == 1i);
                                                if _e1830 {
                                                    let _e1831 = (_e1828 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e1831);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e1831);
                                                    let _e1837 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e1828) / _e1837) - vec2<f32>(1f, 1f));
                                                    let _e1841 = local_22[1i];
                                                    local_23[1i] = ((_e1828 / _e1841) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1845 = (_e1828 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e1845);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e1845);
                                                    let _e1853 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e1828 * 2f)) / _e1853) - vec2<f32>(2f, 2f));
                                                    let _e1858 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e1828) / _e1858);
                                                    let _e1861 = local_22[2i];
                                                    local_23[2i] = ((_e1828 / _e1861) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1866 = select(3i, 2i, _e1830);
                                                phi_24645_ = 0f;
                                                phi_24642_ = 0i;
                                                loop {
                                                    let _e1868 = phi_24645_;
                                                    let _e1870 = phi_24642_;
                                                    local_47 = _e1868;
                                                    if (_e1870 < _e1866) {
                                                        phi_24651_ = _e1868;
                                                        phi_24648_ = 0i;
                                                        loop {
                                                            let _e1873 = phi_24651_;
                                                            let _e1875 = phi_24648_;
                                                            local_80 = _e1873;
                                                            if (_e1875 < _e1866) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1879 = local_23[_e1875][0u];
                                                                let _e1882 = local_23[_e1870][1u];
                                                                let _e1888 = clamp((_e1733 * ((_e1827 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1879, _e1882))), _e1742.xy, _e1742.zw);
                                                                let _e1891 = local_22[_e1875][0u];
                                                                let _e1894 = local_22[_e1870][1u];
                                                                let _e1900 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1888.x, _e1888.y, _e1727).xy, _e1727);
                                                                phi_24651_ = (_e1873 + ((_e1891 * _e1894) * _e1900));
                                                                phi_24648_ = (_e1875 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9056 = local_80;
                                                        phi_24645_ = _e9056;
                                                        phi_24642_ = (_e1870 + 1i);
                                                    }
                                                }
                                                let _e1906 = local_47;
                                                phi_24652_ = (_e1906 * select(0.0069444445f, 0.0625f, _e1830));
                                                break;
                                            }
                                        }
                                        let _e1909 = phi_24652_;
                                        phi_24656_ = _e1909;
                                        break;
                                    }
                                }
                                let _e1911 = phi_24656_;
                                phi_24658_ = _e1911;
                                break;
                            }
                        }
                        let _e1913 = phi_24658_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1916 = local_27[_e1640];
                        phi_24684_ = mix(_e1624, _e1913, _e1637);
                        phi_24681_ = mix(_e1628, _e1916, vec3(_e1637));
                    } else {
                        phi_24684_ = mix(_e1624, 1f, _e1637);
                        phi_24681_ = _e1628;
                    }
                    let _e1921 = phi_24684_;
                    let _e1923 = phi_24681_;
                    phi_24683_ = _e1921;
                    phi_24680_ = _e1923;
                }
                let _e1925 = phi_24683_;
                let _e1927 = phi_24680_;
                let _e1930 = global.member_22[3u];
                phi_24686_ = select(vec3<f32>(1f, 1f, 1f), _e1927, vec3((_e1930 > 0.5f)));
                phi_24685_ = _e1925;
                break;
            }
        }
        let _e1935 = phi_24686_;
        let _e1937 = phi_24685_;
        phi_25570_ = _e1937;
        if (_e1937 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1941 = smoothstep(0f, 0.05f, dot(_e1280, _e1284));
                    let _e1944 = global.member_21[1u];
                    if ((_e1944 < 0.5f) || (_e1941 <= 0f)) {
                        phi_24766_ = 1f;
                        break;
                    }
                    let _e1950 = global.member_24[3u];
                    let _e1951 = i32(_e1950);
                    let _e1952 = global_3;
                    let _e1954 = vec2<i32>(_e1952.xy);
                    let _e1964 = i32(_e1944);
                    let _e1966 = local_48;
                    let _e1970 = local_49;
                    phi_24746_ = 0f;
                    phi_24745_ = 255f;
                    phi_24744_ = 0f;
                    phi_24743_ = -1i;
                    phi_24753_ = (0.1f * _e1970);
                    loop {
                        let _e1973 = phi_24746_;
                        let _e1975 = phi_24745_;
                        let _e1977 = phi_24744_;
                        let _e1979 = phi_24743_;
                        let _e1981 = phi_24753_;
                        local_51 = _e1977;
                        local_52 = _e1977;
                        local_53 = _e1973;
                        local_54 = _e1975;
                        if (_e1979 <= 1i) {
                            phi_24761_ = _e1977;
                            phi_24757_ = _e1973;
                            phi_24752_ = _e1981;
                            phi_24748_ = -1i;
                            phi_26724_ = _e1975;
                            loop {
                                let _e1984 = phi_24761_;
                                let _e1986 = phi_24757_;
                                let _e1988 = phi_24752_;
                                let _e1990 = phi_24748_;
                                let _e1992 = phi_26724_;
                                local_81 = _e1986;
                                local_82 = _e1992;
                                local_83 = _e1984;
                                local_84 = _e1988;
                                if (_e1990 <= 1i) {
                                    let _e1995 = ((_e1954 >> bitcast<vec2<u32>>(vec2(_e1951))) + vec2<i32>(_e1990, _e1979));
                                    let _e1997 = (_e1995.x < 0i);
                                    phi_8628_ = _e1997;
                                    if !(_e1997) {
                                        phi_8628_ = (_e1995.y < 0i);
                                    }
                                    let _e2002 = phi_8628_;
                                    phi_8636_ = _e2002;
                                    if !(_e2002) {
                                        phi_8636_ = (_e1995.x >= _e1964);
                                    }
                                    let _e2006 = phi_8636_;
                                    if _e2006 {
                                        phi_26736_ = _e1984;
                                        phi_26735_ = _e1986;
                                        phi_26733_ = _e1988;
                                        phi_26725_ = _e1992;
                                        continue;
                                    }
                                    let _e2011 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1954) / vec2(f32((1i << bitcast<u32>(_e1951))))) - vec2<f32>(_e1995)))), vec2<f32>(0f, 0f));
                                    let _e2014 = (_e2011.x * _e2011.y);
                                    let _e2020 = global_4.member[((_e1995.y * _e1964) + _e1995.x)];
                                    let _e2024 = local_50;
                                    let _e2026 = abs((bitcast<f32>((_e2020 & 4294967040u)) - _e2024));
                                    let _e2027 = (_e2026 < _e1988);
                                    phi_26728_ = _e1992;
                                    if _e2027 {
                                        phi_26728_ = f32((_e2020 & 255u));
                                    }
                                    let _e2031 = phi_26728_;
                                    let _e2032 = select(_e1988, _e2026, _e2027);
                                    if ((_e2014 <= 0f) || (_e2026 > ((0.005f * _e1966) + 0.001f))) {
                                        phi_26736_ = _e1984;
                                        phi_26735_ = _e1986;
                                        phi_26733_ = _e2032;
                                        phi_26725_ = _e2031;
                                        continue;
                                    }
                                    phi_26736_ = (_e1984 + _e2014);
                                    phi_26735_ = (_e1986 + (_e2014 * f32((_e2020 & 255u))));
                                    phi_26733_ = _e2032;
                                    phi_26725_ = _e2031;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2042 = phi_26736_;
                                    let _e2044 = phi_26735_;
                                    let _e2046 = phi_26733_;
                                    let _e2048 = phi_26725_;
                                    phi_24761_ = _e2042;
                                    phi_24757_ = _e2044;
                                    phi_24752_ = _e2046;
                                    phi_24748_ = (_e1990 + 1i);
                                    phi_26724_ = _e2048;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9074 = local_81;
                            phi_24746_ = _e9074;
                            let _e9077 = local_82;
                            phi_24745_ = _e9077;
                            let _e9080 = local_83;
                            phi_24744_ = _e9080;
                            phi_24743_ = (_e1979 + 1i);
                            let _e9084 = local_84;
                            phi_24753_ = _e9084;
                        }
                    }
                    let _e2052 = local_51;
                    if (_e2052 > 0f) {
                        let _e2055 = local_52;
                        let _e2058 = local_53;
                        phi_24747_ = (_e2058 / (255f * _e2055));
                    } else {
                        let _e2061 = local_54;
                        phi_24747_ = (_e2061 * 0.003921569f);
                    }
                    let _e2064 = phi_24747_;
                    phi_24766_ = mix(1f, _e2064, _e1941);
                    break;
                }
            }
            let _e2067 = phi_24766_;
            phi_25570_ = (_e1937 * _e2067);
        }
        let _e2070 = phi_25570_;
        phi_25569_ = _e2070;
        phi_25517_ = (_e908 * _e1935);
    }
    let _e2073 = phi_25569_;
    let _e2075 = phi_25517_;
    let _e2077 = global.member_5;
    let _e2081 = global.member_4[3u];
    let _e2082 = (_e2077.xyz * _e2081);
    let _e2083 = (_e913 > 0.5f);
    if _e2083 {
        phi_25206_ = 1f;
    } else {
        let _e2086 = global_10.member_4[3u];
        if _e312 {
            phi_25099_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e2091 = textureSampleGrad(global_24, global_7, _e460, _e458.xy, _e458.zw);
                phi_25099_ = (_e2091 * _e462.x);
            }
            let _e2094 = phi_25099_;
            phi_25203_ = _e2094;
            if (_e462.y > 0f) {
                let _e2099 = textureSampleGrad(global_24, global_7, _e456, _e454.xy, _e454.zw);
                phi_25203_ = (_e2094 + (_e2099 * _e462.y));
            }
            let _e2103 = phi_25203_;
            phi_25204_ = _e2103;
            if (_e462.z > 0f) {
                let _e2108 = textureSampleGrad(global_24, global_7, _e452, _e450.xy, _e450.zw);
                phi_25204_ = (_e2103 + (_e2108 * _e462.z));
            }
            let _e2112 = phi_25204_;
            phi_25205_ = _e2112;
        } else {
            let _e2113 = textureSample(global_24, global_7, _e308);
            phi_25205_ = _e2113;
        }
        let _e2115 = phi_25205_;
        phi_25206_ = (1f + (_e2086 * (_e2115.x - 1f)));
    }
    let _e2121 = phi_25206_;
    phi_25313_ = _e2121;
    if _e914 {
        let _e2124 = global_10.member_4[3u];
        if _e312 {
            phi_25231_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e2129 = textureSampleGrad(global_30, global_7, _e460, _e458.xy, _e458.zw);
                phi_25231_ = (_e2129 * _e462.x);
            }
            let _e2132 = phi_25231_;
            phi_25243_ = _e2132;
            if (_e462.y > 0f) {
                let _e2137 = textureSampleGrad(global_30, global_7, _e456, _e454.xy, _e454.zw);
                phi_25243_ = (_e2132 + (_e2137 * _e462.y));
            }
            let _e2141 = phi_25243_;
            phi_25244_ = _e2141;
            if (_e462.z > 0f) {
                let _e2146 = textureSampleGrad(global_30, global_7, _e452, _e450.xy, _e450.zw);
                phi_25244_ = (_e2141 + (_e2146 * _e462.z));
            }
            let _e2150 = phi_25244_;
            phi_25245_ = _e2150;
        } else {
            let _e2151 = textureSample(global_30, global_7, _e308);
            phi_25245_ = _e2151;
        }
        let _e2153 = phi_25245_;
        phi_25313_ = ((1f + (_e2124 * (_e2153.x - 1f))) * _e957.w);
    }
    let _e2161 = phi_25313_;
    let _e2163 = global_12[3u];
    let _e2164 = abs(_e2163);
    phi_25672_ = _e2161;
    if (_e2164 > 0f) {
        phi_25672_ = (_e2161 * min(_e2164, 1f));
    }
    let _e2169 = phi_25672_;
    if !(_e1265) {
        let _e2171 = dot(_e1280, _e1284);
        let _e2178 = global_10.member_1[3u];
        let _e2182 = global_10.member_1[2u];
        let _e2189 = global.member_29[0u];
        let _e2190 = (_e2189 > 0.5f);
        if _e2190 {
            let _e2192 = global.member_29;
            let _e2199 = ((_e2192.z * _e1280.x) - (_e2192.w * _e1280.z));
            let _e2203 = ((_e2192.w * _e1280.x) + (_e2192.z * _e1280.z));
            let _e2207 = (1.092548f * _e2199);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e1280.y), (0.488603f * _e2203), (0.488603f * _e2199), (_e2207 * _e1280.y), ((1.092548f * _e1280.y) * _e2203), (0.315392f * (((3f * _e2203) * _e2203) - 1f)), (_e2207 * _e2203), (0.546274f * ((_e2199 * _e2199) - (_e1280.y * _e1280.y))));
            phi_26229_ = vec3<f32>(0f, 0f, 0f);
            phi_26228_ = 0i;
            loop {
                let _e2222 = phi_26229_;
                let _e2224 = phi_26228_;
                local_55 = _e2222;
                if (_e2224 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2228 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2224, 0i)), 0i);
                    let _e2231 = local_21[_e2224];
                    phi_26229_ = (_e2222 + (_e2228.xyz * _e2231));
                    phi_26228_ = (_e2224 + 1i);
                }
            }
            let _e2236 = local_55;
            let _e2240 = global.member_29[1u];
            phi_26230_ = (max(_e2236, vec3<f32>(0f, 0f, 0f)) * _e2240);
        } else {
            let _e2243 = global.member_9;
            let _e2246 = global.member_8;
            let _e2255 = global.member_8[3u];
            phi_26230_ = (mix(_e2243.xyz, _e2246.xyz, vec3(((_e1280.y * 0.5f) + 0.5f))) * _e2255);
        }
        let _e2258 = phi_26230_;
        let _e2264 = ((_e2075 * ((_e2258 * _e2169) + ((_e2082 * max(_e2171, 0f)) * _e2073))) + ((_e2082 * ((pow(max(dot(_e1280, _e1292), 0f), _e2178) * _e2182) * step(0f, _e2171))) * _e2073));
        let _e2267 = global.member_34[1u];
        phi_26257_ = _e2264;
        if (_e2267 > 0.5f) {
            if _e2190 {
                let _e2270 = global.member_29;
                let _e2277 = ((_e2270.z * _e1280.x) - (_e2270.w * _e1280.z));
                let _e2281 = ((_e2270.w * _e1280.x) + (_e2270.z * _e1280.z));
                let _e2285 = (1.092548f * _e2277);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e1280.y), (0.488603f * _e2281), (0.488603f * _e2277), (_e2285 * _e1280.y), ((1.092548f * _e1280.y) * _e2281), (0.315392f * (((3f * _e2281) * _e2281) - 1f)), (_e2285 * _e2281), (0.546274f * ((_e2277 * _e2277) - (_e1280.y * _e1280.y))));
                phi_26240_ = vec3<f32>(0f, 0f, 0f);
                phi_26239_ = 0i;
                loop {
                    let _e2300 = phi_26240_;
                    let _e2302 = phi_26239_;
                    local_56 = _e2300;
                    if (_e2302 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2306 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2302, 0i)), 0i);
                        let _e2309 = local_20[_e2302];
                        phi_26240_ = (_e2300 + (_e2306.xyz * _e2309));
                        phi_26239_ = (_e2302 + 1i);
                    }
                }
                let _e2314 = local_56;
                let _e2318 = global.member_29[1u];
                phi_26241_ = (max(_e2314, vec3<f32>(0f, 0f, 0f)) * _e2318);
            } else {
                let _e2321 = global.member_9;
                let _e2324 = global.member_8;
                let _e2333 = global.member_8[3u];
                phi_26241_ = (mix(_e2321.xyz, _e2324.xyz, vec3(((_e1280.y * 0.5f) + 0.5f))) * _e2333);
            }
            let _e2336 = phi_26241_;
            let _e2340 = global.member_34[0u];
            phi_26247_ = _e2336;
            phi_26246_ = 0i;
            loop {
                let _e2343 = phi_26247_;
                let _e2345 = phi_26246_;
                local_57 = _e2343;
                if (_e2345 < i32(_e2267)) {
                    let _e2348 = (8i * (i32(_e2340) + _e2345));
                    let _e2352 = global_5.member[(_e2348 + 3i)];
                    let _e2353 = bitcast<vec4<f32>>(_e2352);
                    let _e2356 = global_5.member[_e2348];
                    let _e2357 = bitcast<vec4<f32>>(_e2356);
                    let _e2361 = global_5.member[(_e2348 + 1i)];
                    let _e2362 = bitcast<vec4<f32>>(_e2361);
                    let _e2366 = global_5.member[(_e2348 + 2i)];
                    let _e2367 = bitcast<vec4<f32>>(_e2366);
                    let _e2368 = _e2357.xyz;
                    let _e2372 = _e2362.xyz;
                    let _e2376 = _e2367.xyz;
                    let _e2380 = vec3<f32>((dot(_e2368, _e1288) + _e2357.w), (dot(_e2372, _e1288) + _e2362.w), (dot(_e2376, _e1288) + _e2367.w));
                    let _e2381 = _e2353.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2385 = (_e2381 - abs(_e2380));
                            let _e2390 = min(_e2385.x, min(_e2385.y, _e2385.z));
                            if (_e2390 <= 0f) {
                                phi_26717_ = 0f;
                                break;
                            }
                            if (_e2353.w <= 0f) {
                                phi_26717_ = 1f;
                                break;
                            }
                            let _e2394 = min((_e2390 / _e2353.w), 1f);
                            phi_26717_ = ((_e2394 * _e2394) * (3f - (2f * _e2394)));
                            break;
                        }
                    }
                    let _e2400 = phi_26717_;
                    if (_e2400 <= 0f) {
                        phi_26767_ = _e2343;
                        continue;
                    }
                    let _e2405 = global_5.member[(_e2348 + 4i)];
                    let _e2407 = bitcast<vec4<f32>>(_e2405).xyz;
                    let _e2411 = global_5.member[(_e2348 + 5i)];
                    let _e2412 = bitcast<vec4<f32>>(_e2411);
                    let _e2417 = global_5.member[(_e2348 + 6i)][0u];
                    let _e2418 = bitcast<i32>(_e2417);
                    let _e2419 = dot(_e2368, _e1280);
                    let _e2420 = dot(_e2372, _e1280);
                    let _e2421 = dot(_e2376, _e1280);
                    let _e2422 = vec3<f32>(_e2419, _e2420, _e2421);
                    let _e2428 = ((_e1288 + (_e1280 * _e2412.x)) + (_e1290 * _e2412.y));
                    let _e2443 = clamp(((((vec3<f32>((dot(_e2368, _e2428) + _e2357.w), (dot(_e2372, _e2428) + _e2362.w), (dot(_e2376, _e2428) + _e2367.w)) + _e2381) / max((_e2381 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2407) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2407 - vec3<f32>(1f, 1f, 1f)));
                    let _e2444 = vec3<i32>(_e2407);
                    let _e2448 = min(vec3<i32>(_e2443), max((_e2444 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2450 = (_e2443 - vec3<f32>(_e2448));
                    let _e2451 = (0.488603f * _e2420);
                    let _e2452 = (0.488603f * _e2421);
                    let _e2453 = (0.488603f * _e2419);
                    let _e2454 = (1.092548f * _e2419);
                    let _e2455 = (_e2454 * _e2420);
                    let _e2457 = ((1.092548f * _e2420) * _e2421);
                    let _e2461 = (0.315392f * (((3f * _e2421) * _e2421) - 1f));
                    let _e2462 = (_e2454 * _e2421);
                    let _e2466 = (0.546274f * ((_e2419 * _e2419) - (_e2420 * _e2420)));
                    let _e2467 = (_e2444 - vec3<i32>(1i, 1i, 1i));
                    let _e2468 = min(_e2448, _e2467);
                    let _e2479 = (_e2418 + ((_e2468.x + (_e2444.x * (_e2468.y + (_e2444.y * _e2468.z)))) * 4i));
                    let _e2480 = (vec3<f32>(1f, 1f, 1f) - _e2450);
                    let _e2487 = ((((((vec3<f32>(_e2468) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2407) * _e2381) * 2f) - _e2381) - _e2380);
                    let _e2493 = (dot((_e2487 * inverseSqrt(max(dot(_e2487, _e2487), 0.0000000001f))), _e2422) + 1f);
                    let _e2496 = (_e2480.x * _e2480.y);
                    let _e2503 = (_e2479 + 3i);
                    let _e2507 = global_5.member[_e2503][1u];
                    let _e2512 = (((_e2496 * _e2480.z) * ((0.25f * (_e2493 * _e2493)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2507).y > 0.5f)));
                    let _e2515 = global_5.member[_e2479];
                    let _e2519 = global_5.member[(_e2479 + 1i)];
                    let _e2523 = global_5.member[(_e2479 + 2i)];
                    let _e2526 = global_5.member[_e2503];
                    let _e2528 = unpack2x16float(_e2515.x);
                    let _e2530 = unpack2x16float(_e2515.y);
                    let _e2532 = unpack2x16float(_e2515.z);
                    let _e2534 = unpack2x16float(_e2515.w);
                    let _e2536 = unpack2x16float(_e2519.x);
                    let _e2538 = unpack2x16float(_e2519.y);
                    let _e2540 = unpack2x16float(_e2519.z);
                    let _e2542 = unpack2x16float(_e2519.w);
                    let _e2544 = unpack2x16float(_e2523.x);
                    let _e2546 = unpack2x16float(_e2523.y);
                    let _e2548 = unpack2x16float(_e2523.z);
                    let _e2550 = unpack2x16float(_e2523.w);
                    let _e2552 = unpack2x16float(_e2526.x);
                    let _e2608 = ((((((((((vec3<f32>(_e2528.x, _e2528.y, _e2530.x) * 0.282095f) + (vec3<f32>(_e2530.y, _e2532.x, _e2532.y) * _e2451)) + (vec3<f32>(_e2534.x, _e2534.y, _e2536.x) * _e2452)) + (vec3<f32>(_e2536.y, _e2538.x, _e2538.y) * _e2453)) + (vec3<f32>(_e2540.x, _e2540.y, _e2542.x) * _e2455)) + (vec3<f32>(_e2542.y, _e2544.x, _e2544.y) * _e2457)) + (vec3<f32>(_e2546.x, _e2546.y, _e2548.x) * _e2461)) + (vec3<f32>(_e2548.y, _e2550.x, _e2550.y) * _e2462)) + (vec3<f32>(_e2552.x, _e2552.y, unpack2x16float(_e2526.y).x) * _e2466)) * _e2512);
                    let _e2614 = min((_e2448 + vec3<i32>(1i, 0i, 0i)), _e2467);
                    let _e2623 = (_e2418 + ((_e2614.x + (_e2444.x * (_e2614.y + (_e2444.y * _e2614.z)))) * 4i));
                    let _e2630 = ((((((vec3<f32>(_e2614) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2407) * _e2381) * 2f) - _e2381) - _e2380);
                    let _e2636 = (dot((_e2630 * inverseSqrt(max(dot(_e2630, _e2630), 0.0000000001f))), _e2422) + 1f);
                    let _e2638 = (_e2450.x * _e2480.y);
                    let _e2644 = (_e2623 + 3i);
                    let _e2648 = global_5.member[_e2644][1u];
                    let _e2653 = (((_e2638 * _e2480.z) * ((0.25f * (_e2636 * _e2636)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2648).y > 0.5f)));
                    let _e2656 = global_5.member[_e2623];
                    let _e2660 = global_5.member[(_e2623 + 1i)];
                    let _e2664 = global_5.member[(_e2623 + 2i)];
                    let _e2667 = global_5.member[_e2644];
                    let _e2669 = unpack2x16float(_e2656.x);
                    let _e2671 = unpack2x16float(_e2656.y);
                    let _e2673 = unpack2x16float(_e2656.z);
                    let _e2675 = unpack2x16float(_e2656.w);
                    let _e2677 = unpack2x16float(_e2660.x);
                    let _e2679 = unpack2x16float(_e2660.y);
                    let _e2681 = unpack2x16float(_e2660.z);
                    let _e2683 = unpack2x16float(_e2660.w);
                    let _e2685 = unpack2x16float(_e2664.x);
                    let _e2687 = unpack2x16float(_e2664.y);
                    let _e2689 = unpack2x16float(_e2664.z);
                    let _e2691 = unpack2x16float(_e2664.w);
                    let _e2693 = unpack2x16float(_e2667.x);
                    let _e2749 = ((((((((((vec3<f32>(_e2669.x, _e2669.y, _e2671.x) * 0.282095f) + (vec3<f32>(_e2671.y, _e2673.x, _e2673.y) * _e2451)) + (vec3<f32>(_e2675.x, _e2675.y, _e2677.x) * _e2452)) + (vec3<f32>(_e2677.y, _e2679.x, _e2679.y) * _e2453)) + (vec3<f32>(_e2681.x, _e2681.y, _e2683.x) * _e2455)) + (vec3<f32>(_e2683.y, _e2685.x, _e2685.y) * _e2457)) + (vec3<f32>(_e2687.x, _e2687.y, _e2689.x) * _e2461)) + (vec3<f32>(_e2689.y, _e2691.x, _e2691.y) * _e2462)) + (vec3<f32>(_e2693.x, _e2693.y, unpack2x16float(_e2667.y).x) * _e2466)) * _e2653);
                    let _e2756 = min((_e2448 + vec3<i32>(0i, 1i, 0i)), _e2467);
                    let _e2765 = (_e2418 + ((_e2756.x + (_e2444.x * (_e2756.y + (_e2444.y * _e2756.z)))) * 4i));
                    let _e2772 = ((((((vec3<f32>(_e2756) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2407) * _e2381) * 2f) - _e2381) - _e2380);
                    let _e2778 = (dot((_e2772 * inverseSqrt(max(dot(_e2772, _e2772), 0.0000000001f))), _e2422) + 1f);
                    let _e2780 = (_e2480.x * _e2450.y);
                    let _e2786 = (_e2765 + 3i);
                    let _e2790 = global_5.member[_e2786][1u];
                    let _e2795 = (((_e2780 * _e2480.z) * ((0.25f * (_e2778 * _e2778)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2790).y > 0.5f)));
                    let _e2798 = global_5.member[_e2765];
                    let _e2802 = global_5.member[(_e2765 + 1i)];
                    let _e2806 = global_5.member[(_e2765 + 2i)];
                    let _e2809 = global_5.member[_e2786];
                    let _e2811 = unpack2x16float(_e2798.x);
                    let _e2813 = unpack2x16float(_e2798.y);
                    let _e2815 = unpack2x16float(_e2798.z);
                    let _e2817 = unpack2x16float(_e2798.w);
                    let _e2819 = unpack2x16float(_e2802.x);
                    let _e2821 = unpack2x16float(_e2802.y);
                    let _e2823 = unpack2x16float(_e2802.z);
                    let _e2825 = unpack2x16float(_e2802.w);
                    let _e2827 = unpack2x16float(_e2806.x);
                    let _e2829 = unpack2x16float(_e2806.y);
                    let _e2831 = unpack2x16float(_e2806.z);
                    let _e2833 = unpack2x16float(_e2806.w);
                    let _e2835 = unpack2x16float(_e2809.x);
                    let _e2891 = ((((((((((vec3<f32>(_e2811.x, _e2811.y, _e2813.x) * 0.282095f) + (vec3<f32>(_e2813.y, _e2815.x, _e2815.y) * _e2451)) + (vec3<f32>(_e2817.x, _e2817.y, _e2819.x) * _e2452)) + (vec3<f32>(_e2819.y, _e2821.x, _e2821.y) * _e2453)) + (vec3<f32>(_e2823.x, _e2823.y, _e2825.x) * _e2455)) + (vec3<f32>(_e2825.y, _e2827.x, _e2827.y) * _e2457)) + (vec3<f32>(_e2829.x, _e2829.y, _e2831.x) * _e2461)) + (vec3<f32>(_e2831.y, _e2833.x, _e2833.y) * _e2462)) + (vec3<f32>(_e2835.x, _e2835.y, unpack2x16float(_e2809.y).x) * _e2466)) * _e2795);
                    let _e2898 = min((_e2448 + vec3<i32>(1i, 1i, 0i)), _e2467);
                    let _e2907 = (_e2418 + ((_e2898.x + (_e2444.x * (_e2898.y + (_e2444.y * _e2898.z)))) * 4i));
                    let _e2914 = ((((((vec3<f32>(_e2898) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2407) * _e2381) * 2f) - _e2381) - _e2380);
                    let _e2920 = (dot((_e2914 * inverseSqrt(max(dot(_e2914, _e2914), 0.0000000001f))), _e2422) + 1f);
                    let _e2921 = (_e2450.x * _e2450.y);
                    let _e2927 = (_e2907 + 3i);
                    let _e2931 = global_5.member[_e2927][1u];
                    let _e2936 = (((_e2921 * _e2480.z) * ((0.25f * (_e2920 * _e2920)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2931).y > 0.5f)));
                    let _e2939 = global_5.member[_e2907];
                    let _e2943 = global_5.member[(_e2907 + 1i)];
                    let _e2947 = global_5.member[(_e2907 + 2i)];
                    let _e2950 = global_5.member[_e2927];
                    let _e2952 = unpack2x16float(_e2939.x);
                    let _e2954 = unpack2x16float(_e2939.y);
                    let _e2956 = unpack2x16float(_e2939.z);
                    let _e2958 = unpack2x16float(_e2939.w);
                    let _e2960 = unpack2x16float(_e2943.x);
                    let _e2962 = unpack2x16float(_e2943.y);
                    let _e2964 = unpack2x16float(_e2943.z);
                    let _e2966 = unpack2x16float(_e2943.w);
                    let _e2968 = unpack2x16float(_e2947.x);
                    let _e2970 = unpack2x16float(_e2947.y);
                    let _e2972 = unpack2x16float(_e2947.z);
                    let _e2974 = unpack2x16float(_e2947.w);
                    let _e2976 = unpack2x16float(_e2950.x);
                    let _e3032 = ((((((((((vec3<f32>(_e2952.x, _e2952.y, _e2954.x) * 0.282095f) + (vec3<f32>(_e2954.y, _e2956.x, _e2956.y) * _e2451)) + (vec3<f32>(_e2958.x, _e2958.y, _e2960.x) * _e2452)) + (vec3<f32>(_e2960.y, _e2962.x, _e2962.y) * _e2453)) + (vec3<f32>(_e2964.x, _e2964.y, _e2966.x) * _e2455)) + (vec3<f32>(_e2966.y, _e2968.x, _e2968.y) * _e2457)) + (vec3<f32>(_e2970.x, _e2970.y, _e2972.x) * _e2461)) + (vec3<f32>(_e2972.y, _e2974.x, _e2974.y) * _e2462)) + (vec3<f32>(_e2976.x, _e2976.y, unpack2x16float(_e2950.y).x) * _e2466)) * _e2936);
                    let _e3039 = min((_e2448 + vec3<i32>(0i, 0i, 1i)), _e2467);
                    let _e3048 = (_e2418 + ((_e3039.x + (_e2444.x * (_e3039.y + (_e2444.y * _e3039.z)))) * 4i));
                    let _e3055 = ((((((vec3<f32>(_e3039) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2407) * _e2381) * 2f) - _e2381) - _e2380);
                    let _e3061 = (dot((_e3055 * inverseSqrt(max(dot(_e3055, _e3055), 0.0000000001f))), _e2422) + 1f);
                    let _e3068 = (_e3048 + 3i);
                    let _e3072 = global_5.member[_e3068][1u];
                    let _e3077 = (((_e2496 * _e2450.z) * ((0.25f * (_e3061 * _e3061)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3072).y > 0.5f)));
                    let _e3080 = global_5.member[_e3048];
                    let _e3084 = global_5.member[(_e3048 + 1i)];
                    let _e3088 = global_5.member[(_e3048 + 2i)];
                    let _e3091 = global_5.member[_e3068];
                    let _e3093 = unpack2x16float(_e3080.x);
                    let _e3095 = unpack2x16float(_e3080.y);
                    let _e3097 = unpack2x16float(_e3080.z);
                    let _e3099 = unpack2x16float(_e3080.w);
                    let _e3101 = unpack2x16float(_e3084.x);
                    let _e3103 = unpack2x16float(_e3084.y);
                    let _e3105 = unpack2x16float(_e3084.z);
                    let _e3107 = unpack2x16float(_e3084.w);
                    let _e3109 = unpack2x16float(_e3088.x);
                    let _e3111 = unpack2x16float(_e3088.y);
                    let _e3113 = unpack2x16float(_e3088.z);
                    let _e3115 = unpack2x16float(_e3088.w);
                    let _e3117 = unpack2x16float(_e3091.x);
                    let _e3173 = ((((((((((vec3<f32>(_e3093.x, _e3093.y, _e3095.x) * 0.282095f) + (vec3<f32>(_e3095.y, _e3097.x, _e3097.y) * _e2451)) + (vec3<f32>(_e3099.x, _e3099.y, _e3101.x) * _e2452)) + (vec3<f32>(_e3101.y, _e3103.x, _e3103.y) * _e2453)) + (vec3<f32>(_e3105.x, _e3105.y, _e3107.x) * _e2455)) + (vec3<f32>(_e3107.y, _e3109.x, _e3109.y) * _e2457)) + (vec3<f32>(_e3111.x, _e3111.y, _e3113.x) * _e2461)) + (vec3<f32>(_e3113.y, _e3115.x, _e3115.y) * _e2462)) + (vec3<f32>(_e3117.x, _e3117.y, unpack2x16float(_e3091.y).x) * _e2466)) * _e3077);
                    let _e3180 = min((_e2448 + vec3<i32>(1i, 0i, 1i)), _e2467);
                    let _e3189 = (_e2418 + ((_e3180.x + (_e2444.x * (_e3180.y + (_e2444.y * _e3180.z)))) * 4i));
                    let _e3196 = ((((((vec3<f32>(_e3180) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2407) * _e2381) * 2f) - _e2381) - _e2380);
                    let _e3202 = (dot((_e3196 * inverseSqrt(max(dot(_e3196, _e3196), 0.0000000001f))), _e2422) + 1f);
                    let _e3208 = (_e3189 + 3i);
                    let _e3212 = global_5.member[_e3208][1u];
                    let _e3217 = (((_e2638 * _e2450.z) * ((0.25f * (_e3202 * _e3202)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3212).y > 0.5f)));
                    let _e3220 = global_5.member[_e3189];
                    let _e3224 = global_5.member[(_e3189 + 1i)];
                    let _e3228 = global_5.member[(_e3189 + 2i)];
                    let _e3231 = global_5.member[_e3208];
                    let _e3233 = unpack2x16float(_e3220.x);
                    let _e3235 = unpack2x16float(_e3220.y);
                    let _e3237 = unpack2x16float(_e3220.z);
                    let _e3239 = unpack2x16float(_e3220.w);
                    let _e3241 = unpack2x16float(_e3224.x);
                    let _e3243 = unpack2x16float(_e3224.y);
                    let _e3245 = unpack2x16float(_e3224.z);
                    let _e3247 = unpack2x16float(_e3224.w);
                    let _e3249 = unpack2x16float(_e3228.x);
                    let _e3251 = unpack2x16float(_e3228.y);
                    let _e3253 = unpack2x16float(_e3228.z);
                    let _e3255 = unpack2x16float(_e3228.w);
                    let _e3257 = unpack2x16float(_e3231.x);
                    let _e3313 = ((((((((((vec3<f32>(_e3233.x, _e3233.y, _e3235.x) * 0.282095f) + (vec3<f32>(_e3235.y, _e3237.x, _e3237.y) * _e2451)) + (vec3<f32>(_e3239.x, _e3239.y, _e3241.x) * _e2452)) + (vec3<f32>(_e3241.y, _e3243.x, _e3243.y) * _e2453)) + (vec3<f32>(_e3245.x, _e3245.y, _e3247.x) * _e2455)) + (vec3<f32>(_e3247.y, _e3249.x, _e3249.y) * _e2457)) + (vec3<f32>(_e3251.x, _e3251.y, _e3253.x) * _e2461)) + (vec3<f32>(_e3253.y, _e3255.x, _e3255.y) * _e2462)) + (vec3<f32>(_e3257.x, _e3257.y, unpack2x16float(_e3231.y).x) * _e2466)) * _e3217);
                    let _e3320 = min((_e2448 + vec3<i32>(0i, 1i, 1i)), _e2467);
                    let _e3329 = (_e2418 + ((_e3320.x + (_e2444.x * (_e3320.y + (_e2444.y * _e3320.z)))) * 4i));
                    let _e3336 = ((((((vec3<f32>(_e3320) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2407) * _e2381) * 2f) - _e2381) - _e2380);
                    let _e3342 = (dot((_e3336 * inverseSqrt(max(dot(_e3336, _e3336), 0.0000000001f))), _e2422) + 1f);
                    let _e3348 = (_e3329 + 3i);
                    let _e3352 = global_5.member[_e3348][1u];
                    let _e3357 = (((_e2780 * _e2450.z) * ((0.25f * (_e3342 * _e3342)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3352).y > 0.5f)));
                    let _e3360 = global_5.member[_e3329];
                    let _e3364 = global_5.member[(_e3329 + 1i)];
                    let _e3368 = global_5.member[(_e3329 + 2i)];
                    let _e3371 = global_5.member[_e3348];
                    let _e3373 = unpack2x16float(_e3360.x);
                    let _e3375 = unpack2x16float(_e3360.y);
                    let _e3377 = unpack2x16float(_e3360.z);
                    let _e3379 = unpack2x16float(_e3360.w);
                    let _e3381 = unpack2x16float(_e3364.x);
                    let _e3383 = unpack2x16float(_e3364.y);
                    let _e3385 = unpack2x16float(_e3364.z);
                    let _e3387 = unpack2x16float(_e3364.w);
                    let _e3389 = unpack2x16float(_e3368.x);
                    let _e3391 = unpack2x16float(_e3368.y);
                    let _e3393 = unpack2x16float(_e3368.z);
                    let _e3395 = unpack2x16float(_e3368.w);
                    let _e3397 = unpack2x16float(_e3371.x);
                    let _e3453 = ((((((((((vec3<f32>(_e3373.x, _e3373.y, _e3375.x) * 0.282095f) + (vec3<f32>(_e3375.y, _e3377.x, _e3377.y) * _e2451)) + (vec3<f32>(_e3379.x, _e3379.y, _e3381.x) * _e2452)) + (vec3<f32>(_e3381.y, _e3383.x, _e3383.y) * _e2453)) + (vec3<f32>(_e3385.x, _e3385.y, _e3387.x) * _e2455)) + (vec3<f32>(_e3387.y, _e3389.x, _e3389.y) * _e2457)) + (vec3<f32>(_e3391.x, _e3391.y, _e3393.x) * _e2461)) + (vec3<f32>(_e3393.y, _e3395.x, _e3395.y) * _e2462)) + (vec3<f32>(_e3397.x, _e3397.y, unpack2x16float(_e3371.y).x) * _e2466)) * _e3357);
                    let _e3460 = min((_e2448 + vec3<i32>(1i, 1i, 1i)), _e2467);
                    let _e3469 = (_e2418 + ((_e3460.x + (_e2444.x * (_e3460.y + (_e2444.y * _e3460.z)))) * 4i));
                    let _e3476 = ((((((vec3<f32>(_e3460) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2407) * _e2381) * 2f) - _e2381) - _e2380);
                    let _e3482 = (dot((_e3476 * inverseSqrt(max(dot(_e3476, _e3476), 0.0000000001f))), _e2422) + 1f);
                    let _e3488 = (_e3469 + 3i);
                    let _e3492 = global_5.member[_e3488][1u];
                    let _e3497 = (((_e2921 * _e2450.z) * ((0.25f * (_e3482 * _e3482)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3492).y > 0.5f)));
                    let _e3500 = global_5.member[_e3469];
                    let _e3504 = global_5.member[(_e3469 + 1i)];
                    let _e3508 = global_5.member[(_e3469 + 2i)];
                    let _e3511 = global_5.member[_e3488];
                    let _e3513 = unpack2x16float(_e3500.x);
                    let _e3515 = unpack2x16float(_e3500.y);
                    let _e3517 = unpack2x16float(_e3500.z);
                    let _e3519 = unpack2x16float(_e3500.w);
                    let _e3521 = unpack2x16float(_e3504.x);
                    let _e3523 = unpack2x16float(_e3504.y);
                    let _e3525 = unpack2x16float(_e3504.z);
                    let _e3527 = unpack2x16float(_e3504.w);
                    let _e3529 = unpack2x16float(_e3508.x);
                    let _e3531 = unpack2x16float(_e3508.y);
                    let _e3533 = unpack2x16float(_e3508.z);
                    let _e3535 = unpack2x16float(_e3508.w);
                    let _e3537 = unpack2x16float(_e3511.x);
                    let _e3593 = ((((((((((vec3<f32>(_e3513.x, _e3513.y, _e3515.x) * 0.282095f) + (vec3<f32>(_e3515.y, _e3517.x, _e3517.y) * _e2451)) + (vec3<f32>(_e3519.x, _e3519.y, _e3521.x) * _e2452)) + (vec3<f32>(_e3521.y, _e3523.x, _e3523.y) * _e2453)) + (vec3<f32>(_e3525.x, _e3525.y, _e3527.x) * _e2455)) + (vec3<f32>(_e3527.y, _e3529.x, _e3529.y) * _e2457)) + (vec3<f32>(_e3531.x, _e3531.y, _e3533.x) * _e2461)) + (vec3<f32>(_e3533.y, _e3535.x, _e3535.y) * _e2462)) + (vec3<f32>(_e3537.x, _e3537.y, unpack2x16float(_e3511.y).x) * _e2466)) * _e3497);
                    let _e3598 = (((((((vec4<f32>(_e2608.x, _e2608.y, _e2608.z, _e2512) + vec4<f32>(_e2749.x, _e2749.y, _e2749.z, _e2653)) + vec4<f32>(_e2891.x, _e2891.y, _e2891.z, _e2795)) + vec4<f32>(_e3032.x, _e3032.y, _e3032.z, _e2936)) + vec4<f32>(_e3173.x, _e3173.y, _e3173.z, _e3077)) + vec4<f32>(_e3313.x, _e3313.y, _e3313.z, _e3217)) + vec4<f32>(_e3453.x, _e3453.y, _e3453.z, _e3357)) + vec4<f32>(_e3593.x, _e3593.y, _e3593.z, _e3497));
                    phi_26768_ = _e2343;
                    if (_e3598.w > 0.00001f) {
                        phi_26768_ = mix(_e2343, ((max(_e3598.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3598.w)) * _e2412.z), vec3(_e2400));
                    }
                    let _e3610 = phi_26768_;
                    phi_26767_ = _e3610;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3612 = phi_26767_;
                    phi_26247_ = _e3612;
                    phi_26246_ = (_e2345 + 1i);
                }
            }
            let _e3615 = local_57;
            phi_26257_ = (_e2264 + ((_e2075 * (_e3615 - _e2336)) * _e2169));
        }
        let _e3621 = phi_26257_;
        let _e3624 = global.member_13[3u];
        phi_26256_ = _e3621;
        if (_e3624 > 0.5f) {
            let _e3627 = global.member_11;
            let _e3632 = global.member_11[3u];
            let _e3634 = global_3;
            let _e3635 = _e3634.xy;
            let _e3637 = global.member_12;
            let _e3642 = global.member_13;
            let _e3645 = clamp(floor((_e3635 * _e3637.xy)), vec2<f32>(0f, 0f), (_e3642.xy - vec2<f32>(1f, 1f)));
            let _e3650 = global.member_12[2u];
            let _e3654 = global.member_12[3u];
            let _e3659 = global.member_13[2u];
            let _e3664 = global.member_13[1u];
            let _e3670 = global.member_13[0u];
            let _e3674 = u32(((((clamp(floor(((log2(max((dot(_e3627.xyz, _e1288) + _e3632), 0.000001f)) * _e3650) + _e3654)), 0f, (_e3659 - 1f)) * _e3664) + _e3645.y) * _e3670) + _e3645.x));
            let _e3681 = global_22.member[(_e3674 >> bitcast<u32>(2i))][(_e3674 & 3u)];
            let _e3682 = (_e3681 & 65535u);
            phi_26258_ = _e3621;
            phi_26254_ = _e3682;
            loop {
                let _e3686 = phi_26258_;
                let _e3688 = phi_26254_;
                local_88 = _e3686;
                if (_e3688 < (_e3682 + (_e3681 >> bitcast<u32>(16i)))) {
                    let _e3691 = (_e3688 / 3u);
                    let _e3698 = global_23.member[(_e3691 >> bitcast<u32>(2i))][(_e3691 & 3u)];
                    let _e3704 = ((_e3698 >> bitcast<u32>(((_e3688 - (_e3691 * 3u)) * 10u))) & 1023u);
                    let _e3707 = global_18.member[_e3704];
                    let _e3709 = (_e3707.xyz - _e1288);
                    let _e3710 = dot(_e3709, _e3709);
                    let _e3712 = (_e3710 * _e3707.w);
                    let _e3715 = clamp((1f - (_e3712 * _e3712)), 0f, 1f);
                    let _e3718 = (_e3709 * inverseSqrt(max(_e3710, 0.00000001f)));
                    let _e3721 = global_20.member[_e3704];
                    let _e3724 = global_21.member[_e3704];
                    let _e3732 = clamp(((dot(-(_e3718), _e3724.xyz) * _e3721.w) + _e3724.w), 0f, 1f);
                    let _e3739 = (_e3721.xyz * ((((_e3715 * _e3715) * _e3732) * _e3732) / max(_e3710, 0.0001f)));
                    phi_26674_ = _e3739;
                    if _e1298 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3743 = global.member_21[2u];
                                let _e3744 = u32(_e3743);
                                if (_e3704 < _e3744) {
                                    let _e3748 = global.member_26[_e3704];
                                    let _e3751 = global.member_15[_e3704];
                                    let _e3760 = (_e3748.z * max((_e3751 * vec4<f32>(_e1288.x, _e1288.y, _e1288.z, 1f)).w, 0f));
                                    let _e3763 = global.member_25[0u];
                                    let _e3769 = global.member_25[1u];
                                    let _e3772 = ((_e1288 + (_e1295 * (_e3760 * _e3763))) + (_e3718 * (_e3760 * _e3769)));
                                    let _e3777 = (_e3751 * vec4<f32>(_e3772.x, _e3772.y, _e3772.z, 1f));
                                    if (_e3777.w <= 0f) {
                                        phi_26611_ = 1f;
                                        break;
                                    }
                                    let _e3782 = (_e3777.xyz / vec3(_e3777.w));
                                    let _e3784 = (_e3782.x < 0f);
                                    phi_12150_ = _e3784;
                                    if !(_e3784) {
                                        phi_12150_ = (_e3782.x > 1f);
                                    }
                                    let _e3788 = phi_12150_;
                                    phi_12157_ = _e3788;
                                    if !(_e3788) {
                                        phi_12157_ = (_e3782.y < 0f);
                                    }
                                    let _e3793 = phi_12157_;
                                    phi_12164_ = _e3793;
                                    if !(_e3793) {
                                        phi_12164_ = (_e3782.y > 1f);
                                    }
                                    let _e3798 = phi_12164_;
                                    phi_12171_ = _e3798;
                                    if !(_e3798) {
                                        phi_12171_ = (_e3782.z > 1f);
                                    }
                                    let _e3803 = phi_12171_;
                                    if _e3803 {
                                        phi_26611_ = 1f;
                                        break;
                                    }
                                    let _e3806 = _e3748.xy;
                                    let _e3808 = global.member_23;
                                    let _e3809 = _e3808.zw;
                                    let _e3812 = global.member_25[3u];
                                    let _e3814 = (_e3806 + (_e3782.xy * _e3809));
                                    let _e3816 = global.member_22;
                                    let _e3817 = _e3816.xy;
                                    let _e3818 = (_e3817 * 0.5f);
                                    let _e3819 = (_e3806 + _e3818);
                                    let _e3821 = ((_e3806 + _e3809) - _e3818);
                                    let _e3826 = vec4<f32>(_e3819.x, _e3819.y, _e3821.x, _e3821.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3830 = global.member_25[2u];
                                            let _e3831 = i32(_e3830);
                                            if (_e3831 > 0i) {
                                                let _e3836 = global.member_10[3u];
                                                let _e3844 = (fract((52.982918f * fract(dot((_e3635 + vec2((5.588238f * _e3836))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26610_ = vec2<f32>(cos(_e3844), sin(_e3844));
                                                phi_26608_ = 0f;
                                                phi_26607_ = 0f;
                                                phi_26606_ = 0i;
                                                loop {
                                                    let _e3851 = phi_26610_;
                                                    let _e3853 = phi_26608_;
                                                    let _e3855 = phi_26607_;
                                                    let _e3857 = phi_26606_;
                                                    local_58 = _e3855;
                                                    local_59 = _e3853;
                                                    if (_e3857 < _e3831) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3861 = ((f32(_e3857) + 0.5f) * (1f / f32(_e3831)));
                                                        let _e3865 = (1f - (0.5f * _e3861));
                                                        let _e3870 = clamp((_e3814 + ((_e3851 * sqrt(_e3861)) * (_e3817 * _e3812))), _e3826.xy, _e3826.zw);
                                                        let _e3875 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3870.x, _e3870.y, _e3782.z).xy, _e3782.z);
                                                        phi_26610_ = vec2<f32>(((_e3851.x * -0.7373688f) - (_e3851.y * 0.6754903f)), ((_e3851.x * 0.6754903f) + (_e3851.y * -0.7373688f)));
                                                        phi_26608_ = (_e3853 + _e3865);
                                                        phi_26607_ = (_e3855 + (_e3865 * _e3875));
                                                        phi_26606_ = (_e3857 + 1i);
                                                    }
                                                }
                                                let _e3890 = local_58;
                                                let _e3892 = local_59;
                                                phi_26609_ = (_e3890 / _e3892);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3897 = global.member_22[2u];
                                                    let _e3898 = i32(_e3897);
                                                    if (_e3898 <= 0i) {
                                                        let _e3902 = clamp(_e3814, _e3826.xy, _e3826.zw);
                                                        let _e3907 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3902.x, _e3902.y, _e3782.z).xy, _e3782.z);
                                                        phi_26605_ = _e3907;
                                                        break;
                                                    }
                                                    let _e3909 = ((_e3814 / _e3817) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3910 = floor(_e3909);
                                                    let _e3911 = (_e3909 - _e3910);
                                                    let _e3913 = (_e3898 == 1i);
                                                    if _e3913 {
                                                        let _e3914 = (_e3911 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e3914);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e3914);
                                                        let _e3920 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e3911) / _e3920) - vec2<f32>(1f, 1f));
                                                        let _e3924 = local_16[1i];
                                                        local_17[1i] = ((_e3911 / _e3924) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3928 = (_e3911 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e3928);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e3928);
                                                        let _e3936 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e3911 * 2f)) / _e3936) - vec2<f32>(2f, 2f));
                                                        let _e3941 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e3911) / _e3941);
                                                        let _e3944 = local_16[2i];
                                                        local_17[2i] = ((_e3911 / _e3944) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3949 = select(3i, 2i, _e3913);
                                                    phi_26598_ = 0f;
                                                    phi_26595_ = 0i;
                                                    loop {
                                                        let _e3951 = phi_26598_;
                                                        let _e3953 = phi_26595_;
                                                        local_60 = _e3951;
                                                        if (_e3953 < _e3949) {
                                                            phi_26604_ = _e3951;
                                                            phi_26601_ = 0i;
                                                            loop {
                                                                let _e3956 = phi_26604_;
                                                                let _e3958 = phi_26601_;
                                                                local_86 = _e3956;
                                                                if (_e3958 < _e3949) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3962 = local_17[_e3958][0u];
                                                                    let _e3965 = local_17[_e3953][1u];
                                                                    let _e3971 = clamp((_e3817 * ((_e3910 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3962, _e3965))), _e3826.xy, _e3826.zw);
                                                                    let _e3974 = local_16[_e3958][0u];
                                                                    let _e3977 = local_16[_e3953][1u];
                                                                    let _e3983 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3971.x, _e3971.y, _e3782.z).xy, _e3782.z);
                                                                    phi_26604_ = (_e3956 + ((_e3974 * _e3977) * _e3983));
                                                                    phi_26601_ = (_e3958 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9149 = local_86;
                                                            phi_26598_ = _e9149;
                                                            phi_26595_ = (_e3953 + 1i);
                                                        }
                                                    }
                                                    let _e3989 = local_60;
                                                    phi_26605_ = (_e3989 * select(0.0069444445f, 0.0625f, _e3913));
                                                    break;
                                                }
                                            }
                                            let _e3992 = phi_26605_;
                                            phi_26609_ = _e3992;
                                            break;
                                        }
                                    }
                                    let _e3994 = phi_26609_;
                                    phi_26611_ = _e3994;
                                    break;
                                }
                                let _e3995 = (_e3704 - _e3744);
                                let _e3998 = global.member_21[3u];
                                if (_e3995 >= u32(_e3998)) {
                                    phi_26611_ = 1f;
                                    break;
                                }
                                let _e4003 = global.member_27[_e3995];
                                let _e4006 = global.member_28[_e3995];
                                let _e4008 = _e4003.xyz;
                                let _e4011 = (_e4003.w * length((_e1288 - _e4008)));
                                let _e4014 = global.member_25[0u];
                                let _e4020 = global.member_25[1u];
                                let _e4024 = (((_e1288 + (_e1295 * (_e4011 * _e4014))) + (_e3718 * (_e4011 * _e4020))) - _e4008);
                                let _e4025 = abs(_e4024);
                                let _e4028 = (_e4025.x >= _e4025.y);
                                phi_12243_ = _e4028;
                                if _e4028 {
                                    phi_12243_ = (_e4025.x >= _e4025.z);
                                }
                                let _e4032 = phi_12243_;
                                if _e4032 {
                                    phi_26577_ = select(1i, 0i, (_e4024.x > 0f));
                                    phi_26575_ = _e4025.x;
                                } else {
                                    let _e4037 = (_e4025.y >= _e4025.z);
                                    if _e4037 {
                                        phi_26578_ = select(3i, 2i, (_e4024.y > 0f));
                                    } else {
                                        phi_26578_ = select(5i, 4i, (_e4024.z > 0f));
                                    }
                                    let _e4045 = phi_26578_;
                                    phi_26577_ = _e4045;
                                    phi_26575_ = select(_e4025.z, _e4025.y, _e4037);
                                }
                                let _e4048 = phi_26577_;
                                let _e4050 = phi_26575_;
                                if (_e4050 <= 0f) {
                                    phi_26611_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4053 = local_18[_e4048];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4056 = local_19[_e4048];
                                let _e4061 = global.member_24[2u];
                                let _e4064 = (vec2<f32>(dot(_e4024, _e4053), dot(_e4024, _e4056)) / vec2((_e4050 * _e4061)));
                                let _e4068 = (_e4006.z + (_e4006.w / _e4050));
                                if (_e4068 > 1f) {
                                    phi_26611_ = 1f;
                                    break;
                                }
                                let _e4083 = global.member_24;
                                let _e4084 = _e4083.xy;
                                let _e4086 = (_e4006.xy + (vec2<f32>(f32((_e4048 - (i32(floor((f32(_e4048) / f32(3i)))) * 3i))), f32((_e4048 / 3i))) * _e4084));
                                let _e4096 = global.member_25[3u];
                                let _e4098 = (_e4086 + (vec2<f32>((0.5f + (0.5f * _e4064.x)), (0.5f - (0.5f * _e4064.y))) * _e4084));
                                let _e4100 = global.member_22;
                                let _e4101 = _e4100.xy;
                                let _e4102 = (_e4101 * 0.5f);
                                let _e4103 = (_e4086 + _e4102);
                                let _e4105 = ((_e4086 + _e4084) - _e4102);
                                let _e4110 = vec4<f32>(_e4103.x, _e4103.y, _e4105.x, _e4105.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4114 = global.member_25[2u];
                                        let _e4115 = i32(_e4114);
                                        if (_e4115 > 0i) {
                                            let _e4120 = global.member_10[3u];
                                            let _e4128 = (fract((52.982918f * fract(dot((_e3635 + vec2((5.588238f * _e4120))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26594_ = vec2<f32>(cos(_e4128), sin(_e4128));
                                            phi_26592_ = 0f;
                                            phi_26591_ = 0f;
                                            phi_26590_ = 0i;
                                            loop {
                                                let _e4135 = phi_26594_;
                                                let _e4137 = phi_26592_;
                                                let _e4139 = phi_26591_;
                                                let _e4141 = phi_26590_;
                                                local_61 = _e4139;
                                                local_62 = _e4137;
                                                if (_e4141 < _e4115) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4145 = ((f32(_e4141) + 0.5f) * (1f / f32(_e4115)));
                                                    let _e4149 = (1f - (0.5f * _e4145));
                                                    let _e4154 = clamp((_e4098 + ((_e4135 * sqrt(_e4145)) * (_e4101 * _e4096))), _e4110.xy, _e4110.zw);
                                                    let _e4159 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4154.x, _e4154.y, _e4068).xy, _e4068);
                                                    phi_26594_ = vec2<f32>(((_e4135.x * -0.7373688f) - (_e4135.y * 0.6754903f)), ((_e4135.x * 0.6754903f) + (_e4135.y * -0.7373688f)));
                                                    phi_26592_ = (_e4137 + _e4149);
                                                    phi_26591_ = (_e4139 + (_e4149 * _e4159));
                                                    phi_26590_ = (_e4141 + 1i);
                                                }
                                            }
                                            let _e4174 = local_61;
                                            let _e4176 = local_62;
                                            phi_26593_ = (_e4174 / _e4176);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4181 = global.member_22[2u];
                                                let _e4182 = i32(_e4181);
                                                if (_e4182 <= 0i) {
                                                    let _e4186 = clamp(_e4098, _e4110.xy, _e4110.zw);
                                                    let _e4191 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4186.x, _e4186.y, _e4068).xy, _e4068);
                                                    phi_26589_ = _e4191;
                                                    break;
                                                }
                                                let _e4193 = ((_e4098 / _e4101) + vec2<f32>(0.5f, 0.5f));
                                                let _e4194 = floor(_e4193);
                                                let _e4195 = (_e4193 - _e4194);
                                                let _e4197 = (_e4182 == 1i);
                                                if _e4197 {
                                                    let _e4198 = (_e4195 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4198);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4198);
                                                    let _e4204 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4195) / _e4204) - vec2<f32>(1f, 1f));
                                                    let _e4208 = local_14[1i];
                                                    local_15[1i] = ((_e4195 / _e4208) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4212 = (_e4195 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4212);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4212);
                                                    let _e4220 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4195 * 2f)) / _e4220) - vec2<f32>(2f, 2f));
                                                    let _e4225 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4195) / _e4225);
                                                    let _e4228 = local_14[2i];
                                                    local_15[2i] = ((_e4195 / _e4228) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4233 = select(3i, 2i, _e4197);
                                                phi_26582_ = 0f;
                                                phi_26579_ = 0i;
                                                loop {
                                                    let _e4235 = phi_26582_;
                                                    let _e4237 = phi_26579_;
                                                    local_63 = _e4235;
                                                    if (_e4237 < _e4233) {
                                                        phi_26588_ = _e4235;
                                                        phi_26585_ = 0i;
                                                        loop {
                                                            let _e4240 = phi_26588_;
                                                            let _e4242 = phi_26585_;
                                                            local_87 = _e4240;
                                                            if (_e4242 < _e4233) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4246 = local_15[_e4242][0u];
                                                                let _e4249 = local_15[_e4237][1u];
                                                                let _e4255 = clamp((_e4101 * ((_e4194 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4246, _e4249))), _e4110.xy, _e4110.zw);
                                                                let _e4258 = local_14[_e4242][0u];
                                                                let _e4261 = local_14[_e4237][1u];
                                                                let _e4267 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4255.x, _e4255.y, _e4068).xy, _e4068);
                                                                phi_26588_ = (_e4240 + ((_e4258 * _e4261) * _e4267));
                                                                phi_26585_ = (_e4242 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9168 = local_87;
                                                        phi_26582_ = _e9168;
                                                        phi_26579_ = (_e4237 + 1i);
                                                    }
                                                }
                                                let _e4273 = local_63;
                                                phi_26589_ = (_e4273 * select(0.0069444445f, 0.0625f, _e4197));
                                                break;
                                            }
                                        }
                                        let _e4276 = phi_26589_;
                                        phi_26593_ = _e4276;
                                        break;
                                    }
                                }
                                let _e4278 = phi_26593_;
                                phi_26611_ = _e4278;
                                break;
                            }
                        }
                        let _e4280 = phi_26611_;
                        phi_26674_ = (_e3739 * _e4280);
                    }
                    let _e4283 = phi_26674_;
                    let _e4284 = dot(_e1280, _e3718);
                    local_85 = (_e3686 + (((_e2075 * max(_e4284, 0f)) * _e4283) + (_e4283 * ((pow(max(dot(_e1280, normalize((_e3718 + _e1290))), 0f), _e2178) * _e2182) * step(0f, _e4284)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9135 = local_85;
                    phi_26258_ = _e9135;
                    phi_26254_ = (_e3688 + bitcast<u32>(1i));
                }
            }
            let _e9179 = local_88;
            phi_26256_ = _e9179;
        }
        let _e4302 = phi_26256_;
        phi_26255_ = _e4302;
    } else {
        if _e312 {
            phi_25343_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e462.x > 0f) {
                let _e4307 = textureSampleGrad(global_30, global_7, _e460, _e458.xy, _e458.zw);
                phi_25343_ = (_e4307 * _e462.x);
            }
            let _e4310 = phi_25343_;
            phi_25357_ = _e4310;
            if (_e462.y > 0f) {
                let _e4315 = textureSampleGrad(global_30, global_7, _e456, _e454.xy, _e454.zw);
                phi_25357_ = (_e4310 + (_e4315 * _e462.y));
            }
            let _e4319 = phi_25357_;
            phi_25358_ = _e4319;
            if (_e462.z > 0f) {
                let _e4324 = textureSampleGrad(global_30, global_7, _e452, _e450.xy, _e450.zw);
                phi_25358_ = (_e4319 + (_e4324 * _e462.z));
            }
            let _e4328 = phi_25358_;
            phi_25359_ = _e4328;
        } else {
            let _e4329 = textureSample(global_30, global_7, _e308);
            phi_25359_ = _e4329;
        }
        let _e4331 = phi_25359_;
        let _e4334 = global_10.member_4[0u];
        let _e4337 = clamp((_e4334 * _e4331.z), 0f, 1f);
        let _e4340 = global_10.member_4[1u];
        let _e4343 = clamp((_e4340 * _e4331.y), 0.045f, 1f);
        phi_25526_ = _e4337;
        phi_25508_ = _e4343;
        if (_e906 > 0f) {
            phi_25526_ = mix(_e4337, _e904.y, _e906);
            phi_25508_ = mix(_e4343, max(_e904.x, 0.045f), _e906);
        }
        let _e4351 = phi_25526_;
        let _e4353 = phi_25508_;
        let _e4354 = (_e4353 * _e4353);
        let _e4356 = (_e2075 * (1f - _e4351));
        let _e4358 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2075, vec3(_e4351));
        let _e4359 = (_e1271 > 0f);
        phi_25553_ = _e1280;
        if _e4359 {
            let _e4360 = dpdx(_e1288);
            let _e4361 = dpdy(_e1288);
            let _e4362 = cross(_e4360, _e4361);
            phi_25554_ = _e1280;
            if (dot(_e4362, _e4362) > 0.00000000000000000001f) {
                phi_25554_ = normalize(((normalize(_e4362) * select(1f, -1f, (dot(_e4362, _e1290) < 0f))) + (_e1280 - _e910)));
            }
            let _e4374 = phi_25554_;
            phi_25553_ = _e4374;
        }
        let _e4376 = phi_25553_;
        let _e4378 = max(dot(_e4376, _e1290), 0.0001f);
        let _e4381 = dot(_e4376, _e1284);
        let _e4382 = clamp(_e4381, 0f, 1f);
        let _e4384 = clamp(dot(_e4376, _e1292), 0f, 1f);
        let _e4386 = clamp(dot(_e1290, _e1292), 0f, 1f);
        phi_25558_ = _e4378;
        phi_25557_ = _e4386;
        if _e4359 {
            phi_25558_ = max(_e4378, 0.5f);
            phi_25557_ = max(_e4386, 0.5f);
        }
        let _e4390 = phi_25558_;
        let _e4392 = phi_25557_;
        let _e4395 = (vec3<f32>(1f, 1f, 1f) - _e4358);
        let _e4397 = (_e4358 + (_e4395 * pow((1f - _e4392), 5f)));
        let _e4398 = (_e4354 * _e4354);
        let _e4400 = (_e4398 - 1f);
        let _e4402 = (((_e4384 * _e4384) * _e4400) + 1f);
        let _e4407 = (1f - _e4398);
        let _e4410 = sqrt((((_e4390 * _e4390) * _e4407) + _e4398));
        let _e4429 = ((((((vec3<f32>(1f, 1f, 1f) - _e4397) * _e4356) * clamp(dot(_e1280, _e1284), 0f, 1f)) + (((_e4397 * ((_e4398 / ((3.1415927f * _e4402) * _e4402)) * (0.5f / max(((_e4382 * _e4410) + (_e4390 * sqrt((((_e4382 * _e4382) * _e4407) + _e4398)))), 0.00001f)))) * 3.1415927f) * _e4382)) * _e2082) * _e2073);
        phi_25686_ = _e4429;
        if _e4359 {
            phi_25686_ = (_e4429 + (((((_e4356 * _e2082) * _e2073) * _e1271) * clamp(-(_e4381), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1290), _e1284), 0f, 1f), 3f)))));
        }
        let _e4445 = phi_25686_;
        let _e4448 = global.member_29[0u];
        let _e4449 = (_e4448 > 0.5f);
        if _e4449 {
            let _e4454 = textureSample(global_8, global_9, (((vec2<f32>(_e4390, _e4353) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e4457 = global.member_29;
            let _e4464 = ((_e4457.z * _e1280.x) - (_e4457.w * _e1280.z));
            let _e4468 = ((_e4457.w * _e1280.x) + (_e4457.z * _e1280.z));
            let _e4472 = (1.092548f * _e4464);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e1280.y), (0.488603f * _e4468), (0.488603f * _e4464), (_e4472 * _e1280.y), ((1.092548f * _e1280.y) * _e4468), (0.315392f * (((3f * _e4468) * _e4468) - 1f)), (_e4472 * _e4468), (0.546274f * ((_e4464 * _e4464) - (_e1280.y * _e1280.y))));
            phi_25590_ = vec3<f32>(0f, 0f, 0f);
            phi_25589_ = 0i;
            loop {
                let _e4487 = phi_25590_;
                let _e4489 = phi_25589_;
                local_64 = _e4487;
                if (_e4489 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4493 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e4489, 0i)), 0i);
                    let _e4496 = local_13[_e4489];
                    phi_25590_ = (_e4487 + (_e4493.xyz * _e4496));
                    phi_25589_ = (_e4489 + 1i);
                }
            }
            let _e4501 = local_64;
            let _e4505 = global.member_29[1u];
            let _e4508 = reflect(-(_e1290), _e4376);
            let _e4525 = vec2<f32>(((atan2(((_e4457.z * _e4508.x) - (_e4457.w * _e4508.z)), -(((_e4457.w * _e4508.x) + (_e4457.z * _e4508.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e4508.y, -1f, 1f)) * 0.31830987f));
            let _e4526 = (_e4353 * 5f);
            let _e4528 = min(i32(_e4526), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4530 = local_11[_e4528];
            let _e4534 = ((_e4525 * vec2<f32>(_e4530.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4535 = floor(_e4534);
            let _e4536 = (_e4534 - _e4535);
            let _e4538 = i32(_e4535.x);
            let _e4540 = i32(_e4535.y);
            phi_25593_ = _e4538;
            if (_e4538 < 0i) {
                phi_25593_ = (_e4538 + _e4530.z);
            }
            let _e4545 = phi_25593_;
            phi_25594_ = _e4545;
            if (_e4545 >= _e4530.z) {
                phi_25594_ = (_e4545 - _e4530.z);
            }
            let _e4550 = phi_25594_;
            let _e4551 = (_e4550 + 1i);
            let _e4553 = select(_e4551, 0i, (_e4551 == _e4530.z));
            let _e4557 = min((_e4540 + 1i), (_e4530.w - 1i));
            let _e4558 = max(_e4540, 0i);
            let _e4559 = _e4530.xy;
            let _e4562 = textureLoad(global_6, (_e4559 + vec2<i32>(_e4550, _e4558)), 0i);
            let _e4566 = textureLoad(global_6, (_e4559 + vec2<i32>(_e4553, _e4558)), 0i);
            let _e4570 = textureLoad(global_6, (_e4559 + vec2<i32>(_e4550, _e4557)), 0i);
            let _e4574 = textureLoad(global_6, (_e4559 + vec2<i32>(_e4553, _e4557)), 0i);
            let _e4577 = vec3(_e4536.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e4585 = local_12[(_e4528 + 1i)];
            let _e4589 = ((_e4525 * vec2<f32>(_e4585.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e4590 = floor(_e4589);
            let _e4591 = (_e4589 - _e4590);
            let _e4593 = i32(_e4590.x);
            let _e4595 = i32(_e4590.y);
            phi_25600_ = _e4593;
            if (_e4593 < 0i) {
                phi_25600_ = (_e4593 + _e4585.z);
            }
            let _e4600 = phi_25600_;
            phi_25601_ = _e4600;
            if (_e4600 >= _e4585.z) {
                phi_25601_ = (_e4600 - _e4585.z);
            }
            let _e4605 = phi_25601_;
            let _e4606 = (_e4605 + 1i);
            let _e4608 = select(_e4606, 0i, (_e4606 == _e4585.z));
            let _e4612 = min((_e4595 + 1i), (_e4585.w - 1i));
            let _e4613 = max(_e4595, 0i);
            let _e4614 = _e4585.xy;
            let _e4617 = textureLoad(global_6, (_e4614 + vec2<i32>(_e4605, _e4613)), 0i);
            let _e4621 = textureLoad(global_6, (_e4614 + vec2<i32>(_e4608, _e4613)), 0i);
            let _e4625 = textureLoad(global_6, (_e4614 + vec2<i32>(_e4605, _e4612)), 0i);
            let _e4629 = textureLoad(global_6, (_e4614 + vec2<i32>(_e4608, _e4612)), 0i);
            let _e4632 = vec3(_e4591.x);
            phi_25644_ = (max(_e4501, vec3<f32>(0f, 0f, 0f)) * _e4505);
            phi_25632_ = _e4454.xy;
            phi_25608_ = (mix(mix(mix(_e4562.xyz, _e4566.xyz, _e4577), mix(_e4570.xyz, _e4574.xyz, _e4577), vec3(_e4536.y)), mix(mix(_e4617.xyz, _e4621.xyz, _e4632), mix(_e4625.xyz, _e4629.xyz, _e4632), vec3(_e4591.y)), vec3((_e4526 - f32(_e4528)))) * _e4505);
        } else {
            let _e4644 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e4353) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e4657 = global.member_9;
            let _e4658 = _e4657.xyz;
            let _e4660 = global.member_8;
            let _e4661 = _e4660.xyz;
            let _e4669 = global.member_8[3u];
            let _e4670 = (mix(_e4658, _e4661, vec3(((_e1280.y * 0.5f) + 0.5f))) * _e4669);
            phi_25644_ = _e4670;
            phi_25632_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e4644.x * _e4644.x), exp2((-9.28f * _e4390))) * _e4644.x) + _e4644.y)) + _e4644.zw);
            phi_25608_ = mix((mix(_e4658, _e4661, vec3(((reflect(-(_e1290), _e4376).y * 0.5f) + 0.5f))) * _e4669), _e4670, vec3(_e4353));
        }
        let _e4682 = phi_25644_;
        let _e4684 = phi_25632_;
        let _e4686 = phi_25608_;
        phi_5338_ = _e2083;
        if _e2083 {
            let _e4689 = global.member_33[2u];
            phi_5338_ = (_e4689 > 0.5f);
        }
        let _e4692 = phi_5338_;
        phi_25653_ = _e4686;
        if _e4692 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e4695 = global.member_31;
                    let _e4696 = _e4695.xyz;
                    let _e4699 = global.member_33[0u];
                    let _e4704 = global.member_31[3u];
                    let _e4713 = global.member_32[1u];
                    let _e4719 = global.member_32[0u];
                    let _e4722 = (((_e4719 * (1f - smoothstep((_e4699 * 0.5f), _e4699, abs((dot(_e4696, _e1288) - _e4704))))) * smoothstep(0.5f, 0.9f, dot(_e1295, _e4696))) * (1f - smoothstep((_e4713 * 0.5f), _e4713, _e4353)));
                    if (_e4722 <= 0f) {
                        phi_25629_ = _e4686;
                        break;
                    }
                    let _e4729 = global.member_32[3u];
                    let _e4731 = (_e1288 + ((_e1280 - (_e4696 * dot(_e1280, _e4696))) * _e4729));
                    let _e4733 = global.member_30;
                    let _e4738 = (_e4733 * vec4<f32>(_e4731.x, _e4731.y, _e4731.z, 1f));
                    let _e4750 = global.member_32[2u];
                    phi_25628_ = 0f;
                    phi_25627_ = vec3<f32>(0f, 0f, 0f);
                    phi_25626_ = 0i;
                    loop {
                        let _e4753 = phi_25628_;
                        let _e4755 = phi_25627_;
                        let _e4757 = phi_25626_;
                        local_65 = _e4755;
                        local_66 = _e4753;
                        if (_e4757 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4759 = f32(_e4757);
                            let _e4764 = (_e4759 * 2.3999631f);
                            let _e4768 = global.member_33[1u];
                            let _e4773 = ((((vec2<f32>(_e4738.x, -(_e4738.y)) / vec2(_e4738.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e4764) * _e4768), sin(_e4764)) * (sqrt(((_e4759 + 0.5f) * 0.083333336f)) * (_e4750 * _e4353))));
                            let _e4775 = min(_e4773, (vec2<f32>(1f, 1f) - _e4773));
                            let _e4779 = smoothstep(0f, 0.04f, min(_e4775.x, _e4775.y));
                            let _e4781 = textureSampleLevel(global_24, global_7, clamp(_e4773, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e4782 = _e4781.xyz;
                            phi_25628_ = (_e4753 + (_e4781.w * _e4779));
                            phi_25627_ = (_e4755 + ((_e4782 / (vec3<f32>(1f, 1f, 1f) - min(_e4782, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e4779));
                            phi_25626_ = (_e4757 + 1i);
                        }
                    }
                    let _e4793 = local_65;
                    let _e4796 = local_66;
                    phi_25629_ = mix(_e4686, ((_e4793 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e4686 * (1f - (_e4796 * 0.083333336f)))), vec3(_e4722));
                    break;
                }
            }
            let _e4804 = phi_25629_;
            phi_25653_ = _e4804;
        }
        let _e4806 = phi_25653_;
        let _e4811 = ((_e4358 * _e4684.x) + vec3(_e4684.y));
        let _e4813 = ((vec3<f32>(1f, 1f, 1f) - _e4811) * _e4356);
        let _e4818 = (_e4445 + (((_e4813 * _e4682) + (_e4811 * _e4806)) * _e2169));
        let _e4821 = global.member_34[0u];
        let _e4824 = global.member_34[1u];
        phi_26181_ = _e4818;
        if ((_e4821 + _e4824) > 0.5f) {
            if (_e4824 > 0.5f) {
                phi_25693_ = _e4682;
                phi_25692_ = 0i;
                loop {
                    let _e4831 = phi_25693_;
                    let _e4833 = phi_25692_;
                    local_89 = _e4831;
                    if (_e4833 < i32(_e4824)) {
                        let _e4836 = (8i * (i32(_e4821) + _e4833));
                        let _e4840 = global_5.member[(_e4836 + 3i)];
                        let _e4841 = bitcast<vec4<f32>>(_e4840);
                        let _e4844 = global_5.member[_e4836];
                        let _e4845 = bitcast<vec4<f32>>(_e4844);
                        let _e4849 = global_5.member[(_e4836 + 1i)];
                        let _e4850 = bitcast<vec4<f32>>(_e4849);
                        let _e4854 = global_5.member[(_e4836 + 2i)];
                        let _e4855 = bitcast<vec4<f32>>(_e4854);
                        let _e4856 = _e4845.xyz;
                        let _e4860 = _e4850.xyz;
                        let _e4864 = _e4855.xyz;
                        let _e4868 = vec3<f32>((dot(_e4856, _e1288) + _e4845.w), (dot(_e4860, _e1288) + _e4850.w), (dot(_e4864, _e1288) + _e4855.w));
                        let _e4869 = _e4841.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4873 = (_e4869 - abs(_e4868));
                                let _e4878 = min(_e4873.x, min(_e4873.y, _e4873.z));
                                if (_e4878 <= 0f) {
                                    phi_26223_ = 0f;
                                    break;
                                }
                                if (_e4841.w <= 0f) {
                                    phi_26223_ = 1f;
                                    break;
                                }
                                let _e4882 = min((_e4878 / _e4841.w), 1f);
                                phi_26223_ = ((_e4882 * _e4882) * (3f - (2f * _e4882)));
                                break;
                            }
                        }
                        let _e4888 = phi_26223_;
                        if (_e4888 <= 0f) {
                            phi_26737_ = _e4831;
                            continue;
                        }
                        let _e4893 = global_5.member[(_e4836 + 4i)];
                        let _e4895 = bitcast<vec4<f32>>(_e4893).xyz;
                        let _e4899 = global_5.member[(_e4836 + 5i)];
                        let _e4900 = bitcast<vec4<f32>>(_e4899);
                        let _e4905 = global_5.member[(_e4836 + 6i)][0u];
                        let _e4906 = bitcast<i32>(_e4905);
                        let _e4907 = dot(_e4856, _e1280);
                        let _e4908 = dot(_e4860, _e1280);
                        let _e4909 = dot(_e4864, _e1280);
                        let _e4910 = vec3<f32>(_e4907, _e4908, _e4909);
                        let _e4916 = ((_e1288 + (_e1280 * _e4900.x)) + (_e1290 * _e4900.y));
                        let _e4931 = clamp(((((vec3<f32>((dot(_e4856, _e4916) + _e4845.w), (dot(_e4860, _e4916) + _e4850.w), (dot(_e4864, _e4916) + _e4855.w)) + _e4869) / max((_e4869 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e4895) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e4895 - vec3<f32>(1f, 1f, 1f)));
                        let _e4932 = vec3<i32>(_e4895);
                        let _e4936 = min(vec3<i32>(_e4931), max((_e4932 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e4938 = (_e4931 - vec3<f32>(_e4936));
                        let _e4939 = (0.488603f * _e4908);
                        let _e4940 = (0.488603f * _e4909);
                        let _e4941 = (0.488603f * _e4907);
                        let _e4942 = (1.092548f * _e4907);
                        let _e4943 = (_e4942 * _e4908);
                        let _e4945 = ((1.092548f * _e4908) * _e4909);
                        let _e4949 = (0.315392f * (((3f * _e4909) * _e4909) - 1f));
                        let _e4950 = (_e4942 * _e4909);
                        let _e4954 = (0.546274f * ((_e4907 * _e4907) - (_e4908 * _e4908)));
                        let _e4955 = (_e4932 - vec3<i32>(1i, 1i, 1i));
                        let _e4956 = min(_e4936, _e4955);
                        let _e4967 = (_e4906 + ((_e4956.x + (_e4932.x * (_e4956.y + (_e4932.y * _e4956.z)))) * 4i));
                        let _e4968 = (vec3<f32>(1f, 1f, 1f) - _e4938);
                        let _e4975 = ((((((vec3<f32>(_e4956) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4895) * _e4869) * 2f) - _e4869) - _e4868);
                        let _e4981 = (dot((_e4975 * inverseSqrt(max(dot(_e4975, _e4975), 0.0000000001f))), _e4910) + 1f);
                        let _e4984 = (_e4968.x * _e4968.y);
                        let _e4991 = (_e4967 + 3i);
                        let _e4995 = global_5.member[_e4991][1u];
                        let _e5000 = (((_e4984 * _e4968.z) * ((0.25f * (_e4981 * _e4981)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4995).y > 0.5f)));
                        let _e5003 = global_5.member[_e4967];
                        let _e5007 = global_5.member[(_e4967 + 1i)];
                        let _e5011 = global_5.member[(_e4967 + 2i)];
                        let _e5014 = global_5.member[_e4991];
                        let _e5016 = unpack2x16float(_e5003.x);
                        let _e5018 = unpack2x16float(_e5003.y);
                        let _e5020 = unpack2x16float(_e5003.z);
                        let _e5022 = unpack2x16float(_e5003.w);
                        let _e5024 = unpack2x16float(_e5007.x);
                        let _e5026 = unpack2x16float(_e5007.y);
                        let _e5028 = unpack2x16float(_e5007.z);
                        let _e5030 = unpack2x16float(_e5007.w);
                        let _e5032 = unpack2x16float(_e5011.x);
                        let _e5034 = unpack2x16float(_e5011.y);
                        let _e5036 = unpack2x16float(_e5011.z);
                        let _e5038 = unpack2x16float(_e5011.w);
                        let _e5040 = unpack2x16float(_e5014.x);
                        let _e5096 = ((((((((((vec3<f32>(_e5016.x, _e5016.y, _e5018.x) * 0.282095f) + (vec3<f32>(_e5018.y, _e5020.x, _e5020.y) * _e4939)) + (vec3<f32>(_e5022.x, _e5022.y, _e5024.x) * _e4940)) + (vec3<f32>(_e5024.y, _e5026.x, _e5026.y) * _e4941)) + (vec3<f32>(_e5028.x, _e5028.y, _e5030.x) * _e4943)) + (vec3<f32>(_e5030.y, _e5032.x, _e5032.y) * _e4945)) + (vec3<f32>(_e5034.x, _e5034.y, _e5036.x) * _e4949)) + (vec3<f32>(_e5036.y, _e5038.x, _e5038.y) * _e4950)) + (vec3<f32>(_e5040.x, _e5040.y, unpack2x16float(_e5014.y).x) * _e4954)) * _e5000);
                        let _e5102 = min((_e4936 + vec3<i32>(1i, 0i, 0i)), _e4955);
                        let _e5111 = (_e4906 + ((_e5102.x + (_e4932.x * (_e5102.y + (_e4932.y * _e5102.z)))) * 4i));
                        let _e5118 = ((((((vec3<f32>(_e5102) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4895) * _e4869) * 2f) - _e4869) - _e4868);
                        let _e5124 = (dot((_e5118 * inverseSqrt(max(dot(_e5118, _e5118), 0.0000000001f))), _e4910) + 1f);
                        let _e5126 = (_e4938.x * _e4968.y);
                        let _e5132 = (_e5111 + 3i);
                        let _e5136 = global_5.member[_e5132][1u];
                        let _e5141 = (((_e5126 * _e4968.z) * ((0.25f * (_e5124 * _e5124)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5136).y > 0.5f)));
                        let _e5144 = global_5.member[_e5111];
                        let _e5148 = global_5.member[(_e5111 + 1i)];
                        let _e5152 = global_5.member[(_e5111 + 2i)];
                        let _e5155 = global_5.member[_e5132];
                        let _e5157 = unpack2x16float(_e5144.x);
                        let _e5159 = unpack2x16float(_e5144.y);
                        let _e5161 = unpack2x16float(_e5144.z);
                        let _e5163 = unpack2x16float(_e5144.w);
                        let _e5165 = unpack2x16float(_e5148.x);
                        let _e5167 = unpack2x16float(_e5148.y);
                        let _e5169 = unpack2x16float(_e5148.z);
                        let _e5171 = unpack2x16float(_e5148.w);
                        let _e5173 = unpack2x16float(_e5152.x);
                        let _e5175 = unpack2x16float(_e5152.y);
                        let _e5177 = unpack2x16float(_e5152.z);
                        let _e5179 = unpack2x16float(_e5152.w);
                        let _e5181 = unpack2x16float(_e5155.x);
                        let _e5237 = ((((((((((vec3<f32>(_e5157.x, _e5157.y, _e5159.x) * 0.282095f) + (vec3<f32>(_e5159.y, _e5161.x, _e5161.y) * _e4939)) + (vec3<f32>(_e5163.x, _e5163.y, _e5165.x) * _e4940)) + (vec3<f32>(_e5165.y, _e5167.x, _e5167.y) * _e4941)) + (vec3<f32>(_e5169.x, _e5169.y, _e5171.x) * _e4943)) + (vec3<f32>(_e5171.y, _e5173.x, _e5173.y) * _e4945)) + (vec3<f32>(_e5175.x, _e5175.y, _e5177.x) * _e4949)) + (vec3<f32>(_e5177.y, _e5179.x, _e5179.y) * _e4950)) + (vec3<f32>(_e5181.x, _e5181.y, unpack2x16float(_e5155.y).x) * _e4954)) * _e5141);
                        let _e5244 = min((_e4936 + vec3<i32>(0i, 1i, 0i)), _e4955);
                        let _e5253 = (_e4906 + ((_e5244.x + (_e4932.x * (_e5244.y + (_e4932.y * _e5244.z)))) * 4i));
                        let _e5260 = ((((((vec3<f32>(_e5244) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4895) * _e4869) * 2f) - _e4869) - _e4868);
                        let _e5266 = (dot((_e5260 * inverseSqrt(max(dot(_e5260, _e5260), 0.0000000001f))), _e4910) + 1f);
                        let _e5268 = (_e4968.x * _e4938.y);
                        let _e5274 = (_e5253 + 3i);
                        let _e5278 = global_5.member[_e5274][1u];
                        let _e5283 = (((_e5268 * _e4968.z) * ((0.25f * (_e5266 * _e5266)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5278).y > 0.5f)));
                        let _e5286 = global_5.member[_e5253];
                        let _e5290 = global_5.member[(_e5253 + 1i)];
                        let _e5294 = global_5.member[(_e5253 + 2i)];
                        let _e5297 = global_5.member[_e5274];
                        let _e5299 = unpack2x16float(_e5286.x);
                        let _e5301 = unpack2x16float(_e5286.y);
                        let _e5303 = unpack2x16float(_e5286.z);
                        let _e5305 = unpack2x16float(_e5286.w);
                        let _e5307 = unpack2x16float(_e5290.x);
                        let _e5309 = unpack2x16float(_e5290.y);
                        let _e5311 = unpack2x16float(_e5290.z);
                        let _e5313 = unpack2x16float(_e5290.w);
                        let _e5315 = unpack2x16float(_e5294.x);
                        let _e5317 = unpack2x16float(_e5294.y);
                        let _e5319 = unpack2x16float(_e5294.z);
                        let _e5321 = unpack2x16float(_e5294.w);
                        let _e5323 = unpack2x16float(_e5297.x);
                        let _e5379 = ((((((((((vec3<f32>(_e5299.x, _e5299.y, _e5301.x) * 0.282095f) + (vec3<f32>(_e5301.y, _e5303.x, _e5303.y) * _e4939)) + (vec3<f32>(_e5305.x, _e5305.y, _e5307.x) * _e4940)) + (vec3<f32>(_e5307.y, _e5309.x, _e5309.y) * _e4941)) + (vec3<f32>(_e5311.x, _e5311.y, _e5313.x) * _e4943)) + (vec3<f32>(_e5313.y, _e5315.x, _e5315.y) * _e4945)) + (vec3<f32>(_e5317.x, _e5317.y, _e5319.x) * _e4949)) + (vec3<f32>(_e5319.y, _e5321.x, _e5321.y) * _e4950)) + (vec3<f32>(_e5323.x, _e5323.y, unpack2x16float(_e5297.y).x) * _e4954)) * _e5283);
                        let _e5386 = min((_e4936 + vec3<i32>(1i, 1i, 0i)), _e4955);
                        let _e5395 = (_e4906 + ((_e5386.x + (_e4932.x * (_e5386.y + (_e4932.y * _e5386.z)))) * 4i));
                        let _e5402 = ((((((vec3<f32>(_e5386) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4895) * _e4869) * 2f) - _e4869) - _e4868);
                        let _e5408 = (dot((_e5402 * inverseSqrt(max(dot(_e5402, _e5402), 0.0000000001f))), _e4910) + 1f);
                        let _e5409 = (_e4938.x * _e4938.y);
                        let _e5415 = (_e5395 + 3i);
                        let _e5419 = global_5.member[_e5415][1u];
                        let _e5424 = (((_e5409 * _e4968.z) * ((0.25f * (_e5408 * _e5408)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5419).y > 0.5f)));
                        let _e5427 = global_5.member[_e5395];
                        let _e5431 = global_5.member[(_e5395 + 1i)];
                        let _e5435 = global_5.member[(_e5395 + 2i)];
                        let _e5438 = global_5.member[_e5415];
                        let _e5440 = unpack2x16float(_e5427.x);
                        let _e5442 = unpack2x16float(_e5427.y);
                        let _e5444 = unpack2x16float(_e5427.z);
                        let _e5446 = unpack2x16float(_e5427.w);
                        let _e5448 = unpack2x16float(_e5431.x);
                        let _e5450 = unpack2x16float(_e5431.y);
                        let _e5452 = unpack2x16float(_e5431.z);
                        let _e5454 = unpack2x16float(_e5431.w);
                        let _e5456 = unpack2x16float(_e5435.x);
                        let _e5458 = unpack2x16float(_e5435.y);
                        let _e5460 = unpack2x16float(_e5435.z);
                        let _e5462 = unpack2x16float(_e5435.w);
                        let _e5464 = unpack2x16float(_e5438.x);
                        let _e5520 = ((((((((((vec3<f32>(_e5440.x, _e5440.y, _e5442.x) * 0.282095f) + (vec3<f32>(_e5442.y, _e5444.x, _e5444.y) * _e4939)) + (vec3<f32>(_e5446.x, _e5446.y, _e5448.x) * _e4940)) + (vec3<f32>(_e5448.y, _e5450.x, _e5450.y) * _e4941)) + (vec3<f32>(_e5452.x, _e5452.y, _e5454.x) * _e4943)) + (vec3<f32>(_e5454.y, _e5456.x, _e5456.y) * _e4945)) + (vec3<f32>(_e5458.x, _e5458.y, _e5460.x) * _e4949)) + (vec3<f32>(_e5460.y, _e5462.x, _e5462.y) * _e4950)) + (vec3<f32>(_e5464.x, _e5464.y, unpack2x16float(_e5438.y).x) * _e4954)) * _e5424);
                        let _e5527 = min((_e4936 + vec3<i32>(0i, 0i, 1i)), _e4955);
                        let _e5536 = (_e4906 + ((_e5527.x + (_e4932.x * (_e5527.y + (_e4932.y * _e5527.z)))) * 4i));
                        let _e5543 = ((((((vec3<f32>(_e5527) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4895) * _e4869) * 2f) - _e4869) - _e4868);
                        let _e5549 = (dot((_e5543 * inverseSqrt(max(dot(_e5543, _e5543), 0.0000000001f))), _e4910) + 1f);
                        let _e5556 = (_e5536 + 3i);
                        let _e5560 = global_5.member[_e5556][1u];
                        let _e5565 = (((_e4984 * _e4938.z) * ((0.25f * (_e5549 * _e5549)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5560).y > 0.5f)));
                        let _e5568 = global_5.member[_e5536];
                        let _e5572 = global_5.member[(_e5536 + 1i)];
                        let _e5576 = global_5.member[(_e5536 + 2i)];
                        let _e5579 = global_5.member[_e5556];
                        let _e5581 = unpack2x16float(_e5568.x);
                        let _e5583 = unpack2x16float(_e5568.y);
                        let _e5585 = unpack2x16float(_e5568.z);
                        let _e5587 = unpack2x16float(_e5568.w);
                        let _e5589 = unpack2x16float(_e5572.x);
                        let _e5591 = unpack2x16float(_e5572.y);
                        let _e5593 = unpack2x16float(_e5572.z);
                        let _e5595 = unpack2x16float(_e5572.w);
                        let _e5597 = unpack2x16float(_e5576.x);
                        let _e5599 = unpack2x16float(_e5576.y);
                        let _e5601 = unpack2x16float(_e5576.z);
                        let _e5603 = unpack2x16float(_e5576.w);
                        let _e5605 = unpack2x16float(_e5579.x);
                        let _e5661 = ((((((((((vec3<f32>(_e5581.x, _e5581.y, _e5583.x) * 0.282095f) + (vec3<f32>(_e5583.y, _e5585.x, _e5585.y) * _e4939)) + (vec3<f32>(_e5587.x, _e5587.y, _e5589.x) * _e4940)) + (vec3<f32>(_e5589.y, _e5591.x, _e5591.y) * _e4941)) + (vec3<f32>(_e5593.x, _e5593.y, _e5595.x) * _e4943)) + (vec3<f32>(_e5595.y, _e5597.x, _e5597.y) * _e4945)) + (vec3<f32>(_e5599.x, _e5599.y, _e5601.x) * _e4949)) + (vec3<f32>(_e5601.y, _e5603.x, _e5603.y) * _e4950)) + (vec3<f32>(_e5605.x, _e5605.y, unpack2x16float(_e5579.y).x) * _e4954)) * _e5565);
                        let _e5668 = min((_e4936 + vec3<i32>(1i, 0i, 1i)), _e4955);
                        let _e5677 = (_e4906 + ((_e5668.x + (_e4932.x * (_e5668.y + (_e4932.y * _e5668.z)))) * 4i));
                        let _e5684 = ((((((vec3<f32>(_e5668) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4895) * _e4869) * 2f) - _e4869) - _e4868);
                        let _e5690 = (dot((_e5684 * inverseSqrt(max(dot(_e5684, _e5684), 0.0000000001f))), _e4910) + 1f);
                        let _e5696 = (_e5677 + 3i);
                        let _e5700 = global_5.member[_e5696][1u];
                        let _e5705 = (((_e5126 * _e4938.z) * ((0.25f * (_e5690 * _e5690)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5700).y > 0.5f)));
                        let _e5708 = global_5.member[_e5677];
                        let _e5712 = global_5.member[(_e5677 + 1i)];
                        let _e5716 = global_5.member[(_e5677 + 2i)];
                        let _e5719 = global_5.member[_e5696];
                        let _e5721 = unpack2x16float(_e5708.x);
                        let _e5723 = unpack2x16float(_e5708.y);
                        let _e5725 = unpack2x16float(_e5708.z);
                        let _e5727 = unpack2x16float(_e5708.w);
                        let _e5729 = unpack2x16float(_e5712.x);
                        let _e5731 = unpack2x16float(_e5712.y);
                        let _e5733 = unpack2x16float(_e5712.z);
                        let _e5735 = unpack2x16float(_e5712.w);
                        let _e5737 = unpack2x16float(_e5716.x);
                        let _e5739 = unpack2x16float(_e5716.y);
                        let _e5741 = unpack2x16float(_e5716.z);
                        let _e5743 = unpack2x16float(_e5716.w);
                        let _e5745 = unpack2x16float(_e5719.x);
                        let _e5801 = ((((((((((vec3<f32>(_e5721.x, _e5721.y, _e5723.x) * 0.282095f) + (vec3<f32>(_e5723.y, _e5725.x, _e5725.y) * _e4939)) + (vec3<f32>(_e5727.x, _e5727.y, _e5729.x) * _e4940)) + (vec3<f32>(_e5729.y, _e5731.x, _e5731.y) * _e4941)) + (vec3<f32>(_e5733.x, _e5733.y, _e5735.x) * _e4943)) + (vec3<f32>(_e5735.y, _e5737.x, _e5737.y) * _e4945)) + (vec3<f32>(_e5739.x, _e5739.y, _e5741.x) * _e4949)) + (vec3<f32>(_e5741.y, _e5743.x, _e5743.y) * _e4950)) + (vec3<f32>(_e5745.x, _e5745.y, unpack2x16float(_e5719.y).x) * _e4954)) * _e5705);
                        let _e5808 = min((_e4936 + vec3<i32>(0i, 1i, 1i)), _e4955);
                        let _e5817 = (_e4906 + ((_e5808.x + (_e4932.x * (_e5808.y + (_e4932.y * _e5808.z)))) * 4i));
                        let _e5824 = ((((((vec3<f32>(_e5808) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4895) * _e4869) * 2f) - _e4869) - _e4868);
                        let _e5830 = (dot((_e5824 * inverseSqrt(max(dot(_e5824, _e5824), 0.0000000001f))), _e4910) + 1f);
                        let _e5836 = (_e5817 + 3i);
                        let _e5840 = global_5.member[_e5836][1u];
                        let _e5845 = (((_e5268 * _e4938.z) * ((0.25f * (_e5830 * _e5830)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5840).y > 0.5f)));
                        let _e5848 = global_5.member[_e5817];
                        let _e5852 = global_5.member[(_e5817 + 1i)];
                        let _e5856 = global_5.member[(_e5817 + 2i)];
                        let _e5859 = global_5.member[_e5836];
                        let _e5861 = unpack2x16float(_e5848.x);
                        let _e5863 = unpack2x16float(_e5848.y);
                        let _e5865 = unpack2x16float(_e5848.z);
                        let _e5867 = unpack2x16float(_e5848.w);
                        let _e5869 = unpack2x16float(_e5852.x);
                        let _e5871 = unpack2x16float(_e5852.y);
                        let _e5873 = unpack2x16float(_e5852.z);
                        let _e5875 = unpack2x16float(_e5852.w);
                        let _e5877 = unpack2x16float(_e5856.x);
                        let _e5879 = unpack2x16float(_e5856.y);
                        let _e5881 = unpack2x16float(_e5856.z);
                        let _e5883 = unpack2x16float(_e5856.w);
                        let _e5885 = unpack2x16float(_e5859.x);
                        let _e5941 = ((((((((((vec3<f32>(_e5861.x, _e5861.y, _e5863.x) * 0.282095f) + (vec3<f32>(_e5863.y, _e5865.x, _e5865.y) * _e4939)) + (vec3<f32>(_e5867.x, _e5867.y, _e5869.x) * _e4940)) + (vec3<f32>(_e5869.y, _e5871.x, _e5871.y) * _e4941)) + (vec3<f32>(_e5873.x, _e5873.y, _e5875.x) * _e4943)) + (vec3<f32>(_e5875.y, _e5877.x, _e5877.y) * _e4945)) + (vec3<f32>(_e5879.x, _e5879.y, _e5881.x) * _e4949)) + (vec3<f32>(_e5881.y, _e5883.x, _e5883.y) * _e4950)) + (vec3<f32>(_e5885.x, _e5885.y, unpack2x16float(_e5859.y).x) * _e4954)) * _e5845);
                        let _e5948 = min((_e4936 + vec3<i32>(1i, 1i, 1i)), _e4955);
                        let _e5957 = (_e4906 + ((_e5948.x + (_e4932.x * (_e5948.y + (_e4932.y * _e5948.z)))) * 4i));
                        let _e5964 = ((((((vec3<f32>(_e5948) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e4895) * _e4869) * 2f) - _e4869) - _e4868);
                        let _e5970 = (dot((_e5964 * inverseSqrt(max(dot(_e5964, _e5964), 0.0000000001f))), _e4910) + 1f);
                        let _e5976 = (_e5957 + 3i);
                        let _e5980 = global_5.member[_e5976][1u];
                        let _e5985 = (((_e5409 * _e4938.z) * ((0.25f * (_e5970 * _e5970)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5980).y > 0.5f)));
                        let _e5988 = global_5.member[_e5957];
                        let _e5992 = global_5.member[(_e5957 + 1i)];
                        let _e5996 = global_5.member[(_e5957 + 2i)];
                        let _e5999 = global_5.member[_e5976];
                        let _e6001 = unpack2x16float(_e5988.x);
                        let _e6003 = unpack2x16float(_e5988.y);
                        let _e6005 = unpack2x16float(_e5988.z);
                        let _e6007 = unpack2x16float(_e5988.w);
                        let _e6009 = unpack2x16float(_e5992.x);
                        let _e6011 = unpack2x16float(_e5992.y);
                        let _e6013 = unpack2x16float(_e5992.z);
                        let _e6015 = unpack2x16float(_e5992.w);
                        let _e6017 = unpack2x16float(_e5996.x);
                        let _e6019 = unpack2x16float(_e5996.y);
                        let _e6021 = unpack2x16float(_e5996.z);
                        let _e6023 = unpack2x16float(_e5996.w);
                        let _e6025 = unpack2x16float(_e5999.x);
                        let _e6081 = ((((((((((vec3<f32>(_e6001.x, _e6001.y, _e6003.x) * 0.282095f) + (vec3<f32>(_e6003.y, _e6005.x, _e6005.y) * _e4939)) + (vec3<f32>(_e6007.x, _e6007.y, _e6009.x) * _e4940)) + (vec3<f32>(_e6009.y, _e6011.x, _e6011.y) * _e4941)) + (vec3<f32>(_e6013.x, _e6013.y, _e6015.x) * _e4943)) + (vec3<f32>(_e6015.y, _e6017.x, _e6017.y) * _e4945)) + (vec3<f32>(_e6019.x, _e6019.y, _e6021.x) * _e4949)) + (vec3<f32>(_e6021.y, _e6023.x, _e6023.y) * _e4950)) + (vec3<f32>(_e6025.x, _e6025.y, unpack2x16float(_e5999.y).x) * _e4954)) * _e5985);
                        let _e6086 = (((((((vec4<f32>(_e5096.x, _e5096.y, _e5096.z, _e5000) + vec4<f32>(_e5237.x, _e5237.y, _e5237.z, _e5141)) + vec4<f32>(_e5379.x, _e5379.y, _e5379.z, _e5283)) + vec4<f32>(_e5520.x, _e5520.y, _e5520.z, _e5424)) + vec4<f32>(_e5661.x, _e5661.y, _e5661.z, _e5565)) + vec4<f32>(_e5801.x, _e5801.y, _e5801.z, _e5705)) + vec4<f32>(_e5941.x, _e5941.y, _e5941.z, _e5845)) + vec4<f32>(_e6081.x, _e6081.y, _e6081.z, _e5985));
                        phi_26738_ = _e4831;
                        if (_e6086.w > 0.00001f) {
                            phi_26738_ = mix(_e4831, ((max(_e6086.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6086.w)) * _e4900.z), vec3(_e4888));
                        }
                        let _e6098 = phi_26738_;
                        phi_26737_ = _e6098;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6100 = phi_26737_;
                        phi_25693_ = _e6100;
                        phi_25692_ = (_e4833 + 1i);
                    }
                }
                let _e9216 = local_89;
                phi_25694_ = _e9216;
            } else {
                phi_25694_ = _e4682;
            }
            let _e6103 = phi_25694_;
            phi_25922_ = _e4806;
            if (_e4821 > 0.5f) {
                if _e4449 {
                    let _e6106 = reflect(-(_e1290), _e4376);
                    let _e6108 = global.member_29;
                    let _e6127 = vec2<f32>(((atan2(((_e6108.z * _e6106.x) - (_e6108.w * _e6106.z)), -(((_e6108.w * _e6106.x) + (_e6108.z * _e6106.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6106.y, -1f, 1f)) * 0.31830987f));
                    let _e6128 = (_e4353 * 5f);
                    let _e6130 = min(i32(_e6128), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6132 = local_9[_e6130];
                    let _e6136 = ((_e6127 * vec2<f32>(_e6132.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6137 = floor(_e6136);
                    let _e6138 = (_e6136 - _e6137);
                    let _e6140 = i32(_e6137.x);
                    let _e6142 = i32(_e6137.y);
                    phi_25717_ = _e6140;
                    if (_e6140 < 0i) {
                        phi_25717_ = (_e6140 + _e6132.z);
                    }
                    let _e6147 = phi_25717_;
                    phi_25718_ = _e6147;
                    if (_e6147 >= _e6132.z) {
                        phi_25718_ = (_e6147 - _e6132.z);
                    }
                    let _e6152 = phi_25718_;
                    let _e6153 = (_e6152 + 1i);
                    let _e6155 = select(_e6153, 0i, (_e6153 == _e6132.z));
                    let _e6159 = min((_e6142 + 1i), (_e6132.w - 1i));
                    let _e6160 = max(_e6142, 0i);
                    let _e6161 = _e6132.xy;
                    let _e6164 = textureLoad(global_6, (_e6161 + vec2<i32>(_e6152, _e6160)), 0i);
                    let _e6168 = textureLoad(global_6, (_e6161 + vec2<i32>(_e6155, _e6160)), 0i);
                    let _e6172 = textureLoad(global_6, (_e6161 + vec2<i32>(_e6152, _e6159)), 0i);
                    let _e6176 = textureLoad(global_6, (_e6161 + vec2<i32>(_e6155, _e6159)), 0i);
                    let _e6179 = vec3(_e6138.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6187 = local_10[(_e6130 + 1i)];
                    let _e6191 = ((_e6127 * vec2<f32>(_e6187.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6192 = floor(_e6191);
                    let _e6193 = (_e6191 - _e6192);
                    let _e6195 = i32(_e6192.x);
                    let _e6197 = i32(_e6192.y);
                    phi_25724_ = _e6195;
                    if (_e6195 < 0i) {
                        phi_25724_ = (_e6195 + _e6187.z);
                    }
                    let _e6202 = phi_25724_;
                    phi_25725_ = _e6202;
                    if (_e6202 >= _e6187.z) {
                        phi_25725_ = (_e6202 - _e6187.z);
                    }
                    let _e6207 = phi_25725_;
                    let _e6208 = (_e6207 + 1i);
                    let _e6210 = select(_e6208, 0i, (_e6208 == _e6187.z));
                    let _e6214 = min((_e6197 + 1i), (_e6187.w - 1i));
                    let _e6215 = max(_e6197, 0i);
                    let _e6216 = _e6187.xy;
                    let _e6219 = textureLoad(global_6, (_e6216 + vec2<i32>(_e6207, _e6215)), 0i);
                    let _e6223 = textureLoad(global_6, (_e6216 + vec2<i32>(_e6210, _e6215)), 0i);
                    let _e6227 = textureLoad(global_6, (_e6216 + vec2<i32>(_e6207, _e6214)), 0i);
                    let _e6231 = textureLoad(global_6, (_e6216 + vec2<i32>(_e6210, _e6214)), 0i);
                    let _e6234 = vec3(_e6193.x);
                    let _e6246 = global.member_29[1u];
                    phi_25731_ = (mix(mix(mix(_e6164.xyz, _e6168.xyz, _e6179), mix(_e6172.xyz, _e6176.xyz, _e6179), vec3(_e6138.y)), mix(mix(_e6219.xyz, _e6223.xyz, _e6234), mix(_e6227.xyz, _e6231.xyz, _e6234), vec3(_e6193.y)), vec3((_e6128 - f32(_e6130)))) * _e6246);
                } else {
                    let _e6251 = global.member_9;
                    let _e6254 = global.member_8;
                    let _e6263 = global.member_8[3u];
                    phi_25731_ = mix((mix(_e6251.xyz, _e6254.xyz, vec3(((reflect(-(_e1290), _e4376).y * 0.5f) + 0.5f))) * _e6263), _e4682, vec3(_e4353));
                }
                let _e6268 = phi_25731_;
                let _e6270 = reflect(-(_e1290), _e4376);
                phi_25813_ = vec3<f32>(0f, 0f, 0f);
                phi_25747_ = 0f;
                phi_25746_ = 0i;
                loop {
                    let _e6273 = phi_25813_;
                    let _e6275 = phi_25747_;
                    let _e6277 = phi_25746_;
                    local_67 = _e6275;
                    local_68 = _e6273;
                    if (_e6277 < i32(_e4821)) {
                        if (_e6275 > 0.999f) {
                            break;
                        }
                        let _e6280 = (_e6277 * 8i);
                        let _e6283 = global_5.member[_e6280];
                        let _e6284 = bitcast<vec4<f32>>(_e6283);
                        let _e6288 = global_5.member[(_e6280 + 1i)];
                        let _e6289 = bitcast<vec4<f32>>(_e6288);
                        let _e6293 = global_5.member[(_e6280 + 2i)];
                        let _e6294 = bitcast<vec4<f32>>(_e6293);
                        let _e6295 = _e6284.xyz;
                        let _e6299 = _e6289.xyz;
                        let _e6303 = _e6294.xyz;
                        let _e6307 = vec3<f32>((dot(_e6295, _e1288) + _e6284.w), (dot(_e6299, _e1288) + _e6289.w), (dot(_e6303, _e1288) + _e6294.w));
                        let _e6311 = global_5.member[(_e6280 + 3i)];
                        let _e6312 = bitcast<vec4<f32>>(_e6311);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6317 = (_e6312.xyz - abs(_e6307));
                                let _e6322 = min(_e6317.x, min(_e6317.y, _e6317.z));
                                if (_e6322 <= 0f) {
                                    phi_25748_ = 0f;
                                    break;
                                }
                                if (_e6312.w <= 0f) {
                                    phi_25748_ = 1f;
                                    break;
                                }
                                let _e6326 = min((_e6322 / _e6312.w), 1f);
                                phi_25748_ = ((_e6326 * _e6326) * (3f - (2f * _e6326)));
                                break;
                            }
                        }
                        let _e6332 = phi_25748_;
                        if (_e6332 <= 0f) {
                            phi_26752_ = _e6273;
                            phi_26751_ = _e6275;
                            continue;
                        }
                        let _e6337 = global_5.member[(_e6280 + 4i)];
                        let _e6338 = bitcast<vec4<f32>>(_e6337);
                        let _e6342 = global_5.member[(_e6280 + 5i)];
                        let _e6343 = bitcast<vec4<f32>>(_e6342);
                        let _e6347 = vec3<f32>(dot(_e6295, _e6270), dot(_e6299, _e6270), dot(_e6303, _e6270));
                        if (_e6338.w > 0.5f) {
                            let _e6350 = _e6338.xyz;
                            let _e6352 = -(_e6350);
                            let _e6353 = clamp(_e6307, _e6352, _e6350);
                            let _e6357 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e6347));
                            let _e6361 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e6352, _e6350, step(vec3<f32>(0f, 0f, 0f), _e6347)) - _e6353) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e6347, _e6357)), _e6357);
                            let _e6370 = ((_e6353 + (_e6347 * max(min(_e6361.x, min(_e6361.y, _e6361.z)), 0f))) - _e6343.xyz);
                            if (dot(_e6370, _e6370) > 0.000000000001f) {
                                phi_25749_ = normalize(_e6370);
                            } else {
                                phi_25749_ = _e6347;
                            }
                            let _e6375 = phi_25749_;
                            phi_25750_ = _e6375;
                        } else {
                            phi_25750_ = _e6347;
                        }
                        let _e6377 = phi_25750_;
                        let _e6382 = global_5.member[(_e6280 + 6i)][0u];
                        let _e6383 = bitcast<i32>(_e6382);
                        let _e6394 = vec2<f32>(((atan2(_e6377.x, -(_e6377.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e6377.y, -1f, 1f)) * 0.31830987f));
                        let _e6395 = (_e4353 * 5f);
                        let _e6397 = min(i32(_e6395), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6399 = local_8[_e6397];
                        let _e6401 = (_e6383 + _e6399.x);
                        let _e6405 = ((_e6394 * vec2<f32>(_e6399.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6406 = floor(_e6405);
                        let _e6407 = (_e6405 - _e6406);
                        let _e6409 = i32(_e6406.x);
                        let _e6411 = i32(_e6406.y);
                        phi_25751_ = _e6409;
                        if (_e6409 < 0i) {
                            phi_25751_ = (_e6409 + _e6399.y);
                        }
                        let _e6416 = phi_25751_;
                        phi_25752_ = _e6416;
                        if (_e6416 >= _e6399.y) {
                            phi_25752_ = (_e6416 - _e6399.y);
                        }
                        let _e6421 = phi_25752_;
                        let _e6422 = (_e6421 + 1i);
                        let _e6424 = select(_e6422, 0i, (_e6422 == _e6399.y));
                        let _e6431 = (_e6401 + (max(_e6411, 0i) * _e6399.y));
                        let _e6432 = (_e6431 + _e6421);
                        let _e6437 = global_5.member[(_e6432 >> bitcast<u32>(1i))];
                        if ((_e6432 & 1i) == 0i) {
                            phi_25758_ = _e6437.xy;
                        } else {
                            phi_25758_ = _e6437.zw;
                        }
                        let _e6443 = phi_25758_;
                        let _e6445 = unpack2x16float(_e6443.x);
                        let _e6452 = (_e6431 + _e6424);
                        let _e6457 = global_5.member[(_e6452 >> bitcast<u32>(1i))];
                        if ((_e6452 & 1i) == 0i) {
                            phi_25760_ = _e6457.xy;
                        } else {
                            phi_25760_ = _e6457.zw;
                        }
                        let _e6463 = phi_25760_;
                        let _e6465 = unpack2x16float(_e6463.x);
                        let _e6473 = (_e6401 + (min((_e6411 + 1i), (_e6399.z - 1i)) * _e6399.y));
                        let _e6474 = (_e6473 + _e6421);
                        let _e6479 = global_5.member[(_e6474 >> bitcast<u32>(1i))];
                        if ((_e6474 & 1i) == 0i) {
                            phi_25763_ = _e6479.xy;
                        } else {
                            phi_25763_ = _e6479.zw;
                        }
                        let _e6485 = phi_25763_;
                        let _e6487 = unpack2x16float(_e6485.x);
                        let _e6494 = (_e6473 + _e6424);
                        let _e6499 = global_5.member[(_e6494 >> bitcast<u32>(1i))];
                        if ((_e6494 & 1i) == 0i) {
                            phi_25764_ = _e6499.xy;
                        } else {
                            phi_25764_ = _e6499.zw;
                        }
                        let _e6505 = phi_25764_;
                        let _e6507 = unpack2x16float(_e6505.x);
                        let _e6515 = vec3(_e6407.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e6523 = local_7[(_e6397 + 1i)];
                        let _e6525 = (_e6383 + _e6523.x);
                        let _e6529 = ((_e6394 * vec2<f32>(_e6523.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e6530 = floor(_e6529);
                        let _e6531 = (_e6529 - _e6530);
                        let _e6533 = i32(_e6530.x);
                        let _e6535 = i32(_e6530.y);
                        phi_25765_ = _e6533;
                        if (_e6533 < 0i) {
                            phi_25765_ = (_e6533 + _e6523.y);
                        }
                        let _e6540 = phi_25765_;
                        phi_25766_ = _e6540;
                        if (_e6540 >= _e6523.y) {
                            phi_25766_ = (_e6540 - _e6523.y);
                        }
                        let _e6545 = phi_25766_;
                        let _e6546 = (_e6545 + 1i);
                        let _e6548 = select(_e6546, 0i, (_e6546 == _e6523.y));
                        let _e6555 = (_e6525 + (max(_e6535, 0i) * _e6523.y));
                        let _e6556 = (_e6555 + _e6545);
                        let _e6561 = global_5.member[(_e6556 >> bitcast<u32>(1i))];
                        if ((_e6556 & 1i) == 0i) {
                            phi_25772_ = _e6561.xy;
                        } else {
                            phi_25772_ = _e6561.zw;
                        }
                        let _e6567 = phi_25772_;
                        let _e6569 = unpack2x16float(_e6567.x);
                        let _e6576 = (_e6555 + _e6548);
                        let _e6581 = global_5.member[(_e6576 >> bitcast<u32>(1i))];
                        if ((_e6576 & 1i) == 0i) {
                            phi_25774_ = _e6581.xy;
                        } else {
                            phi_25774_ = _e6581.zw;
                        }
                        let _e6587 = phi_25774_;
                        let _e6589 = unpack2x16float(_e6587.x);
                        let _e6597 = (_e6525 + (min((_e6535 + 1i), (_e6523.z - 1i)) * _e6523.y));
                        let _e6598 = (_e6597 + _e6545);
                        let _e6603 = global_5.member[(_e6598 >> bitcast<u32>(1i))];
                        if ((_e6598 & 1i) == 0i) {
                            phi_25777_ = _e6603.xy;
                        } else {
                            phi_25777_ = _e6603.zw;
                        }
                        let _e6609 = phi_25777_;
                        let _e6611 = unpack2x16float(_e6609.x);
                        let _e6618 = (_e6597 + _e6548);
                        let _e6623 = global_5.member[(_e6618 >> bitcast<u32>(1i))];
                        if ((_e6618 & 1i) == 0i) {
                            phi_25778_ = _e6623.xy;
                        } else {
                            phi_25778_ = _e6623.zw;
                        }
                        let _e6629 = phi_25778_;
                        let _e6631 = unpack2x16float(_e6629.x);
                        let _e6639 = vec3(_e6531.x);
                        let _e6652 = (_e6332 * (1f - _e6275));
                        phi_26752_ = (_e6273 + ((mix(mix(mix(vec3<f32>(_e6445.x, _e6445.y, unpack2x16float(_e6443.y).x), vec3<f32>(_e6465.x, _e6465.y, unpack2x16float(_e6463.y).x), _e6515), mix(vec3<f32>(_e6487.x, _e6487.y, unpack2x16float(_e6485.y).x), vec3<f32>(_e6507.x, _e6507.y, unpack2x16float(_e6505.y).x), _e6515), vec3(_e6407.y)), mix(mix(vec3<f32>(_e6569.x, _e6569.y, unpack2x16float(_e6567.y).x), vec3<f32>(_e6589.x, _e6589.y, unpack2x16float(_e6587.y).x), _e6639), mix(vec3<f32>(_e6611.x, _e6611.y, unpack2x16float(_e6609.y).x), vec3<f32>(_e6631.x, _e6631.y, unpack2x16float(_e6629.y).x), _e6639), vec3(_e6531.y)), vec3((_e6395 - f32(_e6397)))) * _e6343.w) * _e6652));
                        phi_26751_ = (_e6275 + _e6652);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6657 = phi_26752_;
                        let _e6659 = phi_26751_;
                        phi_25813_ = _e6657;
                        phi_25747_ = _e6659;
                        phi_25746_ = (_e6277 + 1i);
                    }
                }
                let _e6662 = local_67;
                let _e6666 = local_68;
                let _e6667 = (_e6666 + (_e6268 * (1f - _e6662)));
                phi_5456_ = _e2083;
                if _e2083 {
                    let _e6670 = global.member_33[2u];
                    phi_5456_ = (_e6670 > 0.5f);
                }
                let _e6673 = phi_5456_;
                phi_25923_ = _e6667;
                if _e6673 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e6676 = global.member_31;
                            let _e6677 = _e6676.xyz;
                            let _e6680 = global.member_33[0u];
                            let _e6685 = global.member_31[3u];
                            let _e6694 = global.member_32[1u];
                            let _e6700 = global.member_32[0u];
                            let _e6703 = (((_e6700 * (1f - smoothstep((_e6680 * 0.5f), _e6680, abs((dot(_e6677, _e1288) - _e6685))))) * smoothstep(0.5f, 0.9f, dot(_e1295, _e6677))) * (1f - smoothstep((_e6694 * 0.5f), _e6694, _e4353)));
                            if (_e6703 <= 0f) {
                                phi_25889_ = _e6667;
                                break;
                            }
                            let _e6710 = global.member_32[3u];
                            let _e6712 = (_e1288 + ((_e1280 - (_e6677 * dot(_e1280, _e6677))) * _e6710));
                            let _e6714 = global.member_30;
                            let _e6719 = (_e6714 * vec4<f32>(_e6712.x, _e6712.y, _e6712.z, 1f));
                            let _e6731 = global.member_32[2u];
                            phi_25888_ = 0f;
                            phi_25887_ = vec3<f32>(0f, 0f, 0f);
                            phi_25886_ = 0i;
                            loop {
                                let _e6734 = phi_25888_;
                                let _e6736 = phi_25887_;
                                let _e6738 = phi_25886_;
                                local_69 = _e6736;
                                local_70 = _e6734;
                                if (_e6738 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e6740 = f32(_e6738);
                                    let _e6745 = (_e6740 * 2.3999631f);
                                    let _e6749 = global.member_33[1u];
                                    let _e6754 = ((((vec2<f32>(_e6719.x, -(_e6719.y)) / vec2(_e6719.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e6745) * _e6749), sin(_e6745)) * (sqrt(((_e6740 + 0.5f) * 0.083333336f)) * (_e6731 * _e4353))));
                                    let _e6756 = min(_e6754, (vec2<f32>(1f, 1f) - _e6754));
                                    let _e6760 = smoothstep(0f, 0.04f, min(_e6756.x, _e6756.y));
                                    let _e6762 = textureSampleLevel(global_24, global_7, clamp(_e6754, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e6763 = _e6762.xyz;
                                    phi_25888_ = (_e6734 + (_e6762.w * _e6760));
                                    phi_25887_ = (_e6736 + ((_e6763 / (vec3<f32>(1f, 1f, 1f) - min(_e6763, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e6760));
                                    phi_25886_ = (_e6738 + 1i);
                                }
                            }
                            let _e6774 = local_69;
                            let _e6777 = local_70;
                            phi_25889_ = mix(_e6667, ((_e6774 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e6667 * (1f - (_e6777 * 0.083333336f)))), vec3(_e6703));
                            break;
                        }
                    }
                    let _e6785 = phi_25889_;
                    phi_25923_ = _e6785;
                }
                let _e6787 = phi_25923_;
                phi_25922_ = _e6787;
            }
            let _e6789 = phi_25922_;
            phi_26181_ = (_e4818 + (((_e4813 * (_e6103 - _e4682)) + (_e4811 * (_e6789 - _e4806))) * _e2169));
        }
        let _e6798 = phi_26181_;
        let _e6801 = global.member_13[3u];
        phi_26259_ = _e6798;
        if (_e6801 > 0.5f) {
            let _e6804 = global.member_11;
            let _e6809 = global.member_11[3u];
            let _e6811 = global_3;
            let _e6812 = _e6811.xy;
            let _e6814 = global.member_12;
            let _e6819 = global.member_13;
            let _e6822 = clamp(floor((_e6812 * _e6814.xy)), vec2<f32>(0f, 0f), (_e6819.xy - vec2<f32>(1f, 1f)));
            let _e6827 = global.member_12[2u];
            let _e6831 = global.member_12[3u];
            let _e6836 = global.member_13[2u];
            let _e6841 = global.member_13[1u];
            let _e6847 = global.member_13[0u];
            let _e6851 = u32(((((clamp(floor(((log2(max((dot(_e6804.xyz, _e1288) + _e6809), 0.000001f)) * _e6827) + _e6831)), 0f, (_e6836 - 1f)) * _e6841) + _e6822.y) * _e6847) + _e6822.x));
            let _e6858 = global_22.member[(_e6851 >> bitcast<u32>(2i))][(_e6851 & 3u)];
            let _e6859 = (_e6858 & 65535u);
            phi_26180_ = _e6798;
            phi_26024_ = _e6859;
            loop {
                let _e6863 = phi_26180_;
                let _e6865 = phi_26024_;
                local_93 = _e6863;
                if (_e6865 < (_e6859 + (_e6858 >> bitcast<u32>(16i)))) {
                    let _e6868 = (_e6865 / 3u);
                    let _e6875 = global_23.member[(_e6868 >> bitcast<u32>(2i))][(_e6868 & 3u)];
                    let _e6881 = ((_e6875 >> bitcast<u32>(((_e6865 - (_e6868 * 3u)) * 10u))) & 1023u);
                    let _e6884 = global_18.member[_e6881];
                    let _e6886 = (_e6884.xyz - _e1288);
                    let _e6887 = dot(_e6886, _e6886);
                    let _e6889 = (_e6887 * _e6884.w);
                    let _e6892 = clamp((1f - (_e6889 * _e6889)), 0f, 1f);
                    let _e6895 = (_e6886 * inverseSqrt(max(_e6887, 0.00000001f)));
                    let _e6898 = global_20.member[_e6881];
                    let _e6901 = global_21.member[_e6881];
                    let _e6909 = clamp(((dot(-(_e6895), _e6901.xyz) * _e6898.w) + _e6901.w), 0f, 1f);
                    let _e6916 = (_e6898.xyz * ((((_e6892 * _e6892) * _e6909) * _e6909) / max(_e6887, 0.0001f)));
                    phi_26178_ = _e6916;
                    if _e1298 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6920 = global.member_21[2u];
                                let _e6921 = u32(_e6920);
                                if (_e6881 < _e6921) {
                                    let _e6925 = global.member_26[_e6881];
                                    let _e6928 = global.member_15[_e6881];
                                    let _e6937 = (_e6925.z * max((_e6928 * vec4<f32>(_e1288.x, _e1288.y, _e1288.z, 1f)).w, 0f));
                                    let _e6940 = global.member_25[0u];
                                    let _e6946 = global.member_25[1u];
                                    let _e6949 = ((_e1288 + (_e1295 * (_e6937 * _e6940))) + (_e6895 * (_e6937 * _e6946)));
                                    let _e6954 = (_e6928 * vec4<f32>(_e6949.x, _e6949.y, _e6949.z, 1f));
                                    if (_e6954.w <= 0f) {
                                        phi_26061_ = 1f;
                                        break;
                                    }
                                    let _e6959 = (_e6954.xyz / vec3(_e6954.w));
                                    let _e6961 = (_e6959.x < 0f);
                                    phi_18494_ = _e6961;
                                    if !(_e6961) {
                                        phi_18494_ = (_e6959.x > 1f);
                                    }
                                    let _e6965 = phi_18494_;
                                    phi_18501_ = _e6965;
                                    if !(_e6965) {
                                        phi_18501_ = (_e6959.y < 0f);
                                    }
                                    let _e6970 = phi_18501_;
                                    phi_18508_ = _e6970;
                                    if !(_e6970) {
                                        phi_18508_ = (_e6959.y > 1f);
                                    }
                                    let _e6975 = phi_18508_;
                                    phi_18515_ = _e6975;
                                    if !(_e6975) {
                                        phi_18515_ = (_e6959.z > 1f);
                                    }
                                    let _e6980 = phi_18515_;
                                    if _e6980 {
                                        phi_26061_ = 1f;
                                        break;
                                    }
                                    let _e6983 = _e6925.xy;
                                    let _e6985 = global.member_23;
                                    let _e6986 = _e6985.zw;
                                    let _e6989 = global.member_25[3u];
                                    let _e6991 = (_e6983 + (_e6959.xy * _e6986));
                                    let _e6993 = global.member_22;
                                    let _e6994 = _e6993.xy;
                                    let _e6995 = (_e6994 * 0.5f);
                                    let _e6996 = (_e6983 + _e6995);
                                    let _e6998 = ((_e6983 + _e6986) - _e6995);
                                    let _e7003 = vec4<f32>(_e6996.x, _e6996.y, _e6998.x, _e6998.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7007 = global.member_25[2u];
                                            let _e7008 = i32(_e7007);
                                            if (_e7008 > 0i) {
                                                let _e7013 = global.member_10[3u];
                                                let _e7021 = (fract((52.982918f * fract(dot((_e6812 + vec2((5.588238f * _e7013))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_26060_ = vec2<f32>(cos(_e7021), sin(_e7021));
                                                phi_26058_ = 0f;
                                                phi_26057_ = 0f;
                                                phi_26056_ = 0i;
                                                loop {
                                                    let _e7028 = phi_26060_;
                                                    let _e7030 = phi_26058_;
                                                    let _e7032 = phi_26057_;
                                                    let _e7034 = phi_26056_;
                                                    local_71 = _e7032;
                                                    local_72 = _e7030;
                                                    if (_e7034 < _e7008) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7038 = ((f32(_e7034) + 0.5f) * (1f / f32(_e7008)));
                                                        let _e7042 = (1f - (0.5f * _e7038));
                                                        let _e7047 = clamp((_e6991 + ((_e7028 * sqrt(_e7038)) * (_e6994 * _e6989))), _e7003.xy, _e7003.zw);
                                                        let _e7052 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7047.x, _e7047.y, _e6959.z).xy, _e6959.z);
                                                        phi_26060_ = vec2<f32>(((_e7028.x * -0.7373688f) - (_e7028.y * 0.6754903f)), ((_e7028.x * 0.6754903f) + (_e7028.y * -0.7373688f)));
                                                        phi_26058_ = (_e7030 + _e7042);
                                                        phi_26057_ = (_e7032 + (_e7042 * _e7052));
                                                        phi_26056_ = (_e7034 + 1i);
                                                    }
                                                }
                                                let _e7067 = local_71;
                                                let _e7069 = local_72;
                                                phi_26059_ = (_e7067 / _e7069);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7074 = global.member_22[2u];
                                                    let _e7075 = i32(_e7074);
                                                    if (_e7075 <= 0i) {
                                                        let _e7079 = clamp(_e6991, _e7003.xy, _e7003.zw);
                                                        let _e7084 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7079.x, _e7079.y, _e6959.z).xy, _e6959.z);
                                                        phi_26055_ = _e7084;
                                                        break;
                                                    }
                                                    let _e7086 = ((_e6991 / _e6994) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7087 = floor(_e7086);
                                                    let _e7088 = (_e7086 - _e7087);
                                                    let _e7090 = (_e7075 == 1i);
                                                    if _e7090 {
                                                        let _e7091 = (_e7088 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7091);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7091);
                                                        let _e7097 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7088) / _e7097) - vec2<f32>(1f, 1f));
                                                        let _e7101 = local_3[1i];
                                                        local_4[1i] = ((_e7088 / _e7101) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7105 = (_e7088 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7105);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7105);
                                                        let _e7113 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7088 * 2f)) / _e7113) - vec2<f32>(2f, 2f));
                                                        let _e7118 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7088) / _e7118);
                                                        let _e7121 = local_3[2i];
                                                        local_4[2i] = ((_e7088 / _e7121) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7126 = select(3i, 2i, _e7090);
                                                    phi_26048_ = 0f;
                                                    phi_26045_ = 0i;
                                                    loop {
                                                        let _e7128 = phi_26048_;
                                                        let _e7130 = phi_26045_;
                                                        local_73 = _e7128;
                                                        if (_e7130 < _e7126) {
                                                            phi_26054_ = _e7128;
                                                            phi_26051_ = 0i;
                                                            loop {
                                                                let _e7133 = phi_26054_;
                                                                let _e7135 = phi_26051_;
                                                                local_91 = _e7133;
                                                                if (_e7135 < _e7126) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7139 = local_4[_e7135][0u];
                                                                    let _e7142 = local_4[_e7130][1u];
                                                                    let _e7148 = clamp((_e6994 * ((_e7087 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7139, _e7142))), _e7003.xy, _e7003.zw);
                                                                    let _e7151 = local_3[_e7135][0u];
                                                                    let _e7154 = local_3[_e7130][1u];
                                                                    let _e7160 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7148.x, _e7148.y, _e6959.z).xy, _e6959.z);
                                                                    phi_26054_ = (_e7133 + ((_e7151 * _e7154) * _e7160));
                                                                    phi_26051_ = (_e7135 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9270 = local_91;
                                                            phi_26048_ = _e9270;
                                                            phi_26045_ = (_e7130 + 1i);
                                                        }
                                                    }
                                                    let _e7166 = local_73;
                                                    phi_26055_ = (_e7166 * select(0.0069444445f, 0.0625f, _e7090));
                                                    break;
                                                }
                                            }
                                            let _e7169 = phi_26055_;
                                            phi_26059_ = _e7169;
                                            break;
                                        }
                                    }
                                    let _e7171 = phi_26059_;
                                    phi_26061_ = _e7171;
                                    break;
                                }
                                let _e7172 = (_e6881 - _e6921);
                                let _e7175 = global.member_21[3u];
                                if (_e7172 >= u32(_e7175)) {
                                    phi_26061_ = 1f;
                                    break;
                                }
                                let _e7180 = global.member_27[_e7172];
                                let _e7183 = global.member_28[_e7172];
                                let _e7185 = _e7180.xyz;
                                let _e7188 = (_e7180.w * length((_e1288 - _e7185)));
                                let _e7191 = global.member_25[0u];
                                let _e7197 = global.member_25[1u];
                                let _e7201 = (((_e1288 + (_e1295 * (_e7188 * _e7191))) + (_e6895 * (_e7188 * _e7197))) - _e7185);
                                let _e7202 = abs(_e7201);
                                let _e7205 = (_e7202.x >= _e7202.y);
                                phi_18587_ = _e7205;
                                if _e7205 {
                                    phi_18587_ = (_e7202.x >= _e7202.z);
                                }
                                let _e7209 = phi_18587_;
                                if _e7209 {
                                    phi_26027_ = select(1i, 0i, (_e7201.x > 0f));
                                    phi_26025_ = _e7202.x;
                                } else {
                                    let _e7214 = (_e7202.y >= _e7202.z);
                                    if _e7214 {
                                        phi_26028_ = select(3i, 2i, (_e7201.y > 0f));
                                    } else {
                                        phi_26028_ = select(5i, 4i, (_e7201.z > 0f));
                                    }
                                    let _e7222 = phi_26028_;
                                    phi_26027_ = _e7222;
                                    phi_26025_ = select(_e7202.z, _e7202.y, _e7214);
                                }
                                let _e7225 = phi_26027_;
                                let _e7227 = phi_26025_;
                                if (_e7227 <= 0f) {
                                    phi_26061_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e7230 = local_5[_e7225];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e7233 = local_6[_e7225];
                                let _e7238 = global.member_24[2u];
                                let _e7241 = (vec2<f32>(dot(_e7201, _e7230), dot(_e7201, _e7233)) / vec2((_e7227 * _e7238)));
                                let _e7245 = (_e7183.z + (_e7183.w / _e7227));
                                if (_e7245 > 1f) {
                                    phi_26061_ = 1f;
                                    break;
                                }
                                let _e7260 = global.member_24;
                                let _e7261 = _e7260.xy;
                                let _e7263 = (_e7183.xy + (vec2<f32>(f32((_e7225 - (i32(floor((f32(_e7225) / f32(3i)))) * 3i))), f32((_e7225 / 3i))) * _e7261));
                                let _e7273 = global.member_25[3u];
                                let _e7275 = (_e7263 + (vec2<f32>((0.5f + (0.5f * _e7241.x)), (0.5f - (0.5f * _e7241.y))) * _e7261));
                                let _e7277 = global.member_22;
                                let _e7278 = _e7277.xy;
                                let _e7279 = (_e7278 * 0.5f);
                                let _e7280 = (_e7263 + _e7279);
                                let _e7282 = ((_e7263 + _e7261) - _e7279);
                                let _e7287 = vec4<f32>(_e7280.x, _e7280.y, _e7282.x, _e7282.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e7291 = global.member_25[2u];
                                        let _e7292 = i32(_e7291);
                                        if (_e7292 > 0i) {
                                            let _e7297 = global.member_10[3u];
                                            let _e7305 = (fract((52.982918f * fract(dot((_e6812 + vec2((5.588238f * _e7297))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26044_ = vec2<f32>(cos(_e7305), sin(_e7305));
                                            phi_26042_ = 0f;
                                            phi_26041_ = 0f;
                                            phi_26040_ = 0i;
                                            loop {
                                                let _e7312 = phi_26044_;
                                                let _e7314 = phi_26042_;
                                                let _e7316 = phi_26041_;
                                                let _e7318 = phi_26040_;
                                                local_74 = _e7316;
                                                local_75 = _e7314;
                                                if (_e7318 < _e7292) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e7322 = ((f32(_e7318) + 0.5f) * (1f / f32(_e7292)));
                                                    let _e7326 = (1f - (0.5f * _e7322));
                                                    let _e7331 = clamp((_e7275 + ((_e7312 * sqrt(_e7322)) * (_e7278 * _e7273))), _e7287.xy, _e7287.zw);
                                                    let _e7336 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7331.x, _e7331.y, _e7245).xy, _e7245);
                                                    phi_26044_ = vec2<f32>(((_e7312.x * -0.7373688f) - (_e7312.y * 0.6754903f)), ((_e7312.x * 0.6754903f) + (_e7312.y * -0.7373688f)));
                                                    phi_26042_ = (_e7314 + _e7326);
                                                    phi_26041_ = (_e7316 + (_e7326 * _e7336));
                                                    phi_26040_ = (_e7318 + 1i);
                                                }
                                            }
                                            let _e7351 = local_74;
                                            let _e7353 = local_75;
                                            phi_26043_ = (_e7351 / _e7353);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e7358 = global.member_22[2u];
                                                let _e7359 = i32(_e7358);
                                                if (_e7359 <= 0i) {
                                                    let _e7363 = clamp(_e7275, _e7287.xy, _e7287.zw);
                                                    let _e7368 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7363.x, _e7363.y, _e7245).xy, _e7245);
                                                    phi_26039_ = _e7368;
                                                    break;
                                                }
                                                let _e7370 = ((_e7275 / _e7278) + vec2<f32>(0.5f, 0.5f));
                                                let _e7371 = floor(_e7370);
                                                let _e7372 = (_e7370 - _e7371);
                                                let _e7374 = (_e7359 == 1i);
                                                if _e7374 {
                                                    let _e7375 = (_e7372 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e7375);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e7375);
                                                    let _e7381 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e7372) / _e7381) - vec2<f32>(1f, 1f));
                                                    let _e7385 = local_1[1i];
                                                    local_2[1i] = ((_e7372 / _e7385) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e7389 = (_e7372 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e7389);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e7389);
                                                    let _e7397 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e7372 * 2f)) / _e7397) - vec2<f32>(2f, 2f));
                                                    let _e7402 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e7372) / _e7402);
                                                    let _e7405 = local_1[2i];
                                                    local_2[2i] = ((_e7372 / _e7405) + vec2<f32>(2f, 2f));
                                                }
                                                let _e7410 = select(3i, 2i, _e7374);
                                                phi_26032_ = 0f;
                                                phi_26029_ = 0i;
                                                loop {
                                                    let _e7412 = phi_26032_;
                                                    let _e7414 = phi_26029_;
                                                    local_76 = _e7412;
                                                    if (_e7414 < _e7410) {
                                                        phi_26038_ = _e7412;
                                                        phi_26035_ = 0i;
                                                        loop {
                                                            let _e7417 = phi_26038_;
                                                            let _e7419 = phi_26035_;
                                                            local_92 = _e7417;
                                                            if (_e7419 < _e7410) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e7423 = local_2[_e7419][0u];
                                                                let _e7426 = local_2[_e7414][1u];
                                                                let _e7432 = clamp((_e7278 * ((_e7371 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7423, _e7426))), _e7287.xy, _e7287.zw);
                                                                let _e7435 = local_1[_e7419][0u];
                                                                let _e7438 = local_1[_e7414][1u];
                                                                let _e7444 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7432.x, _e7432.y, _e7245).xy, _e7245);
                                                                phi_26038_ = (_e7417 + ((_e7435 * _e7438) * _e7444));
                                                                phi_26035_ = (_e7419 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9289 = local_92;
                                                        phi_26032_ = _e9289;
                                                        phi_26029_ = (_e7414 + 1i);
                                                    }
                                                }
                                                let _e7450 = local_76;
                                                phi_26039_ = (_e7450 * select(0.0069444445f, 0.0625f, _e7374));
                                                break;
                                            }
                                        }
                                        let _e7453 = phi_26039_;
                                        phi_26043_ = _e7453;
                                        break;
                                    }
                                }
                                let _e7455 = phi_26043_;
                                phi_26061_ = _e7455;
                                break;
                            }
                        }
                        let _e7457 = phi_26061_;
                        phi_26178_ = (_e6916 * _e7457);
                    }
                    let _e7460 = phi_26178_;
                    let _e7462 = normalize((_e6895 + _e1290));
                    let _e7464 = clamp(dot(_e1280, _e6895), 0f, 1f);
                    let _e7466 = clamp(dot(_e1280, _e7462), 0f, 1f);
                    let _e7472 = (_e4358 + (_e4395 * pow((1f - clamp(dot(_e1290, _e7462), 0f, 1f)), 5f)));
                    let _e7475 = (((_e7466 * _e7466) * _e4400) + 1f);
                    local_90 = (_e6863 + (((((vec3<f32>(1f, 1f, 1f) - _e7472) * _e4356) + ((_e7472 * ((_e4398 / ((3.1415927f * _e7475) * _e7475)) * (0.5f / max(((_e7464 * _e4410) + (_e4390 * sqrt((((_e7464 * _e7464) * _e4407) + _e4398)))), 0.00001f)))) * 3.1415927f)) * _e7464) * _e7460));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9256 = local_90;
                    phi_26180_ = _e9256;
                    phi_26024_ = (_e6865 + bitcast<u32>(1i));
                }
            }
            let _e9300 = local_93;
            phi_26259_ = _e9300;
        }
        let _e7500 = phi_26259_;
        phi_26255_ = _e7500;
    }
    let _e7502 = phi_26255_;
    let _e7505 = global_10.member_1[1u];
    let _e7509 = global_10.member_5;
    let _e7511 = textureSample(global_31, global_7, _e308);
    let _e7514 = global_29;
    let _e7520 = -(length(_e1289));
    let _e7523 = global.member_7[3u];
    let _e7529 = global.member_9[3u];
    phi_26345_ = (1f - exp((_e7520 * _e7523)));
    if (_e7529 != 0f) {
        let _e7533 = (_e7529 * (_e1288 - _e1287).y);
        if (abs(_e7533) < 0.0001f) {
            phi_26342_ = (1f - (0.5f * _e7533));
        } else {
            phi_26342_ = ((1f - exp(min(-(_e7533), 60f))) / _e7533);
        }
        let _e7544 = phi_26342_;
        let _e7548 = global.member_6[1u];
        let _e7551 = global.member_6[3u];
        phi_26345_ = (1f - exp(((_e7520 * (_e7523 * exp(min((-(_e7529) * (_e7548 - _e7551)), 30f)))) * _e7544)));
    }
    let _e7562 = phi_26345_;
    let _e7564 = global.member_7;
    let _e7570 = global.member_34[2u];
    phi_26396_ = mix((mix(_e7502, _e2075, vec3(_e7505)) + ((_e7509.xyz * _e7511.xyz) * (vec3<f32>(1f, 1f, 1f) + _e7514.yzw))), _e7564.xyz, vec3(_e7562));
    if (_e7570 > 0.5f) {
        let _e7574 = global.member_29[0u];
        if (_e7574 > 0.5f) {
            let _e7577 = global.member_29;
            let _e7584 = ((_e7577.z * _e1280.x) - (_e7577.w * _e1280.z));
            let _e7588 = ((_e7577.w * _e1280.x) + (_e7577.z * _e1280.z));
            let _e7592 = (1.092548f * _e7584);
            local = array<f32, 9>(0.282095f, (0.488603f * _e1280.y), (0.488603f * _e7588), (0.488603f * _e7584), (_e7592 * _e1280.y), ((1.092548f * _e1280.y) * _e7588), (0.315392f * (((3f * _e7588) * _e7588) - 1f)), (_e7592 * _e7588), (0.546274f * ((_e7584 * _e7584) - (_e1280.y * _e1280.y))));
            phi_26355_ = vec3<f32>(0f, 0f, 0f);
            phi_26354_ = 0i;
            loop {
                let _e7607 = phi_26355_;
                let _e7609 = phi_26354_;
                local_77 = _e7607;
                if (_e7609 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e7613 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e7609, 0i)), 0i);
                    let _e7616 = local[_e7609];
                    phi_26355_ = (_e7607 + (_e7613.xyz * _e7616));
                    phi_26354_ = (_e7609 + 1i);
                }
            }
            let _e7621 = local_77;
            let _e7625 = global.member_29[1u];
            phi_26356_ = (max(_e7621, vec3<f32>(0f, 0f, 0f)) * _e7625);
        } else {
            let _e7628 = global.member_9;
            let _e7631 = global.member_8;
            let _e7640 = global.member_8[3u];
            phi_26356_ = (mix(_e7628.xyz, _e7631.xyz, vec3(((_e1280.y * 0.5f) + 0.5f))) * _e7640);
        }
        let _e7643 = phi_26356_;
        let _e7646 = global.member_34[1u];
        phi_26361_ = _e7643;
        if (_e7646 > 0.5f) {
            let _e7651 = global.member_34[0u];
            phi_26360_ = _e7643;
            phi_26359_ = 0i;
            loop {
                let _e7654 = phi_26360_;
                let _e7656 = phi_26359_;
                local_94 = _e7654;
                if (_e7656 < i32(_e7646)) {
                    let _e7659 = (8i * (i32(_e7651) + _e7656));
                    let _e7663 = global_5.member[(_e7659 + 3i)];
                    let _e7664 = bitcast<vec4<f32>>(_e7663);
                    let _e7667 = global_5.member[_e7659];
                    let _e7668 = bitcast<vec4<f32>>(_e7667);
                    let _e7672 = global_5.member[(_e7659 + 1i)];
                    let _e7673 = bitcast<vec4<f32>>(_e7672);
                    let _e7677 = global_5.member[(_e7659 + 2i)];
                    let _e7678 = bitcast<vec4<f32>>(_e7677);
                    let _e7679 = _e7668.xyz;
                    let _e7683 = _e7673.xyz;
                    let _e7687 = _e7678.xyz;
                    let _e7691 = vec3<f32>((dot(_e7679, _e1288) + _e7668.w), (dot(_e7683, _e1288) + _e7673.w), (dot(_e7687, _e1288) + _e7678.w));
                    let _e7692 = _e7664.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7696 = (_e7692 - abs(_e7691));
                            let _e7701 = min(_e7696.x, min(_e7696.y, _e7696.z));
                            if (_e7701 <= 0f) {
                                phi_26570_ = 0f;
                                break;
                            }
                            if (_e7664.w <= 0f) {
                                phi_26570_ = 1f;
                                break;
                            }
                            let _e7705 = min((_e7701 / _e7664.w), 1f);
                            phi_26570_ = ((_e7705 * _e7705) * (3f - (2f * _e7705)));
                            break;
                        }
                    }
                    let _e7711 = phi_26570_;
                    if (_e7711 <= 0f) {
                        phi_26781_ = _e7654;
                        continue;
                    }
                    let _e7716 = global_5.member[(_e7659 + 4i)];
                    let _e7718 = bitcast<vec4<f32>>(_e7716).xyz;
                    let _e7722 = global_5.member[(_e7659 + 5i)];
                    let _e7723 = bitcast<vec4<f32>>(_e7722);
                    let _e7728 = global_5.member[(_e7659 + 6i)][0u];
                    let _e7729 = bitcast<i32>(_e7728);
                    let _e7730 = dot(_e7679, _e1280);
                    let _e7731 = dot(_e7683, _e1280);
                    let _e7732 = dot(_e7687, _e1280);
                    let _e7733 = vec3<f32>(_e7730, _e7731, _e7732);
                    let _e7739 = ((_e1288 + (_e1280 * _e7723.x)) + (_e1290 * _e7723.y));
                    let _e7754 = clamp(((((vec3<f32>((dot(_e7679, _e7739) + _e7668.w), (dot(_e7683, _e7739) + _e7673.w), (dot(_e7687, _e7739) + _e7678.w)) + _e7692) / max((_e7692 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e7718) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e7718 - vec3<f32>(1f, 1f, 1f)));
                    let _e7755 = vec3<i32>(_e7718);
                    let _e7759 = min(vec3<i32>(_e7754), max((_e7755 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e7761 = (_e7754 - vec3<f32>(_e7759));
                    let _e7762 = (0.488603f * _e7731);
                    let _e7763 = (0.488603f * _e7732);
                    let _e7764 = (0.488603f * _e7730);
                    let _e7765 = (1.092548f * _e7730);
                    let _e7766 = (_e7765 * _e7731);
                    let _e7768 = ((1.092548f * _e7731) * _e7732);
                    let _e7772 = (0.315392f * (((3f * _e7732) * _e7732) - 1f));
                    let _e7773 = (_e7765 * _e7732);
                    let _e7777 = (0.546274f * ((_e7730 * _e7730) - (_e7731 * _e7731)));
                    let _e7778 = (_e7755 - vec3<i32>(1i, 1i, 1i));
                    let _e7779 = min(_e7759, _e7778);
                    let _e7790 = (_e7729 + ((_e7779.x + (_e7755.x * (_e7779.y + (_e7755.y * _e7779.z)))) * 4i));
                    let _e7791 = (vec3<f32>(1f, 1f, 1f) - _e7761);
                    let _e7798 = ((((((vec3<f32>(_e7779) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7718) * _e7692) * 2f) - _e7692) - _e7691);
                    let _e7804 = (dot((_e7798 * inverseSqrt(max(dot(_e7798, _e7798), 0.0000000001f))), _e7733) + 1f);
                    let _e7807 = (_e7791.x * _e7791.y);
                    let _e7814 = (_e7790 + 3i);
                    let _e7818 = global_5.member[_e7814][1u];
                    let _e7823 = (((_e7807 * _e7791.z) * ((0.25f * (_e7804 * _e7804)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7818).y > 0.5f)));
                    let _e7826 = global_5.member[_e7790];
                    let _e7830 = global_5.member[(_e7790 + 1i)];
                    let _e7834 = global_5.member[(_e7790 + 2i)];
                    let _e7837 = global_5.member[_e7814];
                    let _e7839 = unpack2x16float(_e7826.x);
                    let _e7841 = unpack2x16float(_e7826.y);
                    let _e7843 = unpack2x16float(_e7826.z);
                    let _e7845 = unpack2x16float(_e7826.w);
                    let _e7847 = unpack2x16float(_e7830.x);
                    let _e7849 = unpack2x16float(_e7830.y);
                    let _e7851 = unpack2x16float(_e7830.z);
                    let _e7853 = unpack2x16float(_e7830.w);
                    let _e7855 = unpack2x16float(_e7834.x);
                    let _e7857 = unpack2x16float(_e7834.y);
                    let _e7859 = unpack2x16float(_e7834.z);
                    let _e7861 = unpack2x16float(_e7834.w);
                    let _e7863 = unpack2x16float(_e7837.x);
                    let _e7919 = ((((((((((vec3<f32>(_e7839.x, _e7839.y, _e7841.x) * 0.282095f) + (vec3<f32>(_e7841.y, _e7843.x, _e7843.y) * _e7762)) + (vec3<f32>(_e7845.x, _e7845.y, _e7847.x) * _e7763)) + (vec3<f32>(_e7847.y, _e7849.x, _e7849.y) * _e7764)) + (vec3<f32>(_e7851.x, _e7851.y, _e7853.x) * _e7766)) + (vec3<f32>(_e7853.y, _e7855.x, _e7855.y) * _e7768)) + (vec3<f32>(_e7857.x, _e7857.y, _e7859.x) * _e7772)) + (vec3<f32>(_e7859.y, _e7861.x, _e7861.y) * _e7773)) + (vec3<f32>(_e7863.x, _e7863.y, unpack2x16float(_e7837.y).x) * _e7777)) * _e7823);
                    let _e7925 = min((_e7759 + vec3<i32>(1i, 0i, 0i)), _e7778);
                    let _e7934 = (_e7729 + ((_e7925.x + (_e7755.x * (_e7925.y + (_e7755.y * _e7925.z)))) * 4i));
                    let _e7941 = ((((((vec3<f32>(_e7925) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7718) * _e7692) * 2f) - _e7692) - _e7691);
                    let _e7947 = (dot((_e7941 * inverseSqrt(max(dot(_e7941, _e7941), 0.0000000001f))), _e7733) + 1f);
                    let _e7949 = (_e7761.x * _e7791.y);
                    let _e7955 = (_e7934 + 3i);
                    let _e7959 = global_5.member[_e7955][1u];
                    let _e7964 = (((_e7949 * _e7791.z) * ((0.25f * (_e7947 * _e7947)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7959).y > 0.5f)));
                    let _e7967 = global_5.member[_e7934];
                    let _e7971 = global_5.member[(_e7934 + 1i)];
                    let _e7975 = global_5.member[(_e7934 + 2i)];
                    let _e7978 = global_5.member[_e7955];
                    let _e7980 = unpack2x16float(_e7967.x);
                    let _e7982 = unpack2x16float(_e7967.y);
                    let _e7984 = unpack2x16float(_e7967.z);
                    let _e7986 = unpack2x16float(_e7967.w);
                    let _e7988 = unpack2x16float(_e7971.x);
                    let _e7990 = unpack2x16float(_e7971.y);
                    let _e7992 = unpack2x16float(_e7971.z);
                    let _e7994 = unpack2x16float(_e7971.w);
                    let _e7996 = unpack2x16float(_e7975.x);
                    let _e7998 = unpack2x16float(_e7975.y);
                    let _e8000 = unpack2x16float(_e7975.z);
                    let _e8002 = unpack2x16float(_e7975.w);
                    let _e8004 = unpack2x16float(_e7978.x);
                    let _e8060 = ((((((((((vec3<f32>(_e7980.x, _e7980.y, _e7982.x) * 0.282095f) + (vec3<f32>(_e7982.y, _e7984.x, _e7984.y) * _e7762)) + (vec3<f32>(_e7986.x, _e7986.y, _e7988.x) * _e7763)) + (vec3<f32>(_e7988.y, _e7990.x, _e7990.y) * _e7764)) + (vec3<f32>(_e7992.x, _e7992.y, _e7994.x) * _e7766)) + (vec3<f32>(_e7994.y, _e7996.x, _e7996.y) * _e7768)) + (vec3<f32>(_e7998.x, _e7998.y, _e8000.x) * _e7772)) + (vec3<f32>(_e8000.y, _e8002.x, _e8002.y) * _e7773)) + (vec3<f32>(_e8004.x, _e8004.y, unpack2x16float(_e7978.y).x) * _e7777)) * _e7964);
                    let _e8067 = min((_e7759 + vec3<i32>(0i, 1i, 0i)), _e7778);
                    let _e8076 = (_e7729 + ((_e8067.x + (_e7755.x * (_e8067.y + (_e7755.y * _e8067.z)))) * 4i));
                    let _e8083 = ((((((vec3<f32>(_e8067) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7718) * _e7692) * 2f) - _e7692) - _e7691);
                    let _e8089 = (dot((_e8083 * inverseSqrt(max(dot(_e8083, _e8083), 0.0000000001f))), _e7733) + 1f);
                    let _e8091 = (_e7791.x * _e7761.y);
                    let _e8097 = (_e8076 + 3i);
                    let _e8101 = global_5.member[_e8097][1u];
                    let _e8106 = (((_e8091 * _e7791.z) * ((0.25f * (_e8089 * _e8089)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8101).y > 0.5f)));
                    let _e8109 = global_5.member[_e8076];
                    let _e8113 = global_5.member[(_e8076 + 1i)];
                    let _e8117 = global_5.member[(_e8076 + 2i)];
                    let _e8120 = global_5.member[_e8097];
                    let _e8122 = unpack2x16float(_e8109.x);
                    let _e8124 = unpack2x16float(_e8109.y);
                    let _e8126 = unpack2x16float(_e8109.z);
                    let _e8128 = unpack2x16float(_e8109.w);
                    let _e8130 = unpack2x16float(_e8113.x);
                    let _e8132 = unpack2x16float(_e8113.y);
                    let _e8134 = unpack2x16float(_e8113.z);
                    let _e8136 = unpack2x16float(_e8113.w);
                    let _e8138 = unpack2x16float(_e8117.x);
                    let _e8140 = unpack2x16float(_e8117.y);
                    let _e8142 = unpack2x16float(_e8117.z);
                    let _e8144 = unpack2x16float(_e8117.w);
                    let _e8146 = unpack2x16float(_e8120.x);
                    let _e8202 = ((((((((((vec3<f32>(_e8122.x, _e8122.y, _e8124.x) * 0.282095f) + (vec3<f32>(_e8124.y, _e8126.x, _e8126.y) * _e7762)) + (vec3<f32>(_e8128.x, _e8128.y, _e8130.x) * _e7763)) + (vec3<f32>(_e8130.y, _e8132.x, _e8132.y) * _e7764)) + (vec3<f32>(_e8134.x, _e8134.y, _e8136.x) * _e7766)) + (vec3<f32>(_e8136.y, _e8138.x, _e8138.y) * _e7768)) + (vec3<f32>(_e8140.x, _e8140.y, _e8142.x) * _e7772)) + (vec3<f32>(_e8142.y, _e8144.x, _e8144.y) * _e7773)) + (vec3<f32>(_e8146.x, _e8146.y, unpack2x16float(_e8120.y).x) * _e7777)) * _e8106);
                    let _e8209 = min((_e7759 + vec3<i32>(1i, 1i, 0i)), _e7778);
                    let _e8218 = (_e7729 + ((_e8209.x + (_e7755.x * (_e8209.y + (_e7755.y * _e8209.z)))) * 4i));
                    let _e8225 = ((((((vec3<f32>(_e8209) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7718) * _e7692) * 2f) - _e7692) - _e7691);
                    let _e8231 = (dot((_e8225 * inverseSqrt(max(dot(_e8225, _e8225), 0.0000000001f))), _e7733) + 1f);
                    let _e8232 = (_e7761.x * _e7761.y);
                    let _e8238 = (_e8218 + 3i);
                    let _e8242 = global_5.member[_e8238][1u];
                    let _e8247 = (((_e8232 * _e7791.z) * ((0.25f * (_e8231 * _e8231)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8242).y > 0.5f)));
                    let _e8250 = global_5.member[_e8218];
                    let _e8254 = global_5.member[(_e8218 + 1i)];
                    let _e8258 = global_5.member[(_e8218 + 2i)];
                    let _e8261 = global_5.member[_e8238];
                    let _e8263 = unpack2x16float(_e8250.x);
                    let _e8265 = unpack2x16float(_e8250.y);
                    let _e8267 = unpack2x16float(_e8250.z);
                    let _e8269 = unpack2x16float(_e8250.w);
                    let _e8271 = unpack2x16float(_e8254.x);
                    let _e8273 = unpack2x16float(_e8254.y);
                    let _e8275 = unpack2x16float(_e8254.z);
                    let _e8277 = unpack2x16float(_e8254.w);
                    let _e8279 = unpack2x16float(_e8258.x);
                    let _e8281 = unpack2x16float(_e8258.y);
                    let _e8283 = unpack2x16float(_e8258.z);
                    let _e8285 = unpack2x16float(_e8258.w);
                    let _e8287 = unpack2x16float(_e8261.x);
                    let _e8343 = ((((((((((vec3<f32>(_e8263.x, _e8263.y, _e8265.x) * 0.282095f) + (vec3<f32>(_e8265.y, _e8267.x, _e8267.y) * _e7762)) + (vec3<f32>(_e8269.x, _e8269.y, _e8271.x) * _e7763)) + (vec3<f32>(_e8271.y, _e8273.x, _e8273.y) * _e7764)) + (vec3<f32>(_e8275.x, _e8275.y, _e8277.x) * _e7766)) + (vec3<f32>(_e8277.y, _e8279.x, _e8279.y) * _e7768)) + (vec3<f32>(_e8281.x, _e8281.y, _e8283.x) * _e7772)) + (vec3<f32>(_e8283.y, _e8285.x, _e8285.y) * _e7773)) + (vec3<f32>(_e8287.x, _e8287.y, unpack2x16float(_e8261.y).x) * _e7777)) * _e8247);
                    let _e8350 = min((_e7759 + vec3<i32>(0i, 0i, 1i)), _e7778);
                    let _e8359 = (_e7729 + ((_e8350.x + (_e7755.x * (_e8350.y + (_e7755.y * _e8350.z)))) * 4i));
                    let _e8366 = ((((((vec3<f32>(_e8350) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7718) * _e7692) * 2f) - _e7692) - _e7691);
                    let _e8372 = (dot((_e8366 * inverseSqrt(max(dot(_e8366, _e8366), 0.0000000001f))), _e7733) + 1f);
                    let _e8379 = (_e8359 + 3i);
                    let _e8383 = global_5.member[_e8379][1u];
                    let _e8388 = (((_e7807 * _e7761.z) * ((0.25f * (_e8372 * _e8372)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8383).y > 0.5f)));
                    let _e8391 = global_5.member[_e8359];
                    let _e8395 = global_5.member[(_e8359 + 1i)];
                    let _e8399 = global_5.member[(_e8359 + 2i)];
                    let _e8402 = global_5.member[_e8379];
                    let _e8404 = unpack2x16float(_e8391.x);
                    let _e8406 = unpack2x16float(_e8391.y);
                    let _e8408 = unpack2x16float(_e8391.z);
                    let _e8410 = unpack2x16float(_e8391.w);
                    let _e8412 = unpack2x16float(_e8395.x);
                    let _e8414 = unpack2x16float(_e8395.y);
                    let _e8416 = unpack2x16float(_e8395.z);
                    let _e8418 = unpack2x16float(_e8395.w);
                    let _e8420 = unpack2x16float(_e8399.x);
                    let _e8422 = unpack2x16float(_e8399.y);
                    let _e8424 = unpack2x16float(_e8399.z);
                    let _e8426 = unpack2x16float(_e8399.w);
                    let _e8428 = unpack2x16float(_e8402.x);
                    let _e8484 = ((((((((((vec3<f32>(_e8404.x, _e8404.y, _e8406.x) * 0.282095f) + (vec3<f32>(_e8406.y, _e8408.x, _e8408.y) * _e7762)) + (vec3<f32>(_e8410.x, _e8410.y, _e8412.x) * _e7763)) + (vec3<f32>(_e8412.y, _e8414.x, _e8414.y) * _e7764)) + (vec3<f32>(_e8416.x, _e8416.y, _e8418.x) * _e7766)) + (vec3<f32>(_e8418.y, _e8420.x, _e8420.y) * _e7768)) + (vec3<f32>(_e8422.x, _e8422.y, _e8424.x) * _e7772)) + (vec3<f32>(_e8424.y, _e8426.x, _e8426.y) * _e7773)) + (vec3<f32>(_e8428.x, _e8428.y, unpack2x16float(_e8402.y).x) * _e7777)) * _e8388);
                    let _e8491 = min((_e7759 + vec3<i32>(1i, 0i, 1i)), _e7778);
                    let _e8500 = (_e7729 + ((_e8491.x + (_e7755.x * (_e8491.y + (_e7755.y * _e8491.z)))) * 4i));
                    let _e8507 = ((((((vec3<f32>(_e8491) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7718) * _e7692) * 2f) - _e7692) - _e7691);
                    let _e8513 = (dot((_e8507 * inverseSqrt(max(dot(_e8507, _e8507), 0.0000000001f))), _e7733) + 1f);
                    let _e8519 = (_e8500 + 3i);
                    let _e8523 = global_5.member[_e8519][1u];
                    let _e8528 = (((_e7949 * _e7761.z) * ((0.25f * (_e8513 * _e8513)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8523).y > 0.5f)));
                    let _e8531 = global_5.member[_e8500];
                    let _e8535 = global_5.member[(_e8500 + 1i)];
                    let _e8539 = global_5.member[(_e8500 + 2i)];
                    let _e8542 = global_5.member[_e8519];
                    let _e8544 = unpack2x16float(_e8531.x);
                    let _e8546 = unpack2x16float(_e8531.y);
                    let _e8548 = unpack2x16float(_e8531.z);
                    let _e8550 = unpack2x16float(_e8531.w);
                    let _e8552 = unpack2x16float(_e8535.x);
                    let _e8554 = unpack2x16float(_e8535.y);
                    let _e8556 = unpack2x16float(_e8535.z);
                    let _e8558 = unpack2x16float(_e8535.w);
                    let _e8560 = unpack2x16float(_e8539.x);
                    let _e8562 = unpack2x16float(_e8539.y);
                    let _e8564 = unpack2x16float(_e8539.z);
                    let _e8566 = unpack2x16float(_e8539.w);
                    let _e8568 = unpack2x16float(_e8542.x);
                    let _e8624 = ((((((((((vec3<f32>(_e8544.x, _e8544.y, _e8546.x) * 0.282095f) + (vec3<f32>(_e8546.y, _e8548.x, _e8548.y) * _e7762)) + (vec3<f32>(_e8550.x, _e8550.y, _e8552.x) * _e7763)) + (vec3<f32>(_e8552.y, _e8554.x, _e8554.y) * _e7764)) + (vec3<f32>(_e8556.x, _e8556.y, _e8558.x) * _e7766)) + (vec3<f32>(_e8558.y, _e8560.x, _e8560.y) * _e7768)) + (vec3<f32>(_e8562.x, _e8562.y, _e8564.x) * _e7772)) + (vec3<f32>(_e8564.y, _e8566.x, _e8566.y) * _e7773)) + (vec3<f32>(_e8568.x, _e8568.y, unpack2x16float(_e8542.y).x) * _e7777)) * _e8528);
                    let _e8631 = min((_e7759 + vec3<i32>(0i, 1i, 1i)), _e7778);
                    let _e8640 = (_e7729 + ((_e8631.x + (_e7755.x * (_e8631.y + (_e7755.y * _e8631.z)))) * 4i));
                    let _e8647 = ((((((vec3<f32>(_e8631) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7718) * _e7692) * 2f) - _e7692) - _e7691);
                    let _e8653 = (dot((_e8647 * inverseSqrt(max(dot(_e8647, _e8647), 0.0000000001f))), _e7733) + 1f);
                    let _e8659 = (_e8640 + 3i);
                    let _e8663 = global_5.member[_e8659][1u];
                    let _e8668 = (((_e8091 * _e7761.z) * ((0.25f * (_e8653 * _e8653)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8663).y > 0.5f)));
                    let _e8671 = global_5.member[_e8640];
                    let _e8675 = global_5.member[(_e8640 + 1i)];
                    let _e8679 = global_5.member[(_e8640 + 2i)];
                    let _e8682 = global_5.member[_e8659];
                    let _e8684 = unpack2x16float(_e8671.x);
                    let _e8686 = unpack2x16float(_e8671.y);
                    let _e8688 = unpack2x16float(_e8671.z);
                    let _e8690 = unpack2x16float(_e8671.w);
                    let _e8692 = unpack2x16float(_e8675.x);
                    let _e8694 = unpack2x16float(_e8675.y);
                    let _e8696 = unpack2x16float(_e8675.z);
                    let _e8698 = unpack2x16float(_e8675.w);
                    let _e8700 = unpack2x16float(_e8679.x);
                    let _e8702 = unpack2x16float(_e8679.y);
                    let _e8704 = unpack2x16float(_e8679.z);
                    let _e8706 = unpack2x16float(_e8679.w);
                    let _e8708 = unpack2x16float(_e8682.x);
                    let _e8764 = ((((((((((vec3<f32>(_e8684.x, _e8684.y, _e8686.x) * 0.282095f) + (vec3<f32>(_e8686.y, _e8688.x, _e8688.y) * _e7762)) + (vec3<f32>(_e8690.x, _e8690.y, _e8692.x) * _e7763)) + (vec3<f32>(_e8692.y, _e8694.x, _e8694.y) * _e7764)) + (vec3<f32>(_e8696.x, _e8696.y, _e8698.x) * _e7766)) + (vec3<f32>(_e8698.y, _e8700.x, _e8700.y) * _e7768)) + (vec3<f32>(_e8702.x, _e8702.y, _e8704.x) * _e7772)) + (vec3<f32>(_e8704.y, _e8706.x, _e8706.y) * _e7773)) + (vec3<f32>(_e8708.x, _e8708.y, unpack2x16float(_e8682.y).x) * _e7777)) * _e8668);
                    let _e8771 = min((_e7759 + vec3<i32>(1i, 1i, 1i)), _e7778);
                    let _e8780 = (_e7729 + ((_e8771.x + (_e7755.x * (_e8771.y + (_e7755.y * _e8771.z)))) * 4i));
                    let _e8787 = ((((((vec3<f32>(_e8771) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e7718) * _e7692) * 2f) - _e7692) - _e7691);
                    let _e8793 = (dot((_e8787 * inverseSqrt(max(dot(_e8787, _e8787), 0.0000000001f))), _e7733) + 1f);
                    let _e8799 = (_e8780 + 3i);
                    let _e8803 = global_5.member[_e8799][1u];
                    let _e8808 = (((_e8232 * _e7761.z) * ((0.25f * (_e8793 * _e8793)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8803).y > 0.5f)));
                    let _e8811 = global_5.member[_e8780];
                    let _e8815 = global_5.member[(_e8780 + 1i)];
                    let _e8819 = global_5.member[(_e8780 + 2i)];
                    let _e8822 = global_5.member[_e8799];
                    let _e8824 = unpack2x16float(_e8811.x);
                    let _e8826 = unpack2x16float(_e8811.y);
                    let _e8828 = unpack2x16float(_e8811.z);
                    let _e8830 = unpack2x16float(_e8811.w);
                    let _e8832 = unpack2x16float(_e8815.x);
                    let _e8834 = unpack2x16float(_e8815.y);
                    let _e8836 = unpack2x16float(_e8815.z);
                    let _e8838 = unpack2x16float(_e8815.w);
                    let _e8840 = unpack2x16float(_e8819.x);
                    let _e8842 = unpack2x16float(_e8819.y);
                    let _e8844 = unpack2x16float(_e8819.z);
                    let _e8846 = unpack2x16float(_e8819.w);
                    let _e8848 = unpack2x16float(_e8822.x);
                    let _e8904 = ((((((((((vec3<f32>(_e8824.x, _e8824.y, _e8826.x) * 0.282095f) + (vec3<f32>(_e8826.y, _e8828.x, _e8828.y) * _e7762)) + (vec3<f32>(_e8830.x, _e8830.y, _e8832.x) * _e7763)) + (vec3<f32>(_e8832.y, _e8834.x, _e8834.y) * _e7764)) + (vec3<f32>(_e8836.x, _e8836.y, _e8838.x) * _e7766)) + (vec3<f32>(_e8838.y, _e8840.x, _e8840.y) * _e7768)) + (vec3<f32>(_e8842.x, _e8842.y, _e8844.x) * _e7772)) + (vec3<f32>(_e8844.y, _e8846.x, _e8846.y) * _e7773)) + (vec3<f32>(_e8848.x, _e8848.y, unpack2x16float(_e8822.y).x) * _e7777)) * _e8808);
                    let _e8909 = (((((((vec4<f32>(_e7919.x, _e7919.y, _e7919.z, _e7823) + vec4<f32>(_e8060.x, _e8060.y, _e8060.z, _e7964)) + vec4<f32>(_e8202.x, _e8202.y, _e8202.z, _e8106)) + vec4<f32>(_e8343.x, _e8343.y, _e8343.z, _e8247)) + vec4<f32>(_e8484.x, _e8484.y, _e8484.z, _e8388)) + vec4<f32>(_e8624.x, _e8624.y, _e8624.z, _e8528)) + vec4<f32>(_e8764.x, _e8764.y, _e8764.z, _e8668)) + vec4<f32>(_e8904.x, _e8904.y, _e8904.z, _e8808));
                    phi_26782_ = _e7654;
                    if (_e8909.w > 0.00001f) {
                        phi_26782_ = mix(_e7654, ((max(_e8909.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e8909.w)) * _e7723.z), vec3(_e7711));
                    }
                    let _e8921 = phi_26782_;
                    phi_26781_ = _e8921;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8923 = phi_26781_;
                    phi_26360_ = _e8923;
                    phi_26359_ = (_e7656 + 1i);
                }
            }
            let _e9315 = local_94;
            phi_26361_ = _e9315;
        }
        let _e8926 = phi_26361_;
        phi_26396_ = (_e8926 * _e2169);
    }
    let _e8929 = phi_26396_;
    let _e8932 = global.member_33[3u];
    phi_26397_ = _e8929;
    if (_e8932 > 0.5f) {
        phi_26397_ = (_e8929 / (vec3<f32>(1f, 1f, 1f) + _e8929));
    }
    let _e8937 = phi_26397_;
    global_32 = vec4<f32>(_e8937.x, _e8937.y, _e8937.z, _e485);
    let _e8942 = global_34;
    let _e8943 = global_35;
    switch bitcast<i32>(0u) {
        default: {
            if (_e8943.w <= 0f) {
                phi_26569_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_26569_ = (((_e8943.xy / vec2(_e8943.w)) - (_e8942.xy / vec2(_e8942.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e8957 = phi_26569_;
    global_33 = _e8957;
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
