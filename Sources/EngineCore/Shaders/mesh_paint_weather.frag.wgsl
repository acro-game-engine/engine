// Generated from mesh_paint_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 699623108eaedb28
// glsl-fnv1a64: 8c9a2eed1581cb1e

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
    member_35: mat4x4<f32>,
    member_36: vec4<f32>,
    member_37: vec4<f32>,
}

struct type_39 {
    member: array<u32>,
}

struct type_44 {
    member: array<vec4<u32>>,
}

struct type_50 {
    member: array<f32>,
}

struct type_60 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_65 {
    member: array<vec4<f32>, 1024>,
}

struct type_68 {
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
@group(2) @binding(27) 
var<storage> global_6: type_50;
var<private> global_7: vec3<f32>;
var<private> global_8: bool;
var<private> global_9: vec3<f32>;
@group(2) @binding(14) 
var global_10: texture_2d<f32>;
@group(2) @binding(17) 
var global_11: sampler;
@group(2) @binding(15) 
var global_12: texture_2d<f32>;
@group(2) @binding(23) 
var global_13: sampler;
@group(2) @binding(2) 
var<uniform> global_14: type_60;
var<private> global_15: vec4<f32>;
var<private> global_16: vec3<f32>;
var<private> global_17: vec3<f32>;
var<private> global_18: vec3<f32>;
var<private> global_19: vec3<f32>;
@group(2) @binding(11) 
var global_20: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_21: type_65;
@group(2) @binding(4) 
var<uniform> global_22: type_65;
@group(2) @binding(5) 
var<uniform> global_23: type_65;
@group(2) @binding(6) 
var<uniform> global_24: type_68;
@group(2) @binding(7) 
var<uniform> global_25: type_68;
@group(2) @binding(12) 
var global_26: texture_2d<f32>;
var<private> global_27: vec2<f32>;
@group(2) @binding(9) 
var global_28: texture_2d<f32>;
var<private> global_29: vec4<f32>;
var<private> global_30: vec4<f32>;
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
    var local_21: array<f32, 9>;
    var local_22: array<vec2<f32>, 3>;
    var local_23: array<vec2<f32>, 3>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec2<f32>, 3>;
    var local_26: array<vec3<f32>, 4>;
    var local_27: array<vec3<f32>, 4>;
    var local_28: array<f32, 4>;
    var phi_26441_: vec2<f32>;
    var phi_26442_: vec2<f32>;
    var phi_26443_: vec2<f32>;
    var phi_26444_: vec2<f32>;
    var phi_26445_: vec2<f32>;
    var phi_26446_: vec2<f32>;
    var phi_26447_: vec2<f32>;
    var phi_26448_: vec2<f32>;
    var phi_26449_: vec2<f32>;
    var phi_26450_: vec4<f32>;
    var phi_26451_: vec4<f32>;
    var phi_26452_: vec4<f32>;
    var phi_26623_: vec4<f32>;
    var phi_26601_: vec2<f32>;
    var phi_26574_: vec4<f32>;
    var phi_26554_: vec2<f32>;
    var phi_26529_: vec4<f32>;
    var phi_26510_: vec2<f32>;
    var phi_26491_: vec3<f32>;
    var phi_26471_: vec3<f32>;
    var phi_26453_: vec4<f32>;
    var phi_26456_: vec3<f32>;
    var phi_26454_: f32;
    var local_29: vec3<f32>;
    var phi_27625_: vec2<f32>;
    var phi_27540_: f32;
    var phi_26651_: vec3<f32>;
    var phi_26459_: vec3<f32>;
    var phi_26486_: vec3<f32>;
    var phi_27412_: vec4<f32>;
    var phi_26468_: vec3<f32>;
    var phi_26460_: vec3<f32>;
    var phi_26541_: vec2<f32>;
    var phi_26542_: vec3<f32>;
    var phi_26592_: vec3<f32>;
    var phi_26585_: vec2<f32>;
    var phi_26586_: vec3<f32>;
    var phi_26641_: vec3<f32>;
    var phi_26634_: vec2<f32>;
    var phi_26635_: vec3<f32>;
    var phi_26642_: vec3<f32>;
    var phi_26462_: vec2<f32>;
    var phi_26463_: vec3<f32>;
    var phi_26645_: vec3<f32>;
    var phi_26644_: vec3<f32>;
    var phi_26643_: vec3<f32>;
    var phi_8302_: bool;
    var phi_8309_: bool;
    var phi_8316_: bool;
    var phi_26664_: i32;
    var phi_26665_: f32;
    var phi_26672_: vec2<f32>;
    var phi_26671_: i32;
    var local_30: vec2<f32>;
    var phi_26673_: vec2<f32>;
    var phi_26681_: vec3<f32>;
    var phi_26682_: vec3<f32>;
    var phi_26697_: vec3<f32>;
    var phi_26694_: vec3<f32>;
    var phi_27922_: f32;
    var phi_27825_: f32;
    var phi_27724_: f32;
    var phi_26696_: vec3<f32>;
    var phi_26693_: vec3<f32>;
    var phi_26698_: f32;
    var phi_5411_: bool;
    var phi_26810_: vec3<f32>;
    var phi_26701_: i32;
    var phi_9355_: bool;
    var local_31: i32;
    var local_32: i32;
    var phi_26703_: f32;
    var local_33: i32;
    var local_34: i32;
    var phi_9545_: bool;
    var phi_9552_: bool;
    var phi_9559_: bool;
    var local_35: i32;
    var local_36: i32;
    var local_37: i32;
    var local_38: f32;
    var phi_26720_: vec2<f32>;
    var phi_26718_: f32;
    var phi_26717_: f32;
    var phi_26716_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_26708_: f32;
    var phi_26705_: i32;
    var phi_26714_: f32;
    var phi_26711_: i32;
    var local_41: f32;
    var phi_26715_: f32;
    var phi_26719_: f32;
    var phi_26721_: f32;
    var local_42: i32;
    var local_43: i32;
    var local_44: i32;
    var local_45: bool;
    var phi_26732_: f32;
    var phi_10031_: bool;
    var phi_10038_: bool;
    var phi_10045_: bool;
    var local_46: f32;
    var phi_26750_: vec2<f32>;
    var phi_26748_: f32;
    var phi_26747_: f32;
    var phi_26746_: i32;
    var local_47: f32;
    var local_48: f32;
    var phi_26738_: f32;
    var phi_26735_: i32;
    var phi_26744_: f32;
    var phi_26741_: i32;
    var local_49: f32;
    var phi_26745_: f32;
    var phi_26749_: f32;
    var phi_26751_: f32;
    var phi_26777_: f32;
    var phi_26774_: vec3<f32>;
    var phi_26776_: f32;
    var phi_26773_: vec3<f32>;
    var phi_26779_: vec3<f32>;
    var phi_26778_: f32;
    var local_50: f32;
    var local_51: f32;
    var phi_26839_: f32;
    var phi_26838_: f32;
    var phi_26837_: f32;
    var phi_26836_: i32;
    var phi_26846_: f32;
    var phi_26854_: f32;
    var phi_26850_: f32;
    var phi_26845_: f32;
    var phi_26841_: i32;
    var phi_29041_: f32;
    var phi_10534_: bool;
    var phi_10542_: bool;
    var local_52: f32;
    var phi_29045_: f32;
    var phi_29053_: f32;
    var phi_29052_: f32;
    var phi_29050_: f32;
    var phi_29042_: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var local_56: f32;
    var phi_26840_: f32;
    var phi_26859_: f32;
    var phi_28057_: f32;
    var phi_28056_: f32;
    var phi_27701_: vec3<f32>;
    var phi_27229_: vec4<f32>;
    var phi_27355_: vec4<f32>;
    var phi_27356_: vec4<f32>;
    var phi_27357_: vec4<f32>;
    var phi_27358_: f32;
    var phi_27383_: vec4<f32>;
    var phi_27395_: vec4<f32>;
    var phi_27396_: vec4<f32>;
    var phi_27397_: vec4<f32>;
    var phi_27476_: f32;
    var phi_28160_: f32;
    var phi_28717_: vec3<f32>;
    var phi_28716_: i32;
    var local_57: vec3<f32>;
    var phi_28718_: vec3<f32>;
    var phi_28728_: vec3<f32>;
    var phi_28727_: i32;
    var local_58: vec3<f32>;
    var phi_28729_: vec3<f32>;
    var phi_28735_: vec3<f32>;
    var phi_28734_: i32;
    var phi_29034_: f32;
    var phi_29085_: vec3<f32>;
    var phi_29084_: vec3<f32>;
    var local_59: vec3<f32>;
    var phi_28745_: vec3<f32>;
    var phi_28746_: vec3<f32>;
    var phi_28742_: u32;
    var phi_14061_: bool;
    var phi_14068_: bool;
    var phi_14075_: bool;
    var phi_14082_: bool;
    var phi_28927_: vec2<f32>;
    var phi_28925_: f32;
    var phi_28924_: f32;
    var phi_28923_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_28915_: f32;
    var phi_28912_: i32;
    var phi_28921_: f32;
    var phi_28918_: i32;
    var local_62: f32;
    var phi_28922_: f32;
    var phi_28926_: f32;
    var phi_14154_: bool;
    var phi_28895_: i32;
    var phi_28894_: i32;
    var phi_28892_: f32;
    var phi_28911_: vec2<f32>;
    var phi_28909_: f32;
    var phi_28908_: f32;
    var phi_28907_: i32;
    var local_63: f32;
    var local_64: f32;
    var phi_28899_: f32;
    var phi_28896_: i32;
    var phi_28905_: f32;
    var phi_28902_: i32;
    var local_65: f32;
    var phi_28906_: f32;
    var phi_28910_: f32;
    var phi_28928_: f32;
    var phi_28991_: vec3<f32>;
    var phi_28744_: vec3<f32>;
    var phi_27506_: vec4<f32>;
    var phi_27520_: vec4<f32>;
    var phi_27521_: vec4<f32>;
    var phi_27522_: vec4<f32>;
    var phi_27711_: f32;
    var phi_27710_: f32;
    var phi_28011_: f32;
    var phi_28010_: f32;
    var phi_28009_: vec3<f32>;
    var phi_28040_: vec3<f32>;
    var phi_28039_: vec3<f32>;
    var phi_28044_: f32;
    var phi_28043_: f32;
    var phi_28174_: vec3<f32>;
    var phi_28077_: vec3<f32>;
    var phi_28076_: i32;
    var local_66: vec3<f32>;
    var phi_28080_: i32;
    var phi_28081_: i32;
    var phi_28087_: i32;
    var phi_28088_: i32;
    var phi_28131_: vec3<f32>;
    var phi_28119_: vec2<f32>;
    var phi_28095_: vec3<f32>;
    var phi_5993_: bool;
    var phi_28115_: f32;
    var phi_28114_: vec3<f32>;
    var phi_28113_: i32;
    var local_67: vec3<f32>;
    var local_68: f32;
    var phi_28116_: vec3<f32>;
    var phi_28140_: vec3<f32>;
    var phi_28181_: vec3<f32>;
    var phi_28180_: i32;
    var phi_28711_: f32;
    var phi_29055_: vec3<f32>;
    var phi_29054_: vec3<f32>;
    var phi_28182_: vec3<f32>;
    var phi_28205_: i32;
    var phi_28206_: i32;
    var phi_28212_: i32;
    var phi_28213_: i32;
    var phi_28219_: vec3<f32>;
    var phi_28301_: vec3<f32>;
    var phi_28235_: f32;
    var phi_28234_: i32;
    var phi_28236_: f32;
    var phi_28237_: vec3<f32>;
    var phi_28238_: vec3<f32>;
    var phi_28239_: i32;
    var phi_28240_: i32;
    var phi_28246_: vec2<u32>;
    var phi_28248_: vec2<u32>;
    var phi_28251_: vec2<u32>;
    var phi_28252_: vec2<u32>;
    var phi_28253_: i32;
    var phi_28254_: i32;
    var phi_28260_: vec2<u32>;
    var phi_28262_: vec2<u32>;
    var phi_28265_: vec2<u32>;
    var phi_28266_: vec2<u32>;
    var phi_29069_: vec3<f32>;
    var phi_29068_: f32;
    var local_69: f32;
    var local_70: vec3<f32>;
    var phi_6111_: bool;
    var phi_28376_: f32;
    var phi_28375_: vec3<f32>;
    var phi_28374_: i32;
    var local_71: vec3<f32>;
    var local_72: f32;
    var phi_28377_: vec3<f32>;
    var phi_28411_: vec3<f32>;
    var phi_28410_: vec3<f32>;
    var phi_28669_: vec3<f32>;
    var phi_28668_: vec3<f32>;
    var phi_28512_: u32;
    var phi_20461_: bool;
    var phi_20468_: bool;
    var phi_20475_: bool;
    var phi_20482_: bool;
    var phi_28548_: vec2<f32>;
    var phi_28546_: f32;
    var phi_28545_: f32;
    var phi_28544_: i32;
    var local_73: f32;
    var local_74: f32;
    var phi_28536_: f32;
    var phi_28533_: i32;
    var phi_28542_: f32;
    var phi_28539_: i32;
    var local_75: f32;
    var phi_28543_: f32;
    var phi_28547_: f32;
    var phi_20554_: bool;
    var phi_28516_: i32;
    var phi_28515_: i32;
    var phi_28513_: f32;
    var phi_28532_: vec2<f32>;
    var phi_28530_: f32;
    var phi_28529_: f32;
    var phi_28528_: i32;
    var local_76: f32;
    var local_77: f32;
    var phi_28520_: f32;
    var phi_28517_: i32;
    var phi_28526_: f32;
    var phi_28523_: i32;
    var local_78: f32;
    var phi_28527_: f32;
    var phi_28531_: f32;
    var phi_28549_: f32;
    var phi_28666_: vec3<f32>;
    var phi_28747_: vec3<f32>;
    var phi_28748_: vec3<f32>;
    var phi_28743_: vec3<f32>;
    var phi_28830_: f32;
    var phi_28833_: f32;
    var phi_28843_: vec3<f32>;
    var phi_28842_: i32;
    var local_79: vec3<f32>;
    var phi_28844_: vec3<f32>;
    var phi_28848_: vec3<f32>;
    var phi_28847_: i32;
    var phi_28887_: f32;
    var phi_29099_: vec3<f32>;
    var phi_29098_: vec3<f32>;
    var phi_28849_: vec3<f32>;
    var phi_28884_: vec3<f32>;
    var phi_28885_: vec3<f32>;
    var phi_28886_: vec2<f32>;
    var local_80: vec2<f32>;
    var local_81: f32;
    var local_82: f32;
    var local_83: f32;
    var local_84: f32;
    var local_85: f32;
    var local_86: f32;
    var local_87: vec3<f32>;
    var local_88: f32;
    var local_89: f32;
    var local_90: vec3<f32>;
    var local_91: vec3<f32>;
    var local_92: vec3<f32>;
    var local_93: f32;
    var local_94: f32;
    var local_95: vec3<f32>;
    var local_96: vec3<f32>;

    let _e337 = global_14.member_2;
    let _e339 = global_27;
    let _e343 = global_14.member_2[2u];
    let _e346 = global_14.member_3;
    let _e351 = global_14.member_3[2u];
    let _e353 = vec2<f32>((dot(_e337.xy, _e339) + _e343), (dot(_e346.xy, _e339) + _e351));
    let _e356 = global_14.member_7[0u];
    let _e357 = (_e356 > 0f);
    if _e357 {
        let _e360 = global_14.member_7[1u];
        let _e361 = global_17;
        let _e362 = global_18;
        let _e363 = global_19;
        let _e366 = global_7;
        let _e369 = normalize((transpose(mat3x3<f32>(_e361, _e362, _e363)) * normalize(_e366)));
        let _e372 = max((abs(_e369) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e373 = (_e372 * _e372);
        let _e381 = (_e373 / vec3(max(((_e373.x + _e373.y) + _e373.z), 0.00000001f)));
        let _e382 = global_16;
        let _e383 = (_e382 * _e356);
        let _e384 = dpdx(_e382);
        let _e385 = (_e384 * _e356);
        let _e386 = dpdy(_e382);
        let _e387 = (_e386 * _e356);
        let _e389 = global_14.member_7;
        let _e390 = _e389.zw;
        let _e393 = ((_e360 > 0.5f) && (_e360 < 1.5f));
        if _e393 {
            phi_26441_ = _e383.yz;
        } else {
            phi_26441_ = vec2<f32>(_e383.z, -(_e383.y));
        }
        let _e400 = phi_26441_;
        let _e401 = (_e400 + _e390);
        let _e402 = (_e360 > 1.5f);
        if _e402 {
            phi_26442_ = _e383.zx;
        } else {
            phi_26442_ = _e383.xz;
        }
        let _e406 = phi_26442_;
        let _e407 = (_e406 + _e390);
        if _e393 {
            phi_26443_ = _e383.yx;
        } else {
            phi_26443_ = vec2<f32>(_e383.x, -(_e383.y));
        }
        let _e414 = phi_26443_;
        let _e415 = (_e414 + _e390);
        if _e393 {
            phi_26444_ = _e385.yz;
        } else {
            phi_26444_ = vec2<f32>(_e385.z, -(_e385.y));
        }
        let _e422 = phi_26444_;
        if _e393 {
            phi_26445_ = _e387.yz;
        } else {
            phi_26445_ = vec2<f32>(_e387.z, -(_e387.y));
        }
        let _e429 = phi_26445_;
        let _e434 = vec4<f32>(_e422.x, _e422.y, _e429.x, _e429.y);
        if _e402 {
            phi_26446_ = _e385.zx;
        } else {
            phi_26446_ = _e385.xz;
        }
        let _e438 = phi_26446_;
        if _e402 {
            phi_26447_ = _e387.zx;
        } else {
            phi_26447_ = _e387.xz;
        }
        let _e442 = phi_26447_;
        let _e447 = vec4<f32>(_e438.x, _e438.y, _e442.x, _e442.y);
        if _e393 {
            phi_26448_ = _e385.yx;
        } else {
            phi_26448_ = vec2<f32>(_e385.x, -(_e385.y));
        }
        let _e454 = phi_26448_;
        if _e393 {
            phi_26449_ = _e387.yx;
        } else {
            phi_26449_ = vec2<f32>(_e387.x, -(_e387.y));
        }
        let _e461 = phi_26449_;
        let _e466 = vec4<f32>(_e454.x, _e454.y, _e461.x, _e461.y);
        phi_26450_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e381.x > 0f) {
            let _e471 = textureSampleGrad(global_28, global_11, _e401, _e434.xy, _e434.zw);
            phi_26450_ = (_e471 * _e381.x);
        }
        let _e474 = phi_26450_;
        phi_26451_ = _e474;
        if (_e381.y > 0f) {
            let _e479 = textureSampleGrad(global_28, global_11, _e407, _e447.xy, _e447.zw);
            phi_26451_ = (_e474 + (_e479 * _e381.y));
        }
        let _e483 = phi_26451_;
        phi_26452_ = _e483;
        if (_e381.z > 0f) {
            let _e488 = textureSampleGrad(global_28, global_11, _e415, _e466.xy, _e466.zw);
            phi_26452_ = (_e483 + (_e488 * _e381.z));
        }
        let _e492 = phi_26452_;
        phi_26623_ = _e466;
        phi_26601_ = _e415;
        phi_26574_ = _e447;
        phi_26554_ = _e407;
        phi_26529_ = _e434;
        phi_26510_ = _e401;
        phi_26491_ = _e381;
        phi_26471_ = _e369;
        phi_26453_ = _e492;
    } else {
        let _e493 = textureSample(global_28, global_11, _e353);
        phi_26623_ = vec4<f32>();
        phi_26601_ = vec2<f32>();
        phi_26574_ = vec4<f32>();
        phi_26554_ = vec2<f32>();
        phi_26529_ = vec4<f32>();
        phi_26510_ = vec2<f32>();
        phi_26491_ = vec3<f32>();
        phi_26471_ = vec3<f32>();
        phi_26453_ = _e493;
    }
    let _e495 = phi_26623_;
    let _e497 = phi_26601_;
    let _e499 = phi_26574_;
    let _e501 = phi_26554_;
    let _e503 = phi_26529_;
    let _e505 = phi_26510_;
    let _e507 = phi_26491_;
    let _e509 = phi_26471_;
    let _e511 = phi_26453_;
    let _e512 = global_29;
    let _e513 = _e512.xyz;
    let _e515 = global_14.member;
    let _e518 = _e511.xyz;
    let _e521 = global_29[3u];
    let _e524 = global_14.member[3u];
    let _e528 = global_30;
    let _e530 = (((_e513 * _e515.xyz) * _e518) * _e528.xyz);
    let _e532 = global_30[3u];
    let _e536 = global_14.member_1[0u];
    phi_26456_ = _e530;
    if (_e536 > 0.5f) {
        let _e538 = global_9;
        let _e541 = floor((_e538.xz * vec2<f32>(0.5f, 0.5f)));
        let _e545 = abs((_e541.x + _e541.y));
        phi_26456_ = (_e530 * select(0.75f, 1f, ((_e545 - (floor((_e545 / 2f)) * 2f)) < 0.5f)));
    }
    let _e554 = phi_26456_;
    let _e557 = global_14.member_3[3u];
    phi_27625_ = vec2<f32>(0f, 0f);
    phi_27540_ = 0f;
    phi_26651_ = _e554;
    if (_e557 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e562 = global_14.member_2[3u];
                let _e564 = vec4<f32>(_e562, _e557, 0f, 0f).xyy;
                let _e566 = floor((_e564 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e568 = (_e564 - (_e566 * 65536f));
                let _e570 = floor((_e568 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e572 = (_e568 - (_e570 * 256f));
                let _e584 = (_e566.y - 128f);
                let _e591 = (floor((_e584 * 0.03125f)) * 0.33333334f);
                let _e595 = global_7;
                let _e596 = normalize(_e595);
                let _e597 = global_15;
                let _e598 = _e597.xyz;
                let _e599 = dot(_e596, _e598);
                let _e605 = ((_e599 / max(length((_e598 - (_e596 * _e599))), 0.000001f)) * 25.5f);
                local_29 = ((vec3<f32>(_e572.x, _e570.x, _e566.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_80 = (vec2<f32>(_e572.y, _e570.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e605) < -2f) {
                    phi_26454_ = 0f;
                    break;
                }
                let _e608 = global_16;
                let _e609 = (_e608 * (4f * exp2(((_e584 - (floor((_e584 / 32f)) * 32f)) * 0.33333334f))));
                let _e610 = floor(_e609);
                let _e611 = (_e609 - _e610);
                let _e615 = ((_e611 * _e611) * (vec3<f32>(3f, 3f, 3f) - (_e611 * 2f)));
                let _e617 = bitcast<vec3<u32>>(vec3<i32>(_e610));
                let _e626 = ((((_e617.x * 1597334677u) ^ (_e617.y * 3812015801u)) ^ (_e617.z * 2798796415u)) * 1597334677u);
                let _e635 = bitcast<vec3<u32>>(vec3<i32>((_e610 + vec3<f32>(1f, 0f, 0f))));
                let _e644 = ((((_e635.x * 1597334677u) ^ (_e635.y * 3812015801u)) ^ (_e635.z * 2798796415u)) * 1597334677u);
                let _e655 = bitcast<vec3<u32>>(vec3<i32>((_e610 + vec3<f32>(0f, 1f, 0f))));
                let _e664 = ((((_e655.x * 1597334677u) ^ (_e655.y * 3812015801u)) ^ (_e655.z * 2798796415u)) * 1597334677u);
                let _e673 = bitcast<vec3<u32>>(vec3<i32>((_e610 + vec3<f32>(1f, 1f, 0f))));
                let _e682 = ((((_e673.x * 1597334677u) ^ (_e673.y * 3812015801u)) ^ (_e673.z * 2798796415u)) * 1597334677u);
                let _e694 = bitcast<vec3<u32>>(vec3<i32>((_e610 + vec3<f32>(0f, 0f, 1f))));
                let _e703 = ((((_e694.x * 1597334677u) ^ (_e694.y * 3812015801u)) ^ (_e694.z * 2798796415u)) * 1597334677u);
                let _e712 = bitcast<vec3<u32>>(vec3<i32>((_e610 + vec3<f32>(1f, 0f, 1f))));
                let _e721 = ((((_e712.x * 1597334677u) ^ (_e712.y * 3812015801u)) ^ (_e712.z * 2798796415u)) * 1597334677u);
                let _e731 = bitcast<vec3<u32>>(vec3<i32>((_e610 + vec3<f32>(0f, 1f, 1f))));
                let _e740 = ((((_e731.x * 1597334677u) ^ (_e731.y * 3812015801u)) ^ (_e731.z * 2798796415u)) * 1597334677u);
                let _e749 = bitcast<vec3<u32>>(vec3<i32>((_e610 + vec3<f32>(1f, 1f, 1f))));
                let _e758 = ((((_e749.x * 1597334677u) ^ (_e749.y * 3812015801u)) ^ (_e749.z * 2798796415u)) * 1597334677u);
                let _e771 = ((_e609 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e772 = floor(_e771);
                let _e773 = (_e771 - _e772);
                let _e777 = ((_e773 * _e773) * (vec3<f32>(3f, 3f, 3f) - (_e773 * 2f)));
                let _e779 = bitcast<vec3<u32>>(vec3<i32>(_e772));
                let _e788 = ((((_e779.x * 1597334677u) ^ (_e779.y * 3812015801u)) ^ (_e779.z * 2798796415u)) * 1597334677u);
                let _e797 = bitcast<vec3<u32>>(vec3<i32>((_e772 + vec3<f32>(1f, 0f, 0f))));
                let _e806 = ((((_e797.x * 1597334677u) ^ (_e797.y * 3812015801u)) ^ (_e797.z * 2798796415u)) * 1597334677u);
                let _e817 = bitcast<vec3<u32>>(vec3<i32>((_e772 + vec3<f32>(0f, 1f, 0f))));
                let _e826 = ((((_e817.x * 1597334677u) ^ (_e817.y * 3812015801u)) ^ (_e817.z * 2798796415u)) * 1597334677u);
                let _e835 = bitcast<vec3<u32>>(vec3<i32>((_e772 + vec3<f32>(1f, 1f, 0f))));
                let _e844 = ((((_e835.x * 1597334677u) ^ (_e835.y * 3812015801u)) ^ (_e835.z * 2798796415u)) * 1597334677u);
                let _e856 = bitcast<vec3<u32>>(vec3<i32>((_e772 + vec3<f32>(0f, 0f, 1f))));
                let _e865 = ((((_e856.x * 1597334677u) ^ (_e856.y * 3812015801u)) ^ (_e856.z * 2798796415u)) * 1597334677u);
                let _e874 = bitcast<vec3<u32>>(vec3<i32>((_e772 + vec3<f32>(1f, 0f, 1f))));
                let _e883 = ((((_e874.x * 1597334677u) ^ (_e874.y * 3812015801u)) ^ (_e874.z * 2798796415u)) * 1597334677u);
                let _e893 = bitcast<vec3<u32>>(vec3<i32>((_e772 + vec3<f32>(0f, 1f, 1f))));
                let _e902 = ((((_e893.x * 1597334677u) ^ (_e893.y * 3812015801u)) ^ (_e893.z * 2798796415u)) * 1597334677u);
                let _e911 = bitcast<vec3<u32>>(vec3<i32>((_e772 + vec3<f32>(1f, 1f, 1f))));
                let _e920 = ((((_e911.x * 1597334677u) ^ (_e911.y * 3812015801u)) ^ (_e911.z * 2798796415u)) * 1597334677u);
                let _e933 = mix(0.45f, 0.05f, _e591);
                phi_26454_ = smoothstep(-(_e933), _e933, ((_e605 + -24.45f) + ((((mix(mix(mix((f32(((_e626 ^ (_e626 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e644 ^ (_e644 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e615.x), mix((f32(((_e664 ^ (_e664 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e682 ^ (_e682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e615.x), _e615.y), mix(mix((f32(((_e703 ^ (_e703 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e721 ^ (_e721 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e615.x), mix((f32(((_e740 ^ (_e740 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e758 ^ (_e758 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e615.x), _e615.y), _e615.z) * 0.65f) + (mix(mix(mix((f32(((_e788 ^ (_e788 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e806 ^ (_e806 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e777.x), mix((f32(((_e826 ^ (_e826 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e844 ^ (_e844 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e777.x), _e777.y), mix(mix((f32(((_e865 ^ (_e865 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e883 ^ (_e883 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e777.x), mix((f32(((_e902 ^ (_e902 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e920 ^ (_e920 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e777.x), _e777.y), _e777.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e591))));
                break;
            }
        }
        let _e942 = phi_26454_;
        let _e944 = local_29;
        let _e9759 = local_80;
        phi_27625_ = _e9759;
        phi_27540_ = _e942;
        phi_26651_ = mix(_e554, ((_e513 * _e944) * mix(vec3<f32>(1f, 1f, 1f), (_e518 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e942));
    }
    let _e952 = phi_27625_;
    let _e954 = phi_27540_;
    let _e956 = phi_26651_;
    let _e957 = global_7;
    let _e958 = normalize(_e957);
    let _e961 = global_14.member_6[3u];
    let _e962 = (_e961 < -0.5f);
    phi_27412_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_26468_ = _e509;
    phi_26460_ = _e958;
    if _e962 {
        let _e963 = textureSample(global_26, global_11, _e339);
        let _e964 = global_15;
        let _e965 = _e964.xyz;
        let _e968 = (_e965 - (_e958 * dot(_e958, _e965)));
        phi_26459_ = _e958;
        if (dot(_e968, _e968) > 0.000000000001f) {
            let _e971 = normalize(_e968);
            let _e974 = global_15[3u];
            phi_26459_ = normalize((((_e971 * ((_e963.x * 2f) - 1f)) + ((cross(_e958, _e971) * select(1f, -1f, (_e974 < 0f))) * ((_e963.y * 2f) - 1f))) + (_e958 * ((_e963.z * 2f) - 1f))));
        }
        let _e994 = phi_26459_;
        phi_26486_ = _e509;
        if _e357 {
            let _e995 = global_17;
            let _e996 = global_18;
            let _e997 = global_19;
            phi_26486_ = normalize((transpose(mat3x3<f32>(_e995, _e996, _e997)) * _e994));
        }
        let _e1003 = phi_26486_;
        phi_27412_ = _e963;
        phi_26468_ = _e1003;
        phi_26460_ = _e994;
    }
    let _e1005 = phi_27412_;
    let _e1007 = phi_26468_;
    let _e1009 = phi_26460_;
    let _e1012 = global_14.member_6[1u];
    let _e1013 = (_e1012 > 0.5f);
    if (_e1013 && _e357) {
        let _e1017 = global_14.member_7[1u];
        let _e1020 = ((_e1017 > 0.5f) && (_e1017 < 1.5f));
        let _e1022 = sign((_e1007 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_26592_ = vec3<f32>(0f, 0f, 0f);
        if (_e507.x > 0f) {
            let _e1025 = vec3(_e1020);
            let _e1026 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1025);
            let _e1027 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1025);
            let _e1029 = vec3<f32>(_e1022.x, 0f, 0f);
            let _e1032 = textureSampleGrad(global_20, global_11, _e505, _e503.xy, _e503.zw);
            let _e1035 = global_14.member_6[2u];
            if (_e1035 > 0.5f) {
                if (_e1035 > 1.5f) {
                    phi_26541_ = _e1032.xw;
                } else {
                    phi_26541_ = _e1032.xy;
                }
                let _e1041 = phi_26541_;
                let _e1043 = ((_e1041 * 2f) - vec2<f32>(1f, 1f));
                phi_26542_ = vec3<f32>(_e1043.x, _e1043.y, sqrt(clamp((1f - dot(_e1043, _e1043)), 0f, 1f)));
            } else {
                phi_26542_ = ((_e1032.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1055 = phi_26542_;
            let _e1058 = global_14.member_4[2u];
            let _e1060 = (_e1055.xy * _e1058);
            let _e1065 = vec3<f32>(_e1060.x, _e1055.y, _e1055.z);
            let _e1075 = (vec3<f32>(dot(_e1007, _e1026), dot(_e1007, _e1027), dot(_e1007, _e1029)) + vec3<f32>(0f, 0f, 1f));
            let _e1076 = (vec3<f32>(_e1065.x, _e1060.y, _e1065.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1082 = (((_e1075 * dot(_e1075, _e1076)) / vec3(_e1075.z)) - _e1076);
            phi_26592_ = ((((_e1026 * _e1082.x) + (_e1027 * _e1082.y)) + (_e1029 * _e1082.z)) * _e507.x);
        }
        let _e1093 = phi_26592_;
        phi_26641_ = _e1093;
        if (_e507.y > 0f) {
            let _e1097 = vec3((_e1017 > 1.5f));
            let _e1098 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1097);
            let _e1099 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1097);
            let _e1101 = vec3<f32>(0f, _e1022.y, 0f);
            let _e1104 = textureSampleGrad(global_20, global_11, _e501, _e499.xy, _e499.zw);
            let _e1107 = global_14.member_6[2u];
            if (_e1107 > 0.5f) {
                if (_e1107 > 1.5f) {
                    phi_26585_ = _e1104.xw;
                } else {
                    phi_26585_ = _e1104.xy;
                }
                let _e1113 = phi_26585_;
                let _e1115 = ((_e1113 * 2f) - vec2<f32>(1f, 1f));
                phi_26586_ = vec3<f32>(_e1115.x, _e1115.y, sqrt(clamp((1f - dot(_e1115, _e1115)), 0f, 1f)));
            } else {
                phi_26586_ = ((_e1104.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1127 = phi_26586_;
            let _e1130 = global_14.member_4[2u];
            let _e1132 = (_e1127.xy * _e1130);
            let _e1137 = vec3<f32>(_e1132.x, _e1127.y, _e1127.z);
            let _e1147 = (vec3<f32>(dot(_e1007, _e1098), dot(_e1007, _e1099), dot(_e1007, _e1101)) + vec3<f32>(0f, 0f, 1f));
            let _e1148 = (vec3<f32>(_e1137.x, _e1132.y, _e1137.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1154 = (((_e1147 * dot(_e1147, _e1148)) / vec3(_e1147.z)) - _e1148);
            phi_26641_ = (_e1093 + ((((_e1098 * _e1154.x) + (_e1099 * _e1154.y)) + (_e1101 * _e1154.z)) * _e507.y));
        }
        let _e1166 = phi_26641_;
        phi_26642_ = _e1166;
        if (_e507.z > 0f) {
            let _e1169 = vec3(_e1020);
            let _e1170 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1169);
            let _e1171 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1169);
            let _e1173 = vec3<f32>(0f, 0f, _e1022.z);
            let _e1176 = textureSampleGrad(global_20, global_11, _e497, _e495.xy, _e495.zw);
            let _e1179 = global_14.member_6[2u];
            if (_e1179 > 0.5f) {
                if (_e1179 > 1.5f) {
                    phi_26634_ = _e1176.xw;
                } else {
                    phi_26634_ = _e1176.xy;
                }
                let _e1185 = phi_26634_;
                let _e1187 = ((_e1185 * 2f) - vec2<f32>(1f, 1f));
                phi_26635_ = vec3<f32>(_e1187.x, _e1187.y, sqrt(clamp((1f - dot(_e1187, _e1187)), 0f, 1f)));
            } else {
                phi_26635_ = ((_e1176.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1199 = phi_26635_;
            let _e1202 = global_14.member_4[2u];
            let _e1204 = (_e1199.xy * _e1202);
            let _e1209 = vec3<f32>(_e1204.x, _e1199.y, _e1199.z);
            let _e1219 = (vec3<f32>(dot(_e1007, _e1170), dot(_e1007, _e1171), dot(_e1007, _e1173)) + vec3<f32>(0f, 0f, 1f));
            let _e1220 = (vec3<f32>(_e1209.x, _e1204.y, _e1209.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1226 = (((_e1219 * dot(_e1219, _e1220)) / vec3(_e1219.z)) - _e1220);
            phi_26642_ = (_e1166 + ((((_e1170 * _e1226.x) + (_e1171 * _e1226.y)) + (_e1173 * _e1226.z)) * _e507.z));
        }
        let _e1238 = phi_26642_;
        let _e1239 = global_17;
        let _e1240 = global_18;
        let _e1241 = global_19;
        let _e1244 = cross(_e1239, _e1240);
        phi_26643_ = normalize(((mat3x3<f32>(cross(_e1240, _e1241), cross(_e1241, _e1239), _e1244) * _e1238) * select(1f, -1f, (dot(_e1244, _e1241) < 0f))));
    } else {
        phi_26644_ = _e1009;
        if _e1013 {
            let _e1252 = global_15;
            let _e1253 = _e1252.xyz;
            let _e1256 = (_e1253 - (_e1009 * dot(_e1009, _e1253)));
            phi_26645_ = _e1009;
            if (dot(_e1256, _e1256) > 0.000000000001f) {
                let _e1259 = normalize(_e1256);
                let _e1262 = global_15[3u];
                let _e1266 = textureSample(global_20, global_11, _e353);
                let _e1269 = global_14.member_6[2u];
                if (_e1269 > 0.5f) {
                    if (_e1269 > 1.5f) {
                        phi_26462_ = _e1266.xw;
                    } else {
                        phi_26462_ = _e1266.xy;
                    }
                    let _e1275 = phi_26462_;
                    let _e1277 = ((_e1275 * 2f) - vec2<f32>(1f, 1f));
                    phi_26463_ = vec3<f32>(_e1277.x, _e1277.y, sqrt(clamp((1f - dot(_e1277, _e1277)), 0f, 1f)));
                } else {
                    phi_26463_ = ((_e1266.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1289 = phi_26463_;
                let _e1292 = global_14.member_4[2u];
                let _e1294 = (_e1289.xy * _e1292);
                phi_26645_ = normalize((((_e1259 * _e1294.x) + ((cross(_e1009, _e1259) * select(1f, -1f, (_e1262 < 0f))) * _e1294.y)) + (_e1009 * _e1289.z)));
            }
            let _e1305 = phi_26645_;
            phi_26644_ = _e1305;
        }
        let _e1307 = phi_26644_;
        phi_26643_ = _e1307;
    }
    let _e1309 = phi_26643_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1313 = global.member_36[0u];
            let _e1316 = global.member_36[1u];
            let _e1319 = global.member_36[2u];
            if (((_e1313 + _e1316) + _e1319) <= 0f) {
                phi_27922_ = 0f;
                phi_27825_ = 0f;
                phi_27724_ = 0f;
                phi_26696_ = _e956;
                phi_26693_ = _e1309;
                break;
            }
            let _e1323 = global_8;
            let _e1325 = (_e958 * select(-1f, 1f, _e1323));
            let _e1326 = global_9;
            switch bitcast<i32>(0u) {
                default: {
                    let _e1330 = global.member_37[0u];
                    if (_e1330 < 0.5f) {
                        phi_26665_ = 1f;
                        break;
                    }
                    let _e1333 = global.member_35;
                    let _e1335 = (_e1326 + (_e1325 * 0.04f));
                    let _e1340 = (_e1333 * vec4<f32>(_e1335.x, _e1335.y, _e1335.z, 1f));
                    let _e1342 = (_e1340.x <= 0f);
                    phi_8302_ = _e1342;
                    if !(_e1342) {
                        phi_8302_ = (_e1340.y <= 0f);
                    }
                    let _e1347 = phi_8302_;
                    phi_8309_ = _e1347;
                    if !(_e1347) {
                        phi_8309_ = (_e1340.x >= 1f);
                    }
                    let _e1351 = phi_8309_;
                    phi_8316_ = _e1351;
                    if !(_e1351) {
                        phi_8316_ = (_e1340.y >= 1f);
                    }
                    let _e1356 = phi_8316_;
                    if _e1356 {
                        phi_26665_ = 1f;
                        break;
                    }
                    let _e1359 = ((_e1340.xy * _e1330) - vec2<f32>(0.5f, 0.5f));
                    let _e1360 = floor(_e1359);
                    let _e1361 = (_e1359 - _e1360);
                    let _e1362 = i32(_e1330);
                    phi_26664_ = 0i;
                    loop {
                        let _e1364 = phi_26664_;
                        if (_e1364 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1374 = clamp((vec2<i32>(_e1360) + vec2<i32>((_e1364 & 1i), (_e1364 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1362 - 1i)));
                            let _e1381 = global_6.member[((_e1374.y * _e1362) + _e1374.x)];
                            let _e1385 = global.member_37[3u];
                            local_28[_e1364] = select(0f, 1f, (_e1340.z <= (_e1381 + _e1385)));
                            phi_26664_ = (_e1364 + 1i);
                        }
                    }
                    let _e1392 = local_28[0i];
                    let _e1394 = local_28[1i];
                    let _e1398 = local_28[2i];
                    let _e1400 = local_28[3i];
                    phi_26665_ = mix(mix(_e1392, _e1394, _e1361.x), mix(_e1398, _e1400, _e1361.x), _e1361.y);
                    break;
                }
            }
            let _e1405 = phi_26665_;
            if (_e1405 <= 0f) {
                phi_27922_ = 0f;
                phi_27825_ = 0f;
                phi_27724_ = 0f;
                phi_26696_ = _e956;
                phi_26693_ = _e1309;
                break;
            }
            let _e1408 = _e1326.xz;
            let _e1409 = (_e1408 * 1.3f);
            let _e1410 = floor(_e1409);
            let _e1411 = (_e1409 - _e1410);
            let _e1415 = ((_e1411 * _e1411) * (vec2<f32>(3f, 3f) - (_e1411 * 2f)));
            let _e1419 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1410)) + vec2<i32>(32768i, 32768i)));
            let _e1425 = (((_e1419.x * 1597334677u) ^ (_e1419.y * 3812015801u)) * 1597334677u);
            let _e1436 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1410 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1442 = (((_e1436.x * 1597334677u) ^ (_e1436.y * 3812015801u)) * 1597334677u);
            let _e1455 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1410 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1461 = (((_e1455.x * 1597334677u) ^ (_e1455.y * 3812015801u)) * 1597334677u);
            let _e1472 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1410 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1478 = (((_e1472.x * 1597334677u) ^ (_e1472.y * 3812015801u)) * 1597334677u);
            let _e1489 = (_e1408 * 6.1f);
            let _e1490 = floor(_e1489);
            let _e1491 = (_e1489 - _e1490);
            let _e1495 = ((_e1491 * _e1491) * (vec2<f32>(3f, 3f) - (_e1491 * 2f)));
            let _e1499 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1490)) + vec2<i32>(32768i, 32768i)));
            let _e1505 = (((_e1499.x * 1597334677u) ^ (_e1499.y * 3812015801u)) * 1597334677u);
            let _e1516 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1490 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1522 = (((_e1516.x * 1597334677u) ^ (_e1516.y * 3812015801u)) * 1597334677u);
            let _e1535 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1490 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1541 = (((_e1535.x * 1597334677u) ^ (_e1535.y * 3812015801u)) * 1597334677u);
            let _e1552 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1490 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1558 = (((_e1552.x * 1597334677u) ^ (_e1552.y * 3812015801u)) * 1597334677u);
            let _e1572 = (((mix(mix((f32(((_e1425 ^ (_e1425 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1442 ^ (_e1442 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1415.x), mix((f32(((_e1461 ^ (_e1461 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1478 ^ (_e1478 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1415.x), _e1415.y) * 0.65f) + (mix(mix((f32(((_e1505 ^ (_e1505 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1522 ^ (_e1522 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1495.x), mix((f32(((_e1541 ^ (_e1541 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1558 ^ (_e1558 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1495.x), _e1495.y) * 0.35f)) - 0.5f);
            let _e1579 = ((_e1319 * _e1405) * smoothstep(0f, 0.18f, ((mix(_e1325.y, _e1309.y, 0.35f) + (_e1572 * 0.4f)) - mix(1.05f, 0.05f, _e1319))));
            let _e1584 = (1f - _e1579);
            let _e1586 = (_e1408 * 0.35f);
            let _e1587 = floor(_e1586);
            let _e1588 = (_e1586 - _e1587);
            let _e1592 = ((_e1588 * _e1588) * (vec2<f32>(3f, 3f) - (_e1588 * 2f)));
            let _e1596 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1587)) + vec2<i32>(32768i, 32768i)));
            let _e1602 = (((_e1596.x * 1597334677u) ^ (_e1596.y * 3812015801u)) * 1597334677u);
            let _e1613 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1587 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1619 = (((_e1613.x * 1597334677u) ^ (_e1613.y * 3812015801u)) * 1597334677u);
            let _e1632 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1587 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1638 = (((_e1632.x * 1597334677u) ^ (_e1632.y * 3812015801u)) * 1597334677u);
            let _e1649 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1587 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1655 = (((_e1649.x * 1597334677u) ^ (_e1649.y * 3812015801u)) * 1597334677u);
            let _e1666 = (_e1408 * 1.4f);
            let _e1667 = floor(_e1666);
            let _e1668 = (_e1666 - _e1667);
            let _e1672 = ((_e1668 * _e1668) * (vec2<f32>(3f, 3f) - (_e1668 * 2f)));
            let _e1676 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1667)) + vec2<i32>(32768i, 32768i)));
            let _e1682 = (((_e1676.x * 1597334677u) ^ (_e1676.y * 3812015801u)) * 1597334677u);
            let _e1693 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1667 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1699 = (((_e1693.x * 1597334677u) ^ (_e1693.y * 3812015801u)) * 1597334677u);
            let _e1712 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1667 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1718 = (((_e1712.x * 1597334677u) ^ (_e1712.y * 3812015801u)) * 1597334677u);
            let _e1729 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1667 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1735 = (((_e1729.x * 1597334677u) ^ (_e1729.y * 3812015801u)) * 1597334677u);
            let _e1754 = (((clamp((((_e1316 * 0.85f) - ((mix(mix((f32(((_e1602 ^ (_e1602 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1619 ^ (_e1619 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1592.x), mix((f32(((_e1638 ^ (_e1638 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1655 ^ (_e1655 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1592.x), _e1592.y) * 0.7f) + (mix(mix((f32(((_e1682 ^ (_e1682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1699 ^ (_e1699 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1672.x), mix((f32(((_e1718 ^ (_e1718 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1735 ^ (_e1735 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1672.x), _e1672.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1325.y)) * _e1405) * _e1584);
            phi_26681_ = _e1309;
            if (_e1754 > 0f) {
                let _e1759 = global.member_37[1u];
                if (_e1759 > 0f) {
                    let _e1763 = global.member_36[3u];
                    phi_26672_ = vec2<f32>(0f, 0f);
                    phi_26671_ = 0i;
                    loop {
                        let _e1765 = phi_26672_;
                        let _e1767 = phi_26671_;
                        local_30 = _e1765;
                        if (_e1767 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1769 = f32(_e1767);
                            let _e1772 = ((_e1408 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1769));
                            let _e1773 = floor(_e1772);
                            let _e1781 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1773 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1769 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1787 = (((_e1781.x * 1597334677u) ^ (_e1781.y * 3812015801u)) * 1597334677u);
                            let _e1801 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1773 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1769 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1807 = (((_e1801.x * 1597334677u) ^ (_e1801.y * 3812015801u)) * 1597334677u);
                            let _e1818 = (fract(_e1772) - ((vec2<f32>((f32(((_e1787 ^ (_e1787 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1807 ^ (_e1807 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1819 = length(_e1818);
                            let _e1822 = clamp((1f - (_e1819 * 2.6f)), 0f, 1f);
                            let _e1829 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1773 + vec2((_e1769 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1835 = (((_e1829.x * 1597334677u) ^ (_e1829.y * 3812015801u)) * 1597334677u);
                            let _e1846 = fract(((f32(((_e1835 ^ (_e1835 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1763 * (1f + (0.13f * _e1769)))));
                            phi_26672_ = (_e1765 + (((_e1818 / vec2(max(_e1819, 0.0001f))) * ((clamp(((0.2f + (_e1759 * 0.8f)) - _e1846), 0f, 1f) * _e1822) * sin((clamp((((_e1846 - 1f) + _e1822) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_26671_ = (_e1767 + 1i);
                        }
                    }
                    let _e1867 = local_30;
                    phi_26673_ = (_e1867 * _e1759);
                } else {
                    phi_26673_ = vec2<f32>(0f, 0f);
                }
                let _e1870 = phi_26673_;
                phi_26681_ = normalize(mix(_e1309, normalize((_e1325 + vec3<f32>(_e1870.x, 0f, _e1870.y))), vec3(_e1754)));
            }
            let _e1880 = phi_26681_;
            phi_26697_ = _e956;
            phi_26694_ = _e1880;
            if (_e1579 > 0f) {
                let _e1882 = (_e1489 + vec2<f32>(7f, 7f));
                let _e1883 = floor(_e1882);
                let _e1884 = (_e1882 - _e1883);
                let _e1888 = ((_e1884 * _e1884) * (vec2<f32>(3f, 3f) - (_e1884 * 2f)));
                let _e1892 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1883)) + vec2<i32>(32768i, 32768i)));
                let _e1898 = (((_e1892.x * 1597334677u) ^ (_e1892.y * 3812015801u)) * 1597334677u);
                let _e1909 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1883 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1915 = (((_e1909.x * 1597334677u) ^ (_e1909.y * 3812015801u)) * 1597334677u);
                let _e1928 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1883 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1934 = (((_e1928.x * 1597334677u) ^ (_e1928.y * 3812015801u)) * 1597334677u);
                let _e1945 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1883 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1951 = (((_e1945.x * 1597334677u) ^ (_e1945.y * 3812015801u)) * 1597334677u);
                let _e1972 = global.member_37[2u];
                if (_e1972 > 0f) {
                    phi_26682_ = (vec3(_e1972) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_26682_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1977 = phi_26682_;
                phi_26697_ = mix(_e956, _e1977, vec3(_e1579));
                phi_26694_ = normalize(mix(_e1880, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1572, 0f, (mix(mix((f32(((_e1898 ^ (_e1898 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1915 ^ (_e1915 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1888.x), mix((f32(((_e1934 ^ (_e1934 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1951 ^ (_e1951 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1888.x), _e1888.y) - 0.5f)) * 0.25f))), vec3((_e1579 * 0.85f))));
            }
            let _e1981 = phi_26697_;
            let _e1983 = phi_26694_;
            phi_27922_ = _e1754;
            phi_27825_ = _e1579;
            phi_27724_ = max((((_e1313 * _e1405) * mix(0.55f, 1f, clamp(_e1325.y, 0f, 1f))) * _e1584), _e1754);
            phi_26696_ = _e1981;
            phi_26693_ = _e1983;
            break;
        }
    }
    let _e1985 = phi_27922_;
    let _e1987 = phi_27825_;
    let _e1989 = phi_27724_;
    let _e1991 = phi_26696_;
    let _e1993 = phi_26693_;
    let _e1996 = global_14.member_5[3u];
    let _e1997 = (_e1996 > 0.5f);
    if _e1997 {
        let _e2000 = global_14.member_1[2u];
        phi_26698_ = clamp(_e2000, 0f, 1f);
    } else {
        phi_26698_ = 0f;
    }
    let _e2003 = phi_26698_;
    phi_5411_ = _e1997;
    if _e1997 {
        let _e2004 = global_8;
        phi_5411_ = !(_e2004);
    }
    let _e2007 = phi_5411_;
    phi_26810_ = _e1993;
    if (_e2007 && (_e2003 <= 0f)) {
        phi_26810_ = -(_e1993);
    }
    let _e2012 = phi_26810_;
    let _e2014 = global.member_4;
    let _e2016 = normalize(_e2014.xyz);
    let _e2018 = global.member_6;
    let _e2019 = _e2018.xyz;
    let _e2020 = global_9;
    let _e2021 = (_e2019 - _e2020);
    let _e2022 = normalize(_e2021);
    let _e2024 = normalize((_e2016 + _e2022));
    let _e2025 = global_8;
    let _e2027 = (_e958 * select(-1f, 1f, _e2025));
    let _e2029 = global_31[0u];
    let _e2030 = (_e2029 > 0.5f);
    let _e2033 = global.member_5[3u];
    phi_28056_ = 1f;
    phi_27701_ = _e1991;
    if ((_e2033 > 0.5f) && _e2030) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2039 = global.member_21[0u];
                let _e2040 = i32(_e2039);
                let _e2042 = global.member_20;
                let _e2047 = global.member_20[3u];
                let _e2048 = (dot(_e2042.xyz, _e2020) + _e2047);
                phi_26701_ = 0i;
                local_50 = _e2048;
                local_51 = _e2048;
                local_52 = _e2048;
                loop {
                    let _e2050 = phi_26701_;
                    local_31 = _e2050;
                    local_32 = _e2050;
                    local_33 = _e2050;
                    local_34 = _e2050;
                    local_35 = _e2050;
                    local_36 = _e2050;
                    local_37 = _e2050;
                    local_42 = _e2050;
                    local_43 = _e2050;
                    local_44 = _e2050;
                    let _e2052 = (_e2050 < (_e2040 - 1i));
                    phi_9355_ = _e2052;
                    if _e2052 {
                        let _e2055 = global.member_16[_e2050];
                        phi_9355_ = (_e2048 > _e2055);
                    }
                    let _e2058 = phi_9355_;
                    if _e2058 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_26701_ = (_e2050 + 1i);
                    }
                }
                let _e2062 = local_31;
                let _e2064 = global.member_16[_e2062];
                if (_e2048 > _e2064) {
                    phi_26779_ = vec3<f32>(1f, 1f, 1f);
                    phi_26778_ = 1f;
                    break;
                }
                let _e2066 = dot(_e2027, _e2016);
                let _e2070 = sqrt(max((1f - (_e2066 * _e2066)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2074 = global.member_25[2u];
                        let _e2075 = (_e2074 <= 0f);
                        local_38 = _e2074;
                        local_45 = _e2075;
                        local_46 = _e2074;
                        if _e2075 {
                            let _e2078 = global.member_22[2u];
                            phi_26703_ = _e2078;
                            break;
                        }
                        let _e2081 = global.member_14[0i];
                        let _e2084 = local_32;
                        let _e2086 = global.member_14[_e2084];
                        let _e2106 = global.member_25[3u];
                        phi_26703_ = max((_e2106 * (length(vec3<f32>(_e2086[0].x, _e2086[1].x, _e2086[2].x)) / length(vec3<f32>(_e2081[0].x, _e2081[1].x, _e2081[2].x)))), min(_e2106, 1f));
                        break;
                    }
                }
                let _e2111 = phi_26703_;
                let _e2114 = local_33;
                let _e2116 = global.member_18[_e2114];
                let _e2121 = (_e2020 + (_e2027 * (_e2116 * (1f + (_e2111 * _e2070)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2125 = local_34;
                        let _e2127 = global.member_14[_e2125];
                        let _e2132 = (_e2127 * vec4<f32>(_e2121.x, _e2121.y, _e2121.z, 1f));
                        let _e2134 = (_e2132.x < 0f);
                        phi_9545_ = _e2134;
                        if !(_e2134) {
                            phi_9545_ = (_e2132.x > 1f);
                        }
                        let _e2138 = phi_9545_;
                        phi_9552_ = _e2138;
                        if !(_e2138) {
                            phi_9552_ = (_e2132.y < 0f);
                        }
                        let _e2143 = phi_9552_;
                        phi_9559_ = _e2143;
                        if !(_e2143) {
                            phi_9559_ = (_e2132.y > 1f);
                        }
                        let _e2148 = phi_9559_;
                        if _e2148 {
                            phi_26721_ = 1f;
                            break;
                        }
                        let _e2150 = local_35;
                        let _e2154 = local_36;
                        let _e2160 = global.member_23;
                        let _e2161 = _e2160.xy;
                        let _e2162 = (vec2<f32>(f32((_e2150 & 1i)), f32((_e2154 >> bitcast<u32>(1i)))) * _e2161);
                        let _e2167 = local_37;
                        let _e2169 = global.member_19[_e2167];
                        let _e2170 = (min(_e2132.z, 1f) - _e2169);
                        let _e2173 = (_e2162 + (_e2132.xy * _e2161));
                        let _e2175 = global.member_22;
                        let _e2176 = _e2175.xy;
                        let _e2177 = (_e2176 * 0.5f);
                        let _e2178 = (_e2162 + _e2177);
                        let _e2180 = ((_e2162 + _e2161) - _e2177);
                        let _e2185 = vec4<f32>(_e2178.x, _e2178.y, _e2180.x, _e2180.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2188 = local_38;
                                let _e2189 = i32(_e2188);
                                if (_e2189 > 0i) {
                                    let _e2192 = global_3;
                                    let _e2196 = global.member_10[3u];
                                    let _e2204 = (fract((52.982918f * fract(dot((_e2192.xy + vec2((5.588238f * _e2196))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_26720_ = vec2<f32>(cos(_e2204), sin(_e2204));
                                    phi_26718_ = 0f;
                                    phi_26717_ = 0f;
                                    phi_26716_ = 0i;
                                    loop {
                                        let _e2211 = phi_26720_;
                                        let _e2213 = phi_26718_;
                                        let _e2215 = phi_26717_;
                                        let _e2217 = phi_26716_;
                                        local_39 = _e2215;
                                        local_40 = _e2213;
                                        if (_e2217 < _e2189) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2221 = ((f32(_e2217) + 0.5f) * (1f / f32(_e2189)));
                                            let _e2225 = (1f - (0.5f * _e2221));
                                            let _e2230 = clamp((_e2173 + ((_e2211 * sqrt(_e2221)) * (_e2176 * _e2111))), _e2185.xy, _e2185.zw);
                                            let _e2235 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2230.x, _e2230.y, _e2170).xy, _e2170);
                                            phi_26720_ = vec2<f32>(((_e2211.x * -0.7373688f) - (_e2211.y * 0.6754903f)), ((_e2211.x * 0.6754903f) + (_e2211.y * -0.7373688f)));
                                            phi_26718_ = (_e2213 + _e2225);
                                            phi_26717_ = (_e2215 + (_e2225 * _e2235));
                                            phi_26716_ = (_e2217 + 1i);
                                        }
                                    }
                                    let _e2250 = local_39;
                                    let _e2252 = local_40;
                                    phi_26719_ = (_e2250 / _e2252);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2257 = global.member_22[2u];
                                        let _e2258 = i32(_e2257);
                                        if (_e2258 <= 0i) {
                                            let _e2262 = clamp(_e2173, _e2185.xy, _e2185.zw);
                                            let _e2267 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2262.x, _e2262.y, _e2170).xy, _e2170);
                                            phi_26715_ = _e2267;
                                            break;
                                        }
                                        let _e2269 = ((_e2173 / _e2176) + vec2<f32>(0.5f, 0.5f));
                                        let _e2270 = floor(_e2269);
                                        let _e2271 = (_e2269 - _e2270);
                                        let _e2273 = (_e2258 == 1i);
                                        if _e2273 {
                                            let _e2274 = (_e2271 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e2274);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e2274);
                                            let _e2280 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e2271) / _e2280) - vec2<f32>(1f, 1f));
                                            let _e2284 = local_24[1i];
                                            local_25[1i] = ((_e2271 / _e2284) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2288 = (_e2271 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e2288);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e2288);
                                            let _e2296 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e2271 * 2f)) / _e2296) - vec2<f32>(2f, 2f));
                                            let _e2301 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e2271) / _e2301);
                                            let _e2304 = local_24[2i];
                                            local_25[2i] = ((_e2271 / _e2304) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2309 = select(3i, 2i, _e2273);
                                        phi_26708_ = 0f;
                                        phi_26705_ = 0i;
                                        loop {
                                            let _e2311 = phi_26708_;
                                            let _e2313 = phi_26705_;
                                            local_41 = _e2311;
                                            if (_e2313 < _e2309) {
                                                phi_26714_ = _e2311;
                                                phi_26711_ = 0i;
                                                loop {
                                                    let _e2316 = phi_26714_;
                                                    let _e2318 = phi_26711_;
                                                    local_81 = _e2316;
                                                    if (_e2318 < _e2309) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2322 = local_25[_e2318][0u];
                                                        let _e2325 = local_25[_e2313][1u];
                                                        let _e2331 = clamp((_e2176 * ((_e2270 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2322, _e2325))), _e2185.xy, _e2185.zw);
                                                        let _e2334 = local_24[_e2318][0u];
                                                        let _e2337 = local_24[_e2313][1u];
                                                        let _e2343 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2331.x, _e2331.y, _e2170).xy, _e2170);
                                                        phi_26714_ = (_e2316 + ((_e2334 * _e2337) * _e2343));
                                                        phi_26711_ = (_e2318 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9824 = local_81;
                                                phi_26708_ = _e9824;
                                                phi_26705_ = (_e2313 + 1i);
                                            }
                                        }
                                        let _e2349 = local_41;
                                        phi_26715_ = (_e2349 * select(0.0069444445f, 0.0625f, _e2273));
                                        break;
                                    }
                                }
                                let _e2352 = phi_26715_;
                                phi_26719_ = _e2352;
                                break;
                            }
                        }
                        let _e2354 = phi_26719_;
                        phi_26721_ = _e2354;
                        break;
                    }
                }
                let _e2356 = phi_26721_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2358 = local_42;
                let _e2360 = local_26[_e2358];
                let _e2363 = local_43;
                let _e2365 = global.member_17[_e2363];
                phi_26776_ = _e2356;
                phi_26773_ = _e2360;
                if (_e2048 > _e2365) {
                    let _e2369 = ((_e2048 - _e2365) / (_e2064 - _e2365));
                    let _e2371 = local_44;
                    let _e2372 = (_e2371 + 1i);
                    if (_e2372 < _e2040) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2376 = local_45;
                                if _e2376 {
                                    let _e2379 = global.member_22[2u];
                                    phi_26732_ = _e2379;
                                    break;
                                }
                                let _e2382 = global.member_14[0i];
                                let _e2385 = global.member_14[_e2372];
                                let _e2405 = global.member_25[3u];
                                phi_26732_ = max((_e2405 * (length(vec3<f32>(_e2385[0].x, _e2385[1].x, _e2385[2].x)) / length(vec3<f32>(_e2382[0].x, _e2382[1].x, _e2382[2].x)))), min(_e2405, 1f));
                                break;
                            }
                        }
                        let _e2410 = phi_26732_;
                        let _e2413 = global.member_18[_e2372];
                        let _e2418 = (_e2020 + (_e2027 * (_e2413 * (1f + (_e2410 * _e2070)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2422 = global.member_14[_e2372];
                                let _e2427 = (_e2422 * vec4<f32>(_e2418.x, _e2418.y, _e2418.z, 1f));
                                let _e2429 = (_e2427.x < 0f);
                                phi_10031_ = _e2429;
                                if !(_e2429) {
                                    phi_10031_ = (_e2427.x > 1f);
                                }
                                let _e2433 = phi_10031_;
                                phi_10038_ = _e2433;
                                if !(_e2433) {
                                    phi_10038_ = (_e2427.y < 0f);
                                }
                                let _e2438 = phi_10038_;
                                phi_10045_ = _e2438;
                                if !(_e2438) {
                                    phi_10045_ = (_e2427.y > 1f);
                                }
                                let _e2443 = phi_10045_;
                                if _e2443 {
                                    phi_26751_ = 1f;
                                    break;
                                }
                                let _e2451 = global.member_23;
                                let _e2452 = _e2451.xy;
                                let _e2453 = (vec2<f32>(f32((_e2372 & 1i)), f32((_e2372 >> bitcast<u32>(1i)))) * _e2452);
                                let _e2458 = global.member_19[_e2372];
                                let _e2459 = (min(_e2427.z, 1f) - _e2458);
                                let _e2462 = (_e2453 + (_e2427.xy * _e2452));
                                let _e2464 = global.member_22;
                                let _e2465 = _e2464.xy;
                                let _e2466 = (_e2465 * 0.5f);
                                let _e2467 = (_e2453 + _e2466);
                                let _e2469 = ((_e2453 + _e2452) - _e2466);
                                let _e2474 = vec4<f32>(_e2467.x, _e2467.y, _e2469.x, _e2469.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2477 = local_46;
                                        let _e2478 = i32(_e2477);
                                        if (_e2478 > 0i) {
                                            let _e2481 = global_3;
                                            let _e2485 = global.member_10[3u];
                                            let _e2493 = (fract((52.982918f * fract(dot((_e2481.xy + vec2((5.588238f * _e2485))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26750_ = vec2<f32>(cos(_e2493), sin(_e2493));
                                            phi_26748_ = 0f;
                                            phi_26747_ = 0f;
                                            phi_26746_ = 0i;
                                            loop {
                                                let _e2500 = phi_26750_;
                                                let _e2502 = phi_26748_;
                                                let _e2504 = phi_26747_;
                                                let _e2506 = phi_26746_;
                                                local_47 = _e2504;
                                                local_48 = _e2502;
                                                if (_e2506 < _e2478) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2510 = ((f32(_e2506) + 0.5f) * (1f / f32(_e2478)));
                                                    let _e2514 = (1f - (0.5f * _e2510));
                                                    let _e2519 = clamp((_e2462 + ((_e2500 * sqrt(_e2510)) * (_e2465 * _e2410))), _e2474.xy, _e2474.zw);
                                                    let _e2524 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2519.x, _e2519.y, _e2459).xy, _e2459);
                                                    phi_26750_ = vec2<f32>(((_e2500.x * -0.7373688f) - (_e2500.y * 0.6754903f)), ((_e2500.x * 0.6754903f) + (_e2500.y * -0.7373688f)));
                                                    phi_26748_ = (_e2502 + _e2514);
                                                    phi_26747_ = (_e2504 + (_e2514 * _e2524));
                                                    phi_26746_ = (_e2506 + 1i);
                                                }
                                            }
                                            let _e2539 = local_47;
                                            let _e2541 = local_48;
                                            phi_26749_ = (_e2539 / _e2541);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2546 = global.member_22[2u];
                                                let _e2547 = i32(_e2546);
                                                if (_e2547 <= 0i) {
                                                    let _e2551 = clamp(_e2462, _e2474.xy, _e2474.zw);
                                                    let _e2556 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2551.x, _e2551.y, _e2459).xy, _e2459);
                                                    phi_26745_ = _e2556;
                                                    break;
                                                }
                                                let _e2558 = ((_e2462 / _e2465) + vec2<f32>(0.5f, 0.5f));
                                                let _e2559 = floor(_e2558);
                                                let _e2560 = (_e2558 - _e2559);
                                                let _e2562 = (_e2547 == 1i);
                                                if _e2562 {
                                                    let _e2563 = (_e2560 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e2563);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e2563);
                                                    let _e2569 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e2560) / _e2569) - vec2<f32>(1f, 1f));
                                                    let _e2573 = local_22[1i];
                                                    local_23[1i] = ((_e2560 / _e2573) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2577 = (_e2560 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e2577);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e2577);
                                                    let _e2585 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e2560 * 2f)) / _e2585) - vec2<f32>(2f, 2f));
                                                    let _e2590 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e2560) / _e2590);
                                                    let _e2593 = local_22[2i];
                                                    local_23[2i] = ((_e2560 / _e2593) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2598 = select(3i, 2i, _e2562);
                                                phi_26738_ = 0f;
                                                phi_26735_ = 0i;
                                                loop {
                                                    let _e2600 = phi_26738_;
                                                    let _e2602 = phi_26735_;
                                                    local_49 = _e2600;
                                                    if (_e2602 < _e2598) {
                                                        phi_26744_ = _e2600;
                                                        phi_26741_ = 0i;
                                                        loop {
                                                            let _e2605 = phi_26744_;
                                                            let _e2607 = phi_26741_;
                                                            local_82 = _e2605;
                                                            if (_e2607 < _e2598) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2611 = local_23[_e2607][0u];
                                                                let _e2614 = local_23[_e2602][1u];
                                                                let _e2620 = clamp((_e2465 * ((_e2559 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2611, _e2614))), _e2474.xy, _e2474.zw);
                                                                let _e2623 = local_22[_e2607][0u];
                                                                let _e2626 = local_22[_e2602][1u];
                                                                let _e2632 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2620.x, _e2620.y, _e2459).xy, _e2459);
                                                                phi_26744_ = (_e2605 + ((_e2623 * _e2626) * _e2632));
                                                                phi_26741_ = (_e2607 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9849 = local_82;
                                                        phi_26738_ = _e9849;
                                                        phi_26735_ = (_e2602 + 1i);
                                                    }
                                                }
                                                let _e2638 = local_49;
                                                phi_26745_ = (_e2638 * select(0.0069444445f, 0.0625f, _e2562));
                                                break;
                                            }
                                        }
                                        let _e2641 = phi_26745_;
                                        phi_26749_ = _e2641;
                                        break;
                                    }
                                }
                                let _e2643 = phi_26749_;
                                phi_26751_ = _e2643;
                                break;
                            }
                        }
                        let _e2645 = phi_26751_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2648 = local_27[_e2372];
                        phi_26777_ = mix(_e2356, _e2645, _e2369);
                        phi_26774_ = mix(_e2360, _e2648, vec3(_e2369));
                    } else {
                        phi_26777_ = mix(_e2356, 1f, _e2369);
                        phi_26774_ = _e2360;
                    }
                    let _e2653 = phi_26777_;
                    let _e2655 = phi_26774_;
                    phi_26776_ = _e2653;
                    phi_26773_ = _e2655;
                }
                let _e2657 = phi_26776_;
                let _e2659 = phi_26773_;
                let _e2662 = global.member_22[3u];
                phi_26779_ = select(vec3<f32>(1f, 1f, 1f), _e2659, vec3((_e2662 > 0.5f)));
                phi_26778_ = _e2657;
                break;
            }
        }
        let _e2667 = phi_26779_;
        let _e2669 = phi_26778_;
        phi_28057_ = _e2669;
        if (_e2669 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2673 = smoothstep(0f, 0.05f, dot(_e2012, _e2016));
                    let _e2676 = global.member_21[1u];
                    if ((_e2676 < 0.5f) || (_e2673 <= 0f)) {
                        phi_26859_ = 1f;
                        break;
                    }
                    let _e2682 = global.member_24[3u];
                    let _e2683 = i32(_e2682);
                    let _e2684 = global_3;
                    let _e2686 = vec2<i32>(_e2684.xy);
                    let _e2696 = i32(_e2676);
                    let _e2698 = local_50;
                    let _e2702 = local_51;
                    phi_26839_ = 0f;
                    phi_26838_ = 255f;
                    phi_26837_ = 0f;
                    phi_26836_ = -1i;
                    phi_26846_ = (0.1f * _e2702);
                    loop {
                        let _e2705 = phi_26839_;
                        let _e2707 = phi_26838_;
                        let _e2709 = phi_26837_;
                        let _e2711 = phi_26836_;
                        let _e2713 = phi_26846_;
                        local_53 = _e2709;
                        local_54 = _e2709;
                        local_55 = _e2705;
                        local_56 = _e2707;
                        if (_e2711 <= 1i) {
                            phi_26854_ = _e2709;
                            phi_26850_ = _e2705;
                            phi_26845_ = _e2713;
                            phi_26841_ = -1i;
                            phi_29041_ = _e2707;
                            loop {
                                let _e2716 = phi_26854_;
                                let _e2718 = phi_26850_;
                                let _e2720 = phi_26845_;
                                let _e2722 = phi_26841_;
                                let _e2724 = phi_29041_;
                                local_83 = _e2718;
                                local_84 = _e2724;
                                local_85 = _e2716;
                                local_86 = _e2720;
                                if (_e2722 <= 1i) {
                                    let _e2727 = ((_e2686 >> bitcast<vec2<u32>>(vec2(_e2683))) + vec2<i32>(_e2722, _e2711));
                                    let _e2729 = (_e2727.x < 0i);
                                    phi_10534_ = _e2729;
                                    if !(_e2729) {
                                        phi_10534_ = (_e2727.y < 0i);
                                    }
                                    let _e2734 = phi_10534_;
                                    phi_10542_ = _e2734;
                                    if !(_e2734) {
                                        phi_10542_ = (_e2727.x >= _e2696);
                                    }
                                    let _e2738 = phi_10542_;
                                    if _e2738 {
                                        phi_29053_ = _e2716;
                                        phi_29052_ = _e2718;
                                        phi_29050_ = _e2720;
                                        phi_29042_ = _e2724;
                                        continue;
                                    }
                                    let _e2743 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2686) / vec2(f32((1i << bitcast<u32>(_e2683))))) - vec2<f32>(_e2727)))), vec2<f32>(0f, 0f));
                                    let _e2746 = (_e2743.x * _e2743.y);
                                    let _e2752 = global_4.member[((_e2727.y * _e2696) + _e2727.x)];
                                    let _e2756 = local_52;
                                    let _e2758 = abs((bitcast<f32>((_e2752 & 4294967040u)) - _e2756));
                                    let _e2759 = (_e2758 < _e2720);
                                    phi_29045_ = _e2724;
                                    if _e2759 {
                                        phi_29045_ = f32((_e2752 & 255u));
                                    }
                                    let _e2763 = phi_29045_;
                                    let _e2764 = select(_e2720, _e2758, _e2759);
                                    if ((_e2746 <= 0f) || (_e2758 > ((0.005f * _e2698) + 0.001f))) {
                                        phi_29053_ = _e2716;
                                        phi_29052_ = _e2718;
                                        phi_29050_ = _e2764;
                                        phi_29042_ = _e2763;
                                        continue;
                                    }
                                    phi_29053_ = (_e2716 + _e2746);
                                    phi_29052_ = (_e2718 + (_e2746 * f32((_e2752 & 255u))));
                                    phi_29050_ = _e2764;
                                    phi_29042_ = _e2763;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2774 = phi_29053_;
                                    let _e2776 = phi_29052_;
                                    let _e2778 = phi_29050_;
                                    let _e2780 = phi_29042_;
                                    phi_26854_ = _e2774;
                                    phi_26850_ = _e2776;
                                    phi_26845_ = _e2778;
                                    phi_26841_ = (_e2722 + 1i);
                                    phi_29041_ = _e2780;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9867 = local_83;
                            phi_26839_ = _e9867;
                            let _e9870 = local_84;
                            phi_26838_ = _e9870;
                            let _e9873 = local_85;
                            phi_26837_ = _e9873;
                            phi_26836_ = (_e2711 + 1i);
                            let _e9877 = local_86;
                            phi_26846_ = _e9877;
                        }
                    }
                    let _e2784 = local_53;
                    if (_e2784 > 0f) {
                        let _e2787 = local_54;
                        let _e2790 = local_55;
                        phi_26840_ = (_e2790 / (255f * _e2787));
                    } else {
                        let _e2793 = local_56;
                        phi_26840_ = (_e2793 * 0.003921569f);
                    }
                    let _e2796 = phi_26840_;
                    phi_26859_ = mix(1f, _e2796, _e2673);
                    break;
                }
            }
            let _e2799 = phi_26859_;
            phi_28057_ = (_e2669 * _e2799);
        }
        let _e2802 = phi_28057_;
        phi_28056_ = _e2802;
        phi_27701_ = (_e1991 * _e2667);
    }
    let _e2805 = phi_28056_;
    let _e2807 = phi_27701_;
    let _e2809 = global.member_5;
    let _e2813 = global.member_4[3u];
    let _e2814 = (_e2809.xyz * _e2813);
    let _e2815 = (_e961 > 0.5f);
    if _e2815 {
        phi_27358_ = 1f;
    } else {
        let _e2818 = global_14.member_4[3u];
        if _e357 {
            phi_27229_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e507.x > 0f) {
                let _e2823 = textureSampleGrad(global_26, global_11, _e505, _e503.xy, _e503.zw);
                phi_27229_ = (_e2823 * _e507.x);
            }
            let _e2826 = phi_27229_;
            phi_27355_ = _e2826;
            if (_e507.y > 0f) {
                let _e2831 = textureSampleGrad(global_26, global_11, _e501, _e499.xy, _e499.zw);
                phi_27355_ = (_e2826 + (_e2831 * _e507.y));
            }
            let _e2835 = phi_27355_;
            phi_27356_ = _e2835;
            if (_e507.z > 0f) {
                let _e2840 = textureSampleGrad(global_26, global_11, _e497, _e495.xy, _e495.zw);
                phi_27356_ = (_e2835 + (_e2840 * _e507.z));
            }
            let _e2844 = phi_27356_;
            phi_27357_ = _e2844;
        } else {
            let _e2845 = textureSample(global_26, global_11, _e353);
            phi_27357_ = _e2845;
        }
        let _e2847 = phi_27357_;
        phi_27358_ = (1f + (_e2818 * (_e2847.x - 1f)));
    }
    let _e2853 = phi_27358_;
    phi_27476_ = _e2853;
    if _e962 {
        let _e2856 = global_14.member_4[3u];
        if _e357 {
            phi_27383_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e507.x > 0f) {
                let _e2861 = textureSampleGrad(global_32, global_11, _e505, _e503.xy, _e503.zw);
                phi_27383_ = (_e2861 * _e507.x);
            }
            let _e2864 = phi_27383_;
            phi_27395_ = _e2864;
            if (_e507.y > 0f) {
                let _e2869 = textureSampleGrad(global_32, global_11, _e501, _e499.xy, _e499.zw);
                phi_27395_ = (_e2864 + (_e2869 * _e507.y));
            }
            let _e2873 = phi_27395_;
            phi_27396_ = _e2873;
            if (_e507.z > 0f) {
                let _e2878 = textureSampleGrad(global_32, global_11, _e497, _e495.xy, _e495.zw);
                phi_27396_ = (_e2873 + (_e2878 * _e507.z));
            }
            let _e2882 = phi_27396_;
            phi_27397_ = _e2882;
        } else {
            let _e2883 = textureSample(global_32, global_11, _e353);
            phi_27397_ = _e2883;
        }
        let _e2885 = phi_27397_;
        phi_27476_ = ((1f + (_e2856 * (_e2885.x - 1f))) * _e1005.w);
    }
    let _e2893 = phi_27476_;
    let _e2895 = global_15[3u];
    let _e2896 = abs(_e2895);
    phi_28160_ = _e2893;
    if (_e2896 > 0f) {
        phi_28160_ = (_e2893 * min(_e2896, 1f));
    }
    let _e2901 = phi_28160_;
    if !(_e1997) {
        let _e2904 = (_e2807 * mix(1f, 0.55f, _e1989));
        let _e2905 = dot(_e2012, _e2016);
        let _e2912 = global_14.member_1[3u];
        let _e2916 = global_14.member_1[2u];
        let _e2923 = global.member_29[0u];
        let _e2924 = (_e2923 > 0.5f);
        if _e2924 {
            let _e2926 = global.member_29;
            let _e2933 = ((_e2926.z * _e2012.x) - (_e2926.w * _e2012.z));
            let _e2937 = ((_e2926.w * _e2012.x) + (_e2926.z * _e2012.z));
            let _e2941 = (1.092548f * _e2933);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e2012.y), (0.488603f * _e2937), (0.488603f * _e2933), (_e2941 * _e2012.y), ((1.092548f * _e2012.y) * _e2937), (0.315392f * (((3f * _e2937) * _e2937) - 1f)), (_e2941 * _e2937), (0.546274f * ((_e2933 * _e2933) - (_e2012.y * _e2012.y))));
            phi_28717_ = vec3<f32>(0f, 0f, 0f);
            phi_28716_ = 0i;
            loop {
                let _e2956 = phi_28717_;
                let _e2958 = phi_28716_;
                local_57 = _e2956;
                if (_e2958 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2962 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e2958, 0i)), 0i);
                    let _e2965 = local_21[_e2958];
                    phi_28717_ = (_e2956 + (_e2962.xyz * _e2965));
                    phi_28716_ = (_e2958 + 1i);
                }
            }
            let _e2970 = local_57;
            let _e2974 = global.member_29[1u];
            phi_28718_ = (max(_e2970, vec3<f32>(0f, 0f, 0f)) * _e2974);
        } else {
            let _e2977 = global.member_9;
            let _e2980 = global.member_8;
            let _e2989 = global.member_8[3u];
            phi_28718_ = (mix(_e2977.xyz, _e2980.xyz, vec3(((_e2012.y * 0.5f) + 0.5f))) * _e2989);
        }
        let _e2992 = phi_28718_;
        let _e2998 = ((_e2904 * ((_e2992 * _e2901) + ((_e2814 * max(_e2905, 0f)) * _e2805))) + ((_e2814 * ((pow(max(dot(_e2012, _e2024), 0f), _e2912) * _e2916) * step(0f, _e2905))) * _e2805));
        let _e3001 = global.member_34[1u];
        phi_28745_ = _e2998;
        if (_e3001 > 0.5f) {
            if _e2924 {
                let _e3004 = global.member_29;
                let _e3011 = ((_e3004.z * _e2012.x) - (_e3004.w * _e2012.z));
                let _e3015 = ((_e3004.w * _e2012.x) + (_e3004.z * _e2012.z));
                let _e3019 = (1.092548f * _e3011);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2012.y), (0.488603f * _e3015), (0.488603f * _e3011), (_e3019 * _e2012.y), ((1.092548f * _e2012.y) * _e3015), (0.315392f * (((3f * _e3015) * _e3015) - 1f)), (_e3019 * _e3015), (0.546274f * ((_e3011 * _e3011) - (_e2012.y * _e2012.y))));
                phi_28728_ = vec3<f32>(0f, 0f, 0f);
                phi_28727_ = 0i;
                loop {
                    let _e3034 = phi_28728_;
                    let _e3036 = phi_28727_;
                    local_58 = _e3034;
                    if (_e3036 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3040 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e3036, 0i)), 0i);
                        let _e3043 = local_20[_e3036];
                        phi_28728_ = (_e3034 + (_e3040.xyz * _e3043));
                        phi_28727_ = (_e3036 + 1i);
                    }
                }
                let _e3048 = local_58;
                let _e3052 = global.member_29[1u];
                phi_28729_ = (max(_e3048, vec3<f32>(0f, 0f, 0f)) * _e3052);
            } else {
                let _e3055 = global.member_9;
                let _e3058 = global.member_8;
                let _e3067 = global.member_8[3u];
                phi_28729_ = (mix(_e3055.xyz, _e3058.xyz, vec3(((_e2012.y * 0.5f) + 0.5f))) * _e3067);
            }
            let _e3070 = phi_28729_;
            let _e3074 = global.member_34[0u];
            phi_28735_ = _e3070;
            phi_28734_ = 0i;
            loop {
                let _e3077 = phi_28735_;
                let _e3079 = phi_28734_;
                local_59 = _e3077;
                if (_e3079 < i32(_e3001)) {
                    let _e3082 = (8i * (i32(_e3074) + _e3079));
                    let _e3086 = global_5.member[(_e3082 + 3i)];
                    let _e3087 = bitcast<vec4<f32>>(_e3086);
                    let _e3090 = global_5.member[_e3082];
                    let _e3091 = bitcast<vec4<f32>>(_e3090);
                    let _e3095 = global_5.member[(_e3082 + 1i)];
                    let _e3096 = bitcast<vec4<f32>>(_e3095);
                    let _e3100 = global_5.member[(_e3082 + 2i)];
                    let _e3101 = bitcast<vec4<f32>>(_e3100);
                    let _e3102 = _e3091.xyz;
                    let _e3106 = _e3096.xyz;
                    let _e3110 = _e3101.xyz;
                    let _e3114 = vec3<f32>((dot(_e3102, _e2020) + _e3091.w), (dot(_e3106, _e2020) + _e3096.w), (dot(_e3110, _e2020) + _e3101.w));
                    let _e3115 = _e3087.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3119 = (_e3115 - abs(_e3114));
                            let _e3124 = min(_e3119.x, min(_e3119.y, _e3119.z));
                            if (_e3124 <= 0f) {
                                phi_29034_ = 0f;
                                break;
                            }
                            if (_e3087.w <= 0f) {
                                phi_29034_ = 1f;
                                break;
                            }
                            let _e3128 = min((_e3124 / _e3087.w), 1f);
                            phi_29034_ = ((_e3128 * _e3128) * (3f - (2f * _e3128)));
                            break;
                        }
                    }
                    let _e3134 = phi_29034_;
                    if (_e3134 <= 0f) {
                        phi_29084_ = _e3077;
                        continue;
                    }
                    let _e3139 = global_5.member[(_e3082 + 4i)];
                    let _e3141 = bitcast<vec4<f32>>(_e3139).xyz;
                    let _e3145 = global_5.member[(_e3082 + 5i)];
                    let _e3146 = bitcast<vec4<f32>>(_e3145);
                    let _e3151 = global_5.member[(_e3082 + 6i)][0u];
                    let _e3152 = bitcast<i32>(_e3151);
                    let _e3153 = dot(_e3102, _e2012);
                    let _e3154 = dot(_e3106, _e2012);
                    let _e3155 = dot(_e3110, _e2012);
                    let _e3156 = vec3<f32>(_e3153, _e3154, _e3155);
                    let _e3162 = ((_e2020 + (_e2012 * _e3146.x)) + (_e2022 * _e3146.y));
                    let _e3177 = clamp(((((vec3<f32>((dot(_e3102, _e3162) + _e3091.w), (dot(_e3106, _e3162) + _e3096.w), (dot(_e3110, _e3162) + _e3101.w)) + _e3115) / max((_e3115 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3141) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3141 - vec3<f32>(1f, 1f, 1f)));
                    let _e3178 = vec3<i32>(_e3141);
                    let _e3182 = min(vec3<i32>(_e3177), max((_e3178 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3184 = (_e3177 - vec3<f32>(_e3182));
                    let _e3185 = (0.488603f * _e3154);
                    let _e3186 = (0.488603f * _e3155);
                    let _e3187 = (0.488603f * _e3153);
                    let _e3188 = (1.092548f * _e3153);
                    let _e3189 = (_e3188 * _e3154);
                    let _e3191 = ((1.092548f * _e3154) * _e3155);
                    let _e3195 = (0.315392f * (((3f * _e3155) * _e3155) - 1f));
                    let _e3196 = (_e3188 * _e3155);
                    let _e3200 = (0.546274f * ((_e3153 * _e3153) - (_e3154 * _e3154)));
                    let _e3201 = (_e3178 - vec3<i32>(1i, 1i, 1i));
                    let _e3202 = min(_e3182, _e3201);
                    let _e3213 = (_e3152 + ((_e3202.x + (_e3178.x * (_e3202.y + (_e3178.y * _e3202.z)))) * 4i));
                    let _e3214 = (vec3<f32>(1f, 1f, 1f) - _e3184);
                    let _e3221 = ((((((vec3<f32>(_e3202) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3141) * _e3115) * 2f) - _e3115) - _e3114);
                    let _e3227 = (dot((_e3221 * inverseSqrt(max(dot(_e3221, _e3221), 0.0000000001f))), _e3156) + 1f);
                    let _e3230 = (_e3214.x * _e3214.y);
                    let _e3237 = (_e3213 + 3i);
                    let _e3241 = global_5.member[_e3237][1u];
                    let _e3246 = (((_e3230 * _e3214.z) * ((0.25f * (_e3227 * _e3227)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3241).y > 0.5f)));
                    let _e3249 = global_5.member[_e3213];
                    let _e3253 = global_5.member[(_e3213 + 1i)];
                    let _e3257 = global_5.member[(_e3213 + 2i)];
                    let _e3260 = global_5.member[_e3237];
                    let _e3262 = unpack2x16float(_e3249.x);
                    let _e3264 = unpack2x16float(_e3249.y);
                    let _e3266 = unpack2x16float(_e3249.z);
                    let _e3268 = unpack2x16float(_e3249.w);
                    let _e3270 = unpack2x16float(_e3253.x);
                    let _e3272 = unpack2x16float(_e3253.y);
                    let _e3274 = unpack2x16float(_e3253.z);
                    let _e3276 = unpack2x16float(_e3253.w);
                    let _e3278 = unpack2x16float(_e3257.x);
                    let _e3280 = unpack2x16float(_e3257.y);
                    let _e3282 = unpack2x16float(_e3257.z);
                    let _e3284 = unpack2x16float(_e3257.w);
                    let _e3286 = unpack2x16float(_e3260.x);
                    let _e3342 = ((((((((((vec3<f32>(_e3262.x, _e3262.y, _e3264.x) * 0.282095f) + (vec3<f32>(_e3264.y, _e3266.x, _e3266.y) * _e3185)) + (vec3<f32>(_e3268.x, _e3268.y, _e3270.x) * _e3186)) + (vec3<f32>(_e3270.y, _e3272.x, _e3272.y) * _e3187)) + (vec3<f32>(_e3274.x, _e3274.y, _e3276.x) * _e3189)) + (vec3<f32>(_e3276.y, _e3278.x, _e3278.y) * _e3191)) + (vec3<f32>(_e3280.x, _e3280.y, _e3282.x) * _e3195)) + (vec3<f32>(_e3282.y, _e3284.x, _e3284.y) * _e3196)) + (vec3<f32>(_e3286.x, _e3286.y, unpack2x16float(_e3260.y).x) * _e3200)) * _e3246);
                    let _e3348 = min((_e3182 + vec3<i32>(1i, 0i, 0i)), _e3201);
                    let _e3357 = (_e3152 + ((_e3348.x + (_e3178.x * (_e3348.y + (_e3178.y * _e3348.z)))) * 4i));
                    let _e3364 = ((((((vec3<f32>(_e3348) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3141) * _e3115) * 2f) - _e3115) - _e3114);
                    let _e3370 = (dot((_e3364 * inverseSqrt(max(dot(_e3364, _e3364), 0.0000000001f))), _e3156) + 1f);
                    let _e3372 = (_e3184.x * _e3214.y);
                    let _e3378 = (_e3357 + 3i);
                    let _e3382 = global_5.member[_e3378][1u];
                    let _e3387 = (((_e3372 * _e3214.z) * ((0.25f * (_e3370 * _e3370)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3382).y > 0.5f)));
                    let _e3390 = global_5.member[_e3357];
                    let _e3394 = global_5.member[(_e3357 + 1i)];
                    let _e3398 = global_5.member[(_e3357 + 2i)];
                    let _e3401 = global_5.member[_e3378];
                    let _e3403 = unpack2x16float(_e3390.x);
                    let _e3405 = unpack2x16float(_e3390.y);
                    let _e3407 = unpack2x16float(_e3390.z);
                    let _e3409 = unpack2x16float(_e3390.w);
                    let _e3411 = unpack2x16float(_e3394.x);
                    let _e3413 = unpack2x16float(_e3394.y);
                    let _e3415 = unpack2x16float(_e3394.z);
                    let _e3417 = unpack2x16float(_e3394.w);
                    let _e3419 = unpack2x16float(_e3398.x);
                    let _e3421 = unpack2x16float(_e3398.y);
                    let _e3423 = unpack2x16float(_e3398.z);
                    let _e3425 = unpack2x16float(_e3398.w);
                    let _e3427 = unpack2x16float(_e3401.x);
                    let _e3483 = ((((((((((vec3<f32>(_e3403.x, _e3403.y, _e3405.x) * 0.282095f) + (vec3<f32>(_e3405.y, _e3407.x, _e3407.y) * _e3185)) + (vec3<f32>(_e3409.x, _e3409.y, _e3411.x) * _e3186)) + (vec3<f32>(_e3411.y, _e3413.x, _e3413.y) * _e3187)) + (vec3<f32>(_e3415.x, _e3415.y, _e3417.x) * _e3189)) + (vec3<f32>(_e3417.y, _e3419.x, _e3419.y) * _e3191)) + (vec3<f32>(_e3421.x, _e3421.y, _e3423.x) * _e3195)) + (vec3<f32>(_e3423.y, _e3425.x, _e3425.y) * _e3196)) + (vec3<f32>(_e3427.x, _e3427.y, unpack2x16float(_e3401.y).x) * _e3200)) * _e3387);
                    let _e3490 = min((_e3182 + vec3<i32>(0i, 1i, 0i)), _e3201);
                    let _e3499 = (_e3152 + ((_e3490.x + (_e3178.x * (_e3490.y + (_e3178.y * _e3490.z)))) * 4i));
                    let _e3506 = ((((((vec3<f32>(_e3490) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3141) * _e3115) * 2f) - _e3115) - _e3114);
                    let _e3512 = (dot((_e3506 * inverseSqrt(max(dot(_e3506, _e3506), 0.0000000001f))), _e3156) + 1f);
                    let _e3514 = (_e3214.x * _e3184.y);
                    let _e3520 = (_e3499 + 3i);
                    let _e3524 = global_5.member[_e3520][1u];
                    let _e3529 = (((_e3514 * _e3214.z) * ((0.25f * (_e3512 * _e3512)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3524).y > 0.5f)));
                    let _e3532 = global_5.member[_e3499];
                    let _e3536 = global_5.member[(_e3499 + 1i)];
                    let _e3540 = global_5.member[(_e3499 + 2i)];
                    let _e3543 = global_5.member[_e3520];
                    let _e3545 = unpack2x16float(_e3532.x);
                    let _e3547 = unpack2x16float(_e3532.y);
                    let _e3549 = unpack2x16float(_e3532.z);
                    let _e3551 = unpack2x16float(_e3532.w);
                    let _e3553 = unpack2x16float(_e3536.x);
                    let _e3555 = unpack2x16float(_e3536.y);
                    let _e3557 = unpack2x16float(_e3536.z);
                    let _e3559 = unpack2x16float(_e3536.w);
                    let _e3561 = unpack2x16float(_e3540.x);
                    let _e3563 = unpack2x16float(_e3540.y);
                    let _e3565 = unpack2x16float(_e3540.z);
                    let _e3567 = unpack2x16float(_e3540.w);
                    let _e3569 = unpack2x16float(_e3543.x);
                    let _e3625 = ((((((((((vec3<f32>(_e3545.x, _e3545.y, _e3547.x) * 0.282095f) + (vec3<f32>(_e3547.y, _e3549.x, _e3549.y) * _e3185)) + (vec3<f32>(_e3551.x, _e3551.y, _e3553.x) * _e3186)) + (vec3<f32>(_e3553.y, _e3555.x, _e3555.y) * _e3187)) + (vec3<f32>(_e3557.x, _e3557.y, _e3559.x) * _e3189)) + (vec3<f32>(_e3559.y, _e3561.x, _e3561.y) * _e3191)) + (vec3<f32>(_e3563.x, _e3563.y, _e3565.x) * _e3195)) + (vec3<f32>(_e3565.y, _e3567.x, _e3567.y) * _e3196)) + (vec3<f32>(_e3569.x, _e3569.y, unpack2x16float(_e3543.y).x) * _e3200)) * _e3529);
                    let _e3632 = min((_e3182 + vec3<i32>(1i, 1i, 0i)), _e3201);
                    let _e3641 = (_e3152 + ((_e3632.x + (_e3178.x * (_e3632.y + (_e3178.y * _e3632.z)))) * 4i));
                    let _e3648 = ((((((vec3<f32>(_e3632) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3141) * _e3115) * 2f) - _e3115) - _e3114);
                    let _e3654 = (dot((_e3648 * inverseSqrt(max(dot(_e3648, _e3648), 0.0000000001f))), _e3156) + 1f);
                    let _e3655 = (_e3184.x * _e3184.y);
                    let _e3661 = (_e3641 + 3i);
                    let _e3665 = global_5.member[_e3661][1u];
                    let _e3670 = (((_e3655 * _e3214.z) * ((0.25f * (_e3654 * _e3654)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3665).y > 0.5f)));
                    let _e3673 = global_5.member[_e3641];
                    let _e3677 = global_5.member[(_e3641 + 1i)];
                    let _e3681 = global_5.member[(_e3641 + 2i)];
                    let _e3684 = global_5.member[_e3661];
                    let _e3686 = unpack2x16float(_e3673.x);
                    let _e3688 = unpack2x16float(_e3673.y);
                    let _e3690 = unpack2x16float(_e3673.z);
                    let _e3692 = unpack2x16float(_e3673.w);
                    let _e3694 = unpack2x16float(_e3677.x);
                    let _e3696 = unpack2x16float(_e3677.y);
                    let _e3698 = unpack2x16float(_e3677.z);
                    let _e3700 = unpack2x16float(_e3677.w);
                    let _e3702 = unpack2x16float(_e3681.x);
                    let _e3704 = unpack2x16float(_e3681.y);
                    let _e3706 = unpack2x16float(_e3681.z);
                    let _e3708 = unpack2x16float(_e3681.w);
                    let _e3710 = unpack2x16float(_e3684.x);
                    let _e3766 = ((((((((((vec3<f32>(_e3686.x, _e3686.y, _e3688.x) * 0.282095f) + (vec3<f32>(_e3688.y, _e3690.x, _e3690.y) * _e3185)) + (vec3<f32>(_e3692.x, _e3692.y, _e3694.x) * _e3186)) + (vec3<f32>(_e3694.y, _e3696.x, _e3696.y) * _e3187)) + (vec3<f32>(_e3698.x, _e3698.y, _e3700.x) * _e3189)) + (vec3<f32>(_e3700.y, _e3702.x, _e3702.y) * _e3191)) + (vec3<f32>(_e3704.x, _e3704.y, _e3706.x) * _e3195)) + (vec3<f32>(_e3706.y, _e3708.x, _e3708.y) * _e3196)) + (vec3<f32>(_e3710.x, _e3710.y, unpack2x16float(_e3684.y).x) * _e3200)) * _e3670);
                    let _e3773 = min((_e3182 + vec3<i32>(0i, 0i, 1i)), _e3201);
                    let _e3782 = (_e3152 + ((_e3773.x + (_e3178.x * (_e3773.y + (_e3178.y * _e3773.z)))) * 4i));
                    let _e3789 = ((((((vec3<f32>(_e3773) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3141) * _e3115) * 2f) - _e3115) - _e3114);
                    let _e3795 = (dot((_e3789 * inverseSqrt(max(dot(_e3789, _e3789), 0.0000000001f))), _e3156) + 1f);
                    let _e3802 = (_e3782 + 3i);
                    let _e3806 = global_5.member[_e3802][1u];
                    let _e3811 = (((_e3230 * _e3184.z) * ((0.25f * (_e3795 * _e3795)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3806).y > 0.5f)));
                    let _e3814 = global_5.member[_e3782];
                    let _e3818 = global_5.member[(_e3782 + 1i)];
                    let _e3822 = global_5.member[(_e3782 + 2i)];
                    let _e3825 = global_5.member[_e3802];
                    let _e3827 = unpack2x16float(_e3814.x);
                    let _e3829 = unpack2x16float(_e3814.y);
                    let _e3831 = unpack2x16float(_e3814.z);
                    let _e3833 = unpack2x16float(_e3814.w);
                    let _e3835 = unpack2x16float(_e3818.x);
                    let _e3837 = unpack2x16float(_e3818.y);
                    let _e3839 = unpack2x16float(_e3818.z);
                    let _e3841 = unpack2x16float(_e3818.w);
                    let _e3843 = unpack2x16float(_e3822.x);
                    let _e3845 = unpack2x16float(_e3822.y);
                    let _e3847 = unpack2x16float(_e3822.z);
                    let _e3849 = unpack2x16float(_e3822.w);
                    let _e3851 = unpack2x16float(_e3825.x);
                    let _e3907 = ((((((((((vec3<f32>(_e3827.x, _e3827.y, _e3829.x) * 0.282095f) + (vec3<f32>(_e3829.y, _e3831.x, _e3831.y) * _e3185)) + (vec3<f32>(_e3833.x, _e3833.y, _e3835.x) * _e3186)) + (vec3<f32>(_e3835.y, _e3837.x, _e3837.y) * _e3187)) + (vec3<f32>(_e3839.x, _e3839.y, _e3841.x) * _e3189)) + (vec3<f32>(_e3841.y, _e3843.x, _e3843.y) * _e3191)) + (vec3<f32>(_e3845.x, _e3845.y, _e3847.x) * _e3195)) + (vec3<f32>(_e3847.y, _e3849.x, _e3849.y) * _e3196)) + (vec3<f32>(_e3851.x, _e3851.y, unpack2x16float(_e3825.y).x) * _e3200)) * _e3811);
                    let _e3914 = min((_e3182 + vec3<i32>(1i, 0i, 1i)), _e3201);
                    let _e3923 = (_e3152 + ((_e3914.x + (_e3178.x * (_e3914.y + (_e3178.y * _e3914.z)))) * 4i));
                    let _e3930 = ((((((vec3<f32>(_e3914) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3141) * _e3115) * 2f) - _e3115) - _e3114);
                    let _e3936 = (dot((_e3930 * inverseSqrt(max(dot(_e3930, _e3930), 0.0000000001f))), _e3156) + 1f);
                    let _e3942 = (_e3923 + 3i);
                    let _e3946 = global_5.member[_e3942][1u];
                    let _e3951 = (((_e3372 * _e3184.z) * ((0.25f * (_e3936 * _e3936)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3946).y > 0.5f)));
                    let _e3954 = global_5.member[_e3923];
                    let _e3958 = global_5.member[(_e3923 + 1i)];
                    let _e3962 = global_5.member[(_e3923 + 2i)];
                    let _e3965 = global_5.member[_e3942];
                    let _e3967 = unpack2x16float(_e3954.x);
                    let _e3969 = unpack2x16float(_e3954.y);
                    let _e3971 = unpack2x16float(_e3954.z);
                    let _e3973 = unpack2x16float(_e3954.w);
                    let _e3975 = unpack2x16float(_e3958.x);
                    let _e3977 = unpack2x16float(_e3958.y);
                    let _e3979 = unpack2x16float(_e3958.z);
                    let _e3981 = unpack2x16float(_e3958.w);
                    let _e3983 = unpack2x16float(_e3962.x);
                    let _e3985 = unpack2x16float(_e3962.y);
                    let _e3987 = unpack2x16float(_e3962.z);
                    let _e3989 = unpack2x16float(_e3962.w);
                    let _e3991 = unpack2x16float(_e3965.x);
                    let _e4047 = ((((((((((vec3<f32>(_e3967.x, _e3967.y, _e3969.x) * 0.282095f) + (vec3<f32>(_e3969.y, _e3971.x, _e3971.y) * _e3185)) + (vec3<f32>(_e3973.x, _e3973.y, _e3975.x) * _e3186)) + (vec3<f32>(_e3975.y, _e3977.x, _e3977.y) * _e3187)) + (vec3<f32>(_e3979.x, _e3979.y, _e3981.x) * _e3189)) + (vec3<f32>(_e3981.y, _e3983.x, _e3983.y) * _e3191)) + (vec3<f32>(_e3985.x, _e3985.y, _e3987.x) * _e3195)) + (vec3<f32>(_e3987.y, _e3989.x, _e3989.y) * _e3196)) + (vec3<f32>(_e3991.x, _e3991.y, unpack2x16float(_e3965.y).x) * _e3200)) * _e3951);
                    let _e4054 = min((_e3182 + vec3<i32>(0i, 1i, 1i)), _e3201);
                    let _e4063 = (_e3152 + ((_e4054.x + (_e3178.x * (_e4054.y + (_e3178.y * _e4054.z)))) * 4i));
                    let _e4070 = ((((((vec3<f32>(_e4054) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3141) * _e3115) * 2f) - _e3115) - _e3114);
                    let _e4076 = (dot((_e4070 * inverseSqrt(max(dot(_e4070, _e4070), 0.0000000001f))), _e3156) + 1f);
                    let _e4082 = (_e4063 + 3i);
                    let _e4086 = global_5.member[_e4082][1u];
                    let _e4091 = (((_e3514 * _e3184.z) * ((0.25f * (_e4076 * _e4076)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4086).y > 0.5f)));
                    let _e4094 = global_5.member[_e4063];
                    let _e4098 = global_5.member[(_e4063 + 1i)];
                    let _e4102 = global_5.member[(_e4063 + 2i)];
                    let _e4105 = global_5.member[_e4082];
                    let _e4107 = unpack2x16float(_e4094.x);
                    let _e4109 = unpack2x16float(_e4094.y);
                    let _e4111 = unpack2x16float(_e4094.z);
                    let _e4113 = unpack2x16float(_e4094.w);
                    let _e4115 = unpack2x16float(_e4098.x);
                    let _e4117 = unpack2x16float(_e4098.y);
                    let _e4119 = unpack2x16float(_e4098.z);
                    let _e4121 = unpack2x16float(_e4098.w);
                    let _e4123 = unpack2x16float(_e4102.x);
                    let _e4125 = unpack2x16float(_e4102.y);
                    let _e4127 = unpack2x16float(_e4102.z);
                    let _e4129 = unpack2x16float(_e4102.w);
                    let _e4131 = unpack2x16float(_e4105.x);
                    let _e4187 = ((((((((((vec3<f32>(_e4107.x, _e4107.y, _e4109.x) * 0.282095f) + (vec3<f32>(_e4109.y, _e4111.x, _e4111.y) * _e3185)) + (vec3<f32>(_e4113.x, _e4113.y, _e4115.x) * _e3186)) + (vec3<f32>(_e4115.y, _e4117.x, _e4117.y) * _e3187)) + (vec3<f32>(_e4119.x, _e4119.y, _e4121.x) * _e3189)) + (vec3<f32>(_e4121.y, _e4123.x, _e4123.y) * _e3191)) + (vec3<f32>(_e4125.x, _e4125.y, _e4127.x) * _e3195)) + (vec3<f32>(_e4127.y, _e4129.x, _e4129.y) * _e3196)) + (vec3<f32>(_e4131.x, _e4131.y, unpack2x16float(_e4105.y).x) * _e3200)) * _e4091);
                    let _e4194 = min((_e3182 + vec3<i32>(1i, 1i, 1i)), _e3201);
                    let _e4203 = (_e3152 + ((_e4194.x + (_e3178.x * (_e4194.y + (_e3178.y * _e4194.z)))) * 4i));
                    let _e4210 = ((((((vec3<f32>(_e4194) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3141) * _e3115) * 2f) - _e3115) - _e3114);
                    let _e4216 = (dot((_e4210 * inverseSqrt(max(dot(_e4210, _e4210), 0.0000000001f))), _e3156) + 1f);
                    let _e4222 = (_e4203 + 3i);
                    let _e4226 = global_5.member[_e4222][1u];
                    let _e4231 = (((_e3655 * _e3184.z) * ((0.25f * (_e4216 * _e4216)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4226).y > 0.5f)));
                    let _e4234 = global_5.member[_e4203];
                    let _e4238 = global_5.member[(_e4203 + 1i)];
                    let _e4242 = global_5.member[(_e4203 + 2i)];
                    let _e4245 = global_5.member[_e4222];
                    let _e4247 = unpack2x16float(_e4234.x);
                    let _e4249 = unpack2x16float(_e4234.y);
                    let _e4251 = unpack2x16float(_e4234.z);
                    let _e4253 = unpack2x16float(_e4234.w);
                    let _e4255 = unpack2x16float(_e4238.x);
                    let _e4257 = unpack2x16float(_e4238.y);
                    let _e4259 = unpack2x16float(_e4238.z);
                    let _e4261 = unpack2x16float(_e4238.w);
                    let _e4263 = unpack2x16float(_e4242.x);
                    let _e4265 = unpack2x16float(_e4242.y);
                    let _e4267 = unpack2x16float(_e4242.z);
                    let _e4269 = unpack2x16float(_e4242.w);
                    let _e4271 = unpack2x16float(_e4245.x);
                    let _e4327 = ((((((((((vec3<f32>(_e4247.x, _e4247.y, _e4249.x) * 0.282095f) + (vec3<f32>(_e4249.y, _e4251.x, _e4251.y) * _e3185)) + (vec3<f32>(_e4253.x, _e4253.y, _e4255.x) * _e3186)) + (vec3<f32>(_e4255.y, _e4257.x, _e4257.y) * _e3187)) + (vec3<f32>(_e4259.x, _e4259.y, _e4261.x) * _e3189)) + (vec3<f32>(_e4261.y, _e4263.x, _e4263.y) * _e3191)) + (vec3<f32>(_e4265.x, _e4265.y, _e4267.x) * _e3195)) + (vec3<f32>(_e4267.y, _e4269.x, _e4269.y) * _e3196)) + (vec3<f32>(_e4271.x, _e4271.y, unpack2x16float(_e4245.y).x) * _e3200)) * _e4231);
                    let _e4332 = (((((((vec4<f32>(_e3342.x, _e3342.y, _e3342.z, _e3246) + vec4<f32>(_e3483.x, _e3483.y, _e3483.z, _e3387)) + vec4<f32>(_e3625.x, _e3625.y, _e3625.z, _e3529)) + vec4<f32>(_e3766.x, _e3766.y, _e3766.z, _e3670)) + vec4<f32>(_e3907.x, _e3907.y, _e3907.z, _e3811)) + vec4<f32>(_e4047.x, _e4047.y, _e4047.z, _e3951)) + vec4<f32>(_e4187.x, _e4187.y, _e4187.z, _e4091)) + vec4<f32>(_e4327.x, _e4327.y, _e4327.z, _e4231));
                    phi_29085_ = _e3077;
                    if (_e4332.w > 0.00001f) {
                        phi_29085_ = mix(_e3077, ((max(_e4332.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4332.w)) * _e3146.z), vec3(_e3134));
                    }
                    let _e4344 = phi_29085_;
                    phi_29084_ = _e4344;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4346 = phi_29084_;
                    phi_28735_ = _e4346;
                    phi_28734_ = (_e3079 + 1i);
                }
            }
            let _e4349 = local_59;
            phi_28745_ = (_e2998 + ((_e2904 * (_e4349 - _e3070)) * _e2901));
        }
        let _e4355 = phi_28745_;
        let _e4358 = global.member_13[3u];
        phi_28744_ = _e4355;
        if (_e4358 > 0.5f) {
            let _e4361 = global.member_11;
            let _e4366 = global.member_11[3u];
            let _e4368 = global_3;
            let _e4369 = _e4368.xy;
            let _e4371 = global.member_12;
            let _e4376 = global.member_13;
            let _e4379 = clamp(floor((_e4369 * _e4371.xy)), vec2<f32>(0f, 0f), (_e4376.xy - vec2<f32>(1f, 1f)));
            let _e4384 = global.member_12[2u];
            let _e4388 = global.member_12[3u];
            let _e4393 = global.member_13[2u];
            let _e4398 = global.member_13[1u];
            let _e4404 = global.member_13[0u];
            let _e4408 = u32(((((clamp(floor(((log2(max((dot(_e4361.xyz, _e2020) + _e4366), 0.000001f)) * _e4384) + _e4388)), 0f, (_e4393 - 1f)) * _e4398) + _e4379.y) * _e4404) + _e4379.x));
            let _e4415 = global_24.member[(_e4408 >> bitcast<u32>(2i))][(_e4408 & 3u)];
            let _e4416 = (_e4415 & 65535u);
            phi_28746_ = _e4355;
            phi_28742_ = _e4416;
            loop {
                let _e4420 = phi_28746_;
                let _e4422 = phi_28742_;
                local_90 = _e4420;
                if (_e4422 < (_e4416 + (_e4415 >> bitcast<u32>(16i)))) {
                    let _e4425 = (_e4422 / 3u);
                    let _e4432 = global_25.member[(_e4425 >> bitcast<u32>(2i))][(_e4425 & 3u)];
                    let _e4438 = ((_e4432 >> bitcast<u32>(((_e4422 - (_e4425 * 3u)) * 10u))) & 1023u);
                    let _e4441 = global_21.member[_e4438];
                    let _e4443 = (_e4441.xyz - _e2020);
                    let _e4444 = dot(_e4443, _e4443);
                    let _e4446 = (_e4444 * _e4441.w);
                    let _e4449 = clamp((1f - (_e4446 * _e4446)), 0f, 1f);
                    let _e4452 = (_e4443 * inverseSqrt(max(_e4444, 0.00000001f)));
                    let _e4455 = global_22.member[_e4438];
                    let _e4458 = global_23.member[_e4438];
                    let _e4466 = clamp(((dot(-(_e4452), _e4458.xyz) * _e4455.w) + _e4458.w), 0f, 1f);
                    let _e4473 = (_e4455.xyz * ((((_e4449 * _e4449) * _e4466) * _e4466) / max(_e4444, 0.0001f)));
                    phi_28991_ = _e4473;
                    if _e2030 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4477 = global.member_21[2u];
                                let _e4478 = u32(_e4477);
                                if (_e4438 < _e4478) {
                                    let _e4482 = global.member_26[_e4438];
                                    let _e4485 = global.member_15[_e4438];
                                    let _e4494 = (_e4482.z * max((_e4485 * vec4<f32>(_e2020.x, _e2020.y, _e2020.z, 1f)).w, 0f));
                                    let _e4497 = global.member_25[0u];
                                    let _e4503 = global.member_25[1u];
                                    let _e4506 = ((_e2020 + (_e2027 * (_e4494 * _e4497))) + (_e4452 * (_e4494 * _e4503)));
                                    let _e4511 = (_e4485 * vec4<f32>(_e4506.x, _e4506.y, _e4506.z, 1f));
                                    if (_e4511.w <= 0f) {
                                        phi_28928_ = 1f;
                                        break;
                                    }
                                    let _e4516 = (_e4511.xyz / vec3(_e4511.w));
                                    let _e4518 = (_e4516.x < 0f);
                                    phi_14061_ = _e4518;
                                    if !(_e4518) {
                                        phi_14061_ = (_e4516.x > 1f);
                                    }
                                    let _e4522 = phi_14061_;
                                    phi_14068_ = _e4522;
                                    if !(_e4522) {
                                        phi_14068_ = (_e4516.y < 0f);
                                    }
                                    let _e4527 = phi_14068_;
                                    phi_14075_ = _e4527;
                                    if !(_e4527) {
                                        phi_14075_ = (_e4516.y > 1f);
                                    }
                                    let _e4532 = phi_14075_;
                                    phi_14082_ = _e4532;
                                    if !(_e4532) {
                                        phi_14082_ = (_e4516.z > 1f);
                                    }
                                    let _e4537 = phi_14082_;
                                    if _e4537 {
                                        phi_28928_ = 1f;
                                        break;
                                    }
                                    let _e4540 = _e4482.xy;
                                    let _e4542 = global.member_23;
                                    let _e4543 = _e4542.zw;
                                    let _e4546 = global.member_25[3u];
                                    let _e4548 = (_e4540 + (_e4516.xy * _e4543));
                                    let _e4550 = global.member_22;
                                    let _e4551 = _e4550.xy;
                                    let _e4552 = (_e4551 * 0.5f);
                                    let _e4553 = (_e4540 + _e4552);
                                    let _e4555 = ((_e4540 + _e4543) - _e4552);
                                    let _e4560 = vec4<f32>(_e4553.x, _e4553.y, _e4555.x, _e4555.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4564 = global.member_25[2u];
                                            let _e4565 = i32(_e4564);
                                            if (_e4565 > 0i) {
                                                let _e4570 = global.member_10[3u];
                                                let _e4578 = (fract((52.982918f * fract(dot((_e4369 + vec2((5.588238f * _e4570))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_28927_ = vec2<f32>(cos(_e4578), sin(_e4578));
                                                phi_28925_ = 0f;
                                                phi_28924_ = 0f;
                                                phi_28923_ = 0i;
                                                loop {
                                                    let _e4585 = phi_28927_;
                                                    let _e4587 = phi_28925_;
                                                    let _e4589 = phi_28924_;
                                                    let _e4591 = phi_28923_;
                                                    local_60 = _e4589;
                                                    local_61 = _e4587;
                                                    if (_e4591 < _e4565) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4595 = ((f32(_e4591) + 0.5f) * (1f / f32(_e4565)));
                                                        let _e4599 = (1f - (0.5f * _e4595));
                                                        let _e4604 = clamp((_e4548 + ((_e4585 * sqrt(_e4595)) * (_e4551 * _e4546))), _e4560.xy, _e4560.zw);
                                                        let _e4609 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4604.x, _e4604.y, _e4516.z).xy, _e4516.z);
                                                        phi_28927_ = vec2<f32>(((_e4585.x * -0.7373688f) - (_e4585.y * 0.6754903f)), ((_e4585.x * 0.6754903f) + (_e4585.y * -0.7373688f)));
                                                        phi_28925_ = (_e4587 + _e4599);
                                                        phi_28924_ = (_e4589 + (_e4599 * _e4609));
                                                        phi_28923_ = (_e4591 + 1i);
                                                    }
                                                }
                                                let _e4624 = local_60;
                                                let _e4626 = local_61;
                                                phi_28926_ = (_e4624 / _e4626);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4631 = global.member_22[2u];
                                                    let _e4632 = i32(_e4631);
                                                    if (_e4632 <= 0i) {
                                                        let _e4636 = clamp(_e4548, _e4560.xy, _e4560.zw);
                                                        let _e4641 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4636.x, _e4636.y, _e4516.z).xy, _e4516.z);
                                                        phi_28922_ = _e4641;
                                                        break;
                                                    }
                                                    let _e4643 = ((_e4548 / _e4551) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4644 = floor(_e4643);
                                                    let _e4645 = (_e4643 - _e4644);
                                                    let _e4647 = (_e4632 == 1i);
                                                    if _e4647 {
                                                        let _e4648 = (_e4645 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4648);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4648);
                                                        let _e4654 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4645) / _e4654) - vec2<f32>(1f, 1f));
                                                        let _e4658 = local_16[1i];
                                                        local_17[1i] = ((_e4645 / _e4658) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4662 = (_e4645 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4662);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4662);
                                                        let _e4670 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4645 * 2f)) / _e4670) - vec2<f32>(2f, 2f));
                                                        let _e4675 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4645) / _e4675);
                                                        let _e4678 = local_16[2i];
                                                        local_17[2i] = ((_e4645 / _e4678) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4683 = select(3i, 2i, _e4647);
                                                    phi_28915_ = 0f;
                                                    phi_28912_ = 0i;
                                                    loop {
                                                        let _e4685 = phi_28915_;
                                                        let _e4687 = phi_28912_;
                                                        local_62 = _e4685;
                                                        if (_e4687 < _e4683) {
                                                            phi_28921_ = _e4685;
                                                            phi_28918_ = 0i;
                                                            loop {
                                                                let _e4690 = phi_28921_;
                                                                let _e4692 = phi_28918_;
                                                                local_88 = _e4690;
                                                                if (_e4692 < _e4683) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4696 = local_17[_e4692][0u];
                                                                    let _e4699 = local_17[_e4687][1u];
                                                                    let _e4705 = clamp((_e4551 * ((_e4644 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4696, _e4699))), _e4560.xy, _e4560.zw);
                                                                    let _e4708 = local_16[_e4692][0u];
                                                                    let _e4711 = local_16[_e4687][1u];
                                                                    let _e4717 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4705.x, _e4705.y, _e4516.z).xy, _e4516.z);
                                                                    phi_28921_ = (_e4690 + ((_e4708 * _e4711) * _e4717));
                                                                    phi_28918_ = (_e4692 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9942 = local_88;
                                                            phi_28915_ = _e9942;
                                                            phi_28912_ = (_e4687 + 1i);
                                                        }
                                                    }
                                                    let _e4723 = local_62;
                                                    phi_28922_ = (_e4723 * select(0.0069444445f, 0.0625f, _e4647));
                                                    break;
                                                }
                                            }
                                            let _e4726 = phi_28922_;
                                            phi_28926_ = _e4726;
                                            break;
                                        }
                                    }
                                    let _e4728 = phi_28926_;
                                    phi_28928_ = _e4728;
                                    break;
                                }
                                let _e4729 = (_e4438 - _e4478);
                                let _e4732 = global.member_21[3u];
                                if (_e4729 >= u32(_e4732)) {
                                    phi_28928_ = 1f;
                                    break;
                                }
                                let _e4737 = global.member_27[_e4729];
                                let _e4740 = global.member_28[_e4729];
                                let _e4742 = _e4737.xyz;
                                let _e4745 = (_e4737.w * length((_e2020 - _e4742)));
                                let _e4748 = global.member_25[0u];
                                let _e4754 = global.member_25[1u];
                                let _e4758 = (((_e2020 + (_e2027 * (_e4745 * _e4748))) + (_e4452 * (_e4745 * _e4754))) - _e4742);
                                let _e4759 = abs(_e4758);
                                let _e4762 = (_e4759.x >= _e4759.y);
                                phi_14154_ = _e4762;
                                if _e4762 {
                                    phi_14154_ = (_e4759.x >= _e4759.z);
                                }
                                let _e4766 = phi_14154_;
                                if _e4766 {
                                    phi_28894_ = select(1i, 0i, (_e4758.x > 0f));
                                    phi_28892_ = _e4759.x;
                                } else {
                                    let _e4771 = (_e4759.y >= _e4759.z);
                                    if _e4771 {
                                        phi_28895_ = select(3i, 2i, (_e4758.y > 0f));
                                    } else {
                                        phi_28895_ = select(5i, 4i, (_e4758.z > 0f));
                                    }
                                    let _e4779 = phi_28895_;
                                    phi_28894_ = _e4779;
                                    phi_28892_ = select(_e4759.z, _e4759.y, _e4771);
                                }
                                let _e4782 = phi_28894_;
                                let _e4784 = phi_28892_;
                                if (_e4784 <= 0f) {
                                    phi_28928_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4787 = local_18[_e4782];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4790 = local_19[_e4782];
                                let _e4795 = global.member_24[2u];
                                let _e4798 = (vec2<f32>(dot(_e4758, _e4787), dot(_e4758, _e4790)) / vec2((_e4784 * _e4795)));
                                let _e4802 = (_e4740.z + (_e4740.w / _e4784));
                                if (_e4802 > 1f) {
                                    phi_28928_ = 1f;
                                    break;
                                }
                                let _e4817 = global.member_24;
                                let _e4818 = _e4817.xy;
                                let _e4820 = (_e4740.xy + (vec2<f32>(f32((_e4782 - (i32(floor((f32(_e4782) / f32(3i)))) * 3i))), f32((_e4782 / 3i))) * _e4818));
                                let _e4830 = global.member_25[3u];
                                let _e4832 = (_e4820 + (vec2<f32>((0.5f + (0.5f * _e4798.x)), (0.5f - (0.5f * _e4798.y))) * _e4818));
                                let _e4834 = global.member_22;
                                let _e4835 = _e4834.xy;
                                let _e4836 = (_e4835 * 0.5f);
                                let _e4837 = (_e4820 + _e4836);
                                let _e4839 = ((_e4820 + _e4818) - _e4836);
                                let _e4844 = vec4<f32>(_e4837.x, _e4837.y, _e4839.x, _e4839.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4848 = global.member_25[2u];
                                        let _e4849 = i32(_e4848);
                                        if (_e4849 > 0i) {
                                            let _e4854 = global.member_10[3u];
                                            let _e4862 = (fract((52.982918f * fract(dot((_e4369 + vec2((5.588238f * _e4854))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28911_ = vec2<f32>(cos(_e4862), sin(_e4862));
                                            phi_28909_ = 0f;
                                            phi_28908_ = 0f;
                                            phi_28907_ = 0i;
                                            loop {
                                                let _e4869 = phi_28911_;
                                                let _e4871 = phi_28909_;
                                                let _e4873 = phi_28908_;
                                                let _e4875 = phi_28907_;
                                                local_63 = _e4873;
                                                local_64 = _e4871;
                                                if (_e4875 < _e4849) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4879 = ((f32(_e4875) + 0.5f) * (1f / f32(_e4849)));
                                                    let _e4883 = (1f - (0.5f * _e4879));
                                                    let _e4888 = clamp((_e4832 + ((_e4869 * sqrt(_e4879)) * (_e4835 * _e4830))), _e4844.xy, _e4844.zw);
                                                    let _e4893 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4888.x, _e4888.y, _e4802).xy, _e4802);
                                                    phi_28911_ = vec2<f32>(((_e4869.x * -0.7373688f) - (_e4869.y * 0.6754903f)), ((_e4869.x * 0.6754903f) + (_e4869.y * -0.7373688f)));
                                                    phi_28909_ = (_e4871 + _e4883);
                                                    phi_28908_ = (_e4873 + (_e4883 * _e4893));
                                                    phi_28907_ = (_e4875 + 1i);
                                                }
                                            }
                                            let _e4908 = local_63;
                                            let _e4910 = local_64;
                                            phi_28910_ = (_e4908 / _e4910);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4915 = global.member_22[2u];
                                                let _e4916 = i32(_e4915);
                                                if (_e4916 <= 0i) {
                                                    let _e4920 = clamp(_e4832, _e4844.xy, _e4844.zw);
                                                    let _e4925 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4920.x, _e4920.y, _e4802).xy, _e4802);
                                                    phi_28906_ = _e4925;
                                                    break;
                                                }
                                                let _e4927 = ((_e4832 / _e4835) + vec2<f32>(0.5f, 0.5f));
                                                let _e4928 = floor(_e4927);
                                                let _e4929 = (_e4927 - _e4928);
                                                let _e4931 = (_e4916 == 1i);
                                                if _e4931 {
                                                    let _e4932 = (_e4929 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4932);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4932);
                                                    let _e4938 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4929) / _e4938) - vec2<f32>(1f, 1f));
                                                    let _e4942 = local_14[1i];
                                                    local_15[1i] = ((_e4929 / _e4942) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4946 = (_e4929 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4946);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4946);
                                                    let _e4954 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4929 * 2f)) / _e4954) - vec2<f32>(2f, 2f));
                                                    let _e4959 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4929) / _e4959);
                                                    let _e4962 = local_14[2i];
                                                    local_15[2i] = ((_e4929 / _e4962) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4967 = select(3i, 2i, _e4931);
                                                phi_28899_ = 0f;
                                                phi_28896_ = 0i;
                                                loop {
                                                    let _e4969 = phi_28899_;
                                                    let _e4971 = phi_28896_;
                                                    local_65 = _e4969;
                                                    if (_e4971 < _e4967) {
                                                        phi_28905_ = _e4969;
                                                        phi_28902_ = 0i;
                                                        loop {
                                                            let _e4974 = phi_28905_;
                                                            let _e4976 = phi_28902_;
                                                            local_89 = _e4974;
                                                            if (_e4976 < _e4967) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4980 = local_15[_e4976][0u];
                                                                let _e4983 = local_15[_e4971][1u];
                                                                let _e4989 = clamp((_e4835 * ((_e4928 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4980, _e4983))), _e4844.xy, _e4844.zw);
                                                                let _e4992 = local_14[_e4976][0u];
                                                                let _e4995 = local_14[_e4971][1u];
                                                                let _e5001 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4989.x, _e4989.y, _e4802).xy, _e4802);
                                                                phi_28905_ = (_e4974 + ((_e4992 * _e4995) * _e5001));
                                                                phi_28902_ = (_e4976 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9961 = local_89;
                                                        phi_28899_ = _e9961;
                                                        phi_28896_ = (_e4971 + 1i);
                                                    }
                                                }
                                                let _e5007 = local_65;
                                                phi_28906_ = (_e5007 * select(0.0069444445f, 0.0625f, _e4931));
                                                break;
                                            }
                                        }
                                        let _e5010 = phi_28906_;
                                        phi_28910_ = _e5010;
                                        break;
                                    }
                                }
                                let _e5012 = phi_28910_;
                                phi_28928_ = _e5012;
                                break;
                            }
                        }
                        let _e5014 = phi_28928_;
                        phi_28991_ = (_e4473 * _e5014);
                    }
                    let _e5017 = phi_28991_;
                    let _e5018 = dot(_e2012, _e4452);
                    local_87 = (_e4420 + (((_e2904 * max(_e5018, 0f)) * _e5017) + (_e5017 * ((pow(max(dot(_e2012, normalize((_e4452 + _e2022))), 0f), _e2912) * _e2916) * step(0f, _e5018)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9928 = local_87;
                    phi_28746_ = _e9928;
                    phi_28742_ = (_e4422 + bitcast<u32>(1i));
                }
            }
            let _e9972 = local_90;
            phi_28744_ = _e9972;
        }
        let _e5036 = phi_28744_;
        phi_28748_ = _e2904;
        phi_28743_ = _e5036;
    } else {
        if _e357 {
            phi_27506_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e507.x > 0f) {
                let _e5041 = textureSampleGrad(global_32, global_11, _e505, _e503.xy, _e503.zw);
                phi_27506_ = (_e5041 * _e507.x);
            }
            let _e5044 = phi_27506_;
            phi_27520_ = _e5044;
            if (_e507.y > 0f) {
                let _e5049 = textureSampleGrad(global_32, global_11, _e501, _e499.xy, _e499.zw);
                phi_27520_ = (_e5044 + (_e5049 * _e507.y));
            }
            let _e5053 = phi_27520_;
            phi_27521_ = _e5053;
            if (_e507.z > 0f) {
                let _e5058 = textureSampleGrad(global_32, global_11, _e497, _e495.xy, _e495.zw);
                phi_27521_ = (_e5053 + (_e5058 * _e507.z));
            }
            let _e5062 = phi_27521_;
            phi_27522_ = _e5062;
        } else {
            let _e5063 = textureSample(global_32, global_11, _e353);
            phi_27522_ = _e5063;
        }
        let _e5065 = phi_27522_;
        let _e5068 = global_14.member_4[0u];
        let _e5072 = global_33[1u];
        let _e5074 = clamp(((_e5068 * _e5065.z) * _e5072), 0f, 1f);
        let _e5077 = global_14.member_4[1u];
        let _e5081 = global_33[0u];
        let _e5083 = clamp(((_e5077 * _e5065.y) * _e5081), 0.045f, 1f);
        phi_27711_ = _e5083;
        phi_27710_ = _e5074;
        if (_e954 > 0f) {
            phi_27711_ = mix(_e5083, max(_e952.x, 0.045f), _e954);
            phi_27710_ = mix(_e5074, _e952.y, _e954);
        }
        let _e5091 = phi_27711_;
        let _e5093 = phi_27710_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e1989 + _e1987) <= 0f) {
                    phi_28011_ = _e5091;
                    phi_28010_ = _e5093;
                    phi_28009_ = _e2807;
                    break;
                }
                let _e5102 = mix(1f, 0.2f, ((1f - _e5093) * clamp(((_e5091 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5107 = (_e5091 * mix(1f, _e5102, (0.5f * _e1989)));
                phi_28011_ = clamp(mix(mix(mix(_e5107, min(_e5107, 0.3f), (_e1989 * 0.6f)), 0.03f, _e1985), 0.75f, _e1987), 0.045f, 1f);
                phi_28010_ = mix(mix(_e5093, 0f, _e1985), 0f, _e1987);
                phi_28009_ = ((_e2807 * mix(1f, _e5102, _e1989)) * mix(1f, 0.7f, _e1985));
                break;
            }
        }
        let _e5119 = phi_28011_;
        let _e5121 = phi_28010_;
        let _e5123 = phi_28009_;
        let _e5124 = (_e5119 * _e5119);
        let _e5126 = (_e5123 * (1f - _e5121));
        let _e5128 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5123, vec3(_e5121));
        let _e5129 = (_e2003 > 0f);
        phi_28039_ = _e2012;
        if _e5129 {
            let _e5130 = dpdx(_e2020);
            let _e5131 = dpdy(_e2020);
            let _e5132 = cross(_e5130, _e5131);
            phi_28040_ = _e2012;
            if (dot(_e5132, _e5132) > 0.00000000000000000001f) {
                phi_28040_ = normalize(((normalize(_e5132) * select(1f, -1f, (dot(_e5132, _e2022) < 0f))) + (_e2012 - _e958)));
            }
            let _e5144 = phi_28040_;
            phi_28039_ = _e5144;
        }
        let _e5146 = phi_28039_;
        let _e5148 = max(dot(_e5146, _e2022), 0.0001f);
        let _e5151 = dot(_e5146, _e2016);
        let _e5152 = clamp(_e5151, 0f, 1f);
        let _e5154 = clamp(dot(_e5146, _e2024), 0f, 1f);
        let _e5156 = clamp(dot(_e2022, _e2024), 0f, 1f);
        phi_28044_ = _e5148;
        phi_28043_ = _e5156;
        if _e5129 {
            phi_28044_ = max(_e5148, 0.5f);
            phi_28043_ = max(_e5156, 0.5f);
        }
        let _e5160 = phi_28044_;
        let _e5162 = phi_28043_;
        let _e5165 = (vec3<f32>(1f, 1f, 1f) - _e5128);
        let _e5167 = (_e5128 + (_e5165 * pow((1f - _e5162), 5f)));
        let _e5168 = (_e5124 * _e5124);
        let _e5170 = (_e5168 - 1f);
        let _e5172 = (((_e5154 * _e5154) * _e5170) + 1f);
        let _e5177 = (1f - _e5168);
        let _e5180 = sqrt((((_e5160 * _e5160) * _e5177) + _e5168));
        let _e5199 = ((((((vec3<f32>(1f, 1f, 1f) - _e5167) * _e5126) * clamp(dot(_e2012, _e2016), 0f, 1f)) + (((_e5167 * ((_e5168 / ((3.1415927f * _e5172) * _e5172)) * (0.5f / max(((_e5152 * _e5180) + (_e5160 * sqrt((((_e5152 * _e5152) * _e5177) + _e5168)))), 0.00001f)))) * 3.1415927f) * _e5152)) * _e2814) * _e2805);
        phi_28174_ = _e5199;
        if _e5129 {
            phi_28174_ = (_e5199 + (((((_e5126 * _e2814) * _e2805) * _e2003) * clamp(-(_e5151), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2022), _e2016), 0f, 1f), 3f)))));
        }
        let _e5215 = phi_28174_;
        let _e5218 = global.member_29[0u];
        let _e5219 = (_e5218 > 0.5f);
        if _e5219 {
            let _e5224 = textureSample(global_12, global_13, (((vec2<f32>(_e5160, _e5119) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5227 = global.member_29;
            let _e5234 = ((_e5227.z * _e2012.x) - (_e5227.w * _e2012.z));
            let _e5238 = ((_e5227.w * _e2012.x) + (_e5227.z * _e2012.z));
            let _e5242 = (1.092548f * _e5234);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2012.y), (0.488603f * _e5238), (0.488603f * _e5234), (_e5242 * _e2012.y), ((1.092548f * _e2012.y) * _e5238), (0.315392f * (((3f * _e5238) * _e5238) - 1f)), (_e5242 * _e5238), (0.546274f * ((_e5234 * _e5234) - (_e2012.y * _e2012.y))));
            phi_28077_ = vec3<f32>(0f, 0f, 0f);
            phi_28076_ = 0i;
            loop {
                let _e5257 = phi_28077_;
                let _e5259 = phi_28076_;
                local_66 = _e5257;
                if (_e5259 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5263 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e5259, 0i)), 0i);
                    let _e5266 = local_13[_e5259];
                    phi_28077_ = (_e5257 + (_e5263.xyz * _e5266));
                    phi_28076_ = (_e5259 + 1i);
                }
            }
            let _e5271 = local_66;
            let _e5275 = global.member_29[1u];
            let _e5278 = reflect(-(_e2022), _e5146);
            let _e5295 = vec2<f32>(((atan2(((_e5227.z * _e5278.x) - (_e5227.w * _e5278.z)), -(((_e5227.w * _e5278.x) + (_e5227.z * _e5278.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5278.y, -1f, 1f)) * 0.31830987f));
            let _e5296 = (_e5119 * 5f);
            let _e5298 = min(i32(_e5296), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5300 = local_11[_e5298];
            let _e5304 = ((_e5295 * vec2<f32>(_e5300.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5305 = floor(_e5304);
            let _e5306 = (_e5304 - _e5305);
            let _e5308 = i32(_e5305.x);
            let _e5310 = i32(_e5305.y);
            phi_28080_ = _e5308;
            if (_e5308 < 0i) {
                phi_28080_ = (_e5308 + _e5300.z);
            }
            let _e5315 = phi_28080_;
            phi_28081_ = _e5315;
            if (_e5315 >= _e5300.z) {
                phi_28081_ = (_e5315 - _e5300.z);
            }
            let _e5320 = phi_28081_;
            let _e5321 = (_e5320 + 1i);
            let _e5323 = select(_e5321, 0i, (_e5321 == _e5300.z));
            let _e5327 = min((_e5310 + 1i), (_e5300.w - 1i));
            let _e5328 = max(_e5310, 0i);
            let _e5329 = _e5300.xy;
            let _e5332 = textureLoad(global_10, (_e5329 + vec2<i32>(_e5320, _e5328)), 0i);
            let _e5336 = textureLoad(global_10, (_e5329 + vec2<i32>(_e5323, _e5328)), 0i);
            let _e5340 = textureLoad(global_10, (_e5329 + vec2<i32>(_e5320, _e5327)), 0i);
            let _e5344 = textureLoad(global_10, (_e5329 + vec2<i32>(_e5323, _e5327)), 0i);
            let _e5347 = vec3(_e5306.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5355 = local_12[(_e5298 + 1i)];
            let _e5359 = ((_e5295 * vec2<f32>(_e5355.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5360 = floor(_e5359);
            let _e5361 = (_e5359 - _e5360);
            let _e5363 = i32(_e5360.x);
            let _e5365 = i32(_e5360.y);
            phi_28087_ = _e5363;
            if (_e5363 < 0i) {
                phi_28087_ = (_e5363 + _e5355.z);
            }
            let _e5370 = phi_28087_;
            phi_28088_ = _e5370;
            if (_e5370 >= _e5355.z) {
                phi_28088_ = (_e5370 - _e5355.z);
            }
            let _e5375 = phi_28088_;
            let _e5376 = (_e5375 + 1i);
            let _e5378 = select(_e5376, 0i, (_e5376 == _e5355.z));
            let _e5382 = min((_e5365 + 1i), (_e5355.w - 1i));
            let _e5383 = max(_e5365, 0i);
            let _e5384 = _e5355.xy;
            let _e5387 = textureLoad(global_10, (_e5384 + vec2<i32>(_e5375, _e5383)), 0i);
            let _e5391 = textureLoad(global_10, (_e5384 + vec2<i32>(_e5378, _e5383)), 0i);
            let _e5395 = textureLoad(global_10, (_e5384 + vec2<i32>(_e5375, _e5382)), 0i);
            let _e5399 = textureLoad(global_10, (_e5384 + vec2<i32>(_e5378, _e5382)), 0i);
            let _e5402 = vec3(_e5361.x);
            phi_28131_ = (max(_e5271, vec3<f32>(0f, 0f, 0f)) * _e5275);
            phi_28119_ = _e5224.xy;
            phi_28095_ = (mix(mix(mix(_e5332.xyz, _e5336.xyz, _e5347), mix(_e5340.xyz, _e5344.xyz, _e5347), vec3(_e5306.y)), mix(mix(_e5387.xyz, _e5391.xyz, _e5402), mix(_e5395.xyz, _e5399.xyz, _e5402), vec3(_e5361.y)), vec3((_e5296 - f32(_e5298)))) * _e5275);
        } else {
            let _e5414 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5119) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5427 = global.member_9;
            let _e5428 = _e5427.xyz;
            let _e5430 = global.member_8;
            let _e5431 = _e5430.xyz;
            let _e5439 = global.member_8[3u];
            let _e5440 = (mix(_e5428, _e5431, vec3(((_e2012.y * 0.5f) + 0.5f))) * _e5439);
            phi_28131_ = _e5440;
            phi_28119_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5414.x * _e5414.x), exp2((-9.28f * _e5160))) * _e5414.x) + _e5414.y)) + _e5414.zw);
            phi_28095_ = mix((mix(_e5428, _e5431, vec3(((reflect(-(_e2022), _e5146).y * 0.5f) + 0.5f))) * _e5439), _e5440, vec3(_e5119));
        }
        let _e5452 = phi_28131_;
        let _e5454 = phi_28119_;
        let _e5456 = phi_28095_;
        phi_5993_ = _e2815;
        if _e2815 {
            let _e5459 = global.member_33[2u];
            phi_5993_ = (_e5459 > 0.5f);
        }
        let _e5462 = phi_5993_;
        phi_28140_ = _e5456;
        if _e5462 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5465 = global.member_31;
                    let _e5466 = _e5465.xyz;
                    let _e5469 = global.member_33[0u];
                    let _e5474 = global.member_31[3u];
                    let _e5483 = global.member_32[1u];
                    let _e5489 = global.member_32[0u];
                    let _e5492 = (((_e5489 * (1f - smoothstep((_e5469 * 0.5f), _e5469, abs((dot(_e5466, _e2020) - _e5474))))) * smoothstep(0.5f, 0.9f, dot(_e2027, _e5466))) * (1f - smoothstep((_e5483 * 0.5f), _e5483, _e5119)));
                    if (_e5492 <= 0f) {
                        phi_28116_ = _e5456;
                        break;
                    }
                    let _e5499 = global.member_32[3u];
                    let _e5501 = (_e2020 + ((_e2012 - (_e5466 * dot(_e2012, _e5466))) * _e5499));
                    let _e5503 = global.member_30;
                    let _e5508 = (_e5503 * vec4<f32>(_e5501.x, _e5501.y, _e5501.z, 1f));
                    let _e5520 = global.member_32[2u];
                    phi_28115_ = 0f;
                    phi_28114_ = vec3<f32>(0f, 0f, 0f);
                    phi_28113_ = 0i;
                    loop {
                        let _e5523 = phi_28115_;
                        let _e5525 = phi_28114_;
                        let _e5527 = phi_28113_;
                        local_67 = _e5525;
                        local_68 = _e5523;
                        if (_e5527 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5529 = f32(_e5527);
                            let _e5534 = (_e5529 * 2.3999631f);
                            let _e5538 = global.member_33[1u];
                            let _e5543 = ((((vec2<f32>(_e5508.x, -(_e5508.y)) / vec2(_e5508.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e5534) * _e5538), sin(_e5534)) * (sqrt(((_e5529 + 0.5f) * 0.083333336f)) * (_e5520 * _e5119))));
                            let _e5545 = min(_e5543, (vec2<f32>(1f, 1f) - _e5543));
                            let _e5549 = smoothstep(0f, 0.04f, min(_e5545.x, _e5545.y));
                            let _e5551 = textureSampleLevel(global_26, global_11, clamp(_e5543, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e5552 = _e5551.xyz;
                            phi_28115_ = (_e5523 + (_e5551.w * _e5549));
                            phi_28114_ = (_e5525 + ((_e5552 / (vec3<f32>(1f, 1f, 1f) - min(_e5552, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5549));
                            phi_28113_ = (_e5527 + 1i);
                        }
                    }
                    let _e5563 = local_67;
                    let _e5566 = local_68;
                    phi_28116_ = mix(_e5456, ((_e5563 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5456 * (1f - (_e5566 * 0.083333336f)))), vec3(_e5492));
                    break;
                }
            }
            let _e5574 = phi_28116_;
            phi_28140_ = _e5574;
        }
        let _e5576 = phi_28140_;
        let _e5581 = ((_e5128 * _e5454.x) + vec3(_e5454.y));
        let _e5583 = ((vec3<f32>(1f, 1f, 1f) - _e5581) * _e5126);
        let _e5588 = (_e5215 + (((_e5583 * _e5452) + (_e5581 * _e5576)) * _e2901));
        let _e5591 = global.member_34[0u];
        let _e5594 = global.member_34[1u];
        phi_28669_ = _e5588;
        if ((_e5591 + _e5594) > 0.5f) {
            if (_e5594 > 0.5f) {
                phi_28181_ = _e5452;
                phi_28180_ = 0i;
                loop {
                    let _e5601 = phi_28181_;
                    let _e5603 = phi_28180_;
                    local_91 = _e5601;
                    if (_e5603 < i32(_e5594)) {
                        let _e5606 = (8i * (i32(_e5591) + _e5603));
                        let _e5610 = global_5.member[(_e5606 + 3i)];
                        let _e5611 = bitcast<vec4<f32>>(_e5610);
                        let _e5614 = global_5.member[_e5606];
                        let _e5615 = bitcast<vec4<f32>>(_e5614);
                        let _e5619 = global_5.member[(_e5606 + 1i)];
                        let _e5620 = bitcast<vec4<f32>>(_e5619);
                        let _e5624 = global_5.member[(_e5606 + 2i)];
                        let _e5625 = bitcast<vec4<f32>>(_e5624);
                        let _e5626 = _e5615.xyz;
                        let _e5630 = _e5620.xyz;
                        let _e5634 = _e5625.xyz;
                        let _e5638 = vec3<f32>((dot(_e5626, _e2020) + _e5615.w), (dot(_e5630, _e2020) + _e5620.w), (dot(_e5634, _e2020) + _e5625.w));
                        let _e5639 = _e5611.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5643 = (_e5639 - abs(_e5638));
                                let _e5648 = min(_e5643.x, min(_e5643.y, _e5643.z));
                                if (_e5648 <= 0f) {
                                    phi_28711_ = 0f;
                                    break;
                                }
                                if (_e5611.w <= 0f) {
                                    phi_28711_ = 1f;
                                    break;
                                }
                                let _e5652 = min((_e5648 / _e5611.w), 1f);
                                phi_28711_ = ((_e5652 * _e5652) * (3f - (2f * _e5652)));
                                break;
                            }
                        }
                        let _e5658 = phi_28711_;
                        if (_e5658 <= 0f) {
                            phi_29054_ = _e5601;
                            continue;
                        }
                        let _e5663 = global_5.member[(_e5606 + 4i)];
                        let _e5665 = bitcast<vec4<f32>>(_e5663).xyz;
                        let _e5669 = global_5.member[(_e5606 + 5i)];
                        let _e5670 = bitcast<vec4<f32>>(_e5669);
                        let _e5675 = global_5.member[(_e5606 + 6i)][0u];
                        let _e5676 = bitcast<i32>(_e5675);
                        let _e5677 = dot(_e5626, _e2012);
                        let _e5678 = dot(_e5630, _e2012);
                        let _e5679 = dot(_e5634, _e2012);
                        let _e5680 = vec3<f32>(_e5677, _e5678, _e5679);
                        let _e5686 = ((_e2020 + (_e2012 * _e5670.x)) + (_e2022 * _e5670.y));
                        let _e5701 = clamp(((((vec3<f32>((dot(_e5626, _e5686) + _e5615.w), (dot(_e5630, _e5686) + _e5620.w), (dot(_e5634, _e5686) + _e5625.w)) + _e5639) / max((_e5639 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5665) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5665 - vec3<f32>(1f, 1f, 1f)));
                        let _e5702 = vec3<i32>(_e5665);
                        let _e5706 = min(vec3<i32>(_e5701), max((_e5702 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5708 = (_e5701 - vec3<f32>(_e5706));
                        let _e5709 = (0.488603f * _e5678);
                        let _e5710 = (0.488603f * _e5679);
                        let _e5711 = (0.488603f * _e5677);
                        let _e5712 = (1.092548f * _e5677);
                        let _e5713 = (_e5712 * _e5678);
                        let _e5715 = ((1.092548f * _e5678) * _e5679);
                        let _e5719 = (0.315392f * (((3f * _e5679) * _e5679) - 1f));
                        let _e5720 = (_e5712 * _e5679);
                        let _e5724 = (0.546274f * ((_e5677 * _e5677) - (_e5678 * _e5678)));
                        let _e5725 = (_e5702 - vec3<i32>(1i, 1i, 1i));
                        let _e5726 = min(_e5706, _e5725);
                        let _e5737 = (_e5676 + ((_e5726.x + (_e5702.x * (_e5726.y + (_e5702.y * _e5726.z)))) * 4i));
                        let _e5738 = (vec3<f32>(1f, 1f, 1f) - _e5708);
                        let _e5745 = ((((((vec3<f32>(_e5726) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5665) * _e5639) * 2f) - _e5639) - _e5638);
                        let _e5751 = (dot((_e5745 * inverseSqrt(max(dot(_e5745, _e5745), 0.0000000001f))), _e5680) + 1f);
                        let _e5754 = (_e5738.x * _e5738.y);
                        let _e5761 = (_e5737 + 3i);
                        let _e5765 = global_5.member[_e5761][1u];
                        let _e5770 = (((_e5754 * _e5738.z) * ((0.25f * (_e5751 * _e5751)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5765).y > 0.5f)));
                        let _e5773 = global_5.member[_e5737];
                        let _e5777 = global_5.member[(_e5737 + 1i)];
                        let _e5781 = global_5.member[(_e5737 + 2i)];
                        let _e5784 = global_5.member[_e5761];
                        let _e5786 = unpack2x16float(_e5773.x);
                        let _e5788 = unpack2x16float(_e5773.y);
                        let _e5790 = unpack2x16float(_e5773.z);
                        let _e5792 = unpack2x16float(_e5773.w);
                        let _e5794 = unpack2x16float(_e5777.x);
                        let _e5796 = unpack2x16float(_e5777.y);
                        let _e5798 = unpack2x16float(_e5777.z);
                        let _e5800 = unpack2x16float(_e5777.w);
                        let _e5802 = unpack2x16float(_e5781.x);
                        let _e5804 = unpack2x16float(_e5781.y);
                        let _e5806 = unpack2x16float(_e5781.z);
                        let _e5808 = unpack2x16float(_e5781.w);
                        let _e5810 = unpack2x16float(_e5784.x);
                        let _e5866 = ((((((((((vec3<f32>(_e5786.x, _e5786.y, _e5788.x) * 0.282095f) + (vec3<f32>(_e5788.y, _e5790.x, _e5790.y) * _e5709)) + (vec3<f32>(_e5792.x, _e5792.y, _e5794.x) * _e5710)) + (vec3<f32>(_e5794.y, _e5796.x, _e5796.y) * _e5711)) + (vec3<f32>(_e5798.x, _e5798.y, _e5800.x) * _e5713)) + (vec3<f32>(_e5800.y, _e5802.x, _e5802.y) * _e5715)) + (vec3<f32>(_e5804.x, _e5804.y, _e5806.x) * _e5719)) + (vec3<f32>(_e5806.y, _e5808.x, _e5808.y) * _e5720)) + (vec3<f32>(_e5810.x, _e5810.y, unpack2x16float(_e5784.y).x) * _e5724)) * _e5770);
                        let _e5872 = min((_e5706 + vec3<i32>(1i, 0i, 0i)), _e5725);
                        let _e5881 = (_e5676 + ((_e5872.x + (_e5702.x * (_e5872.y + (_e5702.y * _e5872.z)))) * 4i));
                        let _e5888 = ((((((vec3<f32>(_e5872) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5665) * _e5639) * 2f) - _e5639) - _e5638);
                        let _e5894 = (dot((_e5888 * inverseSqrt(max(dot(_e5888, _e5888), 0.0000000001f))), _e5680) + 1f);
                        let _e5896 = (_e5708.x * _e5738.y);
                        let _e5902 = (_e5881 + 3i);
                        let _e5906 = global_5.member[_e5902][1u];
                        let _e5911 = (((_e5896 * _e5738.z) * ((0.25f * (_e5894 * _e5894)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5906).y > 0.5f)));
                        let _e5914 = global_5.member[_e5881];
                        let _e5918 = global_5.member[(_e5881 + 1i)];
                        let _e5922 = global_5.member[(_e5881 + 2i)];
                        let _e5925 = global_5.member[_e5902];
                        let _e5927 = unpack2x16float(_e5914.x);
                        let _e5929 = unpack2x16float(_e5914.y);
                        let _e5931 = unpack2x16float(_e5914.z);
                        let _e5933 = unpack2x16float(_e5914.w);
                        let _e5935 = unpack2x16float(_e5918.x);
                        let _e5937 = unpack2x16float(_e5918.y);
                        let _e5939 = unpack2x16float(_e5918.z);
                        let _e5941 = unpack2x16float(_e5918.w);
                        let _e5943 = unpack2x16float(_e5922.x);
                        let _e5945 = unpack2x16float(_e5922.y);
                        let _e5947 = unpack2x16float(_e5922.z);
                        let _e5949 = unpack2x16float(_e5922.w);
                        let _e5951 = unpack2x16float(_e5925.x);
                        let _e6007 = ((((((((((vec3<f32>(_e5927.x, _e5927.y, _e5929.x) * 0.282095f) + (vec3<f32>(_e5929.y, _e5931.x, _e5931.y) * _e5709)) + (vec3<f32>(_e5933.x, _e5933.y, _e5935.x) * _e5710)) + (vec3<f32>(_e5935.y, _e5937.x, _e5937.y) * _e5711)) + (vec3<f32>(_e5939.x, _e5939.y, _e5941.x) * _e5713)) + (vec3<f32>(_e5941.y, _e5943.x, _e5943.y) * _e5715)) + (vec3<f32>(_e5945.x, _e5945.y, _e5947.x) * _e5719)) + (vec3<f32>(_e5947.y, _e5949.x, _e5949.y) * _e5720)) + (vec3<f32>(_e5951.x, _e5951.y, unpack2x16float(_e5925.y).x) * _e5724)) * _e5911);
                        let _e6014 = min((_e5706 + vec3<i32>(0i, 1i, 0i)), _e5725);
                        let _e6023 = (_e5676 + ((_e6014.x + (_e5702.x * (_e6014.y + (_e5702.y * _e6014.z)))) * 4i));
                        let _e6030 = ((((((vec3<f32>(_e6014) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5665) * _e5639) * 2f) - _e5639) - _e5638);
                        let _e6036 = (dot((_e6030 * inverseSqrt(max(dot(_e6030, _e6030), 0.0000000001f))), _e5680) + 1f);
                        let _e6038 = (_e5738.x * _e5708.y);
                        let _e6044 = (_e6023 + 3i);
                        let _e6048 = global_5.member[_e6044][1u];
                        let _e6053 = (((_e6038 * _e5738.z) * ((0.25f * (_e6036 * _e6036)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6048).y > 0.5f)));
                        let _e6056 = global_5.member[_e6023];
                        let _e6060 = global_5.member[(_e6023 + 1i)];
                        let _e6064 = global_5.member[(_e6023 + 2i)];
                        let _e6067 = global_5.member[_e6044];
                        let _e6069 = unpack2x16float(_e6056.x);
                        let _e6071 = unpack2x16float(_e6056.y);
                        let _e6073 = unpack2x16float(_e6056.z);
                        let _e6075 = unpack2x16float(_e6056.w);
                        let _e6077 = unpack2x16float(_e6060.x);
                        let _e6079 = unpack2x16float(_e6060.y);
                        let _e6081 = unpack2x16float(_e6060.z);
                        let _e6083 = unpack2x16float(_e6060.w);
                        let _e6085 = unpack2x16float(_e6064.x);
                        let _e6087 = unpack2x16float(_e6064.y);
                        let _e6089 = unpack2x16float(_e6064.z);
                        let _e6091 = unpack2x16float(_e6064.w);
                        let _e6093 = unpack2x16float(_e6067.x);
                        let _e6149 = ((((((((((vec3<f32>(_e6069.x, _e6069.y, _e6071.x) * 0.282095f) + (vec3<f32>(_e6071.y, _e6073.x, _e6073.y) * _e5709)) + (vec3<f32>(_e6075.x, _e6075.y, _e6077.x) * _e5710)) + (vec3<f32>(_e6077.y, _e6079.x, _e6079.y) * _e5711)) + (vec3<f32>(_e6081.x, _e6081.y, _e6083.x) * _e5713)) + (vec3<f32>(_e6083.y, _e6085.x, _e6085.y) * _e5715)) + (vec3<f32>(_e6087.x, _e6087.y, _e6089.x) * _e5719)) + (vec3<f32>(_e6089.y, _e6091.x, _e6091.y) * _e5720)) + (vec3<f32>(_e6093.x, _e6093.y, unpack2x16float(_e6067.y).x) * _e5724)) * _e6053);
                        let _e6156 = min((_e5706 + vec3<i32>(1i, 1i, 0i)), _e5725);
                        let _e6165 = (_e5676 + ((_e6156.x + (_e5702.x * (_e6156.y + (_e5702.y * _e6156.z)))) * 4i));
                        let _e6172 = ((((((vec3<f32>(_e6156) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5665) * _e5639) * 2f) - _e5639) - _e5638);
                        let _e6178 = (dot((_e6172 * inverseSqrt(max(dot(_e6172, _e6172), 0.0000000001f))), _e5680) + 1f);
                        let _e6179 = (_e5708.x * _e5708.y);
                        let _e6185 = (_e6165 + 3i);
                        let _e6189 = global_5.member[_e6185][1u];
                        let _e6194 = (((_e6179 * _e5738.z) * ((0.25f * (_e6178 * _e6178)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6189).y > 0.5f)));
                        let _e6197 = global_5.member[_e6165];
                        let _e6201 = global_5.member[(_e6165 + 1i)];
                        let _e6205 = global_5.member[(_e6165 + 2i)];
                        let _e6208 = global_5.member[_e6185];
                        let _e6210 = unpack2x16float(_e6197.x);
                        let _e6212 = unpack2x16float(_e6197.y);
                        let _e6214 = unpack2x16float(_e6197.z);
                        let _e6216 = unpack2x16float(_e6197.w);
                        let _e6218 = unpack2x16float(_e6201.x);
                        let _e6220 = unpack2x16float(_e6201.y);
                        let _e6222 = unpack2x16float(_e6201.z);
                        let _e6224 = unpack2x16float(_e6201.w);
                        let _e6226 = unpack2x16float(_e6205.x);
                        let _e6228 = unpack2x16float(_e6205.y);
                        let _e6230 = unpack2x16float(_e6205.z);
                        let _e6232 = unpack2x16float(_e6205.w);
                        let _e6234 = unpack2x16float(_e6208.x);
                        let _e6290 = ((((((((((vec3<f32>(_e6210.x, _e6210.y, _e6212.x) * 0.282095f) + (vec3<f32>(_e6212.y, _e6214.x, _e6214.y) * _e5709)) + (vec3<f32>(_e6216.x, _e6216.y, _e6218.x) * _e5710)) + (vec3<f32>(_e6218.y, _e6220.x, _e6220.y) * _e5711)) + (vec3<f32>(_e6222.x, _e6222.y, _e6224.x) * _e5713)) + (vec3<f32>(_e6224.y, _e6226.x, _e6226.y) * _e5715)) + (vec3<f32>(_e6228.x, _e6228.y, _e6230.x) * _e5719)) + (vec3<f32>(_e6230.y, _e6232.x, _e6232.y) * _e5720)) + (vec3<f32>(_e6234.x, _e6234.y, unpack2x16float(_e6208.y).x) * _e5724)) * _e6194);
                        let _e6297 = min((_e5706 + vec3<i32>(0i, 0i, 1i)), _e5725);
                        let _e6306 = (_e5676 + ((_e6297.x + (_e5702.x * (_e6297.y + (_e5702.y * _e6297.z)))) * 4i));
                        let _e6313 = ((((((vec3<f32>(_e6297) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5665) * _e5639) * 2f) - _e5639) - _e5638);
                        let _e6319 = (dot((_e6313 * inverseSqrt(max(dot(_e6313, _e6313), 0.0000000001f))), _e5680) + 1f);
                        let _e6326 = (_e6306 + 3i);
                        let _e6330 = global_5.member[_e6326][1u];
                        let _e6335 = (((_e5754 * _e5708.z) * ((0.25f * (_e6319 * _e6319)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6330).y > 0.5f)));
                        let _e6338 = global_5.member[_e6306];
                        let _e6342 = global_5.member[(_e6306 + 1i)];
                        let _e6346 = global_5.member[(_e6306 + 2i)];
                        let _e6349 = global_5.member[_e6326];
                        let _e6351 = unpack2x16float(_e6338.x);
                        let _e6353 = unpack2x16float(_e6338.y);
                        let _e6355 = unpack2x16float(_e6338.z);
                        let _e6357 = unpack2x16float(_e6338.w);
                        let _e6359 = unpack2x16float(_e6342.x);
                        let _e6361 = unpack2x16float(_e6342.y);
                        let _e6363 = unpack2x16float(_e6342.z);
                        let _e6365 = unpack2x16float(_e6342.w);
                        let _e6367 = unpack2x16float(_e6346.x);
                        let _e6369 = unpack2x16float(_e6346.y);
                        let _e6371 = unpack2x16float(_e6346.z);
                        let _e6373 = unpack2x16float(_e6346.w);
                        let _e6375 = unpack2x16float(_e6349.x);
                        let _e6431 = ((((((((((vec3<f32>(_e6351.x, _e6351.y, _e6353.x) * 0.282095f) + (vec3<f32>(_e6353.y, _e6355.x, _e6355.y) * _e5709)) + (vec3<f32>(_e6357.x, _e6357.y, _e6359.x) * _e5710)) + (vec3<f32>(_e6359.y, _e6361.x, _e6361.y) * _e5711)) + (vec3<f32>(_e6363.x, _e6363.y, _e6365.x) * _e5713)) + (vec3<f32>(_e6365.y, _e6367.x, _e6367.y) * _e5715)) + (vec3<f32>(_e6369.x, _e6369.y, _e6371.x) * _e5719)) + (vec3<f32>(_e6371.y, _e6373.x, _e6373.y) * _e5720)) + (vec3<f32>(_e6375.x, _e6375.y, unpack2x16float(_e6349.y).x) * _e5724)) * _e6335);
                        let _e6438 = min((_e5706 + vec3<i32>(1i, 0i, 1i)), _e5725);
                        let _e6447 = (_e5676 + ((_e6438.x + (_e5702.x * (_e6438.y + (_e5702.y * _e6438.z)))) * 4i));
                        let _e6454 = ((((((vec3<f32>(_e6438) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5665) * _e5639) * 2f) - _e5639) - _e5638);
                        let _e6460 = (dot((_e6454 * inverseSqrt(max(dot(_e6454, _e6454), 0.0000000001f))), _e5680) + 1f);
                        let _e6466 = (_e6447 + 3i);
                        let _e6470 = global_5.member[_e6466][1u];
                        let _e6475 = (((_e5896 * _e5708.z) * ((0.25f * (_e6460 * _e6460)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6470).y > 0.5f)));
                        let _e6478 = global_5.member[_e6447];
                        let _e6482 = global_5.member[(_e6447 + 1i)];
                        let _e6486 = global_5.member[(_e6447 + 2i)];
                        let _e6489 = global_5.member[_e6466];
                        let _e6491 = unpack2x16float(_e6478.x);
                        let _e6493 = unpack2x16float(_e6478.y);
                        let _e6495 = unpack2x16float(_e6478.z);
                        let _e6497 = unpack2x16float(_e6478.w);
                        let _e6499 = unpack2x16float(_e6482.x);
                        let _e6501 = unpack2x16float(_e6482.y);
                        let _e6503 = unpack2x16float(_e6482.z);
                        let _e6505 = unpack2x16float(_e6482.w);
                        let _e6507 = unpack2x16float(_e6486.x);
                        let _e6509 = unpack2x16float(_e6486.y);
                        let _e6511 = unpack2x16float(_e6486.z);
                        let _e6513 = unpack2x16float(_e6486.w);
                        let _e6515 = unpack2x16float(_e6489.x);
                        let _e6571 = ((((((((((vec3<f32>(_e6491.x, _e6491.y, _e6493.x) * 0.282095f) + (vec3<f32>(_e6493.y, _e6495.x, _e6495.y) * _e5709)) + (vec3<f32>(_e6497.x, _e6497.y, _e6499.x) * _e5710)) + (vec3<f32>(_e6499.y, _e6501.x, _e6501.y) * _e5711)) + (vec3<f32>(_e6503.x, _e6503.y, _e6505.x) * _e5713)) + (vec3<f32>(_e6505.y, _e6507.x, _e6507.y) * _e5715)) + (vec3<f32>(_e6509.x, _e6509.y, _e6511.x) * _e5719)) + (vec3<f32>(_e6511.y, _e6513.x, _e6513.y) * _e5720)) + (vec3<f32>(_e6515.x, _e6515.y, unpack2x16float(_e6489.y).x) * _e5724)) * _e6475);
                        let _e6578 = min((_e5706 + vec3<i32>(0i, 1i, 1i)), _e5725);
                        let _e6587 = (_e5676 + ((_e6578.x + (_e5702.x * (_e6578.y + (_e5702.y * _e6578.z)))) * 4i));
                        let _e6594 = ((((((vec3<f32>(_e6578) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5665) * _e5639) * 2f) - _e5639) - _e5638);
                        let _e6600 = (dot((_e6594 * inverseSqrt(max(dot(_e6594, _e6594), 0.0000000001f))), _e5680) + 1f);
                        let _e6606 = (_e6587 + 3i);
                        let _e6610 = global_5.member[_e6606][1u];
                        let _e6615 = (((_e6038 * _e5708.z) * ((0.25f * (_e6600 * _e6600)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6610).y > 0.5f)));
                        let _e6618 = global_5.member[_e6587];
                        let _e6622 = global_5.member[(_e6587 + 1i)];
                        let _e6626 = global_5.member[(_e6587 + 2i)];
                        let _e6629 = global_5.member[_e6606];
                        let _e6631 = unpack2x16float(_e6618.x);
                        let _e6633 = unpack2x16float(_e6618.y);
                        let _e6635 = unpack2x16float(_e6618.z);
                        let _e6637 = unpack2x16float(_e6618.w);
                        let _e6639 = unpack2x16float(_e6622.x);
                        let _e6641 = unpack2x16float(_e6622.y);
                        let _e6643 = unpack2x16float(_e6622.z);
                        let _e6645 = unpack2x16float(_e6622.w);
                        let _e6647 = unpack2x16float(_e6626.x);
                        let _e6649 = unpack2x16float(_e6626.y);
                        let _e6651 = unpack2x16float(_e6626.z);
                        let _e6653 = unpack2x16float(_e6626.w);
                        let _e6655 = unpack2x16float(_e6629.x);
                        let _e6711 = ((((((((((vec3<f32>(_e6631.x, _e6631.y, _e6633.x) * 0.282095f) + (vec3<f32>(_e6633.y, _e6635.x, _e6635.y) * _e5709)) + (vec3<f32>(_e6637.x, _e6637.y, _e6639.x) * _e5710)) + (vec3<f32>(_e6639.y, _e6641.x, _e6641.y) * _e5711)) + (vec3<f32>(_e6643.x, _e6643.y, _e6645.x) * _e5713)) + (vec3<f32>(_e6645.y, _e6647.x, _e6647.y) * _e5715)) + (vec3<f32>(_e6649.x, _e6649.y, _e6651.x) * _e5719)) + (vec3<f32>(_e6651.y, _e6653.x, _e6653.y) * _e5720)) + (vec3<f32>(_e6655.x, _e6655.y, unpack2x16float(_e6629.y).x) * _e5724)) * _e6615);
                        let _e6718 = min((_e5706 + vec3<i32>(1i, 1i, 1i)), _e5725);
                        let _e6727 = (_e5676 + ((_e6718.x + (_e5702.x * (_e6718.y + (_e5702.y * _e6718.z)))) * 4i));
                        let _e6734 = ((((((vec3<f32>(_e6718) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5665) * _e5639) * 2f) - _e5639) - _e5638);
                        let _e6740 = (dot((_e6734 * inverseSqrt(max(dot(_e6734, _e6734), 0.0000000001f))), _e5680) + 1f);
                        let _e6746 = (_e6727 + 3i);
                        let _e6750 = global_5.member[_e6746][1u];
                        let _e6755 = (((_e6179 * _e5708.z) * ((0.25f * (_e6740 * _e6740)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6750).y > 0.5f)));
                        let _e6758 = global_5.member[_e6727];
                        let _e6762 = global_5.member[(_e6727 + 1i)];
                        let _e6766 = global_5.member[(_e6727 + 2i)];
                        let _e6769 = global_5.member[_e6746];
                        let _e6771 = unpack2x16float(_e6758.x);
                        let _e6773 = unpack2x16float(_e6758.y);
                        let _e6775 = unpack2x16float(_e6758.z);
                        let _e6777 = unpack2x16float(_e6758.w);
                        let _e6779 = unpack2x16float(_e6762.x);
                        let _e6781 = unpack2x16float(_e6762.y);
                        let _e6783 = unpack2x16float(_e6762.z);
                        let _e6785 = unpack2x16float(_e6762.w);
                        let _e6787 = unpack2x16float(_e6766.x);
                        let _e6789 = unpack2x16float(_e6766.y);
                        let _e6791 = unpack2x16float(_e6766.z);
                        let _e6793 = unpack2x16float(_e6766.w);
                        let _e6795 = unpack2x16float(_e6769.x);
                        let _e6851 = ((((((((((vec3<f32>(_e6771.x, _e6771.y, _e6773.x) * 0.282095f) + (vec3<f32>(_e6773.y, _e6775.x, _e6775.y) * _e5709)) + (vec3<f32>(_e6777.x, _e6777.y, _e6779.x) * _e5710)) + (vec3<f32>(_e6779.y, _e6781.x, _e6781.y) * _e5711)) + (vec3<f32>(_e6783.x, _e6783.y, _e6785.x) * _e5713)) + (vec3<f32>(_e6785.y, _e6787.x, _e6787.y) * _e5715)) + (vec3<f32>(_e6789.x, _e6789.y, _e6791.x) * _e5719)) + (vec3<f32>(_e6791.y, _e6793.x, _e6793.y) * _e5720)) + (vec3<f32>(_e6795.x, _e6795.y, unpack2x16float(_e6769.y).x) * _e5724)) * _e6755);
                        let _e6856 = (((((((vec4<f32>(_e5866.x, _e5866.y, _e5866.z, _e5770) + vec4<f32>(_e6007.x, _e6007.y, _e6007.z, _e5911)) + vec4<f32>(_e6149.x, _e6149.y, _e6149.z, _e6053)) + vec4<f32>(_e6290.x, _e6290.y, _e6290.z, _e6194)) + vec4<f32>(_e6431.x, _e6431.y, _e6431.z, _e6335)) + vec4<f32>(_e6571.x, _e6571.y, _e6571.z, _e6475)) + vec4<f32>(_e6711.x, _e6711.y, _e6711.z, _e6615)) + vec4<f32>(_e6851.x, _e6851.y, _e6851.z, _e6755));
                        phi_29055_ = _e5601;
                        if (_e6856.w > 0.00001f) {
                            phi_29055_ = mix(_e5601, ((max(_e6856.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6856.w)) * _e5670.z), vec3(_e5658));
                        }
                        let _e6868 = phi_29055_;
                        phi_29054_ = _e6868;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6870 = phi_29054_;
                        phi_28181_ = _e6870;
                        phi_28180_ = (_e5603 + 1i);
                    }
                }
                let _e10012 = local_91;
                phi_28182_ = _e10012;
            } else {
                phi_28182_ = _e5452;
            }
            let _e6873 = phi_28182_;
            phi_28410_ = _e5576;
            if (_e5591 > 0.5f) {
                if _e5219 {
                    let _e6876 = reflect(-(_e2022), _e5146);
                    let _e6878 = global.member_29;
                    let _e6897 = vec2<f32>(((atan2(((_e6878.z * _e6876.x) - (_e6878.w * _e6876.z)), -(((_e6878.w * _e6876.x) + (_e6878.z * _e6876.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6876.y, -1f, 1f)) * 0.31830987f));
                    let _e6898 = (_e5119 * 5f);
                    let _e6900 = min(i32(_e6898), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6902 = local_9[_e6900];
                    let _e6906 = ((_e6897 * vec2<f32>(_e6902.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6907 = floor(_e6906);
                    let _e6908 = (_e6906 - _e6907);
                    let _e6910 = i32(_e6907.x);
                    let _e6912 = i32(_e6907.y);
                    phi_28205_ = _e6910;
                    if (_e6910 < 0i) {
                        phi_28205_ = (_e6910 + _e6902.z);
                    }
                    let _e6917 = phi_28205_;
                    phi_28206_ = _e6917;
                    if (_e6917 >= _e6902.z) {
                        phi_28206_ = (_e6917 - _e6902.z);
                    }
                    let _e6922 = phi_28206_;
                    let _e6923 = (_e6922 + 1i);
                    let _e6925 = select(_e6923, 0i, (_e6923 == _e6902.z));
                    let _e6929 = min((_e6912 + 1i), (_e6902.w - 1i));
                    let _e6930 = max(_e6912, 0i);
                    let _e6931 = _e6902.xy;
                    let _e6934 = textureLoad(global_10, (_e6931 + vec2<i32>(_e6922, _e6930)), 0i);
                    let _e6938 = textureLoad(global_10, (_e6931 + vec2<i32>(_e6925, _e6930)), 0i);
                    let _e6942 = textureLoad(global_10, (_e6931 + vec2<i32>(_e6922, _e6929)), 0i);
                    let _e6946 = textureLoad(global_10, (_e6931 + vec2<i32>(_e6925, _e6929)), 0i);
                    let _e6949 = vec3(_e6908.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6957 = local_10[(_e6900 + 1i)];
                    let _e6961 = ((_e6897 * vec2<f32>(_e6957.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6962 = floor(_e6961);
                    let _e6963 = (_e6961 - _e6962);
                    let _e6965 = i32(_e6962.x);
                    let _e6967 = i32(_e6962.y);
                    phi_28212_ = _e6965;
                    if (_e6965 < 0i) {
                        phi_28212_ = (_e6965 + _e6957.z);
                    }
                    let _e6972 = phi_28212_;
                    phi_28213_ = _e6972;
                    if (_e6972 >= _e6957.z) {
                        phi_28213_ = (_e6972 - _e6957.z);
                    }
                    let _e6977 = phi_28213_;
                    let _e6978 = (_e6977 + 1i);
                    let _e6980 = select(_e6978, 0i, (_e6978 == _e6957.z));
                    let _e6984 = min((_e6967 + 1i), (_e6957.w - 1i));
                    let _e6985 = max(_e6967, 0i);
                    let _e6986 = _e6957.xy;
                    let _e6989 = textureLoad(global_10, (_e6986 + vec2<i32>(_e6977, _e6985)), 0i);
                    let _e6993 = textureLoad(global_10, (_e6986 + vec2<i32>(_e6980, _e6985)), 0i);
                    let _e6997 = textureLoad(global_10, (_e6986 + vec2<i32>(_e6977, _e6984)), 0i);
                    let _e7001 = textureLoad(global_10, (_e6986 + vec2<i32>(_e6980, _e6984)), 0i);
                    let _e7004 = vec3(_e6963.x);
                    let _e7016 = global.member_29[1u];
                    phi_28219_ = (mix(mix(mix(_e6934.xyz, _e6938.xyz, _e6949), mix(_e6942.xyz, _e6946.xyz, _e6949), vec3(_e6908.y)), mix(mix(_e6989.xyz, _e6993.xyz, _e7004), mix(_e6997.xyz, _e7001.xyz, _e7004), vec3(_e6963.y)), vec3((_e6898 - f32(_e6900)))) * _e7016);
                } else {
                    let _e7021 = global.member_9;
                    let _e7024 = global.member_8;
                    let _e7033 = global.member_8[3u];
                    phi_28219_ = mix((mix(_e7021.xyz, _e7024.xyz, vec3(((reflect(-(_e2022), _e5146).y * 0.5f) + 0.5f))) * _e7033), _e5452, vec3(_e5119));
                }
                let _e7038 = phi_28219_;
                let _e7040 = reflect(-(_e2022), _e5146);
                phi_28301_ = vec3<f32>(0f, 0f, 0f);
                phi_28235_ = 0f;
                phi_28234_ = 0i;
                loop {
                    let _e7043 = phi_28301_;
                    let _e7045 = phi_28235_;
                    let _e7047 = phi_28234_;
                    local_69 = _e7045;
                    local_70 = _e7043;
                    if (_e7047 < i32(_e5591)) {
                        if (_e7045 > 0.999f) {
                            break;
                        }
                        let _e7050 = (_e7047 * 8i);
                        let _e7053 = global_5.member[_e7050];
                        let _e7054 = bitcast<vec4<f32>>(_e7053);
                        let _e7058 = global_5.member[(_e7050 + 1i)];
                        let _e7059 = bitcast<vec4<f32>>(_e7058);
                        let _e7063 = global_5.member[(_e7050 + 2i)];
                        let _e7064 = bitcast<vec4<f32>>(_e7063);
                        let _e7065 = _e7054.xyz;
                        let _e7069 = _e7059.xyz;
                        let _e7073 = _e7064.xyz;
                        let _e7077 = vec3<f32>((dot(_e7065, _e2020) + _e7054.w), (dot(_e7069, _e2020) + _e7059.w), (dot(_e7073, _e2020) + _e7064.w));
                        let _e7081 = global_5.member[(_e7050 + 3i)];
                        let _e7082 = bitcast<vec4<f32>>(_e7081);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7087 = (_e7082.xyz - abs(_e7077));
                                let _e7092 = min(_e7087.x, min(_e7087.y, _e7087.z));
                                if (_e7092 <= 0f) {
                                    phi_28236_ = 0f;
                                    break;
                                }
                                if (_e7082.w <= 0f) {
                                    phi_28236_ = 1f;
                                    break;
                                }
                                let _e7096 = min((_e7092 / _e7082.w), 1f);
                                phi_28236_ = ((_e7096 * _e7096) * (3f - (2f * _e7096)));
                                break;
                            }
                        }
                        let _e7102 = phi_28236_;
                        if (_e7102 <= 0f) {
                            phi_29069_ = _e7043;
                            phi_29068_ = _e7045;
                            continue;
                        }
                        let _e7107 = global_5.member[(_e7050 + 4i)];
                        let _e7108 = bitcast<vec4<f32>>(_e7107);
                        let _e7112 = global_5.member[(_e7050 + 5i)];
                        let _e7113 = bitcast<vec4<f32>>(_e7112);
                        let _e7117 = vec3<f32>(dot(_e7065, _e7040), dot(_e7069, _e7040), dot(_e7073, _e7040));
                        if (_e7108.w > 0.5f) {
                            let _e7120 = _e7108.xyz;
                            let _e7122 = -(_e7120);
                            let _e7123 = clamp(_e7077, _e7122, _e7120);
                            let _e7127 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7117));
                            let _e7131 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7122, _e7120, step(vec3<f32>(0f, 0f, 0f), _e7117)) - _e7123) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7117, _e7127)), _e7127);
                            let _e7140 = ((_e7123 + (_e7117 * max(min(_e7131.x, min(_e7131.y, _e7131.z)), 0f))) - _e7113.xyz);
                            if (dot(_e7140, _e7140) > 0.000000000001f) {
                                phi_28237_ = normalize(_e7140);
                            } else {
                                phi_28237_ = _e7117;
                            }
                            let _e7145 = phi_28237_;
                            phi_28238_ = _e7145;
                        } else {
                            phi_28238_ = _e7117;
                        }
                        let _e7147 = phi_28238_;
                        let _e7152 = global_5.member[(_e7050 + 6i)][0u];
                        let _e7153 = bitcast<i32>(_e7152);
                        let _e7164 = vec2<f32>(((atan2(_e7147.x, -(_e7147.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7147.y, -1f, 1f)) * 0.31830987f));
                        let _e7165 = (_e5119 * 5f);
                        let _e7167 = min(i32(_e7165), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7169 = local_8[_e7167];
                        let _e7171 = (_e7153 + _e7169.x);
                        let _e7175 = ((_e7164 * vec2<f32>(_e7169.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7176 = floor(_e7175);
                        let _e7177 = (_e7175 - _e7176);
                        let _e7179 = i32(_e7176.x);
                        let _e7181 = i32(_e7176.y);
                        phi_28239_ = _e7179;
                        if (_e7179 < 0i) {
                            phi_28239_ = (_e7179 + _e7169.y);
                        }
                        let _e7186 = phi_28239_;
                        phi_28240_ = _e7186;
                        if (_e7186 >= _e7169.y) {
                            phi_28240_ = (_e7186 - _e7169.y);
                        }
                        let _e7191 = phi_28240_;
                        let _e7192 = (_e7191 + 1i);
                        let _e7194 = select(_e7192, 0i, (_e7192 == _e7169.y));
                        let _e7201 = (_e7171 + (max(_e7181, 0i) * _e7169.y));
                        let _e7202 = (_e7201 + _e7191);
                        let _e7207 = global_5.member[(_e7202 >> bitcast<u32>(1i))];
                        if ((_e7202 & 1i) == 0i) {
                            phi_28246_ = _e7207.xy;
                        } else {
                            phi_28246_ = _e7207.zw;
                        }
                        let _e7213 = phi_28246_;
                        let _e7215 = unpack2x16float(_e7213.x);
                        let _e7222 = (_e7201 + _e7194);
                        let _e7227 = global_5.member[(_e7222 >> bitcast<u32>(1i))];
                        if ((_e7222 & 1i) == 0i) {
                            phi_28248_ = _e7227.xy;
                        } else {
                            phi_28248_ = _e7227.zw;
                        }
                        let _e7233 = phi_28248_;
                        let _e7235 = unpack2x16float(_e7233.x);
                        let _e7243 = (_e7171 + (min((_e7181 + 1i), (_e7169.z - 1i)) * _e7169.y));
                        let _e7244 = (_e7243 + _e7191);
                        let _e7249 = global_5.member[(_e7244 >> bitcast<u32>(1i))];
                        if ((_e7244 & 1i) == 0i) {
                            phi_28251_ = _e7249.xy;
                        } else {
                            phi_28251_ = _e7249.zw;
                        }
                        let _e7255 = phi_28251_;
                        let _e7257 = unpack2x16float(_e7255.x);
                        let _e7264 = (_e7243 + _e7194);
                        let _e7269 = global_5.member[(_e7264 >> bitcast<u32>(1i))];
                        if ((_e7264 & 1i) == 0i) {
                            phi_28252_ = _e7269.xy;
                        } else {
                            phi_28252_ = _e7269.zw;
                        }
                        let _e7275 = phi_28252_;
                        let _e7277 = unpack2x16float(_e7275.x);
                        let _e7285 = vec3(_e7177.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7293 = local_7[(_e7167 + 1i)];
                        let _e7295 = (_e7153 + _e7293.x);
                        let _e7299 = ((_e7164 * vec2<f32>(_e7293.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7300 = floor(_e7299);
                        let _e7301 = (_e7299 - _e7300);
                        let _e7303 = i32(_e7300.x);
                        let _e7305 = i32(_e7300.y);
                        phi_28253_ = _e7303;
                        if (_e7303 < 0i) {
                            phi_28253_ = (_e7303 + _e7293.y);
                        }
                        let _e7310 = phi_28253_;
                        phi_28254_ = _e7310;
                        if (_e7310 >= _e7293.y) {
                            phi_28254_ = (_e7310 - _e7293.y);
                        }
                        let _e7315 = phi_28254_;
                        let _e7316 = (_e7315 + 1i);
                        let _e7318 = select(_e7316, 0i, (_e7316 == _e7293.y));
                        let _e7325 = (_e7295 + (max(_e7305, 0i) * _e7293.y));
                        let _e7326 = (_e7325 + _e7315);
                        let _e7331 = global_5.member[(_e7326 >> bitcast<u32>(1i))];
                        if ((_e7326 & 1i) == 0i) {
                            phi_28260_ = _e7331.xy;
                        } else {
                            phi_28260_ = _e7331.zw;
                        }
                        let _e7337 = phi_28260_;
                        let _e7339 = unpack2x16float(_e7337.x);
                        let _e7346 = (_e7325 + _e7318);
                        let _e7351 = global_5.member[(_e7346 >> bitcast<u32>(1i))];
                        if ((_e7346 & 1i) == 0i) {
                            phi_28262_ = _e7351.xy;
                        } else {
                            phi_28262_ = _e7351.zw;
                        }
                        let _e7357 = phi_28262_;
                        let _e7359 = unpack2x16float(_e7357.x);
                        let _e7367 = (_e7295 + (min((_e7305 + 1i), (_e7293.z - 1i)) * _e7293.y));
                        let _e7368 = (_e7367 + _e7315);
                        let _e7373 = global_5.member[(_e7368 >> bitcast<u32>(1i))];
                        if ((_e7368 & 1i) == 0i) {
                            phi_28265_ = _e7373.xy;
                        } else {
                            phi_28265_ = _e7373.zw;
                        }
                        let _e7379 = phi_28265_;
                        let _e7381 = unpack2x16float(_e7379.x);
                        let _e7388 = (_e7367 + _e7318);
                        let _e7393 = global_5.member[(_e7388 >> bitcast<u32>(1i))];
                        if ((_e7388 & 1i) == 0i) {
                            phi_28266_ = _e7393.xy;
                        } else {
                            phi_28266_ = _e7393.zw;
                        }
                        let _e7399 = phi_28266_;
                        let _e7401 = unpack2x16float(_e7399.x);
                        let _e7409 = vec3(_e7301.x);
                        let _e7422 = (_e7102 * (1f - _e7045));
                        phi_29069_ = (_e7043 + ((mix(mix(mix(vec3<f32>(_e7215.x, _e7215.y, unpack2x16float(_e7213.y).x), vec3<f32>(_e7235.x, _e7235.y, unpack2x16float(_e7233.y).x), _e7285), mix(vec3<f32>(_e7257.x, _e7257.y, unpack2x16float(_e7255.y).x), vec3<f32>(_e7277.x, _e7277.y, unpack2x16float(_e7275.y).x), _e7285), vec3(_e7177.y)), mix(mix(vec3<f32>(_e7339.x, _e7339.y, unpack2x16float(_e7337.y).x), vec3<f32>(_e7359.x, _e7359.y, unpack2x16float(_e7357.y).x), _e7409), mix(vec3<f32>(_e7381.x, _e7381.y, unpack2x16float(_e7379.y).x), vec3<f32>(_e7401.x, _e7401.y, unpack2x16float(_e7399.y).x), _e7409), vec3(_e7301.y)), vec3((_e7165 - f32(_e7167)))) * _e7113.w) * _e7422));
                        phi_29068_ = (_e7045 + _e7422);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7427 = phi_29069_;
                        let _e7429 = phi_29068_;
                        phi_28301_ = _e7427;
                        phi_28235_ = _e7429;
                        phi_28234_ = (_e7047 + 1i);
                    }
                }
                let _e7432 = local_69;
                let _e7436 = local_70;
                let _e7437 = (_e7436 + (_e7038 * (1f - _e7432)));
                phi_6111_ = _e2815;
                if _e2815 {
                    let _e7440 = global.member_33[2u];
                    phi_6111_ = (_e7440 > 0.5f);
                }
                let _e7443 = phi_6111_;
                phi_28411_ = _e7437;
                if _e7443 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7446 = global.member_31;
                            let _e7447 = _e7446.xyz;
                            let _e7450 = global.member_33[0u];
                            let _e7455 = global.member_31[3u];
                            let _e7464 = global.member_32[1u];
                            let _e7470 = global.member_32[0u];
                            let _e7473 = (((_e7470 * (1f - smoothstep((_e7450 * 0.5f), _e7450, abs((dot(_e7447, _e2020) - _e7455))))) * smoothstep(0.5f, 0.9f, dot(_e2027, _e7447))) * (1f - smoothstep((_e7464 * 0.5f), _e7464, _e5119)));
                            if (_e7473 <= 0f) {
                                phi_28377_ = _e7437;
                                break;
                            }
                            let _e7480 = global.member_32[3u];
                            let _e7482 = (_e2020 + ((_e2012 - (_e7447 * dot(_e2012, _e7447))) * _e7480));
                            let _e7484 = global.member_30;
                            let _e7489 = (_e7484 * vec4<f32>(_e7482.x, _e7482.y, _e7482.z, 1f));
                            let _e7501 = global.member_32[2u];
                            phi_28376_ = 0f;
                            phi_28375_ = vec3<f32>(0f, 0f, 0f);
                            phi_28374_ = 0i;
                            loop {
                                let _e7504 = phi_28376_;
                                let _e7506 = phi_28375_;
                                let _e7508 = phi_28374_;
                                local_71 = _e7506;
                                local_72 = _e7504;
                                if (_e7508 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7510 = f32(_e7508);
                                    let _e7515 = (_e7510 * 2.3999631f);
                                    let _e7519 = global.member_33[1u];
                                    let _e7524 = ((((vec2<f32>(_e7489.x, -(_e7489.y)) / vec2(_e7489.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e7515) * _e7519), sin(_e7515)) * (sqrt(((_e7510 + 0.5f) * 0.083333336f)) * (_e7501 * _e5119))));
                                    let _e7526 = min(_e7524, (vec2<f32>(1f, 1f) - _e7524));
                                    let _e7530 = smoothstep(0f, 0.04f, min(_e7526.x, _e7526.y));
                                    let _e7532 = textureSampleLevel(global_26, global_11, clamp(_e7524, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e7533 = _e7532.xyz;
                                    phi_28376_ = (_e7504 + (_e7532.w * _e7530));
                                    phi_28375_ = (_e7506 + ((_e7533 / (vec3<f32>(1f, 1f, 1f) - min(_e7533, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7530));
                                    phi_28374_ = (_e7508 + 1i);
                                }
                            }
                            let _e7544 = local_71;
                            let _e7547 = local_72;
                            phi_28377_ = mix(_e7437, ((_e7544 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7437 * (1f - (_e7547 * 0.083333336f)))), vec3(_e7473));
                            break;
                        }
                    }
                    let _e7555 = phi_28377_;
                    phi_28411_ = _e7555;
                }
                let _e7557 = phi_28411_;
                phi_28410_ = _e7557;
            }
            let _e7559 = phi_28410_;
            phi_28669_ = (_e5588 + (((_e5583 * (_e6873 - _e5452)) + (_e5581 * (_e7559 - _e5576))) * _e2901));
        }
        let _e7568 = phi_28669_;
        let _e7571 = global.member_13[3u];
        phi_28747_ = _e7568;
        if (_e7571 > 0.5f) {
            let _e7574 = global.member_11;
            let _e7579 = global.member_11[3u];
            let _e7581 = global_3;
            let _e7582 = _e7581.xy;
            let _e7584 = global.member_12;
            let _e7589 = global.member_13;
            let _e7592 = clamp(floor((_e7582 * _e7584.xy)), vec2<f32>(0f, 0f), (_e7589.xy - vec2<f32>(1f, 1f)));
            let _e7597 = global.member_12[2u];
            let _e7601 = global.member_12[3u];
            let _e7606 = global.member_13[2u];
            let _e7611 = global.member_13[1u];
            let _e7617 = global.member_13[0u];
            let _e7621 = u32(((((clamp(floor(((log2(max((dot(_e7574.xyz, _e2020) + _e7579), 0.000001f)) * _e7597) + _e7601)), 0f, (_e7606 - 1f)) * _e7611) + _e7592.y) * _e7617) + _e7592.x));
            let _e7628 = global_24.member[(_e7621 >> bitcast<u32>(2i))][(_e7621 & 3u)];
            let _e7629 = (_e7628 & 65535u);
            phi_28668_ = _e7568;
            phi_28512_ = _e7629;
            loop {
                let _e7633 = phi_28668_;
                let _e7635 = phi_28512_;
                local_95 = _e7633;
                if (_e7635 < (_e7629 + (_e7628 >> bitcast<u32>(16i)))) {
                    let _e7638 = (_e7635 / 3u);
                    let _e7645 = global_25.member[(_e7638 >> bitcast<u32>(2i))][(_e7638 & 3u)];
                    let _e7651 = ((_e7645 >> bitcast<u32>(((_e7635 - (_e7638 * 3u)) * 10u))) & 1023u);
                    let _e7654 = global_21.member[_e7651];
                    let _e7656 = (_e7654.xyz - _e2020);
                    let _e7657 = dot(_e7656, _e7656);
                    let _e7659 = (_e7657 * _e7654.w);
                    let _e7662 = clamp((1f - (_e7659 * _e7659)), 0f, 1f);
                    let _e7665 = (_e7656 * inverseSqrt(max(_e7657, 0.00000001f)));
                    let _e7668 = global_22.member[_e7651];
                    let _e7671 = global_23.member[_e7651];
                    let _e7679 = clamp(((dot(-(_e7665), _e7671.xyz) * _e7668.w) + _e7671.w), 0f, 1f);
                    let _e7686 = (_e7668.xyz * ((((_e7662 * _e7662) * _e7679) * _e7679) / max(_e7657, 0.0001f)));
                    phi_28666_ = _e7686;
                    if _e2030 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7690 = global.member_21[2u];
                                let _e7691 = u32(_e7690);
                                if (_e7651 < _e7691) {
                                    let _e7695 = global.member_26[_e7651];
                                    let _e7698 = global.member_15[_e7651];
                                    let _e7707 = (_e7695.z * max((_e7698 * vec4<f32>(_e2020.x, _e2020.y, _e2020.z, 1f)).w, 0f));
                                    let _e7710 = global.member_25[0u];
                                    let _e7716 = global.member_25[1u];
                                    let _e7719 = ((_e2020 + (_e2027 * (_e7707 * _e7710))) + (_e7665 * (_e7707 * _e7716)));
                                    let _e7724 = (_e7698 * vec4<f32>(_e7719.x, _e7719.y, _e7719.z, 1f));
                                    if (_e7724.w <= 0f) {
                                        phi_28549_ = 1f;
                                        break;
                                    }
                                    let _e7729 = (_e7724.xyz / vec3(_e7724.w));
                                    let _e7731 = (_e7729.x < 0f);
                                    phi_20461_ = _e7731;
                                    if !(_e7731) {
                                        phi_20461_ = (_e7729.x > 1f);
                                    }
                                    let _e7735 = phi_20461_;
                                    phi_20468_ = _e7735;
                                    if !(_e7735) {
                                        phi_20468_ = (_e7729.y < 0f);
                                    }
                                    let _e7740 = phi_20468_;
                                    phi_20475_ = _e7740;
                                    if !(_e7740) {
                                        phi_20475_ = (_e7729.y > 1f);
                                    }
                                    let _e7745 = phi_20475_;
                                    phi_20482_ = _e7745;
                                    if !(_e7745) {
                                        phi_20482_ = (_e7729.z > 1f);
                                    }
                                    let _e7750 = phi_20482_;
                                    if _e7750 {
                                        phi_28549_ = 1f;
                                        break;
                                    }
                                    let _e7753 = _e7695.xy;
                                    let _e7755 = global.member_23;
                                    let _e7756 = _e7755.zw;
                                    let _e7759 = global.member_25[3u];
                                    let _e7761 = (_e7753 + (_e7729.xy * _e7756));
                                    let _e7763 = global.member_22;
                                    let _e7764 = _e7763.xy;
                                    let _e7765 = (_e7764 * 0.5f);
                                    let _e7766 = (_e7753 + _e7765);
                                    let _e7768 = ((_e7753 + _e7756) - _e7765);
                                    let _e7773 = vec4<f32>(_e7766.x, _e7766.y, _e7768.x, _e7768.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7777 = global.member_25[2u];
                                            let _e7778 = i32(_e7777);
                                            if (_e7778 > 0i) {
                                                let _e7783 = global.member_10[3u];
                                                let _e7791 = (fract((52.982918f * fract(dot((_e7582 + vec2((5.588238f * _e7783))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_28548_ = vec2<f32>(cos(_e7791), sin(_e7791));
                                                phi_28546_ = 0f;
                                                phi_28545_ = 0f;
                                                phi_28544_ = 0i;
                                                loop {
                                                    let _e7798 = phi_28548_;
                                                    let _e7800 = phi_28546_;
                                                    let _e7802 = phi_28545_;
                                                    let _e7804 = phi_28544_;
                                                    local_73 = _e7802;
                                                    local_74 = _e7800;
                                                    if (_e7804 < _e7778) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7808 = ((f32(_e7804) + 0.5f) * (1f / f32(_e7778)));
                                                        let _e7812 = (1f - (0.5f * _e7808));
                                                        let _e7817 = clamp((_e7761 + ((_e7798 * sqrt(_e7808)) * (_e7764 * _e7759))), _e7773.xy, _e7773.zw);
                                                        let _e7822 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7817.x, _e7817.y, _e7729.z).xy, _e7729.z);
                                                        phi_28548_ = vec2<f32>(((_e7798.x * -0.7373688f) - (_e7798.y * 0.6754903f)), ((_e7798.x * 0.6754903f) + (_e7798.y * -0.7373688f)));
                                                        phi_28546_ = (_e7800 + _e7812);
                                                        phi_28545_ = (_e7802 + (_e7812 * _e7822));
                                                        phi_28544_ = (_e7804 + 1i);
                                                    }
                                                }
                                                let _e7837 = local_73;
                                                let _e7839 = local_74;
                                                phi_28547_ = (_e7837 / _e7839);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7844 = global.member_22[2u];
                                                    let _e7845 = i32(_e7844);
                                                    if (_e7845 <= 0i) {
                                                        let _e7849 = clamp(_e7761, _e7773.xy, _e7773.zw);
                                                        let _e7854 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7849.x, _e7849.y, _e7729.z).xy, _e7729.z);
                                                        phi_28543_ = _e7854;
                                                        break;
                                                    }
                                                    let _e7856 = ((_e7761 / _e7764) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7857 = floor(_e7856);
                                                    let _e7858 = (_e7856 - _e7857);
                                                    let _e7860 = (_e7845 == 1i);
                                                    if _e7860 {
                                                        let _e7861 = (_e7858 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7861);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7861);
                                                        let _e7867 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7858) / _e7867) - vec2<f32>(1f, 1f));
                                                        let _e7871 = local_3[1i];
                                                        local_4[1i] = ((_e7858 / _e7871) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7875 = (_e7858 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7875);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7875);
                                                        let _e7883 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7858 * 2f)) / _e7883) - vec2<f32>(2f, 2f));
                                                        let _e7888 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7858) / _e7888);
                                                        let _e7891 = local_3[2i];
                                                        local_4[2i] = ((_e7858 / _e7891) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7896 = select(3i, 2i, _e7860);
                                                    phi_28536_ = 0f;
                                                    phi_28533_ = 0i;
                                                    loop {
                                                        let _e7898 = phi_28536_;
                                                        let _e7900 = phi_28533_;
                                                        local_75 = _e7898;
                                                        if (_e7900 < _e7896) {
                                                            phi_28542_ = _e7898;
                                                            phi_28539_ = 0i;
                                                            loop {
                                                                let _e7903 = phi_28542_;
                                                                let _e7905 = phi_28539_;
                                                                local_93 = _e7903;
                                                                if (_e7905 < _e7896) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7909 = local_4[_e7905][0u];
                                                                    let _e7912 = local_4[_e7900][1u];
                                                                    let _e7918 = clamp((_e7764 * ((_e7857 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7909, _e7912))), _e7773.xy, _e7773.zw);
                                                                    let _e7921 = local_3[_e7905][0u];
                                                                    let _e7924 = local_3[_e7900][1u];
                                                                    let _e7930 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7918.x, _e7918.y, _e7729.z).xy, _e7729.z);
                                                                    phi_28542_ = (_e7903 + ((_e7921 * _e7924) * _e7930));
                                                                    phi_28539_ = (_e7905 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10066 = local_93;
                                                            phi_28536_ = _e10066;
                                                            phi_28533_ = (_e7900 + 1i);
                                                        }
                                                    }
                                                    let _e7936 = local_75;
                                                    phi_28543_ = (_e7936 * select(0.0069444445f, 0.0625f, _e7860));
                                                    break;
                                                }
                                            }
                                            let _e7939 = phi_28543_;
                                            phi_28547_ = _e7939;
                                            break;
                                        }
                                    }
                                    let _e7941 = phi_28547_;
                                    phi_28549_ = _e7941;
                                    break;
                                }
                                let _e7942 = (_e7651 - _e7691);
                                let _e7945 = global.member_21[3u];
                                if (_e7942 >= u32(_e7945)) {
                                    phi_28549_ = 1f;
                                    break;
                                }
                                let _e7950 = global.member_27[_e7942];
                                let _e7953 = global.member_28[_e7942];
                                let _e7955 = _e7950.xyz;
                                let _e7958 = (_e7950.w * length((_e2020 - _e7955)));
                                let _e7961 = global.member_25[0u];
                                let _e7967 = global.member_25[1u];
                                let _e7971 = (((_e2020 + (_e2027 * (_e7958 * _e7961))) + (_e7665 * (_e7958 * _e7967))) - _e7955);
                                let _e7972 = abs(_e7971);
                                let _e7975 = (_e7972.x >= _e7972.y);
                                phi_20554_ = _e7975;
                                if _e7975 {
                                    phi_20554_ = (_e7972.x >= _e7972.z);
                                }
                                let _e7979 = phi_20554_;
                                if _e7979 {
                                    phi_28515_ = select(1i, 0i, (_e7971.x > 0f));
                                    phi_28513_ = _e7972.x;
                                } else {
                                    let _e7984 = (_e7972.y >= _e7972.z);
                                    if _e7984 {
                                        phi_28516_ = select(3i, 2i, (_e7971.y > 0f));
                                    } else {
                                        phi_28516_ = select(5i, 4i, (_e7971.z > 0f));
                                    }
                                    let _e7992 = phi_28516_;
                                    phi_28515_ = _e7992;
                                    phi_28513_ = select(_e7972.z, _e7972.y, _e7984);
                                }
                                let _e7995 = phi_28515_;
                                let _e7997 = phi_28513_;
                                if (_e7997 <= 0f) {
                                    phi_28549_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e8000 = local_5[_e7995];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e8003 = local_6[_e7995];
                                let _e8008 = global.member_24[2u];
                                let _e8011 = (vec2<f32>(dot(_e7971, _e8000), dot(_e7971, _e8003)) / vec2((_e7997 * _e8008)));
                                let _e8015 = (_e7953.z + (_e7953.w / _e7997));
                                if (_e8015 > 1f) {
                                    phi_28549_ = 1f;
                                    break;
                                }
                                let _e8030 = global.member_24;
                                let _e8031 = _e8030.xy;
                                let _e8033 = (_e7953.xy + (vec2<f32>(f32((_e7995 - (i32(floor((f32(_e7995) / f32(3i)))) * 3i))), f32((_e7995 / 3i))) * _e8031));
                                let _e8043 = global.member_25[3u];
                                let _e8045 = (_e8033 + (vec2<f32>((0.5f + (0.5f * _e8011.x)), (0.5f - (0.5f * _e8011.y))) * _e8031));
                                let _e8047 = global.member_22;
                                let _e8048 = _e8047.xy;
                                let _e8049 = (_e8048 * 0.5f);
                                let _e8050 = (_e8033 + _e8049);
                                let _e8052 = ((_e8033 + _e8031) - _e8049);
                                let _e8057 = vec4<f32>(_e8050.x, _e8050.y, _e8052.x, _e8052.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8061 = global.member_25[2u];
                                        let _e8062 = i32(_e8061);
                                        if (_e8062 > 0i) {
                                            let _e8067 = global.member_10[3u];
                                            let _e8075 = (fract((52.982918f * fract(dot((_e7582 + vec2((5.588238f * _e8067))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28532_ = vec2<f32>(cos(_e8075), sin(_e8075));
                                            phi_28530_ = 0f;
                                            phi_28529_ = 0f;
                                            phi_28528_ = 0i;
                                            loop {
                                                let _e8082 = phi_28532_;
                                                let _e8084 = phi_28530_;
                                                let _e8086 = phi_28529_;
                                                let _e8088 = phi_28528_;
                                                local_76 = _e8086;
                                                local_77 = _e8084;
                                                if (_e8088 < _e8062) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8092 = ((f32(_e8088) + 0.5f) * (1f / f32(_e8062)));
                                                    let _e8096 = (1f - (0.5f * _e8092));
                                                    let _e8101 = clamp((_e8045 + ((_e8082 * sqrt(_e8092)) * (_e8048 * _e8043))), _e8057.xy, _e8057.zw);
                                                    let _e8106 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8101.x, _e8101.y, _e8015).xy, _e8015);
                                                    phi_28532_ = vec2<f32>(((_e8082.x * -0.7373688f) - (_e8082.y * 0.6754903f)), ((_e8082.x * 0.6754903f) + (_e8082.y * -0.7373688f)));
                                                    phi_28530_ = (_e8084 + _e8096);
                                                    phi_28529_ = (_e8086 + (_e8096 * _e8106));
                                                    phi_28528_ = (_e8088 + 1i);
                                                }
                                            }
                                            let _e8121 = local_76;
                                            let _e8123 = local_77;
                                            phi_28531_ = (_e8121 / _e8123);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8128 = global.member_22[2u];
                                                let _e8129 = i32(_e8128);
                                                if (_e8129 <= 0i) {
                                                    let _e8133 = clamp(_e8045, _e8057.xy, _e8057.zw);
                                                    let _e8138 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8133.x, _e8133.y, _e8015).xy, _e8015);
                                                    phi_28527_ = _e8138;
                                                    break;
                                                }
                                                let _e8140 = ((_e8045 / _e8048) + vec2<f32>(0.5f, 0.5f));
                                                let _e8141 = floor(_e8140);
                                                let _e8142 = (_e8140 - _e8141);
                                                let _e8144 = (_e8129 == 1i);
                                                if _e8144 {
                                                    let _e8145 = (_e8142 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8145);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8145);
                                                    let _e8151 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8142) / _e8151) - vec2<f32>(1f, 1f));
                                                    let _e8155 = local_1[1i];
                                                    local_2[1i] = ((_e8142 / _e8155) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8159 = (_e8142 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8159);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8159);
                                                    let _e8167 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8142 * 2f)) / _e8167) - vec2<f32>(2f, 2f));
                                                    let _e8172 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8142) / _e8172);
                                                    let _e8175 = local_1[2i];
                                                    local_2[2i] = ((_e8142 / _e8175) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8180 = select(3i, 2i, _e8144);
                                                phi_28520_ = 0f;
                                                phi_28517_ = 0i;
                                                loop {
                                                    let _e8182 = phi_28520_;
                                                    let _e8184 = phi_28517_;
                                                    local_78 = _e8182;
                                                    if (_e8184 < _e8180) {
                                                        phi_28526_ = _e8182;
                                                        phi_28523_ = 0i;
                                                        loop {
                                                            let _e8187 = phi_28526_;
                                                            let _e8189 = phi_28523_;
                                                            local_94 = _e8187;
                                                            if (_e8189 < _e8180) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8193 = local_2[_e8189][0u];
                                                                let _e8196 = local_2[_e8184][1u];
                                                                let _e8202 = clamp((_e8048 * ((_e8141 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8193, _e8196))), _e8057.xy, _e8057.zw);
                                                                let _e8205 = local_1[_e8189][0u];
                                                                let _e8208 = local_1[_e8184][1u];
                                                                let _e8214 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8202.x, _e8202.y, _e8015).xy, _e8015);
                                                                phi_28526_ = (_e8187 + ((_e8205 * _e8208) * _e8214));
                                                                phi_28523_ = (_e8189 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10085 = local_94;
                                                        phi_28520_ = _e10085;
                                                        phi_28517_ = (_e8184 + 1i);
                                                    }
                                                }
                                                let _e8220 = local_78;
                                                phi_28527_ = (_e8220 * select(0.0069444445f, 0.0625f, _e8144));
                                                break;
                                            }
                                        }
                                        let _e8223 = phi_28527_;
                                        phi_28531_ = _e8223;
                                        break;
                                    }
                                }
                                let _e8225 = phi_28531_;
                                phi_28549_ = _e8225;
                                break;
                            }
                        }
                        let _e8227 = phi_28549_;
                        phi_28666_ = (_e7686 * _e8227);
                    }
                    let _e8230 = phi_28666_;
                    let _e8232 = normalize((_e7665 + _e2022));
                    let _e8234 = clamp(dot(_e2012, _e7665), 0f, 1f);
                    let _e8236 = clamp(dot(_e2012, _e8232), 0f, 1f);
                    let _e8242 = (_e5128 + (_e5165 * pow((1f - clamp(dot(_e2022, _e8232), 0f, 1f)), 5f)));
                    let _e8245 = (((_e8236 * _e8236) * _e5170) + 1f);
                    local_92 = (_e7633 + (((((vec3<f32>(1f, 1f, 1f) - _e8242) * _e5126) + ((_e8242 * ((_e5168 / ((3.1415927f * _e8245) * _e8245)) * (0.5f / max(((_e8234 * _e5180) + (_e5160 * sqrt((((_e8234 * _e8234) * _e5177) + _e5168)))), 0.00001f)))) * 3.1415927f)) * _e8234) * _e8230));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10052 = local_92;
                    phi_28668_ = _e10052;
                    phi_28512_ = (_e7635 + bitcast<u32>(1i));
                }
            }
            let _e10096 = local_95;
            phi_28747_ = _e10096;
        }
        let _e8270 = phi_28747_;
        phi_28748_ = _e5123;
        phi_28743_ = _e8270;
    }
    let _e8272 = phi_28748_;
    let _e8274 = phi_28743_;
    let _e8277 = global_14.member_1[1u];
    let _e8281 = global_14.member_5;
    let _e8283 = textureSample(global_34, global_11, _e353);
    let _e8286 = global_31;
    let _e8291 = global_33[2u];
    let _e8295 = -(length(_e2021));
    let _e8298 = global.member_7[3u];
    let _e8304 = global.member_9[3u];
    phi_28833_ = (1f - exp((_e8295 * _e8298)));
    if (_e8304 != 0f) {
        let _e8308 = (_e8304 * (_e2020 - _e2019).y);
        if (abs(_e8308) < 0.0001f) {
            phi_28830_ = (1f - (0.5f * _e8308));
        } else {
            phi_28830_ = ((1f - exp(min(-(_e8308), 60f))) / _e8308);
        }
        let _e8319 = phi_28830_;
        let _e8323 = global.member_6[1u];
        let _e8326 = global.member_6[3u];
        phi_28833_ = (1f - exp(((_e8295 * (_e8298 * exp(min((-(_e8304) * (_e8323 - _e8326)), 30f)))) * _e8319)));
    }
    let _e8337 = phi_28833_;
    let _e8339 = global.member_7;
    let _e8345 = global.member_34[2u];
    phi_28884_ = mix((mix(_e8274, _e8272, vec3(_e8277)) + (((_e8281.xyz * _e8283.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8286.yzw)) * _e8291)), _e8339.xyz, vec3(_e8337));
    if (_e8345 > 0.5f) {
        let _e8349 = global.member_29[0u];
        if (_e8349 > 0.5f) {
            let _e8352 = global.member_29;
            let _e8359 = ((_e8352.z * _e2012.x) - (_e8352.w * _e2012.z));
            let _e8363 = ((_e8352.w * _e2012.x) + (_e8352.z * _e2012.z));
            let _e8367 = (1.092548f * _e8359);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2012.y), (0.488603f * _e8363), (0.488603f * _e8359), (_e8367 * _e2012.y), ((1.092548f * _e2012.y) * _e8363), (0.315392f * (((3f * _e8363) * _e8363) - 1f)), (_e8367 * _e8363), (0.546274f * ((_e8359 * _e8359) - (_e2012.y * _e2012.y))));
            phi_28843_ = vec3<f32>(0f, 0f, 0f);
            phi_28842_ = 0i;
            loop {
                let _e8382 = phi_28843_;
                let _e8384 = phi_28842_;
                local_79 = _e8382;
                if (_e8384 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8388 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e8384, 0i)), 0i);
                    let _e8391 = local[_e8384];
                    phi_28843_ = (_e8382 + (_e8388.xyz * _e8391));
                    phi_28842_ = (_e8384 + 1i);
                }
            }
            let _e8396 = local_79;
            let _e8400 = global.member_29[1u];
            phi_28844_ = (max(_e8396, vec3<f32>(0f, 0f, 0f)) * _e8400);
        } else {
            let _e8403 = global.member_9;
            let _e8406 = global.member_8;
            let _e8415 = global.member_8[3u];
            phi_28844_ = (mix(_e8403.xyz, _e8406.xyz, vec3(((_e2012.y * 0.5f) + 0.5f))) * _e8415);
        }
        let _e8418 = phi_28844_;
        let _e8421 = global.member_34[1u];
        phi_28849_ = _e8418;
        if (_e8421 > 0.5f) {
            let _e8426 = global.member_34[0u];
            phi_28848_ = _e8418;
            phi_28847_ = 0i;
            loop {
                let _e8429 = phi_28848_;
                let _e8431 = phi_28847_;
                local_96 = _e8429;
                if (_e8431 < i32(_e8421)) {
                    let _e8434 = (8i * (i32(_e8426) + _e8431));
                    let _e8438 = global_5.member[(_e8434 + 3i)];
                    let _e8439 = bitcast<vec4<f32>>(_e8438);
                    let _e8442 = global_5.member[_e8434];
                    let _e8443 = bitcast<vec4<f32>>(_e8442);
                    let _e8447 = global_5.member[(_e8434 + 1i)];
                    let _e8448 = bitcast<vec4<f32>>(_e8447);
                    let _e8452 = global_5.member[(_e8434 + 2i)];
                    let _e8453 = bitcast<vec4<f32>>(_e8452);
                    let _e8454 = _e8443.xyz;
                    let _e8458 = _e8448.xyz;
                    let _e8462 = _e8453.xyz;
                    let _e8466 = vec3<f32>((dot(_e8454, _e2020) + _e8443.w), (dot(_e8458, _e2020) + _e8448.w), (dot(_e8462, _e2020) + _e8453.w));
                    let _e8467 = _e8439.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8471 = (_e8467 - abs(_e8466));
                            let _e8476 = min(_e8471.x, min(_e8471.y, _e8471.z));
                            if (_e8476 <= 0f) {
                                phi_28887_ = 0f;
                                break;
                            }
                            if (_e8439.w <= 0f) {
                                phi_28887_ = 1f;
                                break;
                            }
                            let _e8480 = min((_e8476 / _e8439.w), 1f);
                            phi_28887_ = ((_e8480 * _e8480) * (3f - (2f * _e8480)));
                            break;
                        }
                    }
                    let _e8486 = phi_28887_;
                    if (_e8486 <= 0f) {
                        phi_29098_ = _e8429;
                        continue;
                    }
                    let _e8491 = global_5.member[(_e8434 + 4i)];
                    let _e8493 = bitcast<vec4<f32>>(_e8491).xyz;
                    let _e8497 = global_5.member[(_e8434 + 5i)];
                    let _e8498 = bitcast<vec4<f32>>(_e8497);
                    let _e8503 = global_5.member[(_e8434 + 6i)][0u];
                    let _e8504 = bitcast<i32>(_e8503);
                    let _e8505 = dot(_e8454, _e2012);
                    let _e8506 = dot(_e8458, _e2012);
                    let _e8507 = dot(_e8462, _e2012);
                    let _e8508 = vec3<f32>(_e8505, _e8506, _e8507);
                    let _e8514 = ((_e2020 + (_e2012 * _e8498.x)) + (_e2022 * _e8498.y));
                    let _e8529 = clamp(((((vec3<f32>((dot(_e8454, _e8514) + _e8443.w), (dot(_e8458, _e8514) + _e8448.w), (dot(_e8462, _e8514) + _e8453.w)) + _e8467) / max((_e8467 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e8493) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e8493 - vec3<f32>(1f, 1f, 1f)));
                    let _e8530 = vec3<i32>(_e8493);
                    let _e8534 = min(vec3<i32>(_e8529), max((_e8530 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e8536 = (_e8529 - vec3<f32>(_e8534));
                    let _e8537 = (0.488603f * _e8506);
                    let _e8538 = (0.488603f * _e8507);
                    let _e8539 = (0.488603f * _e8505);
                    let _e8540 = (1.092548f * _e8505);
                    let _e8541 = (_e8540 * _e8506);
                    let _e8543 = ((1.092548f * _e8506) * _e8507);
                    let _e8547 = (0.315392f * (((3f * _e8507) * _e8507) - 1f));
                    let _e8548 = (_e8540 * _e8507);
                    let _e8552 = (0.546274f * ((_e8505 * _e8505) - (_e8506 * _e8506)));
                    let _e8553 = (_e8530 - vec3<i32>(1i, 1i, 1i));
                    let _e8554 = min(_e8534, _e8553);
                    let _e8565 = (_e8504 + ((_e8554.x + (_e8530.x * (_e8554.y + (_e8530.y * _e8554.z)))) * 4i));
                    let _e8566 = (vec3<f32>(1f, 1f, 1f) - _e8536);
                    let _e8573 = ((((((vec3<f32>(_e8554) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8493) * _e8467) * 2f) - _e8467) - _e8466);
                    let _e8579 = (dot((_e8573 * inverseSqrt(max(dot(_e8573, _e8573), 0.0000000001f))), _e8508) + 1f);
                    let _e8582 = (_e8566.x * _e8566.y);
                    let _e8589 = (_e8565 + 3i);
                    let _e8593 = global_5.member[_e8589][1u];
                    let _e8598 = (((_e8582 * _e8566.z) * ((0.25f * (_e8579 * _e8579)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8593).y > 0.5f)));
                    let _e8601 = global_5.member[_e8565];
                    let _e8605 = global_5.member[(_e8565 + 1i)];
                    let _e8609 = global_5.member[(_e8565 + 2i)];
                    let _e8612 = global_5.member[_e8589];
                    let _e8614 = unpack2x16float(_e8601.x);
                    let _e8616 = unpack2x16float(_e8601.y);
                    let _e8618 = unpack2x16float(_e8601.z);
                    let _e8620 = unpack2x16float(_e8601.w);
                    let _e8622 = unpack2x16float(_e8605.x);
                    let _e8624 = unpack2x16float(_e8605.y);
                    let _e8626 = unpack2x16float(_e8605.z);
                    let _e8628 = unpack2x16float(_e8605.w);
                    let _e8630 = unpack2x16float(_e8609.x);
                    let _e8632 = unpack2x16float(_e8609.y);
                    let _e8634 = unpack2x16float(_e8609.z);
                    let _e8636 = unpack2x16float(_e8609.w);
                    let _e8638 = unpack2x16float(_e8612.x);
                    let _e8694 = ((((((((((vec3<f32>(_e8614.x, _e8614.y, _e8616.x) * 0.282095f) + (vec3<f32>(_e8616.y, _e8618.x, _e8618.y) * _e8537)) + (vec3<f32>(_e8620.x, _e8620.y, _e8622.x) * _e8538)) + (vec3<f32>(_e8622.y, _e8624.x, _e8624.y) * _e8539)) + (vec3<f32>(_e8626.x, _e8626.y, _e8628.x) * _e8541)) + (vec3<f32>(_e8628.y, _e8630.x, _e8630.y) * _e8543)) + (vec3<f32>(_e8632.x, _e8632.y, _e8634.x) * _e8547)) + (vec3<f32>(_e8634.y, _e8636.x, _e8636.y) * _e8548)) + (vec3<f32>(_e8638.x, _e8638.y, unpack2x16float(_e8612.y).x) * _e8552)) * _e8598);
                    let _e8700 = min((_e8534 + vec3<i32>(1i, 0i, 0i)), _e8553);
                    let _e8709 = (_e8504 + ((_e8700.x + (_e8530.x * (_e8700.y + (_e8530.y * _e8700.z)))) * 4i));
                    let _e8716 = ((((((vec3<f32>(_e8700) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8493) * _e8467) * 2f) - _e8467) - _e8466);
                    let _e8722 = (dot((_e8716 * inverseSqrt(max(dot(_e8716, _e8716), 0.0000000001f))), _e8508) + 1f);
                    let _e8724 = (_e8536.x * _e8566.y);
                    let _e8730 = (_e8709 + 3i);
                    let _e8734 = global_5.member[_e8730][1u];
                    let _e8739 = (((_e8724 * _e8566.z) * ((0.25f * (_e8722 * _e8722)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8734).y > 0.5f)));
                    let _e8742 = global_5.member[_e8709];
                    let _e8746 = global_5.member[(_e8709 + 1i)];
                    let _e8750 = global_5.member[(_e8709 + 2i)];
                    let _e8753 = global_5.member[_e8730];
                    let _e8755 = unpack2x16float(_e8742.x);
                    let _e8757 = unpack2x16float(_e8742.y);
                    let _e8759 = unpack2x16float(_e8742.z);
                    let _e8761 = unpack2x16float(_e8742.w);
                    let _e8763 = unpack2x16float(_e8746.x);
                    let _e8765 = unpack2x16float(_e8746.y);
                    let _e8767 = unpack2x16float(_e8746.z);
                    let _e8769 = unpack2x16float(_e8746.w);
                    let _e8771 = unpack2x16float(_e8750.x);
                    let _e8773 = unpack2x16float(_e8750.y);
                    let _e8775 = unpack2x16float(_e8750.z);
                    let _e8777 = unpack2x16float(_e8750.w);
                    let _e8779 = unpack2x16float(_e8753.x);
                    let _e8835 = ((((((((((vec3<f32>(_e8755.x, _e8755.y, _e8757.x) * 0.282095f) + (vec3<f32>(_e8757.y, _e8759.x, _e8759.y) * _e8537)) + (vec3<f32>(_e8761.x, _e8761.y, _e8763.x) * _e8538)) + (vec3<f32>(_e8763.y, _e8765.x, _e8765.y) * _e8539)) + (vec3<f32>(_e8767.x, _e8767.y, _e8769.x) * _e8541)) + (vec3<f32>(_e8769.y, _e8771.x, _e8771.y) * _e8543)) + (vec3<f32>(_e8773.x, _e8773.y, _e8775.x) * _e8547)) + (vec3<f32>(_e8775.y, _e8777.x, _e8777.y) * _e8548)) + (vec3<f32>(_e8779.x, _e8779.y, unpack2x16float(_e8753.y).x) * _e8552)) * _e8739);
                    let _e8842 = min((_e8534 + vec3<i32>(0i, 1i, 0i)), _e8553);
                    let _e8851 = (_e8504 + ((_e8842.x + (_e8530.x * (_e8842.y + (_e8530.y * _e8842.z)))) * 4i));
                    let _e8858 = ((((((vec3<f32>(_e8842) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8493) * _e8467) * 2f) - _e8467) - _e8466);
                    let _e8864 = (dot((_e8858 * inverseSqrt(max(dot(_e8858, _e8858), 0.0000000001f))), _e8508) + 1f);
                    let _e8866 = (_e8566.x * _e8536.y);
                    let _e8872 = (_e8851 + 3i);
                    let _e8876 = global_5.member[_e8872][1u];
                    let _e8881 = (((_e8866 * _e8566.z) * ((0.25f * (_e8864 * _e8864)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8876).y > 0.5f)));
                    let _e8884 = global_5.member[_e8851];
                    let _e8888 = global_5.member[(_e8851 + 1i)];
                    let _e8892 = global_5.member[(_e8851 + 2i)];
                    let _e8895 = global_5.member[_e8872];
                    let _e8897 = unpack2x16float(_e8884.x);
                    let _e8899 = unpack2x16float(_e8884.y);
                    let _e8901 = unpack2x16float(_e8884.z);
                    let _e8903 = unpack2x16float(_e8884.w);
                    let _e8905 = unpack2x16float(_e8888.x);
                    let _e8907 = unpack2x16float(_e8888.y);
                    let _e8909 = unpack2x16float(_e8888.z);
                    let _e8911 = unpack2x16float(_e8888.w);
                    let _e8913 = unpack2x16float(_e8892.x);
                    let _e8915 = unpack2x16float(_e8892.y);
                    let _e8917 = unpack2x16float(_e8892.z);
                    let _e8919 = unpack2x16float(_e8892.w);
                    let _e8921 = unpack2x16float(_e8895.x);
                    let _e8977 = ((((((((((vec3<f32>(_e8897.x, _e8897.y, _e8899.x) * 0.282095f) + (vec3<f32>(_e8899.y, _e8901.x, _e8901.y) * _e8537)) + (vec3<f32>(_e8903.x, _e8903.y, _e8905.x) * _e8538)) + (vec3<f32>(_e8905.y, _e8907.x, _e8907.y) * _e8539)) + (vec3<f32>(_e8909.x, _e8909.y, _e8911.x) * _e8541)) + (vec3<f32>(_e8911.y, _e8913.x, _e8913.y) * _e8543)) + (vec3<f32>(_e8915.x, _e8915.y, _e8917.x) * _e8547)) + (vec3<f32>(_e8917.y, _e8919.x, _e8919.y) * _e8548)) + (vec3<f32>(_e8921.x, _e8921.y, unpack2x16float(_e8895.y).x) * _e8552)) * _e8881);
                    let _e8984 = min((_e8534 + vec3<i32>(1i, 1i, 0i)), _e8553);
                    let _e8993 = (_e8504 + ((_e8984.x + (_e8530.x * (_e8984.y + (_e8530.y * _e8984.z)))) * 4i));
                    let _e9000 = ((((((vec3<f32>(_e8984) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8493) * _e8467) * 2f) - _e8467) - _e8466);
                    let _e9006 = (dot((_e9000 * inverseSqrt(max(dot(_e9000, _e9000), 0.0000000001f))), _e8508) + 1f);
                    let _e9007 = (_e8536.x * _e8536.y);
                    let _e9013 = (_e8993 + 3i);
                    let _e9017 = global_5.member[_e9013][1u];
                    let _e9022 = (((_e9007 * _e8566.z) * ((0.25f * (_e9006 * _e9006)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9017).y > 0.5f)));
                    let _e9025 = global_5.member[_e8993];
                    let _e9029 = global_5.member[(_e8993 + 1i)];
                    let _e9033 = global_5.member[(_e8993 + 2i)];
                    let _e9036 = global_5.member[_e9013];
                    let _e9038 = unpack2x16float(_e9025.x);
                    let _e9040 = unpack2x16float(_e9025.y);
                    let _e9042 = unpack2x16float(_e9025.z);
                    let _e9044 = unpack2x16float(_e9025.w);
                    let _e9046 = unpack2x16float(_e9029.x);
                    let _e9048 = unpack2x16float(_e9029.y);
                    let _e9050 = unpack2x16float(_e9029.z);
                    let _e9052 = unpack2x16float(_e9029.w);
                    let _e9054 = unpack2x16float(_e9033.x);
                    let _e9056 = unpack2x16float(_e9033.y);
                    let _e9058 = unpack2x16float(_e9033.z);
                    let _e9060 = unpack2x16float(_e9033.w);
                    let _e9062 = unpack2x16float(_e9036.x);
                    let _e9118 = ((((((((((vec3<f32>(_e9038.x, _e9038.y, _e9040.x) * 0.282095f) + (vec3<f32>(_e9040.y, _e9042.x, _e9042.y) * _e8537)) + (vec3<f32>(_e9044.x, _e9044.y, _e9046.x) * _e8538)) + (vec3<f32>(_e9046.y, _e9048.x, _e9048.y) * _e8539)) + (vec3<f32>(_e9050.x, _e9050.y, _e9052.x) * _e8541)) + (vec3<f32>(_e9052.y, _e9054.x, _e9054.y) * _e8543)) + (vec3<f32>(_e9056.x, _e9056.y, _e9058.x) * _e8547)) + (vec3<f32>(_e9058.y, _e9060.x, _e9060.y) * _e8548)) + (vec3<f32>(_e9062.x, _e9062.y, unpack2x16float(_e9036.y).x) * _e8552)) * _e9022);
                    let _e9125 = min((_e8534 + vec3<i32>(0i, 0i, 1i)), _e8553);
                    let _e9134 = (_e8504 + ((_e9125.x + (_e8530.x * (_e9125.y + (_e8530.y * _e9125.z)))) * 4i));
                    let _e9141 = ((((((vec3<f32>(_e9125) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8493) * _e8467) * 2f) - _e8467) - _e8466);
                    let _e9147 = (dot((_e9141 * inverseSqrt(max(dot(_e9141, _e9141), 0.0000000001f))), _e8508) + 1f);
                    let _e9154 = (_e9134 + 3i);
                    let _e9158 = global_5.member[_e9154][1u];
                    let _e9163 = (((_e8582 * _e8536.z) * ((0.25f * (_e9147 * _e9147)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9158).y > 0.5f)));
                    let _e9166 = global_5.member[_e9134];
                    let _e9170 = global_5.member[(_e9134 + 1i)];
                    let _e9174 = global_5.member[(_e9134 + 2i)];
                    let _e9177 = global_5.member[_e9154];
                    let _e9179 = unpack2x16float(_e9166.x);
                    let _e9181 = unpack2x16float(_e9166.y);
                    let _e9183 = unpack2x16float(_e9166.z);
                    let _e9185 = unpack2x16float(_e9166.w);
                    let _e9187 = unpack2x16float(_e9170.x);
                    let _e9189 = unpack2x16float(_e9170.y);
                    let _e9191 = unpack2x16float(_e9170.z);
                    let _e9193 = unpack2x16float(_e9170.w);
                    let _e9195 = unpack2x16float(_e9174.x);
                    let _e9197 = unpack2x16float(_e9174.y);
                    let _e9199 = unpack2x16float(_e9174.z);
                    let _e9201 = unpack2x16float(_e9174.w);
                    let _e9203 = unpack2x16float(_e9177.x);
                    let _e9259 = ((((((((((vec3<f32>(_e9179.x, _e9179.y, _e9181.x) * 0.282095f) + (vec3<f32>(_e9181.y, _e9183.x, _e9183.y) * _e8537)) + (vec3<f32>(_e9185.x, _e9185.y, _e9187.x) * _e8538)) + (vec3<f32>(_e9187.y, _e9189.x, _e9189.y) * _e8539)) + (vec3<f32>(_e9191.x, _e9191.y, _e9193.x) * _e8541)) + (vec3<f32>(_e9193.y, _e9195.x, _e9195.y) * _e8543)) + (vec3<f32>(_e9197.x, _e9197.y, _e9199.x) * _e8547)) + (vec3<f32>(_e9199.y, _e9201.x, _e9201.y) * _e8548)) + (vec3<f32>(_e9203.x, _e9203.y, unpack2x16float(_e9177.y).x) * _e8552)) * _e9163);
                    let _e9266 = min((_e8534 + vec3<i32>(1i, 0i, 1i)), _e8553);
                    let _e9275 = (_e8504 + ((_e9266.x + (_e8530.x * (_e9266.y + (_e8530.y * _e9266.z)))) * 4i));
                    let _e9282 = ((((((vec3<f32>(_e9266) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8493) * _e8467) * 2f) - _e8467) - _e8466);
                    let _e9288 = (dot((_e9282 * inverseSqrt(max(dot(_e9282, _e9282), 0.0000000001f))), _e8508) + 1f);
                    let _e9294 = (_e9275 + 3i);
                    let _e9298 = global_5.member[_e9294][1u];
                    let _e9303 = (((_e8724 * _e8536.z) * ((0.25f * (_e9288 * _e9288)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9298).y > 0.5f)));
                    let _e9306 = global_5.member[_e9275];
                    let _e9310 = global_5.member[(_e9275 + 1i)];
                    let _e9314 = global_5.member[(_e9275 + 2i)];
                    let _e9317 = global_5.member[_e9294];
                    let _e9319 = unpack2x16float(_e9306.x);
                    let _e9321 = unpack2x16float(_e9306.y);
                    let _e9323 = unpack2x16float(_e9306.z);
                    let _e9325 = unpack2x16float(_e9306.w);
                    let _e9327 = unpack2x16float(_e9310.x);
                    let _e9329 = unpack2x16float(_e9310.y);
                    let _e9331 = unpack2x16float(_e9310.z);
                    let _e9333 = unpack2x16float(_e9310.w);
                    let _e9335 = unpack2x16float(_e9314.x);
                    let _e9337 = unpack2x16float(_e9314.y);
                    let _e9339 = unpack2x16float(_e9314.z);
                    let _e9341 = unpack2x16float(_e9314.w);
                    let _e9343 = unpack2x16float(_e9317.x);
                    let _e9399 = ((((((((((vec3<f32>(_e9319.x, _e9319.y, _e9321.x) * 0.282095f) + (vec3<f32>(_e9321.y, _e9323.x, _e9323.y) * _e8537)) + (vec3<f32>(_e9325.x, _e9325.y, _e9327.x) * _e8538)) + (vec3<f32>(_e9327.y, _e9329.x, _e9329.y) * _e8539)) + (vec3<f32>(_e9331.x, _e9331.y, _e9333.x) * _e8541)) + (vec3<f32>(_e9333.y, _e9335.x, _e9335.y) * _e8543)) + (vec3<f32>(_e9337.x, _e9337.y, _e9339.x) * _e8547)) + (vec3<f32>(_e9339.y, _e9341.x, _e9341.y) * _e8548)) + (vec3<f32>(_e9343.x, _e9343.y, unpack2x16float(_e9317.y).x) * _e8552)) * _e9303);
                    let _e9406 = min((_e8534 + vec3<i32>(0i, 1i, 1i)), _e8553);
                    let _e9415 = (_e8504 + ((_e9406.x + (_e8530.x * (_e9406.y + (_e8530.y * _e9406.z)))) * 4i));
                    let _e9422 = ((((((vec3<f32>(_e9406) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8493) * _e8467) * 2f) - _e8467) - _e8466);
                    let _e9428 = (dot((_e9422 * inverseSqrt(max(dot(_e9422, _e9422), 0.0000000001f))), _e8508) + 1f);
                    let _e9434 = (_e9415 + 3i);
                    let _e9438 = global_5.member[_e9434][1u];
                    let _e9443 = (((_e8866 * _e8536.z) * ((0.25f * (_e9428 * _e9428)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9438).y > 0.5f)));
                    let _e9446 = global_5.member[_e9415];
                    let _e9450 = global_5.member[(_e9415 + 1i)];
                    let _e9454 = global_5.member[(_e9415 + 2i)];
                    let _e9457 = global_5.member[_e9434];
                    let _e9459 = unpack2x16float(_e9446.x);
                    let _e9461 = unpack2x16float(_e9446.y);
                    let _e9463 = unpack2x16float(_e9446.z);
                    let _e9465 = unpack2x16float(_e9446.w);
                    let _e9467 = unpack2x16float(_e9450.x);
                    let _e9469 = unpack2x16float(_e9450.y);
                    let _e9471 = unpack2x16float(_e9450.z);
                    let _e9473 = unpack2x16float(_e9450.w);
                    let _e9475 = unpack2x16float(_e9454.x);
                    let _e9477 = unpack2x16float(_e9454.y);
                    let _e9479 = unpack2x16float(_e9454.z);
                    let _e9481 = unpack2x16float(_e9454.w);
                    let _e9483 = unpack2x16float(_e9457.x);
                    let _e9539 = ((((((((((vec3<f32>(_e9459.x, _e9459.y, _e9461.x) * 0.282095f) + (vec3<f32>(_e9461.y, _e9463.x, _e9463.y) * _e8537)) + (vec3<f32>(_e9465.x, _e9465.y, _e9467.x) * _e8538)) + (vec3<f32>(_e9467.y, _e9469.x, _e9469.y) * _e8539)) + (vec3<f32>(_e9471.x, _e9471.y, _e9473.x) * _e8541)) + (vec3<f32>(_e9473.y, _e9475.x, _e9475.y) * _e8543)) + (vec3<f32>(_e9477.x, _e9477.y, _e9479.x) * _e8547)) + (vec3<f32>(_e9479.y, _e9481.x, _e9481.y) * _e8548)) + (vec3<f32>(_e9483.x, _e9483.y, unpack2x16float(_e9457.y).x) * _e8552)) * _e9443);
                    let _e9546 = min((_e8534 + vec3<i32>(1i, 1i, 1i)), _e8553);
                    let _e9555 = (_e8504 + ((_e9546.x + (_e8530.x * (_e9546.y + (_e8530.y * _e9546.z)))) * 4i));
                    let _e9562 = ((((((vec3<f32>(_e9546) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8493) * _e8467) * 2f) - _e8467) - _e8466);
                    let _e9568 = (dot((_e9562 * inverseSqrt(max(dot(_e9562, _e9562), 0.0000000001f))), _e8508) + 1f);
                    let _e9574 = (_e9555 + 3i);
                    let _e9578 = global_5.member[_e9574][1u];
                    let _e9583 = (((_e9007 * _e8536.z) * ((0.25f * (_e9568 * _e9568)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9578).y > 0.5f)));
                    let _e9586 = global_5.member[_e9555];
                    let _e9590 = global_5.member[(_e9555 + 1i)];
                    let _e9594 = global_5.member[(_e9555 + 2i)];
                    let _e9597 = global_5.member[_e9574];
                    let _e9599 = unpack2x16float(_e9586.x);
                    let _e9601 = unpack2x16float(_e9586.y);
                    let _e9603 = unpack2x16float(_e9586.z);
                    let _e9605 = unpack2x16float(_e9586.w);
                    let _e9607 = unpack2x16float(_e9590.x);
                    let _e9609 = unpack2x16float(_e9590.y);
                    let _e9611 = unpack2x16float(_e9590.z);
                    let _e9613 = unpack2x16float(_e9590.w);
                    let _e9615 = unpack2x16float(_e9594.x);
                    let _e9617 = unpack2x16float(_e9594.y);
                    let _e9619 = unpack2x16float(_e9594.z);
                    let _e9621 = unpack2x16float(_e9594.w);
                    let _e9623 = unpack2x16float(_e9597.x);
                    let _e9679 = ((((((((((vec3<f32>(_e9599.x, _e9599.y, _e9601.x) * 0.282095f) + (vec3<f32>(_e9601.y, _e9603.x, _e9603.y) * _e8537)) + (vec3<f32>(_e9605.x, _e9605.y, _e9607.x) * _e8538)) + (vec3<f32>(_e9607.y, _e9609.x, _e9609.y) * _e8539)) + (vec3<f32>(_e9611.x, _e9611.y, _e9613.x) * _e8541)) + (vec3<f32>(_e9613.y, _e9615.x, _e9615.y) * _e8543)) + (vec3<f32>(_e9617.x, _e9617.y, _e9619.x) * _e8547)) + (vec3<f32>(_e9619.y, _e9621.x, _e9621.y) * _e8548)) + (vec3<f32>(_e9623.x, _e9623.y, unpack2x16float(_e9597.y).x) * _e8552)) * _e9583);
                    let _e9684 = (((((((vec4<f32>(_e8694.x, _e8694.y, _e8694.z, _e8598) + vec4<f32>(_e8835.x, _e8835.y, _e8835.z, _e8739)) + vec4<f32>(_e8977.x, _e8977.y, _e8977.z, _e8881)) + vec4<f32>(_e9118.x, _e9118.y, _e9118.z, _e9022)) + vec4<f32>(_e9259.x, _e9259.y, _e9259.z, _e9163)) + vec4<f32>(_e9399.x, _e9399.y, _e9399.z, _e9303)) + vec4<f32>(_e9539.x, _e9539.y, _e9539.z, _e9443)) + vec4<f32>(_e9679.x, _e9679.y, _e9679.z, _e9583));
                    phi_29099_ = _e8429;
                    if (_e9684.w > 0.00001f) {
                        phi_29099_ = mix(_e8429, ((max(_e9684.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e9684.w)) * _e8498.z), vec3(_e8486));
                    }
                    let _e9696 = phi_29099_;
                    phi_29098_ = _e9696;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9698 = phi_29098_;
                    phi_28848_ = _e9698;
                    phi_28847_ = (_e8431 + 1i);
                }
            }
            let _e10112 = local_96;
            phi_28849_ = _e10112;
        }
        let _e9701 = phi_28849_;
        phi_28884_ = (_e9701 * _e2901);
    }
    let _e9704 = phi_28884_;
    let _e9707 = global.member_33[3u];
    phi_28885_ = _e9704;
    if (_e9707 > 0.5f) {
        phi_28885_ = (_e9704 / (vec3<f32>(1f, 1f, 1f) + _e9704));
    }
    let _e9712 = phi_28885_;
    global_35 = vec4<f32>(_e9712.x, _e9712.y, _e9712.z, (((_e521 * _e524) * _e511.w) * _e532));
    let _e9717 = global_37;
    let _e9718 = global_38;
    switch bitcast<i32>(0u) {
        default: {
            if (_e9718.w <= 0f) {
                phi_28886_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_28886_ = (((_e9718.xy / vec2(_e9718.w)) - (_e9717.xy / vec2(_e9717.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e9732 = phi_28886_;
    global_36 = _e9732;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @builtin(front_facing) param_2: bool, @location(0) param_3: vec3<f32>, @location(8) param_4: vec4<f32>, @location(4) param_5: vec3<f32>, @location(11) param_6: vec3<f32>, @location(12) param_7: vec3<f32>, @location(13) param_8: vec3<f32>, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(9) param_11: vec4<f32>, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_7 = param_1;
    global_8 = param_2;
    global_9 = param_3;
    global_15 = param_4;
    global_16 = param_5;
    global_17 = param_6;
    global_18 = param_7;
    global_19 = param_8;
    global_27 = param_9;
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
