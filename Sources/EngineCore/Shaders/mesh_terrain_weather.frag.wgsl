// Generated from mesh_terrain_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: a818f9ddd00ae917
// glsl-fnv1a64: ac9cff7b81f9cc3b

diagnostic(off, derivative_uniformity);

struct type_19 {
    member: array<vec4<f32>>,
}

struct type_28 {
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
    member_37: mat4x4<f32>,
    member_38: vec4<f32>,
    member_39: vec4<f32>,
}

struct type_43 {
    member: array<u32>,
}

struct type_47 {
    member: array<f32>,
}

struct type_56 {
    member: array<vec4<f32>, 1024>,
}

struct type_60 {
    member: array<vec4<u32>, 1024>,
}

struct type_64 {
    member: vec4<f32>,
}

struct type_67 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(2) @binding(24) 
var<storage> global: type_19;
@group(2) @binding(10) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
@group(2) @binding(13) 
var global_3: texture_2d<f32>;
@group(2) @binding(9) 
var global_4: texture_2d<f32>;
@group(2) @binding(11) 
var global_5: texture_2d<f32>;
@group(0) @binding(0) 
var<uniform> global_6: type_28;
@group(1) @binding(1) 
var global_7: sampler_comparison;
@group(1) @binding(0) 
var global_8: texture_depth_2d;
var<private> global_9: vec4<f32>;
@group(2) @binding(26) 
var<storage> global_10: type_43;
@group(2) @binding(28) 
var<storage> global_11: type_43;
@group(2) @binding(27) 
var<storage> global_12: type_47;
var<private> global_13: vec3<f32>;
var<private> global_14: bool;
var<private> global_15: vec3<f32>;
@group(2) @binding(14) 
var global_16: texture_2d<f32>;
@group(2) @binding(15) 
var global_17: texture_2d<f32>;
@group(2) @binding(23) 
var global_18: sampler;
@group(2) @binding(3) 
var<uniform> global_19: type_56;
@group(2) @binding(4) 
var<uniform> global_20: type_56;
@group(2) @binding(5) 
var<uniform> global_21: type_56;
@group(2) @binding(6) 
var<uniform> global_22: type_60;
@group(2) @binding(7) 
var<uniform> global_23: type_60;
@group(2) @binding(12) 
var global_24: texture_2d<f32>;
var<private> global_25: vec2<f32>;
var<private> global_26: vec4<f32>;
@group(3) @binding(0) 
var<uniform> global_27: type_64;
var<private> global_28: vec4<f32>;
@group(2) @binding(2) 
var<uniform> global_29: type_67;
var<private> global_30: vec4<f32>;
var<private> global_31: vec4<f32>;
var<private> global_32: vec2<f32>;
var<private> global_33: vec4<f32>;
var<private> global_34: vec4<f32>;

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
    var local_22: array<f32, 4>;
    var local_23: vec4<f32>;
    var local_24: vec4<f32>;
    var phi_12686_: vec4<f32>;
    var phi_12698_: f32;
    var phi_12695_: vec3<f32>;
    var phi_12691_: vec3<f32>;
    var phi_12687_: i32;
    var phi_12688_: f32;
    var phi_12692_: vec3<f32>;
    var phi_14158_: f32;
    var phi_14157_: vec3<f32>;
    var phi_14155_: vec3<f32>;
    var local_25: f32;
    var local_26: f32;
    var phi_12702_: f32;
    var local_27: vec3<f32>;
    var local_28: vec3<f32>;
    var phi_12708_: vec3<f32>;
    var phi_3905_: bool;
    var phi_12711_: vec3<f32>;
    var phi_5352_: bool;
    var phi_5359_: bool;
    var phi_5366_: bool;
    var phi_12715_: i32;
    var phi_12716_: f32;
    var phi_12723_: vec2<f32>;
    var phi_12722_: i32;
    var local_29: vec2<f32>;
    var phi_12724_: vec2<f32>;
    var phi_12732_: vec3<f32>;
    var phi_12733_: vec3<f32>;
    var phi_12748_: vec3<f32>;
    var phi_12745_: vec3<f32>;
    var phi_13090_: f32;
    var phi_13030_: f32;
    var phi_12966_: f32;
    var phi_12747_: vec3<f32>;
    var phi_12744_: vec3<f32>;
    var phi_12749_: f32;
    var phi_3967_: bool;
    var phi_12861_: vec3<f32>;
    var phi_12752_: i32;
    var phi_6405_: bool;
    var local_30: i32;
    var local_31: i32;
    var phi_12754_: f32;
    var local_32: i32;
    var local_33: i32;
    var phi_6595_: bool;
    var phi_6602_: bool;
    var phi_6609_: bool;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: f32;
    var phi_12771_: vec2<f32>;
    var phi_12769_: f32;
    var phi_12768_: f32;
    var phi_12767_: i32;
    var local_38: f32;
    var local_39: f32;
    var phi_12759_: f32;
    var phi_12756_: i32;
    var phi_12765_: f32;
    var phi_12762_: i32;
    var local_40: f32;
    var phi_12766_: f32;
    var phi_12770_: f32;
    var phi_12772_: f32;
    var local_41: i32;
    var local_42: i32;
    var local_43: i32;
    var local_44: bool;
    var phi_12783_: f32;
    var phi_7081_: bool;
    var phi_7088_: bool;
    var phi_7095_: bool;
    var local_45: f32;
    var phi_12801_: vec2<f32>;
    var phi_12799_: f32;
    var phi_12798_: f32;
    var phi_12797_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_12789_: f32;
    var phi_12786_: i32;
    var phi_12795_: f32;
    var phi_12792_: i32;
    var local_48: f32;
    var phi_12796_: f32;
    var phi_12800_: f32;
    var phi_12802_: f32;
    var phi_12828_: f32;
    var phi_12825_: vec3<f32>;
    var phi_12827_: f32;
    var phi_12824_: vec3<f32>;
    var phi_12830_: vec3<f32>;
    var phi_12829_: f32;
    var local_49: f32;
    var local_50: f32;
    var phi_12890_: f32;
    var phi_12889_: f32;
    var phi_12888_: f32;
    var phi_12887_: i32;
    var phi_12897_: f32;
    var phi_12905_: f32;
    var phi_12901_: f32;
    var phi_12896_: f32;
    var phi_12892_: i32;
    var phi_14161_: f32;
    var phi_7584_: bool;
    var phi_7592_: bool;
    var local_51: f32;
    var phi_14165_: f32;
    var phi_14173_: f32;
    var phi_14172_: f32;
    var phi_14170_: f32;
    var phi_14162_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var phi_12891_: f32;
    var phi_12910_: f32;
    var phi_13173_: f32;
    var phi_13172_: f32;
    var phi_12960_: vec3<f32>;
    var phi_13263_: f32;
    var phi_13646_: vec3<f32>;
    var phi_13645_: i32;
    var local_56: vec3<f32>;
    var phi_13647_: vec3<f32>;
    var phi_13662_: f32;
    var phi_13659_: vec3<f32>;
    var phi_13656_: f32;
    var phi_13655_: f32;
    var phi_13654_: i32;
    var phi_14221_: f32;
    var phi_14218_: vec3<f32>;
    var phi_14219_: f32;
    var phi_14216_: vec3<f32>;
    var phi_14207_: f32;
    var phi_14202_: f32;
    var local_57: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: f32;
    var local_63: vec3<f32>;
    var local_64: f32;
    var local_65: f32;
    var phi_13747_: f32;
    var phi_13728_: vec3<f32>;
    var phi_13719_: f32;
    var phi_13696_: bool;
    var phi_13767_: vec3<f32>;
    var phi_13768_: vec3<f32>;
    var phi_13796_: vec3<f32>;
    var phi_13797_: vec3<f32>;
    var phi_13793_: u32;
    var phi_8589_: bool;
    var phi_8596_: bool;
    var phi_8603_: bool;
    var phi_8610_: bool;
    var phi_14032_: vec2<f32>;
    var phi_14030_: f32;
    var phi_14029_: f32;
    var phi_14028_: i32;
    var local_66: f32;
    var local_67: f32;
    var phi_14020_: f32;
    var phi_14017_: i32;
    var phi_14026_: f32;
    var phi_14023_: i32;
    var local_68: f32;
    var phi_14027_: f32;
    var phi_14031_: f32;
    var phi_8682_: bool;
    var phi_14000_: i32;
    var phi_13999_: i32;
    var phi_13997_: f32;
    var phi_14016_: vec2<f32>;
    var phi_14014_: f32;
    var phi_14013_: f32;
    var phi_14012_: i32;
    var local_69: f32;
    var local_70: f32;
    var phi_14004_: f32;
    var phi_14001_: i32;
    var phi_14010_: f32;
    var phi_14007_: i32;
    var local_71: f32;
    var phi_14011_: f32;
    var phi_14015_: f32;
    var phi_14033_: f32;
    var phi_14112_: vec3<f32>;
    var phi_13795_: vec3<f32>;
    var phi_13149_: f32;
    var phi_13148_: f32;
    var phi_13147_: vec3<f32>;
    var phi_13163_: vec3<f32>;
    var phi_13162_: vec3<f32>;
    var phi_13167_: f32;
    var phi_13166_: f32;
    var phi_13277_: vec3<f32>;
    var phi_13185_: vec3<f32>;
    var phi_13184_: i32;
    var local_72: vec3<f32>;
    var phi_13188_: i32;
    var phi_13189_: i32;
    var phi_13195_: i32;
    var phi_13196_: i32;
    var phi_13239_: vec3<f32>;
    var phi_13227_: vec2<f32>;
    var phi_13203_: vec3<f32>;
    var phi_4445_: bool;
    var phi_13223_: f32;
    var phi_13222_: vec3<f32>;
    var phi_13221_: i32;
    var local_73: vec3<f32>;
    var local_74: f32;
    var phi_13224_: vec3<f32>;
    var phi_13248_: vec3<f32>;
    var phi_13297_: vec3<f32>;
    var phi_13292_: vec3<f32>;
    var phi_13290_: vec2<f32>;
    var phi_13288_: f32;
    var phi_13285_: vec3<f32>;
    var phi_13283_: vec3<f32>;
    var phi_13282_: f32;
    var phi_13281_: f32;
    var phi_13280_: i32;
    var phi_13302_: vec3<f32>;
    var phi_14187_: vec3<f32>;
    var phi_14193_: f32;
    var phi_14190_: vec3<f32>;
    var phi_14199_: vec3<f32>;
    var phi_14197_: vec3<f32>;
    var phi_14195_: vec2<f32>;
    var phi_14198_: vec3<f32>;
    var phi_14196_: vec3<f32>;
    var phi_14194_: vec2<f32>;
    var phi_14191_: f32;
    var phi_14188_: vec3<f32>;
    var phi_14184_: vec3<f32>;
    var phi_14179_: f32;
    var phi_14174_: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: f32;
    var local_78: vec3<f32>;
    var local_79: vec3<f32>;
    var local_80: vec3<f32>;
    var phi_13372_: vec3<f32>;
    var local_81: f32;
    var local_82: f32;
    var local_83: f32;
    var local_84: vec3<f32>;
    var local_85: f32;
    var local_86: f32;
    var local_87: vec2<f32>;
    var local_88: vec3<f32>;
    var phi_13293_: vec3<f32>;
    var local_89: vec2<f32>;
    var local_90: vec3<f32>;
    var phi_13298_: vec3<f32>;
    var local_91: f32;
    var local_92: f32;
    var local_93: vec2<f32>;
    var phi_13373_: f32;
    var phi_13363_: vec3<f32>;
    var phi_13354_: vec3<f32>;
    var phi_13345_: f32;
    var phi_13337_: vec3<f32>;
    var phi_13330_: vec3<f32>;
    var phi_13323_: vec2<f32>;
    var phi_13322_: bool;
    var phi_13383_: vec3<f32>;
    var phi_13384_: vec3<f32>;
    var local_94: bool;
    var phi_13423_: vec3<f32>;
    var local_95: i32;
    var phi_13424_: vec3<f32>;
    var phi_13603_: vec3<f32>;
    var phi_13602_: vec3<f32>;
    var phi_13453_: u32;
    var phi_11230_: bool;
    var phi_11237_: bool;
    var phi_11244_: bool;
    var phi_11251_: bool;
    var phi_13489_: vec2<f32>;
    var phi_13487_: f32;
    var phi_13486_: f32;
    var phi_13485_: i32;
    var local_96: f32;
    var local_97: f32;
    var phi_13477_: f32;
    var phi_13474_: i32;
    var phi_13483_: f32;
    var phi_13480_: i32;
    var local_98: f32;
    var phi_13484_: f32;
    var phi_13488_: f32;
    var phi_11323_: bool;
    var phi_13457_: i32;
    var phi_13456_: i32;
    var phi_13454_: f32;
    var phi_13473_: vec2<f32>;
    var phi_13471_: f32;
    var phi_13470_: f32;
    var phi_13469_: i32;
    var local_99: f32;
    var local_100: f32;
    var phi_13461_: f32;
    var phi_13458_: i32;
    var phi_13467_: f32;
    var phi_13464_: i32;
    var local_101: f32;
    var phi_13468_: f32;
    var phi_13472_: f32;
    var phi_13490_: f32;
    var phi_13600_: vec3<f32>;
    var phi_13798_: vec3<f32>;
    var phi_13799_: vec3<f32>;
    var phi_13794_: vec3<f32>;
    var phi_13859_: f32;
    var phi_13862_: f32;
    var phi_13863_: vec3<f32>;
    var phi_13996_: vec2<f32>;
    var local_102: f32;
    var local_103: f32;
    var local_104: f32;
    var local_105: f32;
    var local_106: f32;
    var local_107: f32;
    var local_108: vec3<f32>;
    var local_109: f32;
    var local_110: f32;
    var local_111: vec3<f32>;
    var local_112: vec3<f32>;
    var local_113: f32;
    var local_114: f32;
    var local_115: vec3<f32>;

    let _e286 = global_25;
    let _e289 = global.member[0i];
    let _e292 = global.member[1i];
    let _e295 = global.member[2i];
    let _e298 = i32((_e289.x + 0.5f));
    let _e306 = ((_e286 * _e289.z) + vec2(_e289.w));
    let _e307 = textureSampleLevel(global_1, global_2, _e306, 0f);
    local_23 = _e307;
    if (_e298 > 4i) {
        let _e309 = textureSampleLevel(global_3, global_2, _e306, 0f);
        phi_12686_ = _e309;
    } else {
        phi_12686_ = vec4<f32>(0f, 0f, 0f, 0f);
    }
    let _e311 = phi_12686_;
    local_24 = _e311;
    let _e314 = ((_e286 - vec2<f32>(0.5f, 0.5f)) * _e292.xy);
    let _e315 = dpdx(_e314);
    let _e316 = dpdy(_e314);
    phi_12698_ = 0f;
    phi_12695_ = vec3<f32>(0f, 0f, 0f);
    phi_12691_ = vec3<f32>(0f, 0f, 0f);
    phi_12687_ = 0i;
    loop {
        let _e318 = phi_12698_;
        let _e320 = phi_12695_;
        let _e322 = phi_12691_;
        let _e324 = phi_12687_;
        local_25 = _e318;
        local_26 = _e318;
        local_27 = _e322;
        local_28 = _e320;
        if (_e324 < 8i) {
            if (_e324 >= _e298) {
                break;
            }
            if (_e324 < 4i) {
                let _e329 = local_23[_e324];
                phi_12688_ = _e329;
            } else {
                let _e332 = local_24[(_e324 - 4i)];
                phi_12688_ = _e332;
            }
            let _e334 = phi_12688_;
            if (_e334 < 0.001953125f) {
                phi_14158_ = _e318;
                phi_14157_ = _e320;
                phi_14155_ = _e322;
                continue;
            }
            let _e348 = global.member[(3i + (_e324 / 4i))][(_e324 - (i32(floor((f32(_e324) / f32(4i)))) * 4i))];
            let _e350 = (_e315 * _e348);
            let _e351 = (_e316 * _e348);
            let _e364 = clamp((0.5f * log2(max(((max(dot(_e350, _e350), dot(_e351, _e351)) * _e295.w) * _e295.w), 0.00000001f))), 0f, max((log2(_e295.w) - 2f), 0f));
            let _e366 = f32(_e324);
            let _e377 = ((0.5f * exp2(ceil(_e364))) / _e295.w);
            let _e385 = ((vec2<f32>((_e366 - (floor((_e366 / _e295.y)) * _e295.y)), floor((_e366 / _e295.y))) + clamp(fract((_e314 * _e348)), vec2(_e377), vec2((1f - _e377)))) / _e295.yz);
            let _e386 = textureSampleLevel(global_4, global_2, _e385, _e364);
            phi_12692_ = vec3<f32>(0f, 0f, 1f);
            if (((i32((_e289.y + 0.5f)) >> bitcast<u32>(_e324)) & 1i) != 0i) {
                let _e394 = textureSampleLevel(global_5, global_2, _e385, _e364);
                let _e397 = ((_e394.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                let _e400 = (_e397.xy * _e292.z);
                let _e405 = vec3<f32>(_e400.x, _e397.y, _e397.z);
                phi_12692_ = vec3<f32>(_e405.x, _e400.y, _e405.z);
            }
            let _e412 = phi_12692_;
            phi_14158_ = (_e318 + _e334);
            phi_14157_ = (_e320 + (_e412 * _e334));
            phi_14155_ = (_e322 + (_e386.xyz * _e334));
            continue;
        } else {
            break;
        }
        continuing {
            let _e417 = phi_14158_;
            let _e419 = phi_14157_;
            let _e421 = phi_14155_;
            phi_12698_ = _e417;
            phi_12695_ = _e419;
            phi_12691_ = _e421;
            phi_12687_ = (_e324 + 1i);
        }
    }
    let _e424 = local_25;
    let _e425 = (_e424 > 0f);
    if _e425 {
        let _e427 = local_26;
        phi_12702_ = (1f / _e427);
    } else {
        phi_12702_ = 0f;
    }
    let _e430 = phi_12702_;
    let _e432 = local_27;
    if _e425 {
        let _e435 = local_28;
        phi_12708_ = (_e435 * _e430);
    } else {
        phi_12708_ = vec3<f32>(0f, 0f, 1f);
    }
    let _e438 = phi_12708_;
    let _e441 = global_26;
    let _e444 = (_e441.xyz * max((_e432 * _e430), vec3<f32>(0f, 0f, 0f)));
    let _e446 = global_26[3u];
    let _e449 = global_27.member[1u];
    if (_e449 > 0.5f) {
        let _e453 = global_27.member[2u];
        if (1f < _e453) {
            discard;
        }
    }
    let _e455 = global_13;
    let _e456 = normalize(_e455);
    let _e457 = global_28;
    let _e458 = _e457.xyz;
    let _e461 = (_e458 - (_e456 * dot(_e456, _e458)));
    let _e463 = (dot(_e461, _e461) > 0.000000000001f);
    phi_3905_ = _e463;
    if _e463 {
        phi_3905_ = (dot(_e438, _e438) > 0.000000000001f);
    }
    let _e467 = phi_3905_;
    phi_12711_ = _e456;
    if _e467 {
        let _e468 = normalize(_e461);
        let _e471 = global_28[3u];
        let _e475 = normalize(_e438);
        phi_12711_ = normalize((((_e468 * _e475.x) + ((cross(_e456, _e468) * select(1f, -1f, (_e471 < 0f))) * _e475.y)) + (_e456 * _e475.z)));
    }
    let _e486 = phi_12711_;
    switch bitcast<i32>(0u) {
        default: {
            let _e490 = global_6.member_38[0u];
            let _e493 = global_6.member_38[1u];
            let _e496 = global_6.member_38[2u];
            if (((_e490 + _e493) + _e496) <= 0f) {
                phi_13090_ = 0f;
                phi_13030_ = 0f;
                phi_12966_ = 0f;
                phi_12747_ = _e444;
                phi_12744_ = _e486;
                break;
            }
            let _e500 = global_14;
            let _e502 = (_e456 * select(-1f, 1f, _e500));
            let _e503 = global_15;
            switch bitcast<i32>(0u) {
                default: {
                    let _e507 = global_6.member_39[0u];
                    if (_e507 < 0.5f) {
                        phi_12716_ = 1f;
                        break;
                    }
                    let _e510 = global_6.member_37;
                    let _e512 = (_e503 + (_e502 * 0.04f));
                    let _e517 = (_e510 * vec4<f32>(_e512.x, _e512.y, _e512.z, 1f));
                    let _e519 = (_e517.x <= 0f);
                    phi_5352_ = _e519;
                    if !(_e519) {
                        phi_5352_ = (_e517.y <= 0f);
                    }
                    let _e524 = phi_5352_;
                    phi_5359_ = _e524;
                    if !(_e524) {
                        phi_5359_ = (_e517.x >= 1f);
                    }
                    let _e528 = phi_5359_;
                    phi_5366_ = _e528;
                    if !(_e528) {
                        phi_5366_ = (_e517.y >= 1f);
                    }
                    let _e533 = phi_5366_;
                    if _e533 {
                        phi_12716_ = 1f;
                        break;
                    }
                    let _e536 = ((_e517.xy * _e507) - vec2<f32>(0.5f, 0.5f));
                    let _e537 = floor(_e536);
                    let _e538 = (_e536 - _e537);
                    let _e539 = i32(_e507);
                    phi_12715_ = 0i;
                    loop {
                        let _e541 = phi_12715_;
                        if (_e541 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e551 = clamp((vec2<i32>(_e537) + vec2<i32>((_e541 & 1i), (_e541 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e539 - 1i)));
                            let _e558 = global_12.member[((_e551.y * _e539) + _e551.x)];
                            let _e562 = global_6.member_39[3u];
                            local_22[_e541] = select(0f, 1f, (_e517.z <= (_e558 + _e562)));
                            phi_12715_ = (_e541 + 1i);
                        }
                    }
                    let _e569 = local_22[0i];
                    let _e571 = local_22[1i];
                    let _e575 = local_22[2i];
                    let _e577 = local_22[3i];
                    phi_12716_ = mix(mix(_e569, _e571, _e538.x), mix(_e575, _e577, _e538.x), _e538.y);
                    break;
                }
            }
            let _e582 = phi_12716_;
            if (_e582 <= 0f) {
                phi_13090_ = 0f;
                phi_13030_ = 0f;
                phi_12966_ = 0f;
                phi_12747_ = _e444;
                phi_12744_ = _e486;
                break;
            }
            let _e585 = _e503.xz;
            let _e586 = (_e585 * 1.3f);
            let _e587 = floor(_e586);
            let _e588 = (_e586 - _e587);
            let _e592 = ((_e588 * _e588) * (vec2<f32>(3f, 3f) - (_e588 * 2f)));
            let _e596 = bitcast<vec2<u32>>((vec2<i32>(floor(_e587)) + vec2<i32>(32768i, 32768i)));
            let _e602 = (((_e596.x * 1597334677u) ^ (_e596.y * 3812015801u)) * 1597334677u);
            let _e613 = bitcast<vec2<u32>>((vec2<i32>(floor((_e587 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e619 = (((_e613.x * 1597334677u) ^ (_e613.y * 3812015801u)) * 1597334677u);
            let _e632 = bitcast<vec2<u32>>((vec2<i32>(floor((_e587 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e638 = (((_e632.x * 1597334677u) ^ (_e632.y * 3812015801u)) * 1597334677u);
            let _e649 = bitcast<vec2<u32>>((vec2<i32>(floor((_e587 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e655 = (((_e649.x * 1597334677u) ^ (_e649.y * 3812015801u)) * 1597334677u);
            let _e666 = (_e585 * 6.1f);
            let _e667 = floor(_e666);
            let _e668 = (_e666 - _e667);
            let _e672 = ((_e668 * _e668) * (vec2<f32>(3f, 3f) - (_e668 * 2f)));
            let _e676 = bitcast<vec2<u32>>((vec2<i32>(floor(_e667)) + vec2<i32>(32768i, 32768i)));
            let _e682 = (((_e676.x * 1597334677u) ^ (_e676.y * 3812015801u)) * 1597334677u);
            let _e693 = bitcast<vec2<u32>>((vec2<i32>(floor((_e667 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e699 = (((_e693.x * 1597334677u) ^ (_e693.y * 3812015801u)) * 1597334677u);
            let _e712 = bitcast<vec2<u32>>((vec2<i32>(floor((_e667 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e718 = (((_e712.x * 1597334677u) ^ (_e712.y * 3812015801u)) * 1597334677u);
            let _e729 = bitcast<vec2<u32>>((vec2<i32>(floor((_e667 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e735 = (((_e729.x * 1597334677u) ^ (_e729.y * 3812015801u)) * 1597334677u);
            let _e749 = (((mix(mix((f32(((_e602 ^ (_e602 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e619 ^ (_e619 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e592.x), mix((f32(((_e638 ^ (_e638 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e655 ^ (_e655 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e592.x), _e592.y) * 0.65f) + (mix(mix((f32(((_e682 ^ (_e682 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e699 ^ (_e699 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e672.x), mix((f32(((_e718 ^ (_e718 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e735 ^ (_e735 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e672.x), _e672.y) * 0.35f)) - 0.5f);
            let _e756 = ((_e496 * _e582) * smoothstep(0f, 0.18f, ((mix(_e502.y, _e486.y, 0.35f) + (_e749 * 0.4f)) - mix(1.05f, 0.05f, _e496))));
            let _e761 = (1f - _e756);
            let _e763 = (_e585 * 0.35f);
            let _e764 = floor(_e763);
            let _e765 = (_e763 - _e764);
            let _e769 = ((_e765 * _e765) * (vec2<f32>(3f, 3f) - (_e765 * 2f)));
            let _e773 = bitcast<vec2<u32>>((vec2<i32>(floor(_e764)) + vec2<i32>(32768i, 32768i)));
            let _e779 = (((_e773.x * 1597334677u) ^ (_e773.y * 3812015801u)) * 1597334677u);
            let _e790 = bitcast<vec2<u32>>((vec2<i32>(floor((_e764 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e796 = (((_e790.x * 1597334677u) ^ (_e790.y * 3812015801u)) * 1597334677u);
            let _e809 = bitcast<vec2<u32>>((vec2<i32>(floor((_e764 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e815 = (((_e809.x * 1597334677u) ^ (_e809.y * 3812015801u)) * 1597334677u);
            let _e826 = bitcast<vec2<u32>>((vec2<i32>(floor((_e764 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e832 = (((_e826.x * 1597334677u) ^ (_e826.y * 3812015801u)) * 1597334677u);
            let _e843 = (_e585 * 1.4f);
            let _e844 = floor(_e843);
            let _e845 = (_e843 - _e844);
            let _e849 = ((_e845 * _e845) * (vec2<f32>(3f, 3f) - (_e845 * 2f)));
            let _e853 = bitcast<vec2<u32>>((vec2<i32>(floor(_e844)) + vec2<i32>(32768i, 32768i)));
            let _e859 = (((_e853.x * 1597334677u) ^ (_e853.y * 3812015801u)) * 1597334677u);
            let _e870 = bitcast<vec2<u32>>((vec2<i32>(floor((_e844 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e876 = (((_e870.x * 1597334677u) ^ (_e870.y * 3812015801u)) * 1597334677u);
            let _e889 = bitcast<vec2<u32>>((vec2<i32>(floor((_e844 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e895 = (((_e889.x * 1597334677u) ^ (_e889.y * 3812015801u)) * 1597334677u);
            let _e906 = bitcast<vec2<u32>>((vec2<i32>(floor((_e844 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e912 = (((_e906.x * 1597334677u) ^ (_e906.y * 3812015801u)) * 1597334677u);
            let _e931 = (((clamp((((_e493 * 0.85f) - ((mix(mix((f32(((_e779 ^ (_e779 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e796 ^ (_e796 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e769.x), mix((f32(((_e815 ^ (_e815 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e832 ^ (_e832 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e769.x), _e769.y) * 0.7f) + (mix(mix((f32(((_e859 ^ (_e859 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e876 ^ (_e876 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e849.x), mix((f32(((_e895 ^ (_e895 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e912 ^ (_e912 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e849.x), _e849.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e502.y)) * _e582) * _e761);
            phi_12732_ = _e486;
            if (_e931 > 0f) {
                let _e936 = global_6.member_39[1u];
                if (_e936 > 0f) {
                    let _e940 = global_6.member_38[3u];
                    phi_12723_ = vec2<f32>(0f, 0f);
                    phi_12722_ = 0i;
                    loop {
                        let _e942 = phi_12723_;
                        let _e944 = phi_12722_;
                        local_29 = _e942;
                        if (_e944 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e946 = f32(_e944);
                            let _e949 = ((_e585 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e946));
                            let _e950 = floor(_e949);
                            let _e958 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e950 + vec2<f32>(3.1f, 3.1f)) + vec2((_e946 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e964 = (((_e958.x * 1597334677u) ^ (_e958.y * 3812015801u)) * 1597334677u);
                            let _e978 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e950 + vec2<f32>(5.7f, 5.7f)) + vec2((_e946 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e984 = (((_e978.x * 1597334677u) ^ (_e978.y * 3812015801u)) * 1597334677u);
                            let _e995 = (fract(_e949) - ((vec2<f32>((f32(((_e964 ^ (_e964 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e984 ^ (_e984 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e996 = length(_e995);
                            let _e999 = clamp((1f - (_e996 * 2.6f)), 0f, 1f);
                            let _e1006 = bitcast<vec2<u32>>((vec2<i32>(floor((_e950 + vec2((_e946 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1012 = (((_e1006.x * 1597334677u) ^ (_e1006.y * 3812015801u)) * 1597334677u);
                            let _e1023 = fract(((f32(((_e1012 ^ (_e1012 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e940 * (1f + (0.13f * _e946)))));
                            phi_12723_ = (_e942 + (((_e995 / vec2(max(_e996, 0.0001f))) * ((clamp(((0.2f + (_e936 * 0.8f)) - _e1023), 0f, 1f) * _e999) * sin((clamp((((_e1023 - 1f) + _e999) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_12722_ = (_e944 + 1i);
                        }
                    }
                    let _e1044 = local_29;
                    phi_12724_ = (_e1044 * _e936);
                } else {
                    phi_12724_ = vec2<f32>(0f, 0f);
                }
                let _e1047 = phi_12724_;
                phi_12732_ = normalize(mix(_e486, normalize((_e502 + vec3<f32>(_e1047.x, 0f, _e1047.y))), vec3(_e931)));
            }
            let _e1057 = phi_12732_;
            phi_12748_ = _e444;
            phi_12745_ = _e1057;
            if (_e756 > 0f) {
                let _e1059 = (_e666 + vec2<f32>(7f, 7f));
                let _e1060 = floor(_e1059);
                let _e1061 = (_e1059 - _e1060);
                let _e1065 = ((_e1061 * _e1061) * (vec2<f32>(3f, 3f) - (_e1061 * 2f)));
                let _e1069 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1060)) + vec2<i32>(32768i, 32768i)));
                let _e1075 = (((_e1069.x * 1597334677u) ^ (_e1069.y * 3812015801u)) * 1597334677u);
                let _e1086 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1060 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1092 = (((_e1086.x * 1597334677u) ^ (_e1086.y * 3812015801u)) * 1597334677u);
                let _e1105 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1060 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1111 = (((_e1105.x * 1597334677u) ^ (_e1105.y * 3812015801u)) * 1597334677u);
                let _e1122 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1060 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1128 = (((_e1122.x * 1597334677u) ^ (_e1122.y * 3812015801u)) * 1597334677u);
                let _e1149 = global_6.member_39[2u];
                if (_e1149 > 0f) {
                    phi_12733_ = (vec3(_e1149) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_12733_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1154 = phi_12733_;
                phi_12748_ = mix(_e444, _e1154, vec3(_e756));
                phi_12745_ = normalize(mix(_e1057, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e749, 0f, (mix(mix((f32(((_e1075 ^ (_e1075 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1092 ^ (_e1092 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1065.x), mix((f32(((_e1111 ^ (_e1111 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1128 ^ (_e1128 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1065.x), _e1065.y) - 0.5f)) * 0.25f))), vec3((_e756 * 0.85f))));
            }
            let _e1158 = phi_12748_;
            let _e1160 = phi_12745_;
            phi_13090_ = _e931;
            phi_13030_ = _e756;
            phi_12966_ = max((((_e490 * _e582) * mix(0.55f, 1f, clamp(_e502.y, 0f, 1f))) * _e761), _e931);
            phi_12747_ = _e1158;
            phi_12744_ = _e1160;
            break;
        }
    }
    let _e1162 = phi_13090_;
    let _e1164 = phi_13030_;
    let _e1166 = phi_12966_;
    let _e1168 = phi_12747_;
    let _e1170 = phi_12744_;
    let _e1173 = global_29.member_5[3u];
    let _e1174 = (_e1173 > 0.5f);
    if _e1174 {
        let _e1177 = global_29.member_1[2u];
        phi_12749_ = clamp(_e1177, 0f, 1f);
    } else {
        phi_12749_ = 0f;
    }
    let _e1180 = phi_12749_;
    phi_3967_ = _e1174;
    if _e1174 {
        let _e1181 = global_14;
        phi_3967_ = !(_e1181);
    }
    let _e1184 = phi_3967_;
    phi_12861_ = _e1170;
    if (_e1184 && (_e1180 <= 0f)) {
        phi_12861_ = -(_e1170);
    }
    let _e1189 = phi_12861_;
    let _e1191 = global_6.member_4;
    let _e1193 = normalize(_e1191.xyz);
    let _e1195 = global_6.member_6;
    let _e1196 = _e1195.xyz;
    let _e1197 = global_15;
    let _e1198 = (_e1196 - _e1197);
    let _e1199 = normalize(_e1198);
    let _e1201 = normalize((_e1193 + _e1199));
    let _e1202 = global_14;
    let _e1204 = (_e456 * select(-1f, 1f, _e1202));
    let _e1206 = global_30[0u];
    let _e1207 = (_e1206 > 0.5f);
    let _e1210 = global_6.member_5[3u];
    phi_13172_ = 1f;
    phi_12960_ = _e1168;
    if ((_e1210 > 0.5f) && _e1207) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1216 = global_6.member_21[0u];
                let _e1217 = i32(_e1216);
                let _e1219 = global_6.member_20;
                let _e1224 = global_6.member_20[3u];
                let _e1225 = (dot(_e1219.xyz, _e1197) + _e1224);
                phi_12752_ = 0i;
                local_49 = _e1225;
                local_50 = _e1225;
                local_51 = _e1225;
                loop {
                    let _e1227 = phi_12752_;
                    local_30 = _e1227;
                    local_31 = _e1227;
                    local_32 = _e1227;
                    local_33 = _e1227;
                    local_34 = _e1227;
                    local_35 = _e1227;
                    local_36 = _e1227;
                    local_41 = _e1227;
                    local_42 = _e1227;
                    local_43 = _e1227;
                    let _e1229 = (_e1227 < (_e1217 - 1i));
                    phi_6405_ = _e1229;
                    if _e1229 {
                        let _e1232 = global_6.member_16[_e1227];
                        phi_6405_ = (_e1225 > _e1232);
                    }
                    let _e1235 = phi_6405_;
                    if _e1235 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_12752_ = (_e1227 + 1i);
                    }
                }
                let _e1239 = local_30;
                let _e1241 = global_6.member_16[_e1239];
                if (_e1225 > _e1241) {
                    phi_12830_ = vec3<f32>(1f, 1f, 1f);
                    phi_12829_ = 1f;
                    break;
                }
                let _e1243 = dot(_e1204, _e1193);
                let _e1247 = sqrt(max((1f - (_e1243 * _e1243)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1251 = global_6.member_25[2u];
                        let _e1252 = (_e1251 <= 0f);
                        local_37 = _e1251;
                        local_44 = _e1252;
                        local_45 = _e1251;
                        if _e1252 {
                            let _e1255 = global_6.member_22[2u];
                            phi_12754_ = _e1255;
                            break;
                        }
                        let _e1258 = global_6.member_14[0i];
                        let _e1261 = local_31;
                        let _e1263 = global_6.member_14[_e1261];
                        let _e1283 = global_6.member_25[3u];
                        phi_12754_ = max((_e1283 * (length(vec3<f32>(_e1263[0].x, _e1263[1].x, _e1263[2].x)) / length(vec3<f32>(_e1258[0].x, _e1258[1].x, _e1258[2].x)))), min(_e1283, 1f));
                        break;
                    }
                }
                let _e1288 = phi_12754_;
                let _e1291 = local_32;
                let _e1293 = global_6.member_18[_e1291];
                let _e1298 = (_e1197 + (_e1204 * (_e1293 * (1f + (_e1288 * _e1247)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1302 = local_33;
                        let _e1304 = global_6.member_14[_e1302];
                        let _e1309 = (_e1304 * vec4<f32>(_e1298.x, _e1298.y, _e1298.z, 1f));
                        let _e1311 = (_e1309.x < 0f);
                        phi_6595_ = _e1311;
                        if !(_e1311) {
                            phi_6595_ = (_e1309.x > 1f);
                        }
                        let _e1315 = phi_6595_;
                        phi_6602_ = _e1315;
                        if !(_e1315) {
                            phi_6602_ = (_e1309.y < 0f);
                        }
                        let _e1320 = phi_6602_;
                        phi_6609_ = _e1320;
                        if !(_e1320) {
                            phi_6609_ = (_e1309.y > 1f);
                        }
                        let _e1325 = phi_6609_;
                        if _e1325 {
                            phi_12772_ = 1f;
                            break;
                        }
                        let _e1327 = local_34;
                        let _e1331 = local_35;
                        let _e1337 = global_6.member_23;
                        let _e1338 = _e1337.xy;
                        let _e1339 = (vec2<f32>(f32((_e1327 & 1i)), f32((_e1331 >> bitcast<u32>(1i)))) * _e1338);
                        let _e1344 = local_36;
                        let _e1346 = global_6.member_19[_e1344];
                        let _e1347 = (min(_e1309.z, 1f) - _e1346);
                        let _e1350 = (_e1339 + (_e1309.xy * _e1338));
                        let _e1352 = global_6.member_22;
                        let _e1353 = _e1352.xy;
                        let _e1354 = (_e1353 * 0.5f);
                        let _e1355 = (_e1339 + _e1354);
                        let _e1357 = ((_e1339 + _e1338) - _e1354);
                        let _e1362 = vec4<f32>(_e1355.x, _e1355.y, _e1357.x, _e1357.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1365 = local_37;
                                let _e1366 = i32(_e1365);
                                if (_e1366 > 0i) {
                                    let _e1369 = global_9;
                                    let _e1373 = global_6.member_10[3u];
                                    let _e1381 = (fract((52.982918f * fract(dot((_e1369.xy + vec2((5.588238f * _e1373))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_12771_ = vec2<f32>(cos(_e1381), sin(_e1381));
                                    phi_12769_ = 0f;
                                    phi_12768_ = 0f;
                                    phi_12767_ = 0i;
                                    loop {
                                        let _e1388 = phi_12771_;
                                        let _e1390 = phi_12769_;
                                        let _e1392 = phi_12768_;
                                        let _e1394 = phi_12767_;
                                        local_38 = _e1392;
                                        local_39 = _e1390;
                                        if (_e1394 < _e1366) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1398 = ((f32(_e1394) + 0.5f) * (1f / f32(_e1366)));
                                            let _e1402 = (1f - (0.5f * _e1398));
                                            let _e1407 = clamp((_e1350 + ((_e1388 * sqrt(_e1398)) * (_e1353 * _e1288))), _e1362.xy, _e1362.zw);
                                            let _e1412 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1407.x, _e1407.y, _e1347).xy, _e1347);
                                            phi_12771_ = vec2<f32>(((_e1388.x * -0.7373688f) - (_e1388.y * 0.6754903f)), ((_e1388.x * 0.6754903f) + (_e1388.y * -0.7373688f)));
                                            phi_12769_ = (_e1390 + _e1402);
                                            phi_12768_ = (_e1392 + (_e1402 * _e1412));
                                            phi_12767_ = (_e1394 + 1i);
                                        }
                                    }
                                    let _e1427 = local_38;
                                    let _e1429 = local_39;
                                    phi_12770_ = (_e1427 / _e1429);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1434 = global_6.member_22[2u];
                                        let _e1435 = i32(_e1434);
                                        if (_e1435 <= 0i) {
                                            let _e1439 = clamp(_e1350, _e1362.xy, _e1362.zw);
                                            let _e1444 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1439.x, _e1439.y, _e1347).xy, _e1347);
                                            phi_12766_ = _e1444;
                                            break;
                                        }
                                        let _e1446 = ((_e1350 / _e1353) + vec2<f32>(0.5f, 0.5f));
                                        let _e1447 = floor(_e1446);
                                        let _e1448 = (_e1446 - _e1447);
                                        let _e1450 = (_e1435 == 1i);
                                        if _e1450 {
                                            let _e1451 = (_e1448 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1451);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1451);
                                            let _e1457 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1448) / _e1457) - vec2<f32>(1f, 1f));
                                            let _e1461 = local_18[1i];
                                            local_19[1i] = ((_e1448 / _e1461) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1465 = (_e1448 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1465);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1465);
                                            let _e1473 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1448 * 2f)) / _e1473) - vec2<f32>(2f, 2f));
                                            let _e1478 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1448) / _e1478);
                                            let _e1481 = local_18[2i];
                                            local_19[2i] = ((_e1448 / _e1481) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1486 = select(3i, 2i, _e1450);
                                        phi_12759_ = 0f;
                                        phi_12756_ = 0i;
                                        loop {
                                            let _e1488 = phi_12759_;
                                            let _e1490 = phi_12756_;
                                            local_40 = _e1488;
                                            if (_e1490 < _e1486) {
                                                phi_12765_ = _e1488;
                                                phi_12762_ = 0i;
                                                loop {
                                                    let _e1493 = phi_12765_;
                                                    let _e1495 = phi_12762_;
                                                    local_102 = _e1493;
                                                    if (_e1495 < _e1486) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1499 = local_19[_e1495][0u];
                                                        let _e1502 = local_19[_e1490][1u];
                                                        let _e1508 = clamp((_e1353 * ((_e1447 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1499, _e1502))), _e1362.xy, _e1362.zw);
                                                        let _e1511 = local_18[_e1495][0u];
                                                        let _e1514 = local_18[_e1490][1u];
                                                        let _e1520 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1508.x, _e1508.y, _e1347).xy, _e1347);
                                                        phi_12765_ = (_e1493 + ((_e1511 * _e1514) * _e1520));
                                                        phi_12762_ = (_e1495 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4758 = local_102;
                                                phi_12759_ = _e4758;
                                                phi_12756_ = (_e1490 + 1i);
                                            }
                                        }
                                        let _e1526 = local_40;
                                        phi_12766_ = (_e1526 * select(0.0069444445f, 0.0625f, _e1450));
                                        break;
                                    }
                                }
                                let _e1529 = phi_12766_;
                                phi_12770_ = _e1529;
                                break;
                            }
                        }
                        let _e1531 = phi_12770_;
                        phi_12772_ = _e1531;
                        break;
                    }
                }
                let _e1533 = phi_12772_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1535 = local_41;
                let _e1537 = local_20[_e1535];
                let _e1540 = local_42;
                let _e1542 = global_6.member_17[_e1540];
                phi_12827_ = _e1533;
                phi_12824_ = _e1537;
                if (_e1225 > _e1542) {
                    let _e1546 = ((_e1225 - _e1542) / (_e1241 - _e1542));
                    let _e1548 = local_43;
                    let _e1549 = (_e1548 + 1i);
                    if (_e1549 < _e1217) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1553 = local_44;
                                if _e1553 {
                                    let _e1556 = global_6.member_22[2u];
                                    phi_12783_ = _e1556;
                                    break;
                                }
                                let _e1559 = global_6.member_14[0i];
                                let _e1562 = global_6.member_14[_e1549];
                                let _e1582 = global_6.member_25[3u];
                                phi_12783_ = max((_e1582 * (length(vec3<f32>(_e1562[0].x, _e1562[1].x, _e1562[2].x)) / length(vec3<f32>(_e1559[0].x, _e1559[1].x, _e1559[2].x)))), min(_e1582, 1f));
                                break;
                            }
                        }
                        let _e1587 = phi_12783_;
                        let _e1590 = global_6.member_18[_e1549];
                        let _e1595 = (_e1197 + (_e1204 * (_e1590 * (1f + (_e1587 * _e1247)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1599 = global_6.member_14[_e1549];
                                let _e1604 = (_e1599 * vec4<f32>(_e1595.x, _e1595.y, _e1595.z, 1f));
                                let _e1606 = (_e1604.x < 0f);
                                phi_7081_ = _e1606;
                                if !(_e1606) {
                                    phi_7081_ = (_e1604.x > 1f);
                                }
                                let _e1610 = phi_7081_;
                                phi_7088_ = _e1610;
                                if !(_e1610) {
                                    phi_7088_ = (_e1604.y < 0f);
                                }
                                let _e1615 = phi_7088_;
                                phi_7095_ = _e1615;
                                if !(_e1615) {
                                    phi_7095_ = (_e1604.y > 1f);
                                }
                                let _e1620 = phi_7095_;
                                if _e1620 {
                                    phi_12802_ = 1f;
                                    break;
                                }
                                let _e1628 = global_6.member_23;
                                let _e1629 = _e1628.xy;
                                let _e1630 = (vec2<f32>(f32((_e1549 & 1i)), f32((_e1549 >> bitcast<u32>(1i)))) * _e1629);
                                let _e1635 = global_6.member_19[_e1549];
                                let _e1636 = (min(_e1604.z, 1f) - _e1635);
                                let _e1639 = (_e1630 + (_e1604.xy * _e1629));
                                let _e1641 = global_6.member_22;
                                let _e1642 = _e1641.xy;
                                let _e1643 = (_e1642 * 0.5f);
                                let _e1644 = (_e1630 + _e1643);
                                let _e1646 = ((_e1630 + _e1629) - _e1643);
                                let _e1651 = vec4<f32>(_e1644.x, _e1644.y, _e1646.x, _e1646.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1654 = local_45;
                                        let _e1655 = i32(_e1654);
                                        if (_e1655 > 0i) {
                                            let _e1658 = global_9;
                                            let _e1662 = global_6.member_10[3u];
                                            let _e1670 = (fract((52.982918f * fract(dot((_e1658.xy + vec2((5.588238f * _e1662))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12801_ = vec2<f32>(cos(_e1670), sin(_e1670));
                                            phi_12799_ = 0f;
                                            phi_12798_ = 0f;
                                            phi_12797_ = 0i;
                                            loop {
                                                let _e1677 = phi_12801_;
                                                let _e1679 = phi_12799_;
                                                let _e1681 = phi_12798_;
                                                let _e1683 = phi_12797_;
                                                local_46 = _e1681;
                                                local_47 = _e1679;
                                                if (_e1683 < _e1655) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1687 = ((f32(_e1683) + 0.5f) * (1f / f32(_e1655)));
                                                    let _e1691 = (1f - (0.5f * _e1687));
                                                    let _e1696 = clamp((_e1639 + ((_e1677 * sqrt(_e1687)) * (_e1642 * _e1587))), _e1651.xy, _e1651.zw);
                                                    let _e1701 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1696.x, _e1696.y, _e1636).xy, _e1636);
                                                    phi_12801_ = vec2<f32>(((_e1677.x * -0.7373688f) - (_e1677.y * 0.6754903f)), ((_e1677.x * 0.6754903f) + (_e1677.y * -0.7373688f)));
                                                    phi_12799_ = (_e1679 + _e1691);
                                                    phi_12798_ = (_e1681 + (_e1691 * _e1701));
                                                    phi_12797_ = (_e1683 + 1i);
                                                }
                                            }
                                            let _e1716 = local_46;
                                            let _e1718 = local_47;
                                            phi_12800_ = (_e1716 / _e1718);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1723 = global_6.member_22[2u];
                                                let _e1724 = i32(_e1723);
                                                if (_e1724 <= 0i) {
                                                    let _e1728 = clamp(_e1639, _e1651.xy, _e1651.zw);
                                                    let _e1733 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1728.x, _e1728.y, _e1636).xy, _e1636);
                                                    phi_12796_ = _e1733;
                                                    break;
                                                }
                                                let _e1735 = ((_e1639 / _e1642) + vec2<f32>(0.5f, 0.5f));
                                                let _e1736 = floor(_e1735);
                                                let _e1737 = (_e1735 - _e1736);
                                                let _e1739 = (_e1724 == 1i);
                                                if _e1739 {
                                                    let _e1740 = (_e1737 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1740);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1740);
                                                    let _e1746 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1737) / _e1746) - vec2<f32>(1f, 1f));
                                                    let _e1750 = local_16[1i];
                                                    local_17[1i] = ((_e1737 / _e1750) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1754 = (_e1737 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1754);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1754);
                                                    let _e1762 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1737 * 2f)) / _e1762) - vec2<f32>(2f, 2f));
                                                    let _e1767 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1737) / _e1767);
                                                    let _e1770 = local_16[2i];
                                                    local_17[2i] = ((_e1737 / _e1770) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1775 = select(3i, 2i, _e1739);
                                                phi_12789_ = 0f;
                                                phi_12786_ = 0i;
                                                loop {
                                                    let _e1777 = phi_12789_;
                                                    let _e1779 = phi_12786_;
                                                    local_48 = _e1777;
                                                    if (_e1779 < _e1775) {
                                                        phi_12795_ = _e1777;
                                                        phi_12792_ = 0i;
                                                        loop {
                                                            let _e1782 = phi_12795_;
                                                            let _e1784 = phi_12792_;
                                                            local_103 = _e1782;
                                                            if (_e1784 < _e1775) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1788 = local_17[_e1784][0u];
                                                                let _e1791 = local_17[_e1779][1u];
                                                                let _e1797 = clamp((_e1642 * ((_e1736 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1788, _e1791))), _e1651.xy, _e1651.zw);
                                                                let _e1800 = local_16[_e1784][0u];
                                                                let _e1803 = local_16[_e1779][1u];
                                                                let _e1809 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1797.x, _e1797.y, _e1636).xy, _e1636);
                                                                phi_12795_ = (_e1782 + ((_e1800 * _e1803) * _e1809));
                                                                phi_12792_ = (_e1784 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4783 = local_103;
                                                        phi_12789_ = _e4783;
                                                        phi_12786_ = (_e1779 + 1i);
                                                    }
                                                }
                                                let _e1815 = local_48;
                                                phi_12796_ = (_e1815 * select(0.0069444445f, 0.0625f, _e1739));
                                                break;
                                            }
                                        }
                                        let _e1818 = phi_12796_;
                                        phi_12800_ = _e1818;
                                        break;
                                    }
                                }
                                let _e1820 = phi_12800_;
                                phi_12802_ = _e1820;
                                break;
                            }
                        }
                        let _e1822 = phi_12802_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1825 = local_21[_e1549];
                        phi_12828_ = mix(_e1533, _e1822, _e1546);
                        phi_12825_ = mix(_e1537, _e1825, vec3(_e1546));
                    } else {
                        phi_12828_ = mix(_e1533, 1f, _e1546);
                        phi_12825_ = _e1537;
                    }
                    let _e1830 = phi_12828_;
                    let _e1832 = phi_12825_;
                    phi_12827_ = _e1830;
                    phi_12824_ = _e1832;
                }
                let _e1834 = phi_12827_;
                let _e1836 = phi_12824_;
                let _e1839 = global_6.member_22[3u];
                phi_12830_ = select(vec3<f32>(1f, 1f, 1f), _e1836, vec3((_e1839 > 0.5f)));
                phi_12829_ = _e1834;
                break;
            }
        }
        let _e1844 = phi_12830_;
        let _e1846 = phi_12829_;
        phi_13173_ = _e1846;
        if (_e1846 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1850 = smoothstep(0f, 0.05f, dot(_e1189, _e1193));
                    let _e1853 = global_6.member_21[1u];
                    if ((_e1853 < 0.5f) || (_e1850 <= 0f)) {
                        phi_12910_ = 1f;
                        break;
                    }
                    let _e1859 = global_6.member_24[3u];
                    let _e1860 = i32(_e1859);
                    let _e1861 = global_9;
                    let _e1863 = vec2<i32>(_e1861.xy);
                    let _e1873 = i32(_e1853);
                    let _e1875 = local_49;
                    let _e1879 = local_50;
                    phi_12890_ = 0f;
                    phi_12889_ = 255f;
                    phi_12888_ = 0f;
                    phi_12887_ = -1i;
                    phi_12897_ = (0.1f * _e1879);
                    loop {
                        let _e1882 = phi_12890_;
                        let _e1884 = phi_12889_;
                        let _e1886 = phi_12888_;
                        let _e1888 = phi_12887_;
                        let _e1890 = phi_12897_;
                        local_52 = _e1886;
                        local_53 = _e1886;
                        local_54 = _e1882;
                        local_55 = _e1884;
                        if (_e1888 <= 1i) {
                            phi_12905_ = _e1886;
                            phi_12901_ = _e1882;
                            phi_12896_ = _e1890;
                            phi_12892_ = -1i;
                            phi_14161_ = _e1884;
                            loop {
                                let _e1893 = phi_12905_;
                                let _e1895 = phi_12901_;
                                let _e1897 = phi_12896_;
                                let _e1899 = phi_12892_;
                                let _e1901 = phi_14161_;
                                local_104 = _e1895;
                                local_105 = _e1901;
                                local_106 = _e1893;
                                local_107 = _e1897;
                                if (_e1899 <= 1i) {
                                    let _e1904 = ((_e1863 >> bitcast<vec2<u32>>(vec2(_e1860))) + vec2<i32>(_e1899, _e1888));
                                    let _e1906 = (_e1904.x < 0i);
                                    phi_7584_ = _e1906;
                                    if !(_e1906) {
                                        phi_7584_ = (_e1904.y < 0i);
                                    }
                                    let _e1911 = phi_7584_;
                                    phi_7592_ = _e1911;
                                    if !(_e1911) {
                                        phi_7592_ = (_e1904.x >= _e1873);
                                    }
                                    let _e1915 = phi_7592_;
                                    if _e1915 {
                                        phi_14173_ = _e1893;
                                        phi_14172_ = _e1895;
                                        phi_14170_ = _e1897;
                                        phi_14162_ = _e1901;
                                        continue;
                                    }
                                    let _e1920 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1863) / vec2(f32((1i << bitcast<u32>(_e1860))))) - vec2<f32>(_e1904)))), vec2<f32>(0f, 0f));
                                    let _e1923 = (_e1920.x * _e1920.y);
                                    let _e1929 = global_10.member[((_e1904.y * _e1873) + _e1904.x)];
                                    let _e1933 = local_51;
                                    let _e1935 = abs((bitcast<f32>((_e1929 & 4294967040u)) - _e1933));
                                    let _e1936 = (_e1935 < _e1897);
                                    phi_14165_ = _e1901;
                                    if _e1936 {
                                        phi_14165_ = f32((_e1929 & 255u));
                                    }
                                    let _e1940 = phi_14165_;
                                    let _e1941 = select(_e1897, _e1935, _e1936);
                                    if ((_e1923 <= 0f) || (_e1935 > ((0.005f * _e1875) + 0.001f))) {
                                        phi_14173_ = _e1893;
                                        phi_14172_ = _e1895;
                                        phi_14170_ = _e1941;
                                        phi_14162_ = _e1940;
                                        continue;
                                    }
                                    phi_14173_ = (_e1893 + _e1923);
                                    phi_14172_ = (_e1895 + (_e1923 * f32((_e1929 & 255u))));
                                    phi_14170_ = _e1941;
                                    phi_14162_ = _e1940;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e1951 = phi_14173_;
                                    let _e1953 = phi_14172_;
                                    let _e1955 = phi_14170_;
                                    let _e1957 = phi_14162_;
                                    phi_12905_ = _e1951;
                                    phi_12901_ = _e1953;
                                    phi_12896_ = _e1955;
                                    phi_12892_ = (_e1899 + 1i);
                                    phi_14161_ = _e1957;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4801 = local_104;
                            phi_12890_ = _e4801;
                            let _e4804 = local_105;
                            phi_12889_ = _e4804;
                            let _e4807 = local_106;
                            phi_12888_ = _e4807;
                            phi_12887_ = (_e1888 + 1i);
                            let _e4811 = local_107;
                            phi_12897_ = _e4811;
                        }
                    }
                    let _e1961 = local_52;
                    if (_e1961 > 0f) {
                        let _e1964 = local_53;
                        let _e1967 = local_54;
                        phi_12891_ = (_e1967 / (255f * _e1964));
                    } else {
                        let _e1970 = local_55;
                        phi_12891_ = (_e1970 * 0.003921569f);
                    }
                    let _e1973 = phi_12891_;
                    phi_12910_ = mix(1f, _e1973, _e1850);
                    break;
                }
            }
            let _e1976 = phi_12910_;
            phi_13173_ = (_e1846 * _e1976);
        }
        let _e1979 = phi_13173_;
        phi_13172_ = _e1979;
        phi_12960_ = (_e1168 * _e1844);
    }
    let _e1982 = phi_13172_;
    let _e1984 = phi_12960_;
    let _e1986 = global_6.member_5;
    let _e1990 = global_6.member_4[3u];
    let _e1991 = (_e1986.xyz * _e1990);
    let _e1993 = global_28[3u];
    let _e1994 = abs(_e1993);
    phi_13263_ = 1f;
    if (_e1994 > 0f) {
        phi_13263_ = min(_e1994, 1f);
    }
    let _e1998 = phi_13263_;
    if !(_e1174) {
        let _e2001 = (_e1984 * mix(1f, 0.55f, _e1166));
        let _e2002 = dot(_e1189, _e1193);
        let _e2009 = global_29.member_1[3u];
        let _e2013 = global_29.member_1[2u];
        let _e2020 = global_6.member_29[0u];
        if (_e2020 > 0.5f) {
            let _e2023 = global_6.member_29;
            let _e2030 = ((_e2023.z * _e1189.x) - (_e2023.w * _e1189.z));
            let _e2034 = ((_e2023.w * _e1189.x) + (_e2023.z * _e1189.z));
            let _e2038 = (1.092548f * _e2030);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1189.y), (0.488603f * _e2034), (0.488603f * _e2030), (_e2038 * _e1189.y), ((1.092548f * _e1189.y) * _e2034), (0.315392f * (((3f * _e2034) * _e2034) - 1f)), (_e2038 * _e2034), (0.546274f * ((_e2030 * _e2030) - (_e1189.y * _e1189.y))));
            phi_13646_ = vec3<f32>(0f, 0f, 0f);
            phi_13645_ = 0i;
            loop {
                let _e2053 = phi_13646_;
                let _e2055 = phi_13645_;
                local_56 = _e2053;
                if (_e2055 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2059 = textureLoad(global_16, (vec2<i32>(496i, 256i) + vec2<i32>(_e2055, 0i)), 0i);
                    let _e2062 = local_15[_e2055];
                    phi_13646_ = (_e2053 + (_e2059.xyz * _e2062));
                    phi_13645_ = (_e2055 + 1i);
                }
            }
            let _e2067 = local_56;
            let _e2071 = global_6.member_29[1u];
            phi_13647_ = (max(_e2067, vec3<f32>(0f, 0f, 0f)) * _e2071);
        } else {
            let _e2074 = global_6.member_9;
            let _e2077 = global_6.member_8;
            let _e2086 = global_6.member_8[3u];
            phi_13647_ = (mix(_e2074.xyz, _e2077.xyz, vec3(((_e1189.y * 0.5f) + 0.5f))) * _e2086);
        }
        let _e2089 = phi_13647_;
        let _e2095 = ((_e2001 * ((_e2089 * _e1998) + ((_e1991 * max(_e2002, 0f)) * _e1982))) + ((_e1991 * ((pow(max(dot(_e1189, _e1201), 0f), _e2009) * _e2013) * step(0f, _e2002))) * _e1982));
        switch bitcast<i32>(0u) {
            default: {
                let _e2099 = global_6.member_35[0u];
                if (_e2099 < 0.5f) {
                    phi_13747_ = 1f;
                    phi_13728_ = vec3<f32>(0f, 0f, 0f);
                    phi_13719_ = 1f;
                    phi_13696_ = false;
                    break;
                }
                let _e2101 = i32(_e2099);
                let _e2104 = global_6.member_35[1u];
                let _e2105 = i32(_e2104);
                let _e2106 = (_e2101 * _e2105);
                let _e2109 = global_6.member_35[3u];
                let _e2112 = global_9;
                let _e2118 = global_6.member_35[2u];
                let _e2122 = f32((1i << bitcast<u32>(i32(_e2118))));
                let _e2124 = (vec2<f32>(vec2<i32>(_e2112.xy)) / vec2(_e2122));
                let _e2126 = vec2<i32>(floor(_e2124));
                let _e2128 = (_e2124 - vec2<f32>(_e2126));
                let _e2129 = length(_e1198);
                let _e2132 = fwidth(_e2129);
                phi_13662_ = 0f;
                phi_13659_ = vec3<f32>(0f, 0f, 0f);
                phi_13656_ = 0f;
                phi_13655_ = 0f;
                phi_13654_ = 0i;
                loop {
                    let _e2137 = phi_13662_;
                    let _e2139 = phi_13659_;
                    let _e2141 = phi_13656_;
                    let _e2143 = phi_13655_;
                    let _e2145 = phi_13654_;
                    local_57 = _e2143;
                    local_58 = _e2143;
                    local_59 = _e2141;
                    local_60 = _e2143;
                    local_61 = _e2143;
                    local_62 = _e2143;
                    local_63 = _e2139;
                    local_64 = _e2137;
                    local_65 = _e2143;
                    if (_e2145 < 4i) {
                        let _e2150 = vec2<i32>((_e2145 & 1i), (_e2145 >> bitcast<u32>(1i)));
                        let _e2155 = min((_e2126 + _e2150), vec2<i32>((_e2101 - 1i), (_e2105 - 1i)));
                        let _e2159 = ((_e2155.y * _e2101) + _e2155.x);
                        let _e2162 = global_11.member[_e2159];
                        if (abs((bitcast<f32>((_e2162 & 4294967040u)) - _e2129)) > (((0.01f * _e2129) + 0.01f) + ((1.5f * _e2132) * _e2122))) {
                            phi_14219_ = _e2137;
                            phi_14216_ = _e2139;
                            phi_14207_ = _e2141;
                            phi_14202_ = _e2143;
                            continue;
                        }
                        let _e2170 = mix((vec2<f32>(1f, 1f) - _e2128), _e2128, vec2<f32>(_e2150));
                        let _e2174 = max((_e2170.x * _e2170.y), 0.01f);
                        phi_14221_ = _e2137;
                        phi_14218_ = _e2139;
                        if ((i32((_e2109 + 0.5f)) & 2i) != 0i) {
                            let _e2186 = global_11.member[((2i * _e2106) + _e2159)];
                            let _e2211 = global_11.member[((3i * _e2106) + _e2159)];
                            phi_14221_ = (_e2137 + (_e2174 * bitcast<f32>(_e2211)));
                            phi_14218_ = (_e2139 + ((vec3<f32>(f32((_e2186 & 511u)), f32(((_e2186 >> bitcast<u32>(9i)) & 511u)), f32(((_e2186 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2186 >> bitcast<u32>(27i))) - 24i)))) * _e2174));
                        }
                        let _e2216 = phi_14221_;
                        let _e2218 = phi_14218_;
                        phi_14219_ = _e2216;
                        phi_14216_ = _e2218;
                        phi_14207_ = (_e2141 + (_e2174 * f32((_e2162 & 255u))));
                        phi_14202_ = (_e2143 + _e2174);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2220 = phi_14219_;
                        let _e2222 = phi_14216_;
                        let _e2224 = phi_14207_;
                        let _e2226 = phi_14202_;
                        phi_13662_ = _e2220;
                        phi_13659_ = _e2222;
                        phi_13656_ = _e2224;
                        phi_13655_ = _e2226;
                        phi_13654_ = (_e2145 + 1i);
                    }
                }
                let _e2229 = local_57;
                if (_e2229 < 0.0001f) {
                    phi_13747_ = 1f;
                    phi_13728_ = vec3<f32>(0f, 0f, 0f);
                    phi_13719_ = 1f;
                    phi_13696_ = false;
                    break;
                }
                let _e2232 = local_58;
                let _e2235 = local_59;
                let _e2238 = local_60;
                let _e2240 = local_61;
                let _e2242 = local_62;
                let _e2245 = local_63;
                let _e2248 = local_64;
                let _e2250 = local_65;
                phi_13747_ = (_e2235 / (255f * _e2232));
                phi_13728_ = (_e2245 / vec3<f32>(_e2238, _e2240, _e2242));
                phi_13719_ = (_e2248 / _e2250);
                phi_13696_ = true;
                break;
            }
        }
        let _e2253 = phi_13747_;
        let _e2255 = phi_13728_;
        let _e2257 = phi_13719_;
        let _e2259 = phi_13696_;
        phi_13796_ = _e2095;
        if _e2259 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2263 = global_6.member_35[3u];
                    let _e2265 = i32((_e2263 + 0.5f));
                    if ((_e2265 & 1i) != 0i) {
                        phi_13767_ = max(vec3(_e2253), (((((((_e2001 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e2253) + ((_e2001 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e2253) + ((_e2001 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e2253));
                    } else {
                        phi_13767_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e2282 = phi_13767_;
                    let _e2283 = (_e2089 * _e2282);
                    if ((_e2265 & 2i) == 0i) {
                        phi_13768_ = _e2283;
                        break;
                    }
                    let _e2290 = global_6.member_36[1u];
                    phi_13768_ = mix(_e2283, (_e2255 + (_e2283 * _e2257)), vec3(_e2290));
                    break;
                }
            }
            let _e2294 = phi_13768_;
            phi_13796_ = (_e2095 + ((_e2001 * (_e2294 - _e2089)) * _e1998));
        }
        let _e2300 = phi_13796_;
        let _e2303 = global_6.member_13[3u];
        phi_13795_ = _e2300;
        if (_e2303 > 0.5f) {
            let _e2306 = global_6.member_11;
            let _e2311 = global_6.member_11[3u];
            let _e2313 = global_9;
            let _e2314 = _e2313.xy;
            let _e2316 = global_6.member_12;
            let _e2321 = global_6.member_13;
            let _e2324 = clamp(floor((_e2314 * _e2316.xy)), vec2<f32>(0f, 0f), (_e2321.xy - vec2<f32>(1f, 1f)));
            let _e2329 = global_6.member_12[2u];
            let _e2333 = global_6.member_12[3u];
            let _e2338 = global_6.member_13[2u];
            let _e2343 = global_6.member_13[1u];
            let _e2349 = global_6.member_13[0u];
            let _e2353 = u32(((((clamp(floor(((log2(max((dot(_e2306.xyz, _e1197) + _e2311), 0.000001f)) * _e2329) + _e2333)), 0f, (_e2338 - 1f)) * _e2343) + _e2324.y) * _e2349) + _e2324.x));
            let _e2360 = global_22.member[(_e2353 >> bitcast<u32>(2i))][(_e2353 & 3u)];
            let _e2361 = (_e2360 & 65535u);
            phi_13797_ = _e2300;
            phi_13793_ = _e2361;
            loop {
                let _e2365 = phi_13797_;
                let _e2367 = phi_13793_;
                local_111 = _e2365;
                if (_e2367 < (_e2361 + (_e2360 >> bitcast<u32>(16i)))) {
                    let _e2370 = (_e2367 / 3u);
                    let _e2377 = global_23.member[(_e2370 >> bitcast<u32>(2i))][(_e2370 & 3u)];
                    let _e2383 = ((_e2377 >> bitcast<u32>(((_e2367 - (_e2370 * 3u)) * 10u))) & 1023u);
                    let _e2386 = global_19.member[_e2383];
                    let _e2388 = (_e2386.xyz - _e1197);
                    let _e2389 = dot(_e2388, _e2388);
                    let _e2391 = (_e2389 * _e2386.w);
                    let _e2394 = clamp((1f - (_e2391 * _e2391)), 0f, 1f);
                    let _e2397 = (_e2388 * inverseSqrt(max(_e2389, 0.00000001f)));
                    let _e2400 = global_20.member[_e2383];
                    let _e2403 = global_21.member[_e2383];
                    let _e2411 = clamp(((dot(-(_e2397), _e2403.xyz) * _e2400.w) + _e2403.w), 0f, 1f);
                    let _e2418 = (_e2400.xyz * ((((_e2394 * _e2394) * _e2411) * _e2411) / max(_e2389, 0.0001f)));
                    phi_14112_ = _e2418;
                    if _e1207 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2422 = global_6.member_21[2u];
                                let _e2423 = u32(_e2422);
                                if (_e2383 < _e2423) {
                                    let _e2427 = global_6.member_26[_e2383];
                                    let _e2430 = global_6.member_15[_e2383];
                                    let _e2439 = (_e2427.z * max((_e2430 * vec4<f32>(_e1197.x, _e1197.y, _e1197.z, 1f)).w, 0f));
                                    let _e2442 = global_6.member_25[0u];
                                    let _e2448 = global_6.member_25[1u];
                                    let _e2451 = ((_e1197 + (_e1204 * (_e2439 * _e2442))) + (_e2397 * (_e2439 * _e2448)));
                                    let _e2456 = (_e2430 * vec4<f32>(_e2451.x, _e2451.y, _e2451.z, 1f));
                                    if (_e2456.w <= 0f) {
                                        phi_14033_ = 1f;
                                        break;
                                    }
                                    let _e2461 = (_e2456.xyz / vec3(_e2456.w));
                                    let _e2463 = (_e2461.x < 0f);
                                    phi_8589_ = _e2463;
                                    if !(_e2463) {
                                        phi_8589_ = (_e2461.x > 1f);
                                    }
                                    let _e2467 = phi_8589_;
                                    phi_8596_ = _e2467;
                                    if !(_e2467) {
                                        phi_8596_ = (_e2461.y < 0f);
                                    }
                                    let _e2472 = phi_8596_;
                                    phi_8603_ = _e2472;
                                    if !(_e2472) {
                                        phi_8603_ = (_e2461.y > 1f);
                                    }
                                    let _e2477 = phi_8603_;
                                    phi_8610_ = _e2477;
                                    if !(_e2477) {
                                        phi_8610_ = (_e2461.z > 1f);
                                    }
                                    let _e2482 = phi_8610_;
                                    if _e2482 {
                                        phi_14033_ = 1f;
                                        break;
                                    }
                                    let _e2485 = _e2427.xy;
                                    let _e2487 = global_6.member_23;
                                    let _e2488 = _e2487.zw;
                                    let _e2491 = global_6.member_25[3u];
                                    let _e2493 = (_e2485 + (_e2461.xy * _e2488));
                                    let _e2495 = global_6.member_22;
                                    let _e2496 = _e2495.xy;
                                    let _e2497 = (_e2496 * 0.5f);
                                    let _e2498 = (_e2485 + _e2497);
                                    let _e2500 = ((_e2485 + _e2488) - _e2497);
                                    let _e2505 = vec4<f32>(_e2498.x, _e2498.y, _e2500.x, _e2500.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2509 = global_6.member_25[2u];
                                            let _e2510 = i32(_e2509);
                                            if (_e2510 > 0i) {
                                                let _e2515 = global_6.member_10[3u];
                                                let _e2523 = (fract((52.982918f * fract(dot((_e2314 + vec2((5.588238f * _e2515))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_14032_ = vec2<f32>(cos(_e2523), sin(_e2523));
                                                phi_14030_ = 0f;
                                                phi_14029_ = 0f;
                                                phi_14028_ = 0i;
                                                loop {
                                                    let _e2530 = phi_14032_;
                                                    let _e2532 = phi_14030_;
                                                    let _e2534 = phi_14029_;
                                                    let _e2536 = phi_14028_;
                                                    local_66 = _e2534;
                                                    local_67 = _e2532;
                                                    if (_e2536 < _e2510) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2540 = ((f32(_e2536) + 0.5f) * (1f / f32(_e2510)));
                                                        let _e2544 = (1f - (0.5f * _e2540));
                                                        let _e2549 = clamp((_e2493 + ((_e2530 * sqrt(_e2540)) * (_e2496 * _e2491))), _e2505.xy, _e2505.zw);
                                                        let _e2554 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2549.x, _e2549.y, _e2461.z).xy, _e2461.z);
                                                        phi_14032_ = vec2<f32>(((_e2530.x * -0.7373688f) - (_e2530.y * 0.6754903f)), ((_e2530.x * 0.6754903f) + (_e2530.y * -0.7373688f)));
                                                        phi_14030_ = (_e2532 + _e2544);
                                                        phi_14029_ = (_e2534 + (_e2544 * _e2554));
                                                        phi_14028_ = (_e2536 + 1i);
                                                    }
                                                }
                                                let _e2569 = local_66;
                                                let _e2571 = local_67;
                                                phi_14031_ = (_e2569 / _e2571);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2576 = global_6.member_22[2u];
                                                    let _e2577 = i32(_e2576);
                                                    if (_e2577 <= 0i) {
                                                        let _e2581 = clamp(_e2493, _e2505.xy, _e2505.zw);
                                                        let _e2586 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2581.x, _e2581.y, _e2461.z).xy, _e2461.z);
                                                        phi_14027_ = _e2586;
                                                        break;
                                                    }
                                                    let _e2588 = ((_e2493 / _e2496) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2589 = floor(_e2588);
                                                    let _e2590 = (_e2588 - _e2589);
                                                    let _e2592 = (_e2577 == 1i);
                                                    if _e2592 {
                                                        let _e2593 = (_e2590 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2593);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2593);
                                                        let _e2599 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2590) / _e2599) - vec2<f32>(1f, 1f));
                                                        let _e2603 = local_11[1i];
                                                        local_12[1i] = ((_e2590 / _e2603) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2607 = (_e2590 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2607);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2607);
                                                        let _e2615 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2590 * 2f)) / _e2615) - vec2<f32>(2f, 2f));
                                                        let _e2620 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2590) / _e2620);
                                                        let _e2623 = local_11[2i];
                                                        local_12[2i] = ((_e2590 / _e2623) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2628 = select(3i, 2i, _e2592);
                                                    phi_14020_ = 0f;
                                                    phi_14017_ = 0i;
                                                    loop {
                                                        let _e2630 = phi_14020_;
                                                        let _e2632 = phi_14017_;
                                                        local_68 = _e2630;
                                                        if (_e2632 < _e2628) {
                                                            phi_14026_ = _e2630;
                                                            phi_14023_ = 0i;
                                                            loop {
                                                                let _e2635 = phi_14026_;
                                                                let _e2637 = phi_14023_;
                                                                local_109 = _e2635;
                                                                if (_e2637 < _e2628) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2641 = local_12[_e2637][0u];
                                                                    let _e2644 = local_12[_e2632][1u];
                                                                    let _e2650 = clamp((_e2496 * ((_e2589 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2641, _e2644))), _e2505.xy, _e2505.zw);
                                                                    let _e2653 = local_11[_e2637][0u];
                                                                    let _e2656 = local_11[_e2632][1u];
                                                                    let _e2662 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2650.x, _e2650.y, _e2461.z).xy, _e2461.z);
                                                                    phi_14026_ = (_e2635 + ((_e2653 * _e2656) * _e2662));
                                                                    phi_14023_ = (_e2637 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4882 = local_109;
                                                            phi_14020_ = _e4882;
                                                            phi_14017_ = (_e2632 + 1i);
                                                        }
                                                    }
                                                    let _e2668 = local_68;
                                                    phi_14027_ = (_e2668 * select(0.0069444445f, 0.0625f, _e2592));
                                                    break;
                                                }
                                            }
                                            let _e2671 = phi_14027_;
                                            phi_14031_ = _e2671;
                                            break;
                                        }
                                    }
                                    let _e2673 = phi_14031_;
                                    phi_14033_ = _e2673;
                                    break;
                                }
                                let _e2674 = (_e2383 - _e2423);
                                let _e2677 = global_6.member_21[3u];
                                if (_e2674 >= u32(_e2677)) {
                                    phi_14033_ = 1f;
                                    break;
                                }
                                let _e2682 = global_6.member_27[_e2674];
                                let _e2685 = global_6.member_28[_e2674];
                                let _e2687 = _e2682.xyz;
                                let _e2690 = (_e2682.w * length((_e1197 - _e2687)));
                                let _e2693 = global_6.member_25[0u];
                                let _e2699 = global_6.member_25[1u];
                                let _e2703 = (((_e1197 + (_e1204 * (_e2690 * _e2693))) + (_e2397 * (_e2690 * _e2699))) - _e2687);
                                let _e2704 = abs(_e2703);
                                let _e2707 = (_e2704.x >= _e2704.y);
                                phi_8682_ = _e2707;
                                if _e2707 {
                                    phi_8682_ = (_e2704.x >= _e2704.z);
                                }
                                let _e2711 = phi_8682_;
                                if _e2711 {
                                    phi_13999_ = select(1i, 0i, (_e2703.x > 0f));
                                    phi_13997_ = _e2704.x;
                                } else {
                                    let _e2716 = (_e2704.y >= _e2704.z);
                                    if _e2716 {
                                        phi_14000_ = select(3i, 2i, (_e2703.y > 0f));
                                    } else {
                                        phi_14000_ = select(5i, 4i, (_e2703.z > 0f));
                                    }
                                    let _e2724 = phi_14000_;
                                    phi_13999_ = _e2724;
                                    phi_13997_ = select(_e2704.z, _e2704.y, _e2716);
                                }
                                let _e2727 = phi_13999_;
                                let _e2729 = phi_13997_;
                                if (_e2729 <= 0f) {
                                    phi_14033_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2732 = local_13[_e2727];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2735 = local_14[_e2727];
                                let _e2740 = global_6.member_24[2u];
                                let _e2743 = (vec2<f32>(dot(_e2703, _e2732), dot(_e2703, _e2735)) / vec2((_e2729 * _e2740)));
                                let _e2747 = (_e2685.z + (_e2685.w / _e2729));
                                if (_e2747 > 1f) {
                                    phi_14033_ = 1f;
                                    break;
                                }
                                let _e2762 = global_6.member_24;
                                let _e2763 = _e2762.xy;
                                let _e2765 = (_e2685.xy + (vec2<f32>(f32((_e2727 - (i32(floor((f32(_e2727) / f32(3i)))) * 3i))), f32((_e2727 / 3i))) * _e2763));
                                let _e2775 = global_6.member_25[3u];
                                let _e2777 = (_e2765 + (vec2<f32>((0.5f + (0.5f * _e2743.x)), (0.5f - (0.5f * _e2743.y))) * _e2763));
                                let _e2779 = global_6.member_22;
                                let _e2780 = _e2779.xy;
                                let _e2781 = (_e2780 * 0.5f);
                                let _e2782 = (_e2765 + _e2781);
                                let _e2784 = ((_e2765 + _e2763) - _e2781);
                                let _e2789 = vec4<f32>(_e2782.x, _e2782.y, _e2784.x, _e2784.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2793 = global_6.member_25[2u];
                                        let _e2794 = i32(_e2793);
                                        if (_e2794 > 0i) {
                                            let _e2799 = global_6.member_10[3u];
                                            let _e2807 = (fract((52.982918f * fract(dot((_e2314 + vec2((5.588238f * _e2799))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_14016_ = vec2<f32>(cos(_e2807), sin(_e2807));
                                            phi_14014_ = 0f;
                                            phi_14013_ = 0f;
                                            phi_14012_ = 0i;
                                            loop {
                                                let _e2814 = phi_14016_;
                                                let _e2816 = phi_14014_;
                                                let _e2818 = phi_14013_;
                                                let _e2820 = phi_14012_;
                                                local_69 = _e2818;
                                                local_70 = _e2816;
                                                if (_e2820 < _e2794) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2824 = ((f32(_e2820) + 0.5f) * (1f / f32(_e2794)));
                                                    let _e2828 = (1f - (0.5f * _e2824));
                                                    let _e2833 = clamp((_e2777 + ((_e2814 * sqrt(_e2824)) * (_e2780 * _e2775))), _e2789.xy, _e2789.zw);
                                                    let _e2838 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2833.x, _e2833.y, _e2747).xy, _e2747);
                                                    phi_14016_ = vec2<f32>(((_e2814.x * -0.7373688f) - (_e2814.y * 0.6754903f)), ((_e2814.x * 0.6754903f) + (_e2814.y * -0.7373688f)));
                                                    phi_14014_ = (_e2816 + _e2828);
                                                    phi_14013_ = (_e2818 + (_e2828 * _e2838));
                                                    phi_14012_ = (_e2820 + 1i);
                                                }
                                            }
                                            let _e2853 = local_69;
                                            let _e2855 = local_70;
                                            phi_14015_ = (_e2853 / _e2855);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2860 = global_6.member_22[2u];
                                                let _e2861 = i32(_e2860);
                                                if (_e2861 <= 0i) {
                                                    let _e2865 = clamp(_e2777, _e2789.xy, _e2789.zw);
                                                    let _e2870 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2865.x, _e2865.y, _e2747).xy, _e2747);
                                                    phi_14011_ = _e2870;
                                                    break;
                                                }
                                                let _e2872 = ((_e2777 / _e2780) + vec2<f32>(0.5f, 0.5f));
                                                let _e2873 = floor(_e2872);
                                                let _e2874 = (_e2872 - _e2873);
                                                let _e2876 = (_e2861 == 1i);
                                                if _e2876 {
                                                    let _e2877 = (_e2874 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2877);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2877);
                                                    let _e2883 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2874) / _e2883) - vec2<f32>(1f, 1f));
                                                    let _e2887 = local_9[1i];
                                                    local_10[1i] = ((_e2874 / _e2887) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2891 = (_e2874 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2891);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2891);
                                                    let _e2899 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2874 * 2f)) / _e2899) - vec2<f32>(2f, 2f));
                                                    let _e2904 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2874) / _e2904);
                                                    let _e2907 = local_9[2i];
                                                    local_10[2i] = ((_e2874 / _e2907) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2912 = select(3i, 2i, _e2876);
                                                phi_14004_ = 0f;
                                                phi_14001_ = 0i;
                                                loop {
                                                    let _e2914 = phi_14004_;
                                                    let _e2916 = phi_14001_;
                                                    local_71 = _e2914;
                                                    if (_e2916 < _e2912) {
                                                        phi_14010_ = _e2914;
                                                        phi_14007_ = 0i;
                                                        loop {
                                                            let _e2919 = phi_14010_;
                                                            let _e2921 = phi_14007_;
                                                            local_110 = _e2919;
                                                            if (_e2921 < _e2912) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2925 = local_10[_e2921][0u];
                                                                let _e2928 = local_10[_e2916][1u];
                                                                let _e2934 = clamp((_e2780 * ((_e2873 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2925, _e2928))), _e2789.xy, _e2789.zw);
                                                                let _e2937 = local_9[_e2921][0u];
                                                                let _e2940 = local_9[_e2916][1u];
                                                                let _e2946 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2934.x, _e2934.y, _e2747).xy, _e2747);
                                                                phi_14010_ = (_e2919 + ((_e2937 * _e2940) * _e2946));
                                                                phi_14007_ = (_e2921 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4901 = local_110;
                                                        phi_14004_ = _e4901;
                                                        phi_14001_ = (_e2916 + 1i);
                                                    }
                                                }
                                                let _e2952 = local_71;
                                                phi_14011_ = (_e2952 * select(0.0069444445f, 0.0625f, _e2876));
                                                break;
                                            }
                                        }
                                        let _e2955 = phi_14011_;
                                        phi_14015_ = _e2955;
                                        break;
                                    }
                                }
                                let _e2957 = phi_14015_;
                                phi_14033_ = _e2957;
                                break;
                            }
                        }
                        let _e2959 = phi_14033_;
                        phi_14112_ = (_e2418 * _e2959);
                    }
                    let _e2962 = phi_14112_;
                    let _e2963 = dot(_e1189, _e2397);
                    local_108 = (_e2365 + (((_e2001 * max(_e2963, 0f)) * _e2962) + (_e2962 * ((pow(max(dot(_e1189, normalize((_e2397 + _e1199))), 0f), _e2009) * _e2013) * step(0f, _e2963)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4868 = local_108;
                    phi_13797_ = _e4868;
                    phi_13793_ = (_e2367 + bitcast<u32>(1i));
                }
            }
            let _e4912 = local_111;
            phi_13795_ = _e4912;
        }
        let _e2981 = phi_13795_;
        phi_13799_ = _e2001;
        phi_13794_ = _e2981;
    } else {
        let _e2982 = clamp(_e295.x, 0f, 1f);
        let _e2983 = clamp(_e292.w, 0.045f, 1f);
        switch bitcast<i32>(0u) {
            default: {
                if ((_e1166 + _e1164) <= 0f) {
                    phi_13149_ = _e2983;
                    phi_13148_ = _e2982;
                    phi_13147_ = _e1984;
                    break;
                }
                let _e2992 = mix(1f, 0.2f, ((1f - _e2982) * clamp(((_e2983 - 0.5f) * 2.5f), 0f, 1f)));
                let _e2997 = (_e2983 * mix(1f, _e2992, (0.5f * _e1166)));
                phi_13149_ = clamp(mix(mix(mix(_e2997, min(_e2997, 0.3f), (_e1166 * 0.6f)), 0.03f, _e1162), 0.75f, _e1164), 0.045f, 1f);
                phi_13148_ = mix(mix(_e2982, 0f, _e1162), 0f, _e1164);
                phi_13147_ = ((_e1984 * mix(1f, _e2992, _e1166)) * mix(1f, 0.7f, _e1162));
                break;
            }
        }
        let _e3009 = phi_13149_;
        let _e3011 = phi_13148_;
        let _e3013 = phi_13147_;
        let _e3014 = (_e3009 * _e3009);
        let _e3016 = (_e3013 * (1f - _e3011));
        let _e3018 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e3013, vec3(_e3011));
        let _e3019 = (_e1180 > 0f);
        phi_13162_ = _e1189;
        if _e3019 {
            let _e3020 = dpdx(_e1197);
            let _e3021 = dpdy(_e1197);
            let _e3022 = cross(_e3020, _e3021);
            phi_13163_ = _e1189;
            if (dot(_e3022, _e3022) > 0.00000000000000000001f) {
                phi_13163_ = normalize(((normalize(_e3022) * select(1f, -1f, (dot(_e3022, _e1199) < 0f))) + (_e1189 - _e456)));
            }
            let _e3034 = phi_13163_;
            phi_13162_ = _e3034;
        }
        let _e3036 = phi_13162_;
        let _e3038 = max(dot(_e3036, _e1199), 0.0001f);
        let _e3041 = dot(_e3036, _e1193);
        let _e3042 = clamp(_e3041, 0f, 1f);
        let _e3044 = clamp(dot(_e3036, _e1201), 0f, 1f);
        let _e3046 = clamp(dot(_e1199, _e1201), 0f, 1f);
        phi_13167_ = _e3038;
        phi_13166_ = _e3046;
        if _e3019 {
            phi_13167_ = max(_e3038, 0.5f);
            phi_13166_ = max(_e3046, 0.5f);
        }
        let _e3050 = phi_13167_;
        let _e3052 = phi_13166_;
        let _e3055 = (vec3<f32>(1f, 1f, 1f) - _e3018);
        let _e3057 = (_e3018 + (_e3055 * pow((1f - _e3052), 5f)));
        let _e3058 = (_e3014 * _e3014);
        let _e3060 = (_e3058 - 1f);
        let _e3062 = (((_e3044 * _e3044) * _e3060) + 1f);
        let _e3067 = (1f - _e3058);
        let _e3070 = sqrt((((_e3050 * _e3050) * _e3067) + _e3058));
        let _e3089 = ((((((vec3<f32>(1f, 1f, 1f) - _e3057) * _e3016) * clamp(dot(_e1189, _e1193), 0f, 1f)) + (((_e3057 * ((_e3058 / ((3.1415927f * _e3062) * _e3062)) * (0.5f / max(((_e3042 * _e3070) + (_e3050 * sqrt((((_e3042 * _e3042) * _e3067) + _e3058)))), 0.00001f)))) * 3.1415927f) * _e3042)) * _e1991) * _e1982);
        phi_13277_ = _e3089;
        if _e3019 {
            phi_13277_ = (_e3089 + (((((_e3016 * _e1991) * _e1982) * _e1180) * clamp(-(_e3041), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1199), _e1193), 0f, 1f), 3f)))));
        }
        let _e3105 = phi_13277_;
        let _e3108 = global_6.member_29[0u];
        if (_e3108 > 0.5f) {
            let _e3114 = textureSample(global_17, global_18, (((vec2<f32>(_e3050, _e3009) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3117 = global_6.member_29;
            let _e3124 = ((_e3117.z * _e1189.x) - (_e3117.w * _e1189.z));
            let _e3128 = ((_e3117.w * _e1189.x) + (_e3117.z * _e1189.z));
            let _e3132 = (1.092548f * _e3124);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1189.y), (0.488603f * _e3128), (0.488603f * _e3124), (_e3132 * _e1189.y), ((1.092548f * _e1189.y) * _e3128), (0.315392f * (((3f * _e3128) * _e3128) - 1f)), (_e3132 * _e3128), (0.546274f * ((_e3124 * _e3124) - (_e1189.y * _e1189.y))));
            phi_13185_ = vec3<f32>(0f, 0f, 0f);
            phi_13184_ = 0i;
            loop {
                let _e3147 = phi_13185_;
                let _e3149 = phi_13184_;
                local_72 = _e3147;
                if (_e3149 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3153 = textureLoad(global_16, (vec2<i32>(496i, 256i) + vec2<i32>(_e3149, 0i)), 0i);
                    let _e3156 = local_8[_e3149];
                    phi_13185_ = (_e3147 + (_e3153.xyz * _e3156));
                    phi_13184_ = (_e3149 + 1i);
                }
            }
            let _e3161 = local_72;
            let _e3165 = global_6.member_29[1u];
            let _e3168 = reflect(-(_e1199), _e3036);
            let _e3185 = vec2<f32>(((atan2(((_e3117.z * _e3168.x) - (_e3117.w * _e3168.z)), -(((_e3117.w * _e3168.x) + (_e3117.z * _e3168.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3168.y, -1f, 1f)) * 0.31830987f));
            let _e3186 = (_e3009 * 5f);
            let _e3188 = min(i32(_e3186), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3190 = local_6[_e3188];
            let _e3194 = ((_e3185 * vec2<f32>(_e3190.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3195 = floor(_e3194);
            let _e3196 = (_e3194 - _e3195);
            let _e3198 = i32(_e3195.x);
            let _e3200 = i32(_e3195.y);
            phi_13188_ = _e3198;
            if (_e3198 < 0i) {
                phi_13188_ = (_e3198 + _e3190.z);
            }
            let _e3205 = phi_13188_;
            phi_13189_ = _e3205;
            if (_e3205 >= _e3190.z) {
                phi_13189_ = (_e3205 - _e3190.z);
            }
            let _e3210 = phi_13189_;
            let _e3211 = (_e3210 + 1i);
            let _e3213 = select(_e3211, 0i, (_e3211 == _e3190.z));
            let _e3217 = min((_e3200 + 1i), (_e3190.w - 1i));
            let _e3218 = max(_e3200, 0i);
            let _e3219 = _e3190.xy;
            let _e3222 = textureLoad(global_16, (_e3219 + vec2<i32>(_e3210, _e3218)), 0i);
            let _e3226 = textureLoad(global_16, (_e3219 + vec2<i32>(_e3213, _e3218)), 0i);
            let _e3230 = textureLoad(global_16, (_e3219 + vec2<i32>(_e3210, _e3217)), 0i);
            let _e3234 = textureLoad(global_16, (_e3219 + vec2<i32>(_e3213, _e3217)), 0i);
            let _e3237 = vec3(_e3196.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3245 = local_7[(_e3188 + 1i)];
            let _e3249 = ((_e3185 * vec2<f32>(_e3245.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3250 = floor(_e3249);
            let _e3251 = (_e3249 - _e3250);
            let _e3253 = i32(_e3250.x);
            let _e3255 = i32(_e3250.y);
            phi_13195_ = _e3253;
            if (_e3253 < 0i) {
                phi_13195_ = (_e3253 + _e3245.z);
            }
            let _e3260 = phi_13195_;
            phi_13196_ = _e3260;
            if (_e3260 >= _e3245.z) {
                phi_13196_ = (_e3260 - _e3245.z);
            }
            let _e3265 = phi_13196_;
            let _e3266 = (_e3265 + 1i);
            let _e3268 = select(_e3266, 0i, (_e3266 == _e3245.z));
            let _e3272 = min((_e3255 + 1i), (_e3245.w - 1i));
            let _e3273 = max(_e3255, 0i);
            let _e3274 = _e3245.xy;
            let _e3277 = textureLoad(global_16, (_e3274 + vec2<i32>(_e3265, _e3273)), 0i);
            let _e3281 = textureLoad(global_16, (_e3274 + vec2<i32>(_e3268, _e3273)), 0i);
            let _e3285 = textureLoad(global_16, (_e3274 + vec2<i32>(_e3265, _e3272)), 0i);
            let _e3289 = textureLoad(global_16, (_e3274 + vec2<i32>(_e3268, _e3272)), 0i);
            let _e3292 = vec3(_e3251.x);
            phi_13239_ = (max(_e3161, vec3<f32>(0f, 0f, 0f)) * _e3165);
            phi_13227_ = _e3114.xy;
            phi_13203_ = (mix(mix(mix(_e3222.xyz, _e3226.xyz, _e3237), mix(_e3230.xyz, _e3234.xyz, _e3237), vec3(_e3196.y)), mix(mix(_e3277.xyz, _e3281.xyz, _e3292), mix(_e3285.xyz, _e3289.xyz, _e3292), vec3(_e3251.y)), vec3((_e3186 - f32(_e3188)))) * _e3165);
        } else {
            let _e3304 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3009) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3317 = global_6.member_9;
            let _e3318 = _e3317.xyz;
            let _e3320 = global_6.member_8;
            let _e3321 = _e3320.xyz;
            let _e3329 = global_6.member_8[3u];
            let _e3330 = (mix(_e3318, _e3321, vec3(((_e1189.y * 0.5f) + 0.5f))) * _e3329);
            phi_13239_ = _e3330;
            phi_13227_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3304.x * _e3304.x), exp2((-9.28f * _e3050))) * _e3304.x) + _e3304.y)) + _e3304.zw);
            phi_13203_ = mix((mix(_e3318, _e3321, vec3(((reflect(-(_e1199), _e3036).y * 0.5f) + 0.5f))) * _e3329), _e3330, vec3(_e3009));
        }
        let _e3342 = phi_13239_;
        let _e3344 = phi_13227_;
        let _e3346 = phi_13203_;
        let _e3349 = global_29.member_6[3u];
        let _e3350 = (_e3349 > 0.5f);
        phi_4445_ = _e3350;
        if _e3350 {
            let _e3353 = global_6.member_33[2u];
            phi_4445_ = (_e3353 > 0.5f);
        }
        let _e3356 = phi_4445_;
        phi_13248_ = _e3346;
        if _e3356 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3359 = global_6.member_31;
                    let _e3360 = _e3359.xyz;
                    let _e3363 = global_6.member_33[0u];
                    let _e3368 = global_6.member_31[3u];
                    let _e3377 = global_6.member_32[1u];
                    let _e3383 = global_6.member_32[0u];
                    let _e3386 = (((_e3383 * (1f - smoothstep((_e3363 * 0.5f), _e3363, abs((dot(_e3360, _e1197) - _e3368))))) * smoothstep(0.5f, 0.9f, dot(_e1204, _e3360))) * (1f - smoothstep((_e3377 * 0.5f), _e3377, _e3009)));
                    if (_e3386 <= 0f) {
                        phi_13224_ = _e3346;
                        break;
                    }
                    let _e3393 = global_6.member_32[3u];
                    let _e3395 = (_e1197 + ((_e1189 - (_e3360 * dot(_e1189, _e3360))) * _e3393));
                    let _e3397 = global_6.member_30;
                    let _e3402 = (_e3397 * vec4<f32>(_e3395.x, _e3395.y, _e3395.z, 1f));
                    let _e3414 = global_6.member_32[2u];
                    phi_13223_ = 0f;
                    phi_13222_ = vec3<f32>(0f, 0f, 0f);
                    phi_13221_ = 0i;
                    loop {
                        let _e3417 = phi_13223_;
                        let _e3419 = phi_13222_;
                        let _e3421 = phi_13221_;
                        local_73 = _e3419;
                        local_74 = _e3417;
                        if (_e3421 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3423 = f32(_e3421);
                            let _e3428 = (_e3423 * 2.3999631f);
                            let _e3432 = global_6.member_33[1u];
                            let _e3437 = ((((vec2<f32>(_e3402.x, -(_e3402.y)) / vec2(_e3402.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3428) * _e3432), sin(_e3428)) * (sqrt(((_e3423 + 0.5f) * 0.083333336f)) * (_e3414 * _e3009))));
                            let _e3439 = min(_e3437, (vec2<f32>(1f, 1f) - _e3437));
                            let _e3443 = smoothstep(0f, 0.04f, min(_e3439.x, _e3439.y));
                            let _e3445 = textureSampleLevel(global_24, global_2, clamp(_e3437, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3446 = _e3445.xyz;
                            phi_13223_ = (_e3417 + (_e3445.w * _e3443));
                            phi_13222_ = (_e3419 + ((_e3446 / (vec3<f32>(1f, 1f, 1f) - min(_e3446, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3443));
                            phi_13221_ = (_e3421 + 1i);
                        }
                    }
                    let _e3457 = local_73;
                    let _e3460 = local_74;
                    phi_13224_ = mix(_e3346, ((_e3457 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3346 * (1f - (_e3460 * 0.083333336f)))), vec3(_e3386));
                    break;
                }
            }
            let _e3468 = phi_13224_;
            phi_13248_ = _e3468;
        }
        let _e3470 = phi_13248_;
        let _e3475 = ((_e3018 * _e3344.x) + vec3(_e3344.y));
        let _e3477 = ((vec3<f32>(1f, 1f, 1f) - _e3475) * _e3016);
        let _e3482 = (_e3105 + (((_e3477 * _e3342) + (_e3475 * _e3470)) * _e1998));
        switch bitcast<i32>(0u) {
            default: {
                let _e3486 = global_6.member_35[0u];
                if (_e3486 < 0.5f) {
                    phi_13373_ = 1f;
                    phi_13363_ = vec3<f32>(0f, 1f, 0f);
                    phi_13354_ = vec3<f32>(0f, 0f, 0f);
                    phi_13345_ = 1f;
                    phi_13337_ = vec3<f32>(0f, 0f, 0f);
                    phi_13330_ = vec3<f32>(0f, 0f, 0f);
                    phi_13323_ = vec2<f32>(0f, 0f);
                    phi_13322_ = false;
                    break;
                }
                let _e3488 = i32(_e3486);
                let _e3491 = global_6.member_35[1u];
                let _e3492 = i32(_e3491);
                let _e3493 = (_e3488 * _e3492);
                let _e3496 = global_6.member_35[3u];
                let _e3498 = i32((_e3496 + 0.5f));
                let _e3499 = global_9;
                let _e3505 = global_6.member_35[2u];
                let _e3509 = f32((1i << bitcast<u32>(i32(_e3505))));
                let _e3511 = (vec2<f32>(vec2<i32>(_e3499.xy)) / vec2(_e3509));
                let _e3513 = vec2<i32>(floor(_e3511));
                let _e3515 = (_e3511 - vec2<f32>(_e3513));
                let _e3516 = length(_e1198);
                let _e3519 = fwidth(_e3516);
                phi_13297_ = vec3<f32>(0f, 0f, 0f);
                phi_13292_ = vec3<f32>(0f, 0f, 0f);
                phi_13290_ = vec2<f32>(0f, 0f);
                phi_13288_ = 0f;
                phi_13285_ = vec3<f32>(0f, 0f, 0f);
                phi_13283_ = vec3<f32>(0f, 0f, 0f);
                phi_13282_ = 0f;
                phi_13281_ = 0f;
                phi_13280_ = 0i;
                loop {
                    let _e3524 = phi_13297_;
                    let _e3526 = phi_13292_;
                    let _e3528 = phi_13290_;
                    let _e3530 = phi_13288_;
                    let _e3532 = phi_13285_;
                    let _e3534 = phi_13283_;
                    let _e3536 = phi_13282_;
                    let _e3538 = phi_13281_;
                    let _e3540 = phi_13280_;
                    local_75 = _e3538;
                    local_76 = _e3538;
                    local_77 = _e3536;
                    local_78 = _e3534;
                    local_79 = _e3534;
                    local_80 = _e3534;
                    local_81 = _e3538;
                    local_82 = _e3538;
                    local_83 = _e3538;
                    local_84 = _e3532;
                    local_85 = _e3530;
                    local_86 = _e3538;
                    local_87 = _e3528;
                    local_88 = _e3526;
                    local_89 = _e3528;
                    local_90 = _e3524;
                    local_91 = _e3538;
                    local_92 = _e3538;
                    local_93 = _e3528;
                    if (_e3540 < 4i) {
                        let _e3545 = vec2<i32>((_e3540 & 1i), (_e3540 >> bitcast<u32>(1i)));
                        let _e3550 = min((_e3513 + _e3545), vec2<i32>((_e3488 - 1i), (_e3492 - 1i)));
                        let _e3554 = ((_e3550.y * _e3488) + _e3550.x);
                        let _e3557 = global_11.member[_e3554];
                        if (abs((bitcast<f32>((_e3557 & 4294967040u)) - _e3516)) > (((0.01f * _e3516) + 0.01f) + ((1.5f * _e3519) * _e3509))) {
                            phi_14198_ = _e3524;
                            phi_14196_ = _e3526;
                            phi_14194_ = _e3528;
                            phi_14191_ = _e3530;
                            phi_14188_ = _e3532;
                            phi_14184_ = _e3534;
                            phi_14179_ = _e3536;
                            phi_14174_ = _e3538;
                            continue;
                        }
                        let _e3565 = mix((vec2<f32>(1f, 1f) - _e3515), _e3515, vec2<f32>(_e3545));
                        let _e3569 = max((_e3565.x * _e3565.y), 0.01f);
                        phi_14187_ = _e3534;
                        if ((_e3498 & 1i) != 0i) {
                            let _e3580 = global_11.member[(_e3493 + _e3554)];
                            let _e3581 = unpack2x16snorm(_e3580);
                            let _e3587 = ((1f - abs(_e3581.x)) - abs(_e3581.y));
                            let _e3588 = vec3<f32>(_e3581.x, _e3581.y, _e3587);
                            phi_13302_ = _e3588;
                            if (_e3587 < 0f) {
                                let _e3598 = ((vec2<f32>(1f, 1f) - abs(_e3588.yx)) * vec2<f32>(select(-1f, 1f, (_e3581.x >= 0f)), select(-1f, 1f, (_e3581.y >= 0f))));
                                let _e3603 = vec3<f32>(_e3598.x, _e3588.y, _e3588.z);
                                phi_13302_ = vec3<f32>(_e3603.x, _e3598.y, _e3603.z);
                            }
                            let _e3610 = phi_13302_;
                            phi_14187_ = (_e3534 + (normalize(_e3610) * _e3569));
                        }
                        let _e3615 = phi_14187_;
                        phi_14193_ = _e3530;
                        phi_14190_ = _e3532;
                        if ((_e3498 & 2i) != 0i) {
                            let _e3622 = global_11.member[((2i * _e3493) + _e3554)];
                            let _e3647 = global_11.member[((3i * _e3493) + _e3554)];
                            phi_14193_ = (_e3530 + (_e3569 * bitcast<f32>(_e3647)));
                            phi_14190_ = (_e3532 + ((vec3<f32>(f32((_e3622 & 511u)), f32(((_e3622 >> bitcast<u32>(9i)) & 511u)), f32(((_e3622 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3622 >> bitcast<u32>(27i))) - 24i)))) * _e3569));
                        }
                        let _e3652 = phi_14193_;
                        let _e3654 = phi_14190_;
                        phi_14199_ = _e3524;
                        phi_14197_ = _e3526;
                        phi_14195_ = _e3528;
                        if ((_e3498 & 4i) != 0i) {
                            let _e3661 = global_11.member[((5i * _e3493) + _e3554)];
                            let _e3662 = unpack2x16float(_e3661);
                            let _e3669 = global_11.member[((4i * _e3493) + _e3554)];
                            let _e3696 = global_11.member[((6i * _e3493) + _e3554)];
                            phi_14199_ = (_e3524 + ((vec3<f32>(f32((_e3696 & 511u)), f32(((_e3696 >> bitcast<u32>(9i)) & 511u)), f32(((_e3696 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3696 >> bitcast<u32>(27i))) - 24i)))) * (_e3569 * _e3662.y)));
                            phi_14197_ = (_e3526 + ((vec3<f32>(f32((_e3669 & 511u)), f32(((_e3669 >> bitcast<u32>(9i)) & 511u)), f32(((_e3669 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3669 >> bitcast<u32>(27i))) - 24i)))) * (_e3569 * _e3662.x)));
                            phi_14195_ = (_e3528 + (_e3662 * _e3569));
                        }
                        let _e3720 = phi_14199_;
                        let _e3722 = phi_14197_;
                        let _e3724 = phi_14195_;
                        phi_14198_ = _e3720;
                        phi_14196_ = _e3722;
                        phi_14194_ = _e3724;
                        phi_14191_ = _e3652;
                        phi_14188_ = _e3654;
                        phi_14184_ = _e3615;
                        phi_14179_ = (_e3536 + (_e3569 * f32((_e3557 & 255u))));
                        phi_14174_ = (_e3538 + _e3569);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3726 = phi_14198_;
                        let _e3728 = phi_14196_;
                        let _e3730 = phi_14194_;
                        let _e3732 = phi_14191_;
                        let _e3734 = phi_14188_;
                        let _e3736 = phi_14184_;
                        let _e3738 = phi_14179_;
                        let _e3740 = phi_14174_;
                        phi_13297_ = _e3726;
                        phi_13292_ = _e3728;
                        phi_13290_ = _e3730;
                        phi_13288_ = _e3732;
                        phi_13285_ = _e3734;
                        phi_13283_ = _e3736;
                        phi_13282_ = _e3738;
                        phi_13281_ = _e3740;
                        phi_13280_ = (_e3540 + 1i);
                    }
                }
                let _e3743 = local_75;
                if (_e3743 < 0.0001f) {
                    phi_13373_ = 1f;
                    phi_13363_ = vec3<f32>(0f, 1f, 0f);
                    phi_13354_ = vec3<f32>(0f, 0f, 0f);
                    phi_13345_ = 1f;
                    phi_13337_ = vec3<f32>(0f, 0f, 0f);
                    phi_13330_ = vec3<f32>(0f, 0f, 0f);
                    phi_13323_ = vec2<f32>(0f, 0f);
                    phi_13322_ = false;
                    break;
                }
                let _e3746 = local_76;
                let _e3749 = local_77;
                let _e3752 = local_78;
                let _e3754 = local_79;
                phi_13372_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e3752, _e3754) > 0.00000001f) {
                    let _e3758 = local_80;
                    phi_13372_ = normalize(_e3758);
                }
                let _e3761 = phi_13372_;
                let _e3763 = local_81;
                let _e3765 = local_82;
                let _e3767 = local_83;
                let _e3770 = local_84;
                let _e3773 = local_85;
                let _e3775 = local_86;
                let _e3778 = local_87;
                if (_e3778.x > 0.00001f) {
                    let _e3783 = local_88;
                    phi_13293_ = (_e3783 / vec3(_e3778.x));
                } else {
                    phi_13293_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3786 = phi_13293_;
                let _e3788 = local_89;
                if (_e3788.y > 0.00001f) {
                    let _e3793 = local_90;
                    phi_13298_ = (_e3793 / vec3(_e3788.y));
                } else {
                    phi_13298_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3796 = phi_13298_;
                let _e3798 = local_91;
                let _e3800 = local_92;
                let _e3803 = local_93;
                phi_13373_ = (_e3749 / (255f * _e3746));
                phi_13363_ = _e3761;
                phi_13354_ = (_e3770 / vec3<f32>(_e3763, _e3765, _e3767));
                phi_13345_ = (_e3773 / _e3775);
                phi_13337_ = _e3786;
                phi_13330_ = _e3796;
                phi_13323_ = (_e3803 / vec2<f32>(_e3798, _e3800));
                phi_13322_ = true;
                break;
            }
        }
        let _e3806 = phi_13373_;
        let _e3808 = phi_13363_;
        let _e3810 = phi_13354_;
        let _e3812 = phi_13345_;
        let _e3814 = phi_13337_;
        let _e3816 = phi_13330_;
        let _e3818 = phi_13323_;
        let _e3820 = phi_13322_;
        phi_13603_ = _e3482;
        if _e3820 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3824 = global_6.member_35[3u];
                    let _e3826 = i32((_e3824 + 0.5f));
                    let _e3828 = ((_e3826 & 1i) != 0i);
                    local_94 = _e3828;
                    local_95 = _e3826;
                    if _e3828 {
                        phi_13383_ = max(vec3(_e3806), (((((((_e3016 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3806) + ((_e3016 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3806) + ((_e3016 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3806));
                    } else {
                        phi_13383_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e3843 = phi_13383_;
                    let _e3844 = (_e3342 * _e3843);
                    if ((_e3826 & 2i) == 0i) {
                        phi_13384_ = _e3844;
                        break;
                    }
                    let _e3851 = global_6.member_36[1u];
                    phi_13384_ = mix(_e3844, (_e3810 + (_e3844 * _e3812)), vec3(_e3851));
                    break;
                }
            }
            let _e3855 = phi_13384_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3860 = local_94;
                    phi_13423_ = _e3470;
                    if _e3860 {
                        let _e3863 = sqrt(clamp((1f - _e3806), 0f, 1f));
                        phi_13423_ = (_e3470 * smoothstep(((_e3863 - 0.2f) - _e3009), _e3863, dot(_e3808, reflect(-(_e1199), _e3036))));
                    }
                    let _e3870 = phi_13423_;
                    let _e3872 = local_95;
                    if ((_e3872 & 4i) == 0i) {
                        phi_13424_ = _e3870;
                        break;
                    }
                    let _e3877 = global_6.member_36[3u];
                    let _e3878 = max(_e3877, 0.01f);
                    let _e3881 = clamp((_e3009 / (0.5f * _e3878)), 0f, 1f);
                    let _e3893 = global_6.member_36[2u];
                    phi_13424_ = mix(_e3870, mix(_e3814, _e3816, vec3(_e3881)), vec3(clamp(((mix(_e3818.x, _e3818.y, _e3881) * (1f - smoothstep((0.6f * _e3878), _e3878, _e3009))) * _e3893), 0f, 1f)));
                    break;
                }
            }
            let _e3899 = phi_13424_;
            phi_13603_ = (_e3482 + (((_e3477 * (_e3855 - _e3342)) + (_e3475 * (_e3899 - _e3470))) * _e1998));
        }
        let _e3908 = phi_13603_;
        let _e3911 = global_6.member_13[3u];
        phi_13798_ = _e3908;
        if (_e3911 > 0.5f) {
            let _e3914 = global_6.member_11;
            let _e3919 = global_6.member_11[3u];
            let _e3921 = global_9;
            let _e3922 = _e3921.xy;
            let _e3924 = global_6.member_12;
            let _e3929 = global_6.member_13;
            let _e3932 = clamp(floor((_e3922 * _e3924.xy)), vec2<f32>(0f, 0f), (_e3929.xy - vec2<f32>(1f, 1f)));
            let _e3937 = global_6.member_12[2u];
            let _e3941 = global_6.member_12[3u];
            let _e3946 = global_6.member_13[2u];
            let _e3951 = global_6.member_13[1u];
            let _e3957 = global_6.member_13[0u];
            let _e3961 = u32(((((clamp(floor(((log2(max((dot(_e3914.xyz, _e1197) + _e3919), 0.000001f)) * _e3937) + _e3941)), 0f, (_e3946 - 1f)) * _e3951) + _e3932.y) * _e3957) + _e3932.x));
            let _e3968 = global_22.member[(_e3961 >> bitcast<u32>(2i))][(_e3961 & 3u)];
            let _e3969 = (_e3968 & 65535u);
            phi_13602_ = _e3908;
            phi_13453_ = _e3969;
            loop {
                let _e3973 = phi_13602_;
                let _e3975 = phi_13453_;
                local_115 = _e3973;
                if (_e3975 < (_e3969 + (_e3968 >> bitcast<u32>(16i)))) {
                    let _e3978 = (_e3975 / 3u);
                    let _e3985 = global_23.member[(_e3978 >> bitcast<u32>(2i))][(_e3978 & 3u)];
                    let _e3991 = ((_e3985 >> bitcast<u32>(((_e3975 - (_e3978 * 3u)) * 10u))) & 1023u);
                    let _e3994 = global_19.member[_e3991];
                    let _e3996 = (_e3994.xyz - _e1197);
                    let _e3997 = dot(_e3996, _e3996);
                    let _e3999 = (_e3997 * _e3994.w);
                    let _e4002 = clamp((1f - (_e3999 * _e3999)), 0f, 1f);
                    let _e4005 = (_e3996 * inverseSqrt(max(_e3997, 0.00000001f)));
                    let _e4008 = global_20.member[_e3991];
                    let _e4011 = global_21.member[_e3991];
                    let _e4019 = clamp(((dot(-(_e4005), _e4011.xyz) * _e4008.w) + _e4011.w), 0f, 1f);
                    let _e4026 = (_e4008.xyz * ((((_e4002 * _e4002) * _e4019) * _e4019) / max(_e3997, 0.0001f)));
                    phi_13600_ = _e4026;
                    if _e1207 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4030 = global_6.member_21[2u];
                                let _e4031 = u32(_e4030);
                                if (_e3991 < _e4031) {
                                    let _e4035 = global_6.member_26[_e3991];
                                    let _e4038 = global_6.member_15[_e3991];
                                    let _e4047 = (_e4035.z * max((_e4038 * vec4<f32>(_e1197.x, _e1197.y, _e1197.z, 1f)).w, 0f));
                                    let _e4050 = global_6.member_25[0u];
                                    let _e4056 = global_6.member_25[1u];
                                    let _e4059 = ((_e1197 + (_e1204 * (_e4047 * _e4050))) + (_e4005 * (_e4047 * _e4056)));
                                    let _e4064 = (_e4038 * vec4<f32>(_e4059.x, _e4059.y, _e4059.z, 1f));
                                    if (_e4064.w <= 0f) {
                                        phi_13490_ = 1f;
                                        break;
                                    }
                                    let _e4069 = (_e4064.xyz / vec3(_e4064.w));
                                    let _e4071 = (_e4069.x < 0f);
                                    phi_11230_ = _e4071;
                                    if !(_e4071) {
                                        phi_11230_ = (_e4069.x > 1f);
                                    }
                                    let _e4075 = phi_11230_;
                                    phi_11237_ = _e4075;
                                    if !(_e4075) {
                                        phi_11237_ = (_e4069.y < 0f);
                                    }
                                    let _e4080 = phi_11237_;
                                    phi_11244_ = _e4080;
                                    if !(_e4080) {
                                        phi_11244_ = (_e4069.y > 1f);
                                    }
                                    let _e4085 = phi_11244_;
                                    phi_11251_ = _e4085;
                                    if !(_e4085) {
                                        phi_11251_ = (_e4069.z > 1f);
                                    }
                                    let _e4090 = phi_11251_;
                                    if _e4090 {
                                        phi_13490_ = 1f;
                                        break;
                                    }
                                    let _e4093 = _e4035.xy;
                                    let _e4095 = global_6.member_23;
                                    let _e4096 = _e4095.zw;
                                    let _e4099 = global_6.member_25[3u];
                                    let _e4101 = (_e4093 + (_e4069.xy * _e4096));
                                    let _e4103 = global_6.member_22;
                                    let _e4104 = _e4103.xy;
                                    let _e4105 = (_e4104 * 0.5f);
                                    let _e4106 = (_e4093 + _e4105);
                                    let _e4108 = ((_e4093 + _e4096) - _e4105);
                                    let _e4113 = vec4<f32>(_e4106.x, _e4106.y, _e4108.x, _e4108.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4117 = global_6.member_25[2u];
                                            let _e4118 = i32(_e4117);
                                            if (_e4118 > 0i) {
                                                let _e4123 = global_6.member_10[3u];
                                                let _e4131 = (fract((52.982918f * fract(dot((_e3922 + vec2((5.588238f * _e4123))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_13489_ = vec2<f32>(cos(_e4131), sin(_e4131));
                                                phi_13487_ = 0f;
                                                phi_13486_ = 0f;
                                                phi_13485_ = 0i;
                                                loop {
                                                    let _e4138 = phi_13489_;
                                                    let _e4140 = phi_13487_;
                                                    let _e4142 = phi_13486_;
                                                    let _e4144 = phi_13485_;
                                                    local_96 = _e4142;
                                                    local_97 = _e4140;
                                                    if (_e4144 < _e4118) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4148 = ((f32(_e4144) + 0.5f) * (1f / f32(_e4118)));
                                                        let _e4152 = (1f - (0.5f * _e4148));
                                                        let _e4157 = clamp((_e4101 + ((_e4138 * sqrt(_e4148)) * (_e4104 * _e4099))), _e4113.xy, _e4113.zw);
                                                        let _e4162 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4157.x, _e4157.y, _e4069.z).xy, _e4069.z);
                                                        phi_13489_ = vec2<f32>(((_e4138.x * -0.7373688f) - (_e4138.y * 0.6754903f)), ((_e4138.x * 0.6754903f) + (_e4138.y * -0.7373688f)));
                                                        phi_13487_ = (_e4140 + _e4152);
                                                        phi_13486_ = (_e4142 + (_e4152 * _e4162));
                                                        phi_13485_ = (_e4144 + 1i);
                                                    }
                                                }
                                                let _e4177 = local_96;
                                                let _e4179 = local_97;
                                                phi_13488_ = (_e4177 / _e4179);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4184 = global_6.member_22[2u];
                                                    let _e4185 = i32(_e4184);
                                                    if (_e4185 <= 0i) {
                                                        let _e4189 = clamp(_e4101, _e4113.xy, _e4113.zw);
                                                        let _e4194 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4189.x, _e4189.y, _e4069.z).xy, _e4069.z);
                                                        phi_13484_ = _e4194;
                                                        break;
                                                    }
                                                    let _e4196 = ((_e4101 / _e4104) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4197 = floor(_e4196);
                                                    let _e4198 = (_e4196 - _e4197);
                                                    let _e4200 = (_e4185 == 1i);
                                                    if _e4200 {
                                                        let _e4201 = (_e4198 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e4201);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e4201);
                                                        let _e4207 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e4198) / _e4207) - vec2<f32>(1f, 1f));
                                                        let _e4211 = local_2[1i];
                                                        local_3[1i] = ((_e4198 / _e4211) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4215 = (_e4198 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e4215);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e4215);
                                                        let _e4223 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e4198 * 2f)) / _e4223) - vec2<f32>(2f, 2f));
                                                        let _e4228 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e4198) / _e4228);
                                                        let _e4231 = local_2[2i];
                                                        local_3[2i] = ((_e4198 / _e4231) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4236 = select(3i, 2i, _e4200);
                                                    phi_13477_ = 0f;
                                                    phi_13474_ = 0i;
                                                    loop {
                                                        let _e4238 = phi_13477_;
                                                        let _e4240 = phi_13474_;
                                                        local_98 = _e4238;
                                                        if (_e4240 < _e4236) {
                                                            phi_13483_ = _e4238;
                                                            phi_13480_ = 0i;
                                                            loop {
                                                                let _e4243 = phi_13483_;
                                                                let _e4245 = phi_13480_;
                                                                local_113 = _e4243;
                                                                if (_e4245 < _e4236) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4249 = local_3[_e4245][0u];
                                                                    let _e4252 = local_3[_e4240][1u];
                                                                    let _e4258 = clamp((_e4104 * ((_e4197 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4249, _e4252))), _e4113.xy, _e4113.zw);
                                                                    let _e4261 = local_2[_e4245][0u];
                                                                    let _e4264 = local_2[_e4240][1u];
                                                                    let _e4270 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4258.x, _e4258.y, _e4069.z).xy, _e4069.z);
                                                                    phi_13483_ = (_e4243 + ((_e4261 * _e4264) * _e4270));
                                                                    phi_13480_ = (_e4245 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5016 = local_113;
                                                            phi_13477_ = _e5016;
                                                            phi_13474_ = (_e4240 + 1i);
                                                        }
                                                    }
                                                    let _e4276 = local_98;
                                                    phi_13484_ = (_e4276 * select(0.0069444445f, 0.0625f, _e4200));
                                                    break;
                                                }
                                            }
                                            let _e4279 = phi_13484_;
                                            phi_13488_ = _e4279;
                                            break;
                                        }
                                    }
                                    let _e4281 = phi_13488_;
                                    phi_13490_ = _e4281;
                                    break;
                                }
                                let _e4282 = (_e3991 - _e4031);
                                let _e4285 = global_6.member_21[3u];
                                if (_e4282 >= u32(_e4285)) {
                                    phi_13490_ = 1f;
                                    break;
                                }
                                let _e4290 = global_6.member_27[_e4282];
                                let _e4293 = global_6.member_28[_e4282];
                                let _e4295 = _e4290.xyz;
                                let _e4298 = (_e4290.w * length((_e1197 - _e4295)));
                                let _e4301 = global_6.member_25[0u];
                                let _e4307 = global_6.member_25[1u];
                                let _e4311 = (((_e1197 + (_e1204 * (_e4298 * _e4301))) + (_e4005 * (_e4298 * _e4307))) - _e4295);
                                let _e4312 = abs(_e4311);
                                let _e4315 = (_e4312.x >= _e4312.y);
                                phi_11323_ = _e4315;
                                if _e4315 {
                                    phi_11323_ = (_e4312.x >= _e4312.z);
                                }
                                let _e4319 = phi_11323_;
                                if _e4319 {
                                    phi_13456_ = select(1i, 0i, (_e4311.x > 0f));
                                    phi_13454_ = _e4312.x;
                                } else {
                                    let _e4324 = (_e4312.y >= _e4312.z);
                                    if _e4324 {
                                        phi_13457_ = select(3i, 2i, (_e4311.y > 0f));
                                    } else {
                                        phi_13457_ = select(5i, 4i, (_e4311.z > 0f));
                                    }
                                    let _e4332 = phi_13457_;
                                    phi_13456_ = _e4332;
                                    phi_13454_ = select(_e4312.z, _e4312.y, _e4324);
                                }
                                let _e4335 = phi_13456_;
                                let _e4337 = phi_13454_;
                                if (_e4337 <= 0f) {
                                    phi_13490_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4340 = local_4[_e4335];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4343 = local_5[_e4335];
                                let _e4348 = global_6.member_24[2u];
                                let _e4351 = (vec2<f32>(dot(_e4311, _e4340), dot(_e4311, _e4343)) / vec2((_e4337 * _e4348)));
                                let _e4355 = (_e4293.z + (_e4293.w / _e4337));
                                if (_e4355 > 1f) {
                                    phi_13490_ = 1f;
                                    break;
                                }
                                let _e4370 = global_6.member_24;
                                let _e4371 = _e4370.xy;
                                let _e4373 = (_e4293.xy + (vec2<f32>(f32((_e4335 - (i32(floor((f32(_e4335) / f32(3i)))) * 3i))), f32((_e4335 / 3i))) * _e4371));
                                let _e4383 = global_6.member_25[3u];
                                let _e4385 = (_e4373 + (vec2<f32>((0.5f + (0.5f * _e4351.x)), (0.5f - (0.5f * _e4351.y))) * _e4371));
                                let _e4387 = global_6.member_22;
                                let _e4388 = _e4387.xy;
                                let _e4389 = (_e4388 * 0.5f);
                                let _e4390 = (_e4373 + _e4389);
                                let _e4392 = ((_e4373 + _e4371) - _e4389);
                                let _e4397 = vec4<f32>(_e4390.x, _e4390.y, _e4392.x, _e4392.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4401 = global_6.member_25[2u];
                                        let _e4402 = i32(_e4401);
                                        if (_e4402 > 0i) {
                                            let _e4407 = global_6.member_10[3u];
                                            let _e4415 = (fract((52.982918f * fract(dot((_e3922 + vec2((5.588238f * _e4407))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_13473_ = vec2<f32>(cos(_e4415), sin(_e4415));
                                            phi_13471_ = 0f;
                                            phi_13470_ = 0f;
                                            phi_13469_ = 0i;
                                            loop {
                                                let _e4422 = phi_13473_;
                                                let _e4424 = phi_13471_;
                                                let _e4426 = phi_13470_;
                                                let _e4428 = phi_13469_;
                                                local_99 = _e4426;
                                                local_100 = _e4424;
                                                if (_e4428 < _e4402) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4432 = ((f32(_e4428) + 0.5f) * (1f / f32(_e4402)));
                                                    let _e4436 = (1f - (0.5f * _e4432));
                                                    let _e4441 = clamp((_e4385 + ((_e4422 * sqrt(_e4432)) * (_e4388 * _e4383))), _e4397.xy, _e4397.zw);
                                                    let _e4446 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4441.x, _e4441.y, _e4355).xy, _e4355);
                                                    phi_13473_ = vec2<f32>(((_e4422.x * -0.7373688f) - (_e4422.y * 0.6754903f)), ((_e4422.x * 0.6754903f) + (_e4422.y * -0.7373688f)));
                                                    phi_13471_ = (_e4424 + _e4436);
                                                    phi_13470_ = (_e4426 + (_e4436 * _e4446));
                                                    phi_13469_ = (_e4428 + 1i);
                                                }
                                            }
                                            let _e4461 = local_99;
                                            let _e4463 = local_100;
                                            phi_13472_ = (_e4461 / _e4463);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4468 = global_6.member_22[2u];
                                                let _e4469 = i32(_e4468);
                                                if (_e4469 <= 0i) {
                                                    let _e4473 = clamp(_e4385, _e4397.xy, _e4397.zw);
                                                    let _e4478 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4473.x, _e4473.y, _e4355).xy, _e4355);
                                                    phi_13468_ = _e4478;
                                                    break;
                                                }
                                                let _e4480 = ((_e4385 / _e4388) + vec2<f32>(0.5f, 0.5f));
                                                let _e4481 = floor(_e4480);
                                                let _e4482 = (_e4480 - _e4481);
                                                let _e4484 = (_e4469 == 1i);
                                                if _e4484 {
                                                    let _e4485 = (_e4482 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e4485);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e4485);
                                                    let _e4491 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e4482) / _e4491) - vec2<f32>(1f, 1f));
                                                    let _e4495 = local[1i];
                                                    local_1[1i] = ((_e4482 / _e4495) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4499 = (_e4482 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4499);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4499);
                                                    let _e4507 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e4482 * 2f)) / _e4507) - vec2<f32>(2f, 2f));
                                                    let _e4512 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e4482) / _e4512);
                                                    let _e4515 = local[2i];
                                                    local_1[2i] = ((_e4482 / _e4515) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4520 = select(3i, 2i, _e4484);
                                                phi_13461_ = 0f;
                                                phi_13458_ = 0i;
                                                loop {
                                                    let _e4522 = phi_13461_;
                                                    let _e4524 = phi_13458_;
                                                    local_101 = _e4522;
                                                    if (_e4524 < _e4520) {
                                                        phi_13467_ = _e4522;
                                                        phi_13464_ = 0i;
                                                        loop {
                                                            let _e4527 = phi_13467_;
                                                            let _e4529 = phi_13464_;
                                                            local_114 = _e4527;
                                                            if (_e4529 < _e4520) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4533 = local_1[_e4529][0u];
                                                                let _e4536 = local_1[_e4524][1u];
                                                                let _e4542 = clamp((_e4388 * ((_e4481 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4533, _e4536))), _e4397.xy, _e4397.zw);
                                                                let _e4545 = local[_e4529][0u];
                                                                let _e4548 = local[_e4524][1u];
                                                                let _e4554 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4542.x, _e4542.y, _e4355).xy, _e4355);
                                                                phi_13467_ = (_e4527 + ((_e4545 * _e4548) * _e4554));
                                                                phi_13464_ = (_e4529 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5035 = local_114;
                                                        phi_13461_ = _e5035;
                                                        phi_13458_ = (_e4524 + 1i);
                                                    }
                                                }
                                                let _e4560 = local_101;
                                                phi_13468_ = (_e4560 * select(0.0069444445f, 0.0625f, _e4484));
                                                break;
                                            }
                                        }
                                        let _e4563 = phi_13468_;
                                        phi_13472_ = _e4563;
                                        break;
                                    }
                                }
                                let _e4565 = phi_13472_;
                                phi_13490_ = _e4565;
                                break;
                            }
                        }
                        let _e4567 = phi_13490_;
                        phi_13600_ = (_e4026 * _e4567);
                    }
                    let _e4570 = phi_13600_;
                    let _e4572 = normalize((_e4005 + _e1199));
                    let _e4574 = clamp(dot(_e1189, _e4005), 0f, 1f);
                    let _e4576 = clamp(dot(_e1189, _e4572), 0f, 1f);
                    let _e4582 = (_e3018 + (_e3055 * pow((1f - clamp(dot(_e1199, _e4572), 0f, 1f)), 5f)));
                    let _e4585 = (((_e4576 * _e4576) * _e3060) + 1f);
                    local_112 = (_e3973 + (((((vec3<f32>(1f, 1f, 1f) - _e4582) * _e3016) + ((_e4582 * ((_e3058 / ((3.1415927f * _e4585) * _e4585)) * (0.5f / max(((_e4574 * _e3070) + (_e3050 * sqrt((((_e4574 * _e4574) * _e3067) + _e3058)))), 0.00001f)))) * 3.1415927f)) * _e4574) * _e4570));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5002 = local_112;
                    phi_13602_ = _e5002;
                    phi_13453_ = (_e3975 + bitcast<u32>(1i));
                }
            }
            let _e5046 = local_115;
            phi_13798_ = _e5046;
        }
        let _e4610 = phi_13798_;
        phi_13799_ = _e3013;
        phi_13794_ = _e4610;
    }
    let _e4612 = phi_13799_;
    let _e4614 = phi_13794_;
    let _e4617 = global_29.member_1[1u];
    let _e4621 = -(length(_e1198));
    let _e4624 = global_6.member_7[3u];
    let _e4630 = global_6.member_9[3u];
    phi_13862_ = (1f - exp((_e4621 * _e4624)));
    if (_e4630 != 0f) {
        let _e4634 = (_e4630 * (_e1197 - _e1196).y);
        if (abs(_e4634) < 0.0001f) {
            phi_13859_ = (1f - (0.5f * _e4634));
        } else {
            phi_13859_ = ((1f - exp(min(-(_e4634), 60f))) / _e4634);
        }
        let _e4645 = phi_13859_;
        let _e4649 = global_6.member_6[1u];
        let _e4652 = global_6.member_6[3u];
        phi_13862_ = (1f - exp(((_e4621 * (_e4624 * exp(min((-(_e4630) * (_e4649 - _e4652)), 30f)))) * _e4645)));
    }
    let _e4663 = phi_13862_;
    let _e4665 = global_6.member_7;
    let _e4668 = mix(mix(_e4614, _e4612, vec3(_e4617)), _e4665.xyz, vec3(_e4663));
    let _e4671 = global_6.member_33[3u];
    phi_13863_ = _e4668;
    if (_e4671 > 0.5f) {
        phi_13863_ = (_e4668 / (vec3<f32>(1f, 1f, 1f) + _e4668));
    }
    let _e4676 = phi_13863_;
    global_31 = vec4<f32>(_e4676.x, _e4676.y, _e4676.z, _e446);
    let _e4681 = global_33;
    let _e4682 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4682.w <= 0f) {
                phi_13996_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_13996_ = (((_e4682.xy / vec2(_e4682.w)) - (_e4681.xy / vec2(_e4681.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4696 = phi_13996_;
    global_32 = _e4696;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @builtin(front_facing) param_2: bool, @location(0) param_3: vec3<f32>, @location(2) param_4: vec2<f32>, @location(3) param_5: vec4<f32>, @location(8) param_6: vec4<f32>, @location(5) param_7: vec4<f32>, @location(6) param_8: vec4<f32>, @location(7) param_9: vec4<f32>) -> FragmentOutput {
    global_9 = param;
    global_13 = param_1;
    global_14 = param_2;
    global_15 = param_3;
    global_25 = param_4;
    global_26 = param_5;
    global_28 = param_6;
    global_30 = param_7;
    global_33 = param_8;
    global_34 = param_9;
    function_();
    let _e22 = global_31;
    let _e23 = global_32;
    return FragmentOutput(_e22, _e23);
}
