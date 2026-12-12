// Generated from mesh_terrain_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: d315e71618db12c2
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
    var phi_13079_: vec4<f32>;
    var phi_13091_: f32;
    var phi_13088_: vec3<f32>;
    var phi_13084_: vec3<f32>;
    var phi_13080_: i32;
    var phi_13081_: f32;
    var phi_13085_: vec3<f32>;
    var phi_14713_: f32;
    var phi_14712_: vec3<f32>;
    var phi_14710_: vec3<f32>;
    var local_25: f32;
    var local_26: f32;
    var phi_13095_: f32;
    var local_27: vec3<f32>;
    var local_28: vec3<f32>;
    var phi_13101_: vec3<f32>;
    var phi_4052_: bool;
    var phi_13104_: vec3<f32>;
    var phi_5524_: bool;
    var phi_5531_: bool;
    var phi_5538_: bool;
    var phi_13108_: i32;
    var phi_13109_: f32;
    var phi_13116_: vec2<f32>;
    var phi_13115_: i32;
    var local_29: vec2<f32>;
    var phi_13117_: vec2<f32>;
    var phi_13841_: vec2<f32>;
    var phi_13125_: vec3<f32>;
    var phi_13126_: vec3<f32>;
    var phi_13141_: vec3<f32>;
    var phi_13138_: vec3<f32>;
    var phi_13823_: vec2<f32>;
    var phi_13483_: f32;
    var phi_13423_: f32;
    var phi_13359_: f32;
    var phi_13140_: vec3<f32>;
    var phi_13137_: vec3<f32>;
    var phi_13142_: f32;
    var phi_4114_: bool;
    var phi_13254_: vec3<f32>;
    var phi_13145_: i32;
    var phi_6577_: bool;
    var local_30: i32;
    var local_31: i32;
    var phi_13147_: f32;
    var local_32: i32;
    var local_33: i32;
    var phi_6767_: bool;
    var phi_6774_: bool;
    var phi_6781_: bool;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: f32;
    var phi_13164_: vec2<f32>;
    var phi_13162_: f32;
    var phi_13161_: f32;
    var phi_13160_: i32;
    var local_38: f32;
    var local_39: f32;
    var phi_13152_: f32;
    var phi_13149_: i32;
    var phi_13158_: f32;
    var phi_13155_: i32;
    var local_40: f32;
    var phi_13159_: f32;
    var phi_13163_: f32;
    var phi_13165_: f32;
    var local_41: i32;
    var local_42: i32;
    var local_43: i32;
    var local_44: bool;
    var phi_13176_: f32;
    var phi_7253_: bool;
    var phi_7260_: bool;
    var phi_7267_: bool;
    var local_45: f32;
    var phi_13194_: vec2<f32>;
    var phi_13192_: f32;
    var phi_13191_: f32;
    var phi_13190_: i32;
    var local_46: f32;
    var local_47: f32;
    var phi_13182_: f32;
    var phi_13179_: i32;
    var phi_13188_: f32;
    var phi_13185_: i32;
    var local_48: f32;
    var phi_13189_: f32;
    var phi_13193_: f32;
    var phi_13195_: f32;
    var phi_13221_: f32;
    var phi_13218_: vec3<f32>;
    var phi_13220_: f32;
    var phi_13217_: vec3<f32>;
    var phi_13223_: vec3<f32>;
    var phi_13222_: f32;
    var local_49: f32;
    var local_50: f32;
    var phi_13283_: f32;
    var phi_13282_: f32;
    var phi_13281_: f32;
    var phi_13280_: i32;
    var phi_13290_: f32;
    var phi_13298_: f32;
    var phi_13294_: f32;
    var phi_13289_: f32;
    var phi_13285_: i32;
    var phi_14716_: f32;
    var phi_7756_: bool;
    var phi_7764_: bool;
    var local_51: f32;
    var phi_14720_: f32;
    var phi_14728_: f32;
    var phi_14727_: f32;
    var phi_14725_: f32;
    var phi_14717_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var phi_13284_: f32;
    var phi_13303_: f32;
    var phi_13566_: f32;
    var phi_13565_: f32;
    var phi_13353_: vec3<f32>;
    var phi_13656_: f32;
    var phi_14195_: vec3<f32>;
    var phi_14194_: i32;
    var local_56: vec3<f32>;
    var phi_14196_: vec3<f32>;
    var phi_14211_: f32;
    var phi_14208_: vec3<f32>;
    var phi_14205_: f32;
    var phi_14204_: f32;
    var phi_14203_: i32;
    var phi_14776_: f32;
    var phi_14773_: vec3<f32>;
    var phi_14774_: f32;
    var phi_14771_: vec3<f32>;
    var phi_14762_: f32;
    var phi_14757_: f32;
    var local_57: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: f32;
    var local_62: f32;
    var local_63: vec3<f32>;
    var local_64: f32;
    var local_65: f32;
    var phi_14296_: f32;
    var phi_14277_: vec3<f32>;
    var phi_14268_: f32;
    var phi_14245_: bool;
    var phi_14316_: vec3<f32>;
    var phi_14317_: vec3<f32>;
    var phi_14345_: vec3<f32>;
    var phi_14346_: vec3<f32>;
    var phi_14342_: u32;
    var phi_8761_: bool;
    var phi_8768_: bool;
    var phi_8775_: bool;
    var phi_8782_: bool;
    var phi_14587_: vec2<f32>;
    var phi_14585_: f32;
    var phi_14584_: f32;
    var phi_14583_: i32;
    var local_66: f32;
    var local_67: f32;
    var phi_14575_: f32;
    var phi_14572_: i32;
    var phi_14581_: f32;
    var phi_14578_: i32;
    var local_68: f32;
    var phi_14582_: f32;
    var phi_14586_: f32;
    var phi_8854_: bool;
    var phi_14555_: i32;
    var phi_14554_: i32;
    var phi_14552_: f32;
    var phi_14571_: vec2<f32>;
    var phi_14569_: f32;
    var phi_14568_: f32;
    var phi_14567_: i32;
    var local_69: f32;
    var local_70: f32;
    var phi_14559_: f32;
    var phi_14556_: i32;
    var phi_14565_: f32;
    var phi_14562_: i32;
    var local_71: f32;
    var phi_14566_: f32;
    var phi_14570_: f32;
    var phi_14588_: f32;
    var phi_14667_: vec3<f32>;
    var phi_14344_: vec3<f32>;
    var phi_13542_: f32;
    var phi_13541_: f32;
    var phi_13540_: vec3<f32>;
    var phi_13556_: vec3<f32>;
    var phi_13555_: vec3<f32>;
    var phi_13560_: f32;
    var phi_13559_: f32;
    var phi_13670_: vec3<f32>;
    var phi_13578_: vec3<f32>;
    var phi_13577_: i32;
    var local_72: vec3<f32>;
    var phi_13581_: i32;
    var phi_13582_: i32;
    var phi_13588_: i32;
    var phi_13589_: i32;
    var phi_13632_: vec3<f32>;
    var phi_13620_: vec2<f32>;
    var phi_13596_: vec3<f32>;
    var phi_4592_: bool;
    var phi_13616_: f32;
    var phi_13615_: vec3<f32>;
    var phi_13614_: i32;
    var local_73: vec3<f32>;
    var local_74: f32;
    var phi_13617_: vec3<f32>;
    var phi_13641_: vec3<f32>;
    var phi_13690_: vec3<f32>;
    var phi_13685_: vec3<f32>;
    var phi_13683_: vec2<f32>;
    var phi_13681_: f32;
    var phi_13678_: vec3<f32>;
    var phi_13676_: vec3<f32>;
    var phi_13675_: f32;
    var phi_13674_: f32;
    var phi_13673_: i32;
    var phi_13695_: vec3<f32>;
    var phi_14742_: vec3<f32>;
    var phi_14748_: f32;
    var phi_14745_: vec3<f32>;
    var phi_14754_: vec3<f32>;
    var phi_14752_: vec3<f32>;
    var phi_14750_: vec2<f32>;
    var phi_14753_: vec3<f32>;
    var phi_14751_: vec3<f32>;
    var phi_14749_: vec2<f32>;
    var phi_14746_: f32;
    var phi_14743_: vec3<f32>;
    var phi_14739_: vec3<f32>;
    var phi_14734_: f32;
    var phi_14729_: f32;
    var local_75: f32;
    var local_76: f32;
    var local_77: f32;
    var local_78: vec3<f32>;
    var local_79: vec3<f32>;
    var local_80: vec3<f32>;
    var phi_13765_: vec3<f32>;
    var local_81: f32;
    var local_82: f32;
    var local_83: f32;
    var local_84: vec3<f32>;
    var local_85: f32;
    var local_86: f32;
    var local_87: vec2<f32>;
    var local_88: vec3<f32>;
    var phi_13686_: vec3<f32>;
    var local_89: vec2<f32>;
    var local_90: vec3<f32>;
    var phi_13691_: vec3<f32>;
    var local_91: f32;
    var local_92: f32;
    var local_93: vec2<f32>;
    var phi_13766_: f32;
    var phi_13756_: vec3<f32>;
    var phi_13747_: vec3<f32>;
    var phi_13738_: f32;
    var phi_13730_: vec3<f32>;
    var phi_13723_: vec3<f32>;
    var phi_13716_: vec2<f32>;
    var phi_13715_: bool;
    var phi_11000_: bool;
    var phi_11007_: bool;
    var local_94: f32;
    var phi_13897_: vec3<f32>;
    var phi_13896_: vec2<f32>;
    var phi_13900_: vec3<f32>;
    var phi_13901_: vec3<f32>;
    var local_95: bool;
    var phi_13960_: vec3<f32>;
    var local_96: i32;
    var phi_13961_: vec3<f32>;
    var phi_14152_: vec3<f32>;
    var phi_14151_: vec3<f32>;
    var phi_13996_: u32;
    var phi_11555_: bool;
    var phi_11562_: bool;
    var phi_11569_: bool;
    var phi_11576_: bool;
    var phi_14032_: vec2<f32>;
    var phi_14030_: f32;
    var phi_14029_: f32;
    var phi_14028_: i32;
    var local_97: f32;
    var local_98: f32;
    var phi_14020_: f32;
    var phi_14017_: i32;
    var phi_14026_: f32;
    var phi_14023_: i32;
    var local_99: f32;
    var phi_14027_: f32;
    var phi_14031_: f32;
    var phi_11648_: bool;
    var phi_14000_: i32;
    var phi_13999_: i32;
    var phi_13997_: f32;
    var phi_14016_: vec2<f32>;
    var phi_14014_: f32;
    var phi_14013_: f32;
    var phi_14012_: i32;
    var local_100: f32;
    var local_101: f32;
    var phi_14004_: f32;
    var phi_14001_: i32;
    var phi_14010_: f32;
    var phi_14007_: i32;
    var local_102: f32;
    var phi_14011_: f32;
    var phi_14015_: f32;
    var phi_14033_: f32;
    var phi_14149_: vec3<f32>;
    var phi_14347_: vec3<f32>;
    var phi_14348_: vec3<f32>;
    var phi_14343_: vec3<f32>;
    var phi_14411_: f32;
    var phi_14414_: f32;
    var phi_14415_: vec3<f32>;
    var phi_14551_: vec2<f32>;
    var local_103: f32;
    var local_104: f32;
    var local_105: f32;
    var local_106: f32;
    var local_107: f32;
    var local_108: f32;
    var local_109: vec3<f32>;
    var local_110: f32;
    var local_111: f32;
    var local_112: vec3<f32>;
    var local_113: vec3<f32>;
    var local_114: f32;
    var local_115: f32;
    var local_116: vec3<f32>;

    let _e289 = global_25;
    let _e292 = global.member[0i];
    let _e295 = global.member[1i];
    let _e298 = global.member[2i];
    let _e301 = i32((_e292.x + 0.5f));
    let _e309 = ((_e289 * _e292.z) + vec2(_e292.w));
    let _e310 = textureSampleLevel(global_1, global_2, _e309, 0f);
    local_23 = _e310;
    if (_e301 > 4i) {
        let _e312 = textureSampleLevel(global_3, global_2, _e309, 0f);
        phi_13079_ = _e312;
    } else {
        phi_13079_ = vec4<f32>(0f, 0f, 0f, 0f);
    }
    let _e314 = phi_13079_;
    local_24 = _e314;
    let _e317 = ((_e289 - vec2<f32>(0.5f, 0.5f)) * _e295.xy);
    let _e318 = dpdx(_e317);
    let _e319 = dpdy(_e317);
    phi_13091_ = 0f;
    phi_13088_ = vec3<f32>(0f, 0f, 0f);
    phi_13084_ = vec3<f32>(0f, 0f, 0f);
    phi_13080_ = 0i;
    loop {
        let _e321 = phi_13091_;
        let _e323 = phi_13088_;
        let _e325 = phi_13084_;
        let _e327 = phi_13080_;
        local_25 = _e321;
        local_26 = _e321;
        local_27 = _e325;
        local_28 = _e323;
        if (_e327 < 8i) {
            if (_e327 >= _e301) {
                break;
            }
            if (_e327 < 4i) {
                let _e332 = local_23[_e327];
                phi_13081_ = _e332;
            } else {
                let _e335 = local_24[(_e327 - 4i)];
                phi_13081_ = _e335;
            }
            let _e337 = phi_13081_;
            if (_e337 < 0.001953125f) {
                phi_14713_ = _e321;
                phi_14712_ = _e323;
                phi_14710_ = _e325;
                continue;
            }
            let _e351 = global.member[(3i + (_e327 / 4i))][(_e327 - (i32(floor((f32(_e327) / f32(4i)))) * 4i))];
            let _e353 = (_e318 * _e351);
            let _e354 = (_e319 * _e351);
            let _e367 = clamp((0.5f * log2(max(((max(dot(_e353, _e353), dot(_e354, _e354)) * _e298.w) * _e298.w), 0.00000001f))), 0f, max((log2(_e298.w) - 2f), 0f));
            let _e369 = f32(_e327);
            let _e380 = ((0.5f * exp2(ceil(_e367))) / _e298.w);
            let _e388 = ((vec2<f32>((_e369 - (floor((_e369 / _e298.y)) * _e298.y)), floor((_e369 / _e298.y))) + clamp(fract((_e317 * _e351)), vec2(_e380), vec2((1f - _e380)))) / _e298.yz);
            let _e389 = textureSampleLevel(global_4, global_2, _e388, _e367);
            phi_13085_ = vec3<f32>(0f, 0f, 1f);
            if (((i32((_e292.y + 0.5f)) >> bitcast<u32>(_e327)) & 1i) != 0i) {
                let _e397 = textureSampleLevel(global_5, global_2, _e388, _e367);
                let _e400 = ((_e397.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                let _e403 = (_e400.xy * _e295.z);
                let _e408 = vec3<f32>(_e403.x, _e400.y, _e400.z);
                phi_13085_ = vec3<f32>(_e408.x, _e403.y, _e408.z);
            }
            let _e415 = phi_13085_;
            phi_14713_ = (_e321 + _e337);
            phi_14712_ = (_e323 + (_e415 * _e337));
            phi_14710_ = (_e325 + (_e389.xyz * _e337));
            continue;
        } else {
            break;
        }
        continuing {
            let _e420 = phi_14713_;
            let _e422 = phi_14712_;
            let _e424 = phi_14710_;
            phi_13091_ = _e420;
            phi_13088_ = _e422;
            phi_13084_ = _e424;
            phi_13080_ = (_e327 + 1i);
        }
    }
    let _e427 = local_25;
    let _e428 = (_e427 > 0f);
    if _e428 {
        let _e430 = local_26;
        phi_13095_ = (1f / _e430);
    } else {
        phi_13095_ = 0f;
    }
    let _e433 = phi_13095_;
    let _e435 = local_27;
    if _e428 {
        let _e438 = local_28;
        phi_13101_ = (_e438 * _e433);
    } else {
        phi_13101_ = vec3<f32>(0f, 0f, 1f);
    }
    let _e441 = phi_13101_;
    let _e444 = global_26;
    let _e447 = (_e444.xyz * max((_e435 * _e433), vec3<f32>(0f, 0f, 0f)));
    let _e449 = global_26[3u];
    let _e452 = global_27.member[1u];
    if (_e452 > 0.5f) {
        let _e456 = global_27.member[2u];
        if (1f < _e456) {
            discard;
        }
    }
    let _e458 = global_13;
    let _e459 = normalize(_e458);
    let _e460 = global_28;
    let _e461 = _e460.xyz;
    let _e464 = (_e461 - (_e459 * dot(_e459, _e461)));
    let _e466 = (dot(_e464, _e464) > 0.000000000001f);
    phi_4052_ = _e466;
    if _e466 {
        phi_4052_ = (dot(_e441, _e441) > 0.000000000001f);
    }
    let _e470 = phi_4052_;
    phi_13104_ = _e459;
    if _e470 {
        let _e471 = normalize(_e464);
        let _e474 = global_28[3u];
        let _e478 = normalize(_e441);
        phi_13104_ = normalize((((_e471 * _e478.x) + ((cross(_e459, _e471) * select(1f, -1f, (_e474 < 0f))) * _e478.y)) + (_e459 * _e478.z)));
    }
    let _e489 = phi_13104_;
    switch bitcast<i32>(0u) {
        default: {
            let _e493 = global_6.member_38[0u];
            let _e496 = global_6.member_38[1u];
            let _e499 = global_6.member_38[2u];
            if (((_e493 + _e496) + _e499) <= 0f) {
                phi_13823_ = vec2<f32>(0f, 0f);
                phi_13483_ = 0f;
                phi_13423_ = 0f;
                phi_13359_ = 0f;
                phi_13140_ = _e447;
                phi_13137_ = _e489;
                break;
            }
            let _e503 = global_14;
            let _e505 = (_e459 * select(-1f, 1f, _e503));
            let _e506 = fwidth(_e505);
            let _e508 = global_15;
            let _e509 = fwidth(_e508);
            switch bitcast<i32>(0u) {
                default: {
                    let _e516 = global_6.member_39[0u];
                    if (_e516 < 0.5f) {
                        phi_13109_ = 1f;
                        break;
                    }
                    let _e519 = global_6.member_37;
                    let _e521 = (_e508 + (_e505 * 0.04f));
                    let _e526 = (_e519 * vec4<f32>(_e521.x, _e521.y, _e521.z, 1f));
                    let _e528 = (_e526.x <= 0f);
                    phi_5524_ = _e528;
                    if !(_e528) {
                        phi_5524_ = (_e526.y <= 0f);
                    }
                    let _e533 = phi_5524_;
                    phi_5531_ = _e533;
                    if !(_e533) {
                        phi_5531_ = (_e526.x >= 1f);
                    }
                    let _e537 = phi_5531_;
                    phi_5538_ = _e537;
                    if !(_e537) {
                        phi_5538_ = (_e526.y >= 1f);
                    }
                    let _e542 = phi_5538_;
                    if _e542 {
                        phi_13109_ = 1f;
                        break;
                    }
                    let _e545 = ((_e526.xy * _e516) - vec2<f32>(0.5f, 0.5f));
                    let _e546 = floor(_e545);
                    let _e547 = (_e545 - _e546);
                    let _e548 = i32(_e516);
                    phi_13108_ = 0i;
                    loop {
                        let _e550 = phi_13108_;
                        if (_e550 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e560 = clamp((vec2<i32>(_e546) + vec2<i32>((_e550 & 1i), (_e550 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e548 - 1i)));
                            let _e567 = global_12.member[((_e560.y * _e548) + _e560.x)];
                            let _e571 = global_6.member_39[3u];
                            local_22[_e550] = select(0f, 1f, (_e526.z <= (_e567 + _e571)));
                            phi_13108_ = (_e550 + 1i);
                        }
                    }
                    let _e578 = local_22[0i];
                    let _e580 = local_22[1i];
                    let _e584 = local_22[2i];
                    let _e586 = local_22[3i];
                    phi_13109_ = mix(mix(_e578, _e580, _e547.x), mix(_e584, _e586, _e547.x), _e547.y);
                    break;
                }
            }
            let _e591 = phi_13109_;
            if (_e591 <= 0f) {
                phi_13823_ = vec2<f32>(0f, 0f);
                phi_13483_ = 0f;
                phi_13423_ = 0f;
                phi_13359_ = 0f;
                phi_13140_ = _e447;
                phi_13137_ = _e489;
                break;
            }
            let _e594 = _e508.xz;
            let _e595 = (_e594 * 1.3f);
            let _e596 = floor(_e595);
            let _e597 = (_e595 - _e596);
            let _e601 = ((_e597 * _e597) * (vec2<f32>(3f, 3f) - (_e597 * 2f)));
            let _e605 = bitcast<vec2<u32>>((vec2<i32>(floor(_e596)) + vec2<i32>(32768i, 32768i)));
            let _e611 = (((_e605.x * 1597334677u) ^ (_e605.y * 3812015801u)) * 1597334677u);
            let _e622 = bitcast<vec2<u32>>((vec2<i32>(floor((_e596 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e628 = (((_e622.x * 1597334677u) ^ (_e622.y * 3812015801u)) * 1597334677u);
            let _e641 = bitcast<vec2<u32>>((vec2<i32>(floor((_e596 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e647 = (((_e641.x * 1597334677u) ^ (_e641.y * 3812015801u)) * 1597334677u);
            let _e658 = bitcast<vec2<u32>>((vec2<i32>(floor((_e596 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e664 = (((_e658.x * 1597334677u) ^ (_e658.y * 3812015801u)) * 1597334677u);
            let _e675 = (_e594 * 6.1f);
            let _e676 = floor(_e675);
            let _e677 = (_e675 - _e676);
            let _e681 = ((_e677 * _e677) * (vec2<f32>(3f, 3f) - (_e677 * 2f)));
            let _e685 = bitcast<vec2<u32>>((vec2<i32>(floor(_e676)) + vec2<i32>(32768i, 32768i)));
            let _e691 = (((_e685.x * 1597334677u) ^ (_e685.y * 3812015801u)) * 1597334677u);
            let _e702 = bitcast<vec2<u32>>((vec2<i32>(floor((_e676 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e708 = (((_e702.x * 1597334677u) ^ (_e702.y * 3812015801u)) * 1597334677u);
            let _e721 = bitcast<vec2<u32>>((vec2<i32>(floor((_e676 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e727 = (((_e721.x * 1597334677u) ^ (_e721.y * 3812015801u)) * 1597334677u);
            let _e738 = bitcast<vec2<u32>>((vec2<i32>(floor((_e676 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e744 = (((_e738.x * 1597334677u) ^ (_e738.y * 3812015801u)) * 1597334677u);
            let _e758 = (((mix(mix((f32(((_e611 ^ (_e611 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e628 ^ (_e628 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e601.x), mix((f32(((_e647 ^ (_e647 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e664 ^ (_e664 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e601.x), _e601.y) * 0.65f) + (mix(mix((f32(((_e691 ^ (_e691 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e708 ^ (_e708 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e681.x), mix((f32(((_e727 ^ (_e727 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e744 ^ (_e744 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e681.x), _e681.y) * 0.35f)) - 0.5f);
            let _e765 = ((_e499 * _e591) * smoothstep(0f, 0.18f, ((mix(_e505.y, _e489.y, 0.35f) + (_e758 * 0.4f)) - mix(1.05f, 0.05f, _e499))));
            let _e770 = (1f - _e765);
            let _e772 = (_e594 * 0.35f);
            let _e773 = floor(_e772);
            let _e774 = (_e772 - _e773);
            let _e778 = ((_e774 * _e774) * (vec2<f32>(3f, 3f) - (_e774 * 2f)));
            let _e782 = bitcast<vec2<u32>>((vec2<i32>(floor(_e773)) + vec2<i32>(32768i, 32768i)));
            let _e788 = (((_e782.x * 1597334677u) ^ (_e782.y * 3812015801u)) * 1597334677u);
            let _e799 = bitcast<vec2<u32>>((vec2<i32>(floor((_e773 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e805 = (((_e799.x * 1597334677u) ^ (_e799.y * 3812015801u)) * 1597334677u);
            let _e818 = bitcast<vec2<u32>>((vec2<i32>(floor((_e773 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e824 = (((_e818.x * 1597334677u) ^ (_e818.y * 3812015801u)) * 1597334677u);
            let _e835 = bitcast<vec2<u32>>((vec2<i32>(floor((_e773 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e841 = (((_e835.x * 1597334677u) ^ (_e835.y * 3812015801u)) * 1597334677u);
            let _e852 = (_e594 * 1.4f);
            let _e853 = floor(_e852);
            let _e854 = (_e852 - _e853);
            let _e858 = ((_e854 * _e854) * (vec2<f32>(3f, 3f) - (_e854 * 2f)));
            let _e862 = bitcast<vec2<u32>>((vec2<i32>(floor(_e853)) + vec2<i32>(32768i, 32768i)));
            let _e868 = (((_e862.x * 1597334677u) ^ (_e862.y * 3812015801u)) * 1597334677u);
            let _e879 = bitcast<vec2<u32>>((vec2<i32>(floor((_e853 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e885 = (((_e879.x * 1597334677u) ^ (_e879.y * 3812015801u)) * 1597334677u);
            let _e898 = bitcast<vec2<u32>>((vec2<i32>(floor((_e853 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e904 = (((_e898.x * 1597334677u) ^ (_e898.y * 3812015801u)) * 1597334677u);
            let _e915 = bitcast<vec2<u32>>((vec2<i32>(floor((_e853 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e921 = (((_e915.x * 1597334677u) ^ (_e915.y * 3812015801u)) * 1597334677u);
            let _e943 = ((((clamp((((_e496 * 0.85f) - ((mix(mix((f32(((_e788 ^ (_e788 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e805 ^ (_e805 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e778.x), mix((f32(((_e824 ^ (_e824 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e841 ^ (_e841 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e778.x), _e778.y) * 0.7f) + (mix(mix((f32(((_e868 ^ (_e868 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e885 ^ (_e885 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e858.x), mix((f32(((_e904 ^ (_e904 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e921 ^ (_e921 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e858.x), _e858.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e505.y)) * _e591) * _e770) * (1f - smoothstep(0.08f, 0.15f, (length(_e506) / max(length(_e509), 0.000001f)))));
            phi_13841_ = vec2<f32>(0f, 0f);
            phi_13125_ = _e489;
            if (_e943 > 0f) {
                let _e948 = global_6.member_39[1u];
                if (_e948 > 0f) {
                    let _e952 = global_6.member_38[3u];
                    phi_13116_ = vec2<f32>(0f, 0f);
                    phi_13115_ = 0i;
                    loop {
                        let _e954 = phi_13116_;
                        let _e956 = phi_13115_;
                        local_29 = _e954;
                        if (_e956 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e958 = f32(_e956);
                            let _e961 = ((_e594 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e958));
                            let _e962 = floor(_e961);
                            let _e970 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e962 + vec2<f32>(3.1f, 3.1f)) + vec2((_e958 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e976 = (((_e970.x * 1597334677u) ^ (_e970.y * 3812015801u)) * 1597334677u);
                            let _e990 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e962 + vec2<f32>(5.7f, 5.7f)) + vec2((_e958 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e996 = (((_e990.x * 1597334677u) ^ (_e990.y * 3812015801u)) * 1597334677u);
                            let _e1007 = (fract(_e961) - ((vec2<f32>((f32(((_e976 ^ (_e976 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e996 ^ (_e996 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1008 = length(_e1007);
                            let _e1011 = clamp((1f - (_e1008 * 2.6f)), 0f, 1f);
                            let _e1018 = bitcast<vec2<u32>>((vec2<i32>(floor((_e962 + vec2((_e958 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1024 = (((_e1018.x * 1597334677u) ^ (_e1018.y * 3812015801u)) * 1597334677u);
                            let _e1035 = fract(((f32(((_e1024 ^ (_e1024 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e952 * (1f + (0.13f * _e958)))));
                            phi_13116_ = (_e954 + (((_e1007 / vec2(max(_e1008, 0.0001f))) * ((clamp(((0.2f + (_e948 * 0.8f)) - _e1035), 0f, 1f) * _e1011) * sin((clamp((((_e1035 - 1f) + _e1011) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_13115_ = (_e956 + 1i);
                        }
                    }
                    let _e1056 = local_29;
                    phi_13117_ = (_e1056 * _e948);
                } else {
                    phi_13117_ = vec2<f32>(0f, 0f);
                }
                let _e1059 = phi_13117_;
                phi_13841_ = (_e1059 * _e943);
                phi_13125_ = normalize(mix(_e489, normalize((_e505 + vec3<f32>(_e1059.x, 0f, _e1059.y))), vec3(_e943)));
            }
            let _e1070 = phi_13841_;
            let _e1072 = phi_13125_;
            phi_13141_ = _e447;
            phi_13138_ = _e1072;
            if (_e765 > 0f) {
                let _e1074 = (_e675 + vec2<f32>(7f, 7f));
                let _e1075 = floor(_e1074);
                let _e1076 = (_e1074 - _e1075);
                let _e1080 = ((_e1076 * _e1076) * (vec2<f32>(3f, 3f) - (_e1076 * 2f)));
                let _e1084 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1075)) + vec2<i32>(32768i, 32768i)));
                let _e1090 = (((_e1084.x * 1597334677u) ^ (_e1084.y * 3812015801u)) * 1597334677u);
                let _e1101 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1075 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1107 = (((_e1101.x * 1597334677u) ^ (_e1101.y * 3812015801u)) * 1597334677u);
                let _e1120 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1075 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1126 = (((_e1120.x * 1597334677u) ^ (_e1120.y * 3812015801u)) * 1597334677u);
                let _e1137 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1075 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1143 = (((_e1137.x * 1597334677u) ^ (_e1137.y * 3812015801u)) * 1597334677u);
                let _e1164 = global_6.member_39[2u];
                if (_e1164 > 0f) {
                    phi_13126_ = (vec3(_e1164) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_13126_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1169 = phi_13126_;
                phi_13141_ = mix(_e447, _e1169, vec3(_e765));
                phi_13138_ = normalize(mix(_e1072, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e758, 0f, (mix(mix((f32(((_e1090 ^ (_e1090 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1107 ^ (_e1107 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1080.x), mix((f32(((_e1126 ^ (_e1126 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1143 ^ (_e1143 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1080.x), _e1080.y) - 0.5f)) * 0.25f))), vec3((_e765 * 0.85f))));
            }
            let _e1173 = phi_13141_;
            let _e1175 = phi_13138_;
            phi_13823_ = _e1070;
            phi_13483_ = _e943;
            phi_13423_ = _e765;
            phi_13359_ = max((((_e493 * _e591) * mix(0.55f, 1f, clamp(_e505.y, 0f, 1f))) * _e770), _e943);
            phi_13140_ = _e1173;
            phi_13137_ = _e1175;
            break;
        }
    }
    let _e1177 = phi_13823_;
    let _e1179 = phi_13483_;
    let _e1181 = phi_13423_;
    let _e1183 = phi_13359_;
    let _e1185 = phi_13140_;
    let _e1187 = phi_13137_;
    let _e1190 = global_29.member_5[3u];
    let _e1191 = (_e1190 > 0.5f);
    if _e1191 {
        let _e1194 = global_29.member_1[2u];
        phi_13142_ = clamp(_e1194, 0f, 1f);
    } else {
        phi_13142_ = 0f;
    }
    let _e1197 = phi_13142_;
    phi_4114_ = _e1191;
    if _e1191 {
        let _e1198 = global_14;
        phi_4114_ = !(_e1198);
    }
    let _e1201 = phi_4114_;
    phi_13254_ = _e1187;
    if (_e1201 && (_e1197 <= 0f)) {
        phi_13254_ = -(_e1187);
    }
    let _e1206 = phi_13254_;
    let _e1208 = global_6.member_4;
    let _e1210 = normalize(_e1208.xyz);
    let _e1212 = global_6.member_6;
    let _e1213 = _e1212.xyz;
    let _e1214 = global_15;
    let _e1215 = (_e1213 - _e1214);
    let _e1216 = normalize(_e1215);
    let _e1218 = normalize((_e1210 + _e1216));
    let _e1219 = global_14;
    let _e1221 = (_e459 * select(-1f, 1f, _e1219));
    let _e1223 = global_30[0u];
    let _e1224 = (_e1223 > 0.5f);
    let _e1227 = global_6.member_5[3u];
    phi_13565_ = 1f;
    phi_13353_ = _e1185;
    if ((_e1227 > 0.5f) && _e1224) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1233 = global_6.member_21[0u];
                let _e1234 = i32(_e1233);
                let _e1236 = global_6.member_20;
                let _e1241 = global_6.member_20[3u];
                let _e1242 = (dot(_e1236.xyz, _e1214) + _e1241);
                phi_13145_ = 0i;
                local_49 = _e1242;
                local_50 = _e1242;
                local_51 = _e1242;
                loop {
                    let _e1244 = phi_13145_;
                    local_30 = _e1244;
                    local_31 = _e1244;
                    local_32 = _e1244;
                    local_33 = _e1244;
                    local_34 = _e1244;
                    local_35 = _e1244;
                    local_36 = _e1244;
                    local_41 = _e1244;
                    local_42 = _e1244;
                    local_43 = _e1244;
                    let _e1246 = (_e1244 < (_e1234 - 1i));
                    phi_6577_ = _e1246;
                    if _e1246 {
                        let _e1249 = global_6.member_16[_e1244];
                        phi_6577_ = (_e1242 > _e1249);
                    }
                    let _e1252 = phi_6577_;
                    if _e1252 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_13145_ = (_e1244 + 1i);
                    }
                }
                let _e1256 = local_30;
                let _e1258 = global_6.member_16[_e1256];
                if (_e1242 > _e1258) {
                    phi_13223_ = vec3<f32>(1f, 1f, 1f);
                    phi_13222_ = 1f;
                    break;
                }
                let _e1260 = dot(_e1221, _e1210);
                let _e1264 = sqrt(max((1f - (_e1260 * _e1260)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1268 = global_6.member_25[2u];
                        let _e1269 = (_e1268 <= 0f);
                        local_37 = _e1268;
                        local_44 = _e1269;
                        local_45 = _e1268;
                        if _e1269 {
                            let _e1272 = global_6.member_22[2u];
                            phi_13147_ = _e1272;
                            break;
                        }
                        let _e1275 = global_6.member_14[0i];
                        let _e1278 = local_31;
                        let _e1280 = global_6.member_14[_e1278];
                        let _e1300 = global_6.member_25[3u];
                        phi_13147_ = max((_e1300 * (length(vec3<f32>(_e1280[0].x, _e1280[1].x, _e1280[2].x)) / length(vec3<f32>(_e1275[0].x, _e1275[1].x, _e1275[2].x)))), min(_e1300, 1f));
                        break;
                    }
                }
                let _e1305 = phi_13147_;
                let _e1308 = local_32;
                let _e1310 = global_6.member_18[_e1308];
                let _e1315 = (_e1214 + (_e1221 * (_e1310 * (1f + (_e1305 * _e1264)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1319 = local_33;
                        let _e1321 = global_6.member_14[_e1319];
                        let _e1326 = (_e1321 * vec4<f32>(_e1315.x, _e1315.y, _e1315.z, 1f));
                        let _e1328 = (_e1326.x < 0f);
                        phi_6767_ = _e1328;
                        if !(_e1328) {
                            phi_6767_ = (_e1326.x > 1f);
                        }
                        let _e1332 = phi_6767_;
                        phi_6774_ = _e1332;
                        if !(_e1332) {
                            phi_6774_ = (_e1326.y < 0f);
                        }
                        let _e1337 = phi_6774_;
                        phi_6781_ = _e1337;
                        if !(_e1337) {
                            phi_6781_ = (_e1326.y > 1f);
                        }
                        let _e1342 = phi_6781_;
                        if _e1342 {
                            phi_13165_ = 1f;
                            break;
                        }
                        let _e1344 = local_34;
                        let _e1348 = local_35;
                        let _e1354 = global_6.member_23;
                        let _e1355 = _e1354.xy;
                        let _e1356 = (vec2<f32>(f32((_e1344 & 1i)), f32((_e1348 >> bitcast<u32>(1i)))) * _e1355);
                        let _e1361 = local_36;
                        let _e1363 = global_6.member_19[_e1361];
                        let _e1364 = (min(_e1326.z, 1f) - _e1363);
                        let _e1367 = (_e1356 + (_e1326.xy * _e1355));
                        let _e1369 = global_6.member_22;
                        let _e1370 = _e1369.xy;
                        let _e1371 = (_e1370 * 0.5f);
                        let _e1372 = (_e1356 + _e1371);
                        let _e1374 = ((_e1356 + _e1355) - _e1371);
                        let _e1379 = vec4<f32>(_e1372.x, _e1372.y, _e1374.x, _e1374.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1382 = local_37;
                                let _e1383 = i32(_e1382);
                                if (_e1383 > 0i) {
                                    let _e1386 = global_9;
                                    let _e1390 = global_6.member_10[3u];
                                    let _e1398 = (fract((52.982918f * fract(dot((_e1386.xy + vec2((5.588238f * _e1390))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_13164_ = vec2<f32>(cos(_e1398), sin(_e1398));
                                    phi_13162_ = 0f;
                                    phi_13161_ = 0f;
                                    phi_13160_ = 0i;
                                    loop {
                                        let _e1405 = phi_13164_;
                                        let _e1407 = phi_13162_;
                                        let _e1409 = phi_13161_;
                                        let _e1411 = phi_13160_;
                                        local_38 = _e1409;
                                        local_39 = _e1407;
                                        if (_e1411 < _e1383) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1415 = ((f32(_e1411) + 0.5f) * (1f / f32(_e1383)));
                                            let _e1419 = (1f - (0.5f * _e1415));
                                            let _e1424 = clamp((_e1367 + ((_e1405 * sqrt(_e1415)) * (_e1370 * _e1305))), _e1379.xy, _e1379.zw);
                                            let _e1429 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1424.x, _e1424.y, _e1364).xy, _e1364);
                                            phi_13164_ = vec2<f32>(((_e1405.x * -0.7373688f) - (_e1405.y * 0.6754903f)), ((_e1405.x * 0.6754903f) + (_e1405.y * -0.7373688f)));
                                            phi_13162_ = (_e1407 + _e1419);
                                            phi_13161_ = (_e1409 + (_e1419 * _e1429));
                                            phi_13160_ = (_e1411 + 1i);
                                        }
                                    }
                                    let _e1444 = local_38;
                                    let _e1446 = local_39;
                                    phi_13163_ = (_e1444 / _e1446);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1451 = global_6.member_22[2u];
                                        let _e1452 = i32(_e1451);
                                        if (_e1452 <= 0i) {
                                            let _e1456 = clamp(_e1367, _e1379.xy, _e1379.zw);
                                            let _e1461 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1456.x, _e1456.y, _e1364).xy, _e1364);
                                            phi_13159_ = _e1461;
                                            break;
                                        }
                                        let _e1463 = ((_e1367 / _e1370) + vec2<f32>(0.5f, 0.5f));
                                        let _e1464 = floor(_e1463);
                                        let _e1465 = (_e1463 - _e1464);
                                        let _e1467 = (_e1452 == 1i);
                                        if _e1467 {
                                            let _e1468 = (_e1465 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1468);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1468);
                                            let _e1474 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1465) / _e1474) - vec2<f32>(1f, 1f));
                                            let _e1478 = local_18[1i];
                                            local_19[1i] = ((_e1465 / _e1478) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1482 = (_e1465 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1482);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1482);
                                            let _e1490 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1465 * 2f)) / _e1490) - vec2<f32>(2f, 2f));
                                            let _e1495 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1465) / _e1495);
                                            let _e1498 = local_18[2i];
                                            local_19[2i] = ((_e1465 / _e1498) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1503 = select(3i, 2i, _e1467);
                                        phi_13152_ = 0f;
                                        phi_13149_ = 0i;
                                        loop {
                                            let _e1505 = phi_13152_;
                                            let _e1507 = phi_13149_;
                                            local_40 = _e1505;
                                            if (_e1507 < _e1503) {
                                                phi_13158_ = _e1505;
                                                phi_13155_ = 0i;
                                                loop {
                                                    let _e1510 = phi_13158_;
                                                    let _e1512 = phi_13155_;
                                                    local_103 = _e1510;
                                                    if (_e1512 < _e1503) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1516 = local_19[_e1512][0u];
                                                        let _e1519 = local_19[_e1507][1u];
                                                        let _e1525 = clamp((_e1370 * ((_e1464 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1516, _e1519))), _e1379.xy, _e1379.zw);
                                                        let _e1528 = local_18[_e1512][0u];
                                                        let _e1531 = local_18[_e1507][1u];
                                                        let _e1537 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1525.x, _e1525.y, _e1364).xy, _e1364);
                                                        phi_13158_ = (_e1510 + ((_e1528 * _e1531) * _e1537));
                                                        phi_13155_ = (_e1512 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4881 = local_103;
                                                phi_13152_ = _e4881;
                                                phi_13149_ = (_e1507 + 1i);
                                            }
                                        }
                                        let _e1543 = local_40;
                                        phi_13159_ = (_e1543 * select(0.0069444445f, 0.0625f, _e1467));
                                        break;
                                    }
                                }
                                let _e1546 = phi_13159_;
                                phi_13163_ = _e1546;
                                break;
                            }
                        }
                        let _e1548 = phi_13163_;
                        phi_13165_ = _e1548;
                        break;
                    }
                }
                let _e1550 = phi_13165_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1552 = local_41;
                let _e1554 = local_20[_e1552];
                let _e1557 = local_42;
                let _e1559 = global_6.member_17[_e1557];
                phi_13220_ = _e1550;
                phi_13217_ = _e1554;
                if (_e1242 > _e1559) {
                    let _e1563 = ((_e1242 - _e1559) / (_e1258 - _e1559));
                    let _e1565 = local_43;
                    let _e1566 = (_e1565 + 1i);
                    if (_e1566 < _e1234) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1570 = local_44;
                                if _e1570 {
                                    let _e1573 = global_6.member_22[2u];
                                    phi_13176_ = _e1573;
                                    break;
                                }
                                let _e1576 = global_6.member_14[0i];
                                let _e1579 = global_6.member_14[_e1566];
                                let _e1599 = global_6.member_25[3u];
                                phi_13176_ = max((_e1599 * (length(vec3<f32>(_e1579[0].x, _e1579[1].x, _e1579[2].x)) / length(vec3<f32>(_e1576[0].x, _e1576[1].x, _e1576[2].x)))), min(_e1599, 1f));
                                break;
                            }
                        }
                        let _e1604 = phi_13176_;
                        let _e1607 = global_6.member_18[_e1566];
                        let _e1612 = (_e1214 + (_e1221 * (_e1607 * (1f + (_e1604 * _e1264)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1616 = global_6.member_14[_e1566];
                                let _e1621 = (_e1616 * vec4<f32>(_e1612.x, _e1612.y, _e1612.z, 1f));
                                let _e1623 = (_e1621.x < 0f);
                                phi_7253_ = _e1623;
                                if !(_e1623) {
                                    phi_7253_ = (_e1621.x > 1f);
                                }
                                let _e1627 = phi_7253_;
                                phi_7260_ = _e1627;
                                if !(_e1627) {
                                    phi_7260_ = (_e1621.y < 0f);
                                }
                                let _e1632 = phi_7260_;
                                phi_7267_ = _e1632;
                                if !(_e1632) {
                                    phi_7267_ = (_e1621.y > 1f);
                                }
                                let _e1637 = phi_7267_;
                                if _e1637 {
                                    phi_13195_ = 1f;
                                    break;
                                }
                                let _e1645 = global_6.member_23;
                                let _e1646 = _e1645.xy;
                                let _e1647 = (vec2<f32>(f32((_e1566 & 1i)), f32((_e1566 >> bitcast<u32>(1i)))) * _e1646);
                                let _e1652 = global_6.member_19[_e1566];
                                let _e1653 = (min(_e1621.z, 1f) - _e1652);
                                let _e1656 = (_e1647 + (_e1621.xy * _e1646));
                                let _e1658 = global_6.member_22;
                                let _e1659 = _e1658.xy;
                                let _e1660 = (_e1659 * 0.5f);
                                let _e1661 = (_e1647 + _e1660);
                                let _e1663 = ((_e1647 + _e1646) - _e1660);
                                let _e1668 = vec4<f32>(_e1661.x, _e1661.y, _e1663.x, _e1663.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1671 = local_45;
                                        let _e1672 = i32(_e1671);
                                        if (_e1672 > 0i) {
                                            let _e1675 = global_9;
                                            let _e1679 = global_6.member_10[3u];
                                            let _e1687 = (fract((52.982918f * fract(dot((_e1675.xy + vec2((5.588238f * _e1679))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_13194_ = vec2<f32>(cos(_e1687), sin(_e1687));
                                            phi_13192_ = 0f;
                                            phi_13191_ = 0f;
                                            phi_13190_ = 0i;
                                            loop {
                                                let _e1694 = phi_13194_;
                                                let _e1696 = phi_13192_;
                                                let _e1698 = phi_13191_;
                                                let _e1700 = phi_13190_;
                                                local_46 = _e1698;
                                                local_47 = _e1696;
                                                if (_e1700 < _e1672) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1704 = ((f32(_e1700) + 0.5f) * (1f / f32(_e1672)));
                                                    let _e1708 = (1f - (0.5f * _e1704));
                                                    let _e1713 = clamp((_e1656 + ((_e1694 * sqrt(_e1704)) * (_e1659 * _e1604))), _e1668.xy, _e1668.zw);
                                                    let _e1718 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1713.x, _e1713.y, _e1653).xy, _e1653);
                                                    phi_13194_ = vec2<f32>(((_e1694.x * -0.7373688f) - (_e1694.y * 0.6754903f)), ((_e1694.x * 0.6754903f) + (_e1694.y * -0.7373688f)));
                                                    phi_13192_ = (_e1696 + _e1708);
                                                    phi_13191_ = (_e1698 + (_e1708 * _e1718));
                                                    phi_13190_ = (_e1700 + 1i);
                                                }
                                            }
                                            let _e1733 = local_46;
                                            let _e1735 = local_47;
                                            phi_13193_ = (_e1733 / _e1735);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1740 = global_6.member_22[2u];
                                                let _e1741 = i32(_e1740);
                                                if (_e1741 <= 0i) {
                                                    let _e1745 = clamp(_e1656, _e1668.xy, _e1668.zw);
                                                    let _e1750 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1745.x, _e1745.y, _e1653).xy, _e1653);
                                                    phi_13189_ = _e1750;
                                                    break;
                                                }
                                                let _e1752 = ((_e1656 / _e1659) + vec2<f32>(0.5f, 0.5f));
                                                let _e1753 = floor(_e1752);
                                                let _e1754 = (_e1752 - _e1753);
                                                let _e1756 = (_e1741 == 1i);
                                                if _e1756 {
                                                    let _e1757 = (_e1754 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1757);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1757);
                                                    let _e1763 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1754) / _e1763) - vec2<f32>(1f, 1f));
                                                    let _e1767 = local_16[1i];
                                                    local_17[1i] = ((_e1754 / _e1767) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1771 = (_e1754 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1771);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1771);
                                                    let _e1779 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1754 * 2f)) / _e1779) - vec2<f32>(2f, 2f));
                                                    let _e1784 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1754) / _e1784);
                                                    let _e1787 = local_16[2i];
                                                    local_17[2i] = ((_e1754 / _e1787) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1792 = select(3i, 2i, _e1756);
                                                phi_13182_ = 0f;
                                                phi_13179_ = 0i;
                                                loop {
                                                    let _e1794 = phi_13182_;
                                                    let _e1796 = phi_13179_;
                                                    local_48 = _e1794;
                                                    if (_e1796 < _e1792) {
                                                        phi_13188_ = _e1794;
                                                        phi_13185_ = 0i;
                                                        loop {
                                                            let _e1799 = phi_13188_;
                                                            let _e1801 = phi_13185_;
                                                            local_104 = _e1799;
                                                            if (_e1801 < _e1792) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1805 = local_17[_e1801][0u];
                                                                let _e1808 = local_17[_e1796][1u];
                                                                let _e1814 = clamp((_e1659 * ((_e1753 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1805, _e1808))), _e1668.xy, _e1668.zw);
                                                                let _e1817 = local_16[_e1801][0u];
                                                                let _e1820 = local_16[_e1796][1u];
                                                                let _e1826 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1814.x, _e1814.y, _e1653).xy, _e1653);
                                                                phi_13188_ = (_e1799 + ((_e1817 * _e1820) * _e1826));
                                                                phi_13185_ = (_e1801 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4906 = local_104;
                                                        phi_13182_ = _e4906;
                                                        phi_13179_ = (_e1796 + 1i);
                                                    }
                                                }
                                                let _e1832 = local_48;
                                                phi_13189_ = (_e1832 * select(0.0069444445f, 0.0625f, _e1756));
                                                break;
                                            }
                                        }
                                        let _e1835 = phi_13189_;
                                        phi_13193_ = _e1835;
                                        break;
                                    }
                                }
                                let _e1837 = phi_13193_;
                                phi_13195_ = _e1837;
                                break;
                            }
                        }
                        let _e1839 = phi_13195_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1842 = local_21[_e1566];
                        phi_13221_ = mix(_e1550, _e1839, _e1563);
                        phi_13218_ = mix(_e1554, _e1842, vec3(_e1563));
                    } else {
                        phi_13221_ = mix(_e1550, 1f, _e1563);
                        phi_13218_ = _e1554;
                    }
                    let _e1847 = phi_13221_;
                    let _e1849 = phi_13218_;
                    phi_13220_ = _e1847;
                    phi_13217_ = _e1849;
                }
                let _e1851 = phi_13220_;
                let _e1853 = phi_13217_;
                let _e1856 = global_6.member_22[3u];
                phi_13223_ = select(vec3<f32>(1f, 1f, 1f), _e1853, vec3((_e1856 > 0.5f)));
                phi_13222_ = _e1851;
                break;
            }
        }
        let _e1861 = phi_13223_;
        let _e1863 = phi_13222_;
        phi_13566_ = _e1863;
        if (_e1863 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1867 = smoothstep(0f, 0.05f, dot(_e1206, _e1210));
                    let _e1870 = global_6.member_21[1u];
                    if ((_e1870 < 0.5f) || (_e1867 <= 0f)) {
                        phi_13303_ = 1f;
                        break;
                    }
                    let _e1876 = global_6.member_24[3u];
                    let _e1877 = i32(_e1876);
                    let _e1878 = global_9;
                    let _e1880 = vec2<i32>(_e1878.xy);
                    let _e1890 = i32(_e1870);
                    let _e1892 = local_49;
                    let _e1896 = local_50;
                    phi_13283_ = 0f;
                    phi_13282_ = 255f;
                    phi_13281_ = 0f;
                    phi_13280_ = -1i;
                    phi_13290_ = (0.1f * _e1896);
                    loop {
                        let _e1899 = phi_13283_;
                        let _e1901 = phi_13282_;
                        let _e1903 = phi_13281_;
                        let _e1905 = phi_13280_;
                        let _e1907 = phi_13290_;
                        local_52 = _e1903;
                        local_53 = _e1903;
                        local_54 = _e1899;
                        local_55 = _e1901;
                        if (_e1905 <= 1i) {
                            phi_13298_ = _e1903;
                            phi_13294_ = _e1899;
                            phi_13289_ = _e1907;
                            phi_13285_ = -1i;
                            phi_14716_ = _e1901;
                            loop {
                                let _e1910 = phi_13298_;
                                let _e1912 = phi_13294_;
                                let _e1914 = phi_13289_;
                                let _e1916 = phi_13285_;
                                let _e1918 = phi_14716_;
                                local_105 = _e1912;
                                local_106 = _e1918;
                                local_107 = _e1910;
                                local_108 = _e1914;
                                if (_e1916 <= 1i) {
                                    let _e1921 = ((_e1880 >> bitcast<vec2<u32>>(vec2(_e1877))) + vec2<i32>(_e1916, _e1905));
                                    let _e1923 = (_e1921.x < 0i);
                                    phi_7756_ = _e1923;
                                    if !(_e1923) {
                                        phi_7756_ = (_e1921.y < 0i);
                                    }
                                    let _e1928 = phi_7756_;
                                    phi_7764_ = _e1928;
                                    if !(_e1928) {
                                        phi_7764_ = (_e1921.x >= _e1890);
                                    }
                                    let _e1932 = phi_7764_;
                                    if _e1932 {
                                        phi_14728_ = _e1910;
                                        phi_14727_ = _e1912;
                                        phi_14725_ = _e1914;
                                        phi_14717_ = _e1918;
                                        continue;
                                    }
                                    let _e1937 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1880) / vec2(f32((1i << bitcast<u32>(_e1877))))) - vec2<f32>(_e1921)))), vec2<f32>(0f, 0f));
                                    let _e1940 = (_e1937.x * _e1937.y);
                                    let _e1946 = global_10.member[((_e1921.y * _e1890) + _e1921.x)];
                                    let _e1950 = local_51;
                                    let _e1952 = abs((bitcast<f32>((_e1946 & 4294967040u)) - _e1950));
                                    let _e1953 = (_e1952 < _e1914);
                                    phi_14720_ = _e1918;
                                    if _e1953 {
                                        phi_14720_ = f32((_e1946 & 255u));
                                    }
                                    let _e1957 = phi_14720_;
                                    let _e1958 = select(_e1914, _e1952, _e1953);
                                    if ((_e1940 <= 0f) || (_e1952 > ((0.005f * _e1892) + 0.001f))) {
                                        phi_14728_ = _e1910;
                                        phi_14727_ = _e1912;
                                        phi_14725_ = _e1958;
                                        phi_14717_ = _e1957;
                                        continue;
                                    }
                                    phi_14728_ = (_e1910 + _e1940);
                                    phi_14727_ = (_e1912 + (_e1940 * f32((_e1946 & 255u))));
                                    phi_14725_ = _e1958;
                                    phi_14717_ = _e1957;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e1968 = phi_14728_;
                                    let _e1970 = phi_14727_;
                                    let _e1972 = phi_14725_;
                                    let _e1974 = phi_14717_;
                                    phi_13298_ = _e1968;
                                    phi_13294_ = _e1970;
                                    phi_13289_ = _e1972;
                                    phi_13285_ = (_e1916 + 1i);
                                    phi_14716_ = _e1974;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4924 = local_105;
                            phi_13283_ = _e4924;
                            let _e4927 = local_106;
                            phi_13282_ = _e4927;
                            let _e4930 = local_107;
                            phi_13281_ = _e4930;
                            phi_13280_ = (_e1905 + 1i);
                            let _e4934 = local_108;
                            phi_13290_ = _e4934;
                        }
                    }
                    let _e1978 = local_52;
                    if (_e1978 > 0f) {
                        let _e1981 = local_53;
                        let _e1984 = local_54;
                        phi_13284_ = (_e1984 / (255f * _e1981));
                    } else {
                        let _e1987 = local_55;
                        phi_13284_ = (_e1987 * 0.003921569f);
                    }
                    let _e1990 = phi_13284_;
                    phi_13303_ = mix(1f, _e1990, _e1867);
                    break;
                }
            }
            let _e1993 = phi_13303_;
            phi_13566_ = (_e1863 * _e1993);
        }
        let _e1996 = phi_13566_;
        phi_13565_ = _e1996;
        phi_13353_ = (_e1185 * _e1861);
    }
    let _e1999 = phi_13565_;
    let _e2001 = phi_13353_;
    let _e2003 = global_6.member_5;
    let _e2007 = global_6.member_4[3u];
    let _e2008 = (_e2003.xyz * _e2007);
    let _e2010 = global_28[3u];
    let _e2011 = abs(_e2010);
    phi_13656_ = 1f;
    if (_e2011 > 0f) {
        phi_13656_ = min(_e2011, 1f);
    }
    let _e2015 = phi_13656_;
    if !(_e1191) {
        let _e2018 = (_e2001 * mix(1f, 0.55f, _e1183));
        let _e2019 = dot(_e1206, _e1210);
        let _e2026 = global_29.member_1[3u];
        let _e2030 = global_29.member_1[2u];
        let _e2037 = global_6.member_29[0u];
        if (_e2037 > 0.5f) {
            let _e2040 = global_6.member_29;
            let _e2047 = ((_e2040.z * _e1206.x) - (_e2040.w * _e1206.z));
            let _e2051 = ((_e2040.w * _e1206.x) + (_e2040.z * _e1206.z));
            let _e2055 = (1.092548f * _e2047);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1206.y), (0.488603f * _e2051), (0.488603f * _e2047), (_e2055 * _e1206.y), ((1.092548f * _e1206.y) * _e2051), (0.315392f * (((3f * _e2051) * _e2051) - 1f)), (_e2055 * _e2051), (0.546274f * ((_e2047 * _e2047) - (_e1206.y * _e1206.y))));
            phi_14195_ = vec3<f32>(0f, 0f, 0f);
            phi_14194_ = 0i;
            loop {
                let _e2070 = phi_14195_;
                let _e2072 = phi_14194_;
                local_56 = _e2070;
                if (_e2072 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2076 = textureLoad(global_16, (vec2<i32>(496i, 256i) + vec2<i32>(_e2072, 0i)), 0i);
                    let _e2079 = local_15[_e2072];
                    phi_14195_ = (_e2070 + (_e2076.xyz * _e2079));
                    phi_14194_ = (_e2072 + 1i);
                }
            }
            let _e2084 = local_56;
            let _e2088 = global_6.member_29[1u];
            phi_14196_ = (max(_e2084, vec3<f32>(0f, 0f, 0f)) * _e2088);
        } else {
            let _e2091 = global_6.member_9;
            let _e2094 = global_6.member_8;
            let _e2103 = global_6.member_8[3u];
            phi_14196_ = (mix(_e2091.xyz, _e2094.xyz, vec3(((_e1206.y * 0.5f) + 0.5f))) * _e2103);
        }
        let _e2106 = phi_14196_;
        let _e2112 = ((_e2018 * ((_e2106 * _e2015) + ((_e2008 * max(_e2019, 0f)) * _e1999))) + ((_e2008 * ((pow(max(dot(_e1206, _e1218), 0f), _e2026) * _e2030) * step(0f, _e2019))) * _e1999));
        switch bitcast<i32>(0u) {
            default: {
                let _e2116 = global_6.member_35[0u];
                if (_e2116 < 0.5f) {
                    phi_14296_ = 1f;
                    phi_14277_ = vec3<f32>(0f, 0f, 0f);
                    phi_14268_ = 1f;
                    phi_14245_ = false;
                    break;
                }
                let _e2118 = i32(_e2116);
                let _e2121 = global_6.member_35[1u];
                let _e2122 = i32(_e2121);
                let _e2123 = (_e2118 * _e2122);
                let _e2126 = global_6.member_35[3u];
                let _e2129 = global_9;
                let _e2135 = global_6.member_35[2u];
                let _e2139 = f32((1i << bitcast<u32>(i32(_e2135))));
                let _e2141 = (vec2<f32>(vec2<i32>(_e2129.xy)) / vec2(_e2139));
                let _e2143 = vec2<i32>(floor(_e2141));
                let _e2145 = (_e2141 - vec2<f32>(_e2143));
                let _e2146 = length(_e1215);
                let _e2149 = fwidth(_e2146);
                phi_14211_ = 0f;
                phi_14208_ = vec3<f32>(0f, 0f, 0f);
                phi_14205_ = 0f;
                phi_14204_ = 0f;
                phi_14203_ = 0i;
                loop {
                    let _e2154 = phi_14211_;
                    let _e2156 = phi_14208_;
                    let _e2158 = phi_14205_;
                    let _e2160 = phi_14204_;
                    let _e2162 = phi_14203_;
                    local_57 = _e2160;
                    local_58 = _e2160;
                    local_59 = _e2158;
                    local_60 = _e2160;
                    local_61 = _e2160;
                    local_62 = _e2160;
                    local_63 = _e2156;
                    local_64 = _e2154;
                    local_65 = _e2160;
                    if (_e2162 < 4i) {
                        let _e2167 = vec2<i32>((_e2162 & 1i), (_e2162 >> bitcast<u32>(1i)));
                        let _e2172 = min((_e2143 + _e2167), vec2<i32>((_e2118 - 1i), (_e2122 - 1i)));
                        let _e2176 = ((_e2172.y * _e2118) + _e2172.x);
                        let _e2179 = global_11.member[_e2176];
                        if (abs((bitcast<f32>((_e2179 & 4294967040u)) - _e2146)) > (((0.01f * _e2146) + 0.01f) + ((1.5f * _e2149) * _e2139))) {
                            phi_14774_ = _e2154;
                            phi_14771_ = _e2156;
                            phi_14762_ = _e2158;
                            phi_14757_ = _e2160;
                            continue;
                        }
                        let _e2187 = mix((vec2<f32>(1f, 1f) - _e2145), _e2145, vec2<f32>(_e2167));
                        let _e2191 = max((_e2187.x * _e2187.y), 0.01f);
                        phi_14776_ = _e2154;
                        phi_14773_ = _e2156;
                        if ((i32((_e2126 + 0.5f)) & 2i) != 0i) {
                            let _e2203 = global_11.member[((2i * _e2123) + _e2176)];
                            let _e2228 = global_11.member[((3i * _e2123) + _e2176)];
                            phi_14776_ = (_e2154 + (_e2191 * bitcast<f32>(_e2228)));
                            phi_14773_ = (_e2156 + ((vec3<f32>(f32((_e2203 & 511u)), f32(((_e2203 >> bitcast<u32>(9i)) & 511u)), f32(((_e2203 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2203 >> bitcast<u32>(27i))) - 24i)))) * _e2191));
                        }
                        let _e2233 = phi_14776_;
                        let _e2235 = phi_14773_;
                        phi_14774_ = _e2233;
                        phi_14771_ = _e2235;
                        phi_14762_ = (_e2158 + (_e2191 * f32((_e2179 & 255u))));
                        phi_14757_ = (_e2160 + _e2191);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2237 = phi_14774_;
                        let _e2239 = phi_14771_;
                        let _e2241 = phi_14762_;
                        let _e2243 = phi_14757_;
                        phi_14211_ = _e2237;
                        phi_14208_ = _e2239;
                        phi_14205_ = _e2241;
                        phi_14204_ = _e2243;
                        phi_14203_ = (_e2162 + 1i);
                    }
                }
                let _e2246 = local_57;
                if (_e2246 < 0.0001f) {
                    phi_14296_ = 1f;
                    phi_14277_ = vec3<f32>(0f, 0f, 0f);
                    phi_14268_ = 1f;
                    phi_14245_ = false;
                    break;
                }
                let _e2249 = local_58;
                let _e2252 = local_59;
                let _e2255 = local_60;
                let _e2257 = local_61;
                let _e2259 = local_62;
                let _e2262 = local_63;
                let _e2265 = local_64;
                let _e2267 = local_65;
                phi_14296_ = (_e2252 / (255f * _e2249));
                phi_14277_ = (_e2262 / vec3<f32>(_e2255, _e2257, _e2259));
                phi_14268_ = (_e2265 / _e2267);
                phi_14245_ = true;
                break;
            }
        }
        let _e2270 = phi_14296_;
        let _e2272 = phi_14277_;
        let _e2274 = phi_14268_;
        let _e2276 = phi_14245_;
        phi_14345_ = _e2112;
        if _e2276 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2280 = global_6.member_35[3u];
                    let _e2282 = i32((_e2280 + 0.5f));
                    if ((_e2282 & 1i) != 0i) {
                        phi_14316_ = max(vec3(_e2270), (((((((_e2018 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e2270) + ((_e2018 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e2270) + ((_e2018 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e2270));
                    } else {
                        phi_14316_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e2299 = phi_14316_;
                    let _e2300 = (_e2106 * _e2299);
                    if ((_e2282 & 2i) == 0i) {
                        phi_14317_ = _e2300;
                        break;
                    }
                    let _e2307 = global_6.member_36[1u];
                    phi_14317_ = mix(_e2300, (_e2272 + (_e2300 * _e2274)), vec3(_e2307));
                    break;
                }
            }
            let _e2311 = phi_14317_;
            phi_14345_ = (_e2112 + ((_e2018 * (_e2311 - _e2106)) * _e2015));
        }
        let _e2317 = phi_14345_;
        let _e2320 = global_6.member_13[3u];
        phi_14344_ = _e2317;
        if (_e2320 > 0.5f) {
            let _e2323 = global_6.member_11;
            let _e2328 = global_6.member_11[3u];
            let _e2330 = global_9;
            let _e2331 = _e2330.xy;
            let _e2333 = global_6.member_12;
            let _e2338 = global_6.member_13;
            let _e2341 = clamp(floor((_e2331 * _e2333.xy)), vec2<f32>(0f, 0f), (_e2338.xy - vec2<f32>(1f, 1f)));
            let _e2346 = global_6.member_12[2u];
            let _e2350 = global_6.member_12[3u];
            let _e2355 = global_6.member_13[2u];
            let _e2360 = global_6.member_13[1u];
            let _e2366 = global_6.member_13[0u];
            let _e2370 = u32(((((clamp(floor(((log2(max((dot(_e2323.xyz, _e1214) + _e2328), 0.000001f)) * _e2346) + _e2350)), 0f, (_e2355 - 1f)) * _e2360) + _e2341.y) * _e2366) + _e2341.x));
            let _e2377 = global_22.member[(_e2370 >> bitcast<u32>(2i))][(_e2370 & 3u)];
            let _e2378 = (_e2377 & 65535u);
            phi_14346_ = _e2317;
            phi_14342_ = _e2378;
            loop {
                let _e2382 = phi_14346_;
                let _e2384 = phi_14342_;
                local_112 = _e2382;
                if (_e2384 < (_e2378 + (_e2377 >> bitcast<u32>(16i)))) {
                    let _e2387 = (_e2384 / 3u);
                    let _e2394 = global_23.member[(_e2387 >> bitcast<u32>(2i))][(_e2387 & 3u)];
                    let _e2400 = ((_e2394 >> bitcast<u32>(((_e2384 - (_e2387 * 3u)) * 10u))) & 1023u);
                    let _e2403 = global_19.member[_e2400];
                    let _e2405 = (_e2403.xyz - _e1214);
                    let _e2406 = dot(_e2405, _e2405);
                    let _e2408 = (_e2406 * _e2403.w);
                    let _e2411 = clamp((1f - (_e2408 * _e2408)), 0f, 1f);
                    let _e2414 = (_e2405 * inverseSqrt(max(_e2406, 0.00000001f)));
                    let _e2417 = global_20.member[_e2400];
                    let _e2420 = global_21.member[_e2400];
                    let _e2428 = clamp(((dot(-(_e2414), _e2420.xyz) * _e2417.w) + _e2420.w), 0f, 1f);
                    let _e2435 = (_e2417.xyz * ((((_e2411 * _e2411) * _e2428) * _e2428) / max(_e2406, 0.0001f)));
                    phi_14667_ = _e2435;
                    if _e1224 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2439 = global_6.member_21[2u];
                                let _e2440 = u32(_e2439);
                                if (_e2400 < _e2440) {
                                    let _e2444 = global_6.member_26[_e2400];
                                    let _e2447 = global_6.member_15[_e2400];
                                    let _e2456 = (_e2444.z * max((_e2447 * vec4<f32>(_e1214.x, _e1214.y, _e1214.z, 1f)).w, 0f));
                                    let _e2459 = global_6.member_25[0u];
                                    let _e2465 = global_6.member_25[1u];
                                    let _e2468 = ((_e1214 + (_e1221 * (_e2456 * _e2459))) + (_e2414 * (_e2456 * _e2465)));
                                    let _e2473 = (_e2447 * vec4<f32>(_e2468.x, _e2468.y, _e2468.z, 1f));
                                    if (_e2473.w <= 0f) {
                                        phi_14588_ = 1f;
                                        break;
                                    }
                                    let _e2478 = (_e2473.xyz / vec3(_e2473.w));
                                    let _e2480 = (_e2478.x < 0f);
                                    phi_8761_ = _e2480;
                                    if !(_e2480) {
                                        phi_8761_ = (_e2478.x > 1f);
                                    }
                                    let _e2484 = phi_8761_;
                                    phi_8768_ = _e2484;
                                    if !(_e2484) {
                                        phi_8768_ = (_e2478.y < 0f);
                                    }
                                    let _e2489 = phi_8768_;
                                    phi_8775_ = _e2489;
                                    if !(_e2489) {
                                        phi_8775_ = (_e2478.y > 1f);
                                    }
                                    let _e2494 = phi_8775_;
                                    phi_8782_ = _e2494;
                                    if !(_e2494) {
                                        phi_8782_ = (_e2478.z > 1f);
                                    }
                                    let _e2499 = phi_8782_;
                                    if _e2499 {
                                        phi_14588_ = 1f;
                                        break;
                                    }
                                    let _e2502 = _e2444.xy;
                                    let _e2504 = global_6.member_23;
                                    let _e2505 = _e2504.zw;
                                    let _e2508 = global_6.member_25[3u];
                                    let _e2510 = (_e2502 + (_e2478.xy * _e2505));
                                    let _e2512 = global_6.member_22;
                                    let _e2513 = _e2512.xy;
                                    let _e2514 = (_e2513 * 0.5f);
                                    let _e2515 = (_e2502 + _e2514);
                                    let _e2517 = ((_e2502 + _e2505) - _e2514);
                                    let _e2522 = vec4<f32>(_e2515.x, _e2515.y, _e2517.x, _e2517.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2526 = global_6.member_25[2u];
                                            let _e2527 = i32(_e2526);
                                            if (_e2527 > 0i) {
                                                let _e2532 = global_6.member_10[3u];
                                                let _e2540 = (fract((52.982918f * fract(dot((_e2331 + vec2((5.588238f * _e2532))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_14587_ = vec2<f32>(cos(_e2540), sin(_e2540));
                                                phi_14585_ = 0f;
                                                phi_14584_ = 0f;
                                                phi_14583_ = 0i;
                                                loop {
                                                    let _e2547 = phi_14587_;
                                                    let _e2549 = phi_14585_;
                                                    let _e2551 = phi_14584_;
                                                    let _e2553 = phi_14583_;
                                                    local_66 = _e2551;
                                                    local_67 = _e2549;
                                                    if (_e2553 < _e2527) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2557 = ((f32(_e2553) + 0.5f) * (1f / f32(_e2527)));
                                                        let _e2561 = (1f - (0.5f * _e2557));
                                                        let _e2566 = clamp((_e2510 + ((_e2547 * sqrt(_e2557)) * (_e2513 * _e2508))), _e2522.xy, _e2522.zw);
                                                        let _e2571 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2566.x, _e2566.y, _e2478.z).xy, _e2478.z);
                                                        phi_14587_ = vec2<f32>(((_e2547.x * -0.7373688f) - (_e2547.y * 0.6754903f)), ((_e2547.x * 0.6754903f) + (_e2547.y * -0.7373688f)));
                                                        phi_14585_ = (_e2549 + _e2561);
                                                        phi_14584_ = (_e2551 + (_e2561 * _e2571));
                                                        phi_14583_ = (_e2553 + 1i);
                                                    }
                                                }
                                                let _e2586 = local_66;
                                                let _e2588 = local_67;
                                                phi_14586_ = (_e2586 / _e2588);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2593 = global_6.member_22[2u];
                                                    let _e2594 = i32(_e2593);
                                                    if (_e2594 <= 0i) {
                                                        let _e2598 = clamp(_e2510, _e2522.xy, _e2522.zw);
                                                        let _e2603 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2598.x, _e2598.y, _e2478.z).xy, _e2478.z);
                                                        phi_14582_ = _e2603;
                                                        break;
                                                    }
                                                    let _e2605 = ((_e2510 / _e2513) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2606 = floor(_e2605);
                                                    let _e2607 = (_e2605 - _e2606);
                                                    let _e2609 = (_e2594 == 1i);
                                                    if _e2609 {
                                                        let _e2610 = (_e2607 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2610);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2610);
                                                        let _e2616 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2607) / _e2616) - vec2<f32>(1f, 1f));
                                                        let _e2620 = local_11[1i];
                                                        local_12[1i] = ((_e2607 / _e2620) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2624 = (_e2607 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2624);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2624);
                                                        let _e2632 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2607 * 2f)) / _e2632) - vec2<f32>(2f, 2f));
                                                        let _e2637 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2607) / _e2637);
                                                        let _e2640 = local_11[2i];
                                                        local_12[2i] = ((_e2607 / _e2640) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2645 = select(3i, 2i, _e2609);
                                                    phi_14575_ = 0f;
                                                    phi_14572_ = 0i;
                                                    loop {
                                                        let _e2647 = phi_14575_;
                                                        let _e2649 = phi_14572_;
                                                        local_68 = _e2647;
                                                        if (_e2649 < _e2645) {
                                                            phi_14581_ = _e2647;
                                                            phi_14578_ = 0i;
                                                            loop {
                                                                let _e2652 = phi_14581_;
                                                                let _e2654 = phi_14578_;
                                                                local_110 = _e2652;
                                                                if (_e2654 < _e2645) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2658 = local_12[_e2654][0u];
                                                                    let _e2661 = local_12[_e2649][1u];
                                                                    let _e2667 = clamp((_e2513 * ((_e2606 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2658, _e2661))), _e2522.xy, _e2522.zw);
                                                                    let _e2670 = local_11[_e2654][0u];
                                                                    let _e2673 = local_11[_e2649][1u];
                                                                    let _e2679 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2667.x, _e2667.y, _e2478.z).xy, _e2478.z);
                                                                    phi_14581_ = (_e2652 + ((_e2670 * _e2673) * _e2679));
                                                                    phi_14578_ = (_e2654 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5005 = local_110;
                                                            phi_14575_ = _e5005;
                                                            phi_14572_ = (_e2649 + 1i);
                                                        }
                                                    }
                                                    let _e2685 = local_68;
                                                    phi_14582_ = (_e2685 * select(0.0069444445f, 0.0625f, _e2609));
                                                    break;
                                                }
                                            }
                                            let _e2688 = phi_14582_;
                                            phi_14586_ = _e2688;
                                            break;
                                        }
                                    }
                                    let _e2690 = phi_14586_;
                                    phi_14588_ = _e2690;
                                    break;
                                }
                                let _e2691 = (_e2400 - _e2440);
                                let _e2694 = global_6.member_21[3u];
                                if (_e2691 >= u32(_e2694)) {
                                    phi_14588_ = 1f;
                                    break;
                                }
                                let _e2699 = global_6.member_27[_e2691];
                                let _e2702 = global_6.member_28[_e2691];
                                let _e2704 = _e2699.xyz;
                                let _e2707 = (_e2699.w * length((_e1214 - _e2704)));
                                let _e2710 = global_6.member_25[0u];
                                let _e2716 = global_6.member_25[1u];
                                let _e2720 = (((_e1214 + (_e1221 * (_e2707 * _e2710))) + (_e2414 * (_e2707 * _e2716))) - _e2704);
                                let _e2721 = abs(_e2720);
                                let _e2724 = (_e2721.x >= _e2721.y);
                                phi_8854_ = _e2724;
                                if _e2724 {
                                    phi_8854_ = (_e2721.x >= _e2721.z);
                                }
                                let _e2728 = phi_8854_;
                                if _e2728 {
                                    phi_14554_ = select(1i, 0i, (_e2720.x > 0f));
                                    phi_14552_ = _e2721.x;
                                } else {
                                    let _e2733 = (_e2721.y >= _e2721.z);
                                    if _e2733 {
                                        phi_14555_ = select(3i, 2i, (_e2720.y > 0f));
                                    } else {
                                        phi_14555_ = select(5i, 4i, (_e2720.z > 0f));
                                    }
                                    let _e2741 = phi_14555_;
                                    phi_14554_ = _e2741;
                                    phi_14552_ = select(_e2721.z, _e2721.y, _e2733);
                                }
                                let _e2744 = phi_14554_;
                                let _e2746 = phi_14552_;
                                if (_e2746 <= 0f) {
                                    phi_14588_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2749 = local_13[_e2744];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2752 = local_14[_e2744];
                                let _e2757 = global_6.member_24[2u];
                                let _e2760 = (vec2<f32>(dot(_e2720, _e2749), dot(_e2720, _e2752)) / vec2((_e2746 * _e2757)));
                                let _e2764 = (_e2702.z + (_e2702.w / _e2746));
                                if (_e2764 > 1f) {
                                    phi_14588_ = 1f;
                                    break;
                                }
                                let _e2779 = global_6.member_24;
                                let _e2780 = _e2779.xy;
                                let _e2782 = (_e2702.xy + (vec2<f32>(f32((_e2744 - (i32(floor((f32(_e2744) / f32(3i)))) * 3i))), f32((_e2744 / 3i))) * _e2780));
                                let _e2792 = global_6.member_25[3u];
                                let _e2794 = (_e2782 + (vec2<f32>((0.5f + (0.5f * _e2760.x)), (0.5f - (0.5f * _e2760.y))) * _e2780));
                                let _e2796 = global_6.member_22;
                                let _e2797 = _e2796.xy;
                                let _e2798 = (_e2797 * 0.5f);
                                let _e2799 = (_e2782 + _e2798);
                                let _e2801 = ((_e2782 + _e2780) - _e2798);
                                let _e2806 = vec4<f32>(_e2799.x, _e2799.y, _e2801.x, _e2801.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2810 = global_6.member_25[2u];
                                        let _e2811 = i32(_e2810);
                                        if (_e2811 > 0i) {
                                            let _e2816 = global_6.member_10[3u];
                                            let _e2824 = (fract((52.982918f * fract(dot((_e2331 + vec2((5.588238f * _e2816))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_14571_ = vec2<f32>(cos(_e2824), sin(_e2824));
                                            phi_14569_ = 0f;
                                            phi_14568_ = 0f;
                                            phi_14567_ = 0i;
                                            loop {
                                                let _e2831 = phi_14571_;
                                                let _e2833 = phi_14569_;
                                                let _e2835 = phi_14568_;
                                                let _e2837 = phi_14567_;
                                                local_69 = _e2835;
                                                local_70 = _e2833;
                                                if (_e2837 < _e2811) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2841 = ((f32(_e2837) + 0.5f) * (1f / f32(_e2811)));
                                                    let _e2845 = (1f - (0.5f * _e2841));
                                                    let _e2850 = clamp((_e2794 + ((_e2831 * sqrt(_e2841)) * (_e2797 * _e2792))), _e2806.xy, _e2806.zw);
                                                    let _e2855 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2850.x, _e2850.y, _e2764).xy, _e2764);
                                                    phi_14571_ = vec2<f32>(((_e2831.x * -0.7373688f) - (_e2831.y * 0.6754903f)), ((_e2831.x * 0.6754903f) + (_e2831.y * -0.7373688f)));
                                                    phi_14569_ = (_e2833 + _e2845);
                                                    phi_14568_ = (_e2835 + (_e2845 * _e2855));
                                                    phi_14567_ = (_e2837 + 1i);
                                                }
                                            }
                                            let _e2870 = local_69;
                                            let _e2872 = local_70;
                                            phi_14570_ = (_e2870 / _e2872);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2877 = global_6.member_22[2u];
                                                let _e2878 = i32(_e2877);
                                                if (_e2878 <= 0i) {
                                                    let _e2882 = clamp(_e2794, _e2806.xy, _e2806.zw);
                                                    let _e2887 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2882.x, _e2882.y, _e2764).xy, _e2764);
                                                    phi_14566_ = _e2887;
                                                    break;
                                                }
                                                let _e2889 = ((_e2794 / _e2797) + vec2<f32>(0.5f, 0.5f));
                                                let _e2890 = floor(_e2889);
                                                let _e2891 = (_e2889 - _e2890);
                                                let _e2893 = (_e2878 == 1i);
                                                if _e2893 {
                                                    let _e2894 = (_e2891 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2894);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2894);
                                                    let _e2900 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2891) / _e2900) - vec2<f32>(1f, 1f));
                                                    let _e2904 = local_9[1i];
                                                    local_10[1i] = ((_e2891 / _e2904) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2908 = (_e2891 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2908);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2908);
                                                    let _e2916 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2891 * 2f)) / _e2916) - vec2<f32>(2f, 2f));
                                                    let _e2921 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2891) / _e2921);
                                                    let _e2924 = local_9[2i];
                                                    local_10[2i] = ((_e2891 / _e2924) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2929 = select(3i, 2i, _e2893);
                                                phi_14559_ = 0f;
                                                phi_14556_ = 0i;
                                                loop {
                                                    let _e2931 = phi_14559_;
                                                    let _e2933 = phi_14556_;
                                                    local_71 = _e2931;
                                                    if (_e2933 < _e2929) {
                                                        phi_14565_ = _e2931;
                                                        phi_14562_ = 0i;
                                                        loop {
                                                            let _e2936 = phi_14565_;
                                                            let _e2938 = phi_14562_;
                                                            local_111 = _e2936;
                                                            if (_e2938 < _e2929) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2942 = local_10[_e2938][0u];
                                                                let _e2945 = local_10[_e2933][1u];
                                                                let _e2951 = clamp((_e2797 * ((_e2890 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2942, _e2945))), _e2806.xy, _e2806.zw);
                                                                let _e2954 = local_9[_e2938][0u];
                                                                let _e2957 = local_9[_e2933][1u];
                                                                let _e2963 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2951.x, _e2951.y, _e2764).xy, _e2764);
                                                                phi_14565_ = (_e2936 + ((_e2954 * _e2957) * _e2963));
                                                                phi_14562_ = (_e2938 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5024 = local_111;
                                                        phi_14559_ = _e5024;
                                                        phi_14556_ = (_e2933 + 1i);
                                                    }
                                                }
                                                let _e2969 = local_71;
                                                phi_14566_ = (_e2969 * select(0.0069444445f, 0.0625f, _e2893));
                                                break;
                                            }
                                        }
                                        let _e2972 = phi_14566_;
                                        phi_14570_ = _e2972;
                                        break;
                                    }
                                }
                                let _e2974 = phi_14570_;
                                phi_14588_ = _e2974;
                                break;
                            }
                        }
                        let _e2976 = phi_14588_;
                        phi_14667_ = (_e2435 * _e2976);
                    }
                    let _e2979 = phi_14667_;
                    let _e2980 = dot(_e1206, _e2414);
                    local_109 = (_e2382 + (((_e2018 * max(_e2980, 0f)) * _e2979) + (_e2979 * ((pow(max(dot(_e1206, normalize((_e2414 + _e1216))), 0f), _e2026) * _e2030) * step(0f, _e2980)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4991 = local_109;
                    phi_14346_ = _e4991;
                    phi_14342_ = (_e2384 + bitcast<u32>(1i));
                }
            }
            let _e5035 = local_112;
            phi_14344_ = _e5035;
        }
        let _e2998 = phi_14344_;
        phi_14348_ = _e2018;
        phi_14343_ = _e2998;
    } else {
        let _e2999 = clamp(_e298.x, 0f, 1f);
        let _e3000 = clamp(_e295.w, 0.045f, 1f);
        switch bitcast<i32>(0u) {
            default: {
                if ((_e1183 + _e1181) <= 0f) {
                    phi_13542_ = _e3000;
                    phi_13541_ = _e2999;
                    phi_13540_ = _e2001;
                    break;
                }
                let _e3009 = mix(1f, 0.2f, ((1f - _e2999) * clamp(((_e3000 - 0.5f) * 2.5f), 0f, 1f)));
                let _e3014 = (_e3000 * mix(1f, _e3009, (0.5f * _e1183)));
                phi_13542_ = clamp(mix(mix(mix(_e3014, min(_e3014, 0.3f), (_e1183 * 0.6f)), 0.03f, _e1179), 0.75f, _e1181), 0.045f, 1f);
                phi_13541_ = mix(mix(_e2999, 0f, _e1179), 0f, _e1181);
                phi_13540_ = ((_e2001 * mix(1f, _e3009, _e1183)) * mix(1f, 0.7f, _e1179));
                break;
            }
        }
        let _e3026 = phi_13542_;
        let _e3028 = phi_13541_;
        let _e3030 = phi_13540_;
        let _e3031 = (_e3026 * _e3026);
        let _e3033 = (_e3030 * (1f - _e3028));
        let _e3035 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e3030, vec3(_e3028));
        let _e3036 = (_e1197 > 0f);
        phi_13555_ = _e1206;
        if _e3036 {
            let _e3037 = dpdx(_e1214);
            let _e3038 = dpdy(_e1214);
            let _e3039 = cross(_e3037, _e3038);
            phi_13556_ = _e1206;
            if (dot(_e3039, _e3039) > 0.00000000000000000001f) {
                phi_13556_ = normalize(((normalize(_e3039) * select(1f, -1f, (dot(_e3039, _e1216) < 0f))) + (_e1206 - _e459)));
            }
            let _e3051 = phi_13556_;
            phi_13555_ = _e3051;
        }
        let _e3053 = phi_13555_;
        let _e3055 = max(dot(_e3053, _e1216), 0.0001f);
        let _e3058 = dot(_e3053, _e1210);
        let _e3059 = clamp(_e3058, 0f, 1f);
        let _e3061 = clamp(dot(_e3053, _e1218), 0f, 1f);
        let _e3063 = clamp(dot(_e1216, _e1218), 0f, 1f);
        phi_13560_ = _e3055;
        phi_13559_ = _e3063;
        if _e3036 {
            phi_13560_ = max(_e3055, 0.5f);
            phi_13559_ = max(_e3063, 0.5f);
        }
        let _e3067 = phi_13560_;
        let _e3069 = phi_13559_;
        let _e3072 = (vec3<f32>(1f, 1f, 1f) - _e3035);
        let _e3074 = (_e3035 + (_e3072 * pow((1f - _e3069), 5f)));
        let _e3075 = (_e3031 * _e3031);
        let _e3077 = (_e3075 - 1f);
        let _e3079 = (((_e3061 * _e3061) * _e3077) + 1f);
        let _e3084 = (1f - _e3075);
        let _e3087 = sqrt((((_e3067 * _e3067) * _e3084) + _e3075));
        let _e3106 = ((((((vec3<f32>(1f, 1f, 1f) - _e3074) * _e3033) * clamp(dot(_e1206, _e1210), 0f, 1f)) + (((_e3074 * ((_e3075 / ((3.1415927f * _e3079) * _e3079)) * (0.5f / max(((_e3059 * _e3087) + (_e3067 * sqrt((((_e3059 * _e3059) * _e3084) + _e3075)))), 0.00001f)))) * 3.1415927f) * _e3059)) * _e2008) * _e1999);
        phi_13670_ = _e3106;
        if _e3036 {
            phi_13670_ = (_e3106 + (((((_e3033 * _e2008) * _e1999) * _e1197) * clamp(-(_e3058), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1216), _e1210), 0f, 1f), 3f)))));
        }
        let _e3122 = phi_13670_;
        let _e3125 = global_6.member_29[0u];
        if (_e3125 > 0.5f) {
            let _e3131 = textureSample(global_17, global_18, (((vec2<f32>(_e3067, _e3026) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3134 = global_6.member_29;
            let _e3141 = ((_e3134.z * _e1206.x) - (_e3134.w * _e1206.z));
            let _e3145 = ((_e3134.w * _e1206.x) + (_e3134.z * _e1206.z));
            let _e3149 = (1.092548f * _e3141);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1206.y), (0.488603f * _e3145), (0.488603f * _e3141), (_e3149 * _e1206.y), ((1.092548f * _e1206.y) * _e3145), (0.315392f * (((3f * _e3145) * _e3145) - 1f)), (_e3149 * _e3145), (0.546274f * ((_e3141 * _e3141) - (_e1206.y * _e1206.y))));
            phi_13578_ = vec3<f32>(0f, 0f, 0f);
            phi_13577_ = 0i;
            loop {
                let _e3164 = phi_13578_;
                let _e3166 = phi_13577_;
                local_72 = _e3164;
                if (_e3166 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3170 = textureLoad(global_16, (vec2<i32>(496i, 256i) + vec2<i32>(_e3166, 0i)), 0i);
                    let _e3173 = local_8[_e3166];
                    phi_13578_ = (_e3164 + (_e3170.xyz * _e3173));
                    phi_13577_ = (_e3166 + 1i);
                }
            }
            let _e3178 = local_72;
            let _e3182 = global_6.member_29[1u];
            let _e3185 = reflect(-(_e1216), _e3053);
            let _e3202 = vec2<f32>(((atan2(((_e3134.z * _e3185.x) - (_e3134.w * _e3185.z)), -(((_e3134.w * _e3185.x) + (_e3134.z * _e3185.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3185.y, -1f, 1f)) * 0.31830987f));
            let _e3203 = (_e3026 * 5f);
            let _e3205 = min(i32(_e3203), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3207 = local_6[_e3205];
            let _e3211 = ((_e3202 * vec2<f32>(_e3207.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3212 = floor(_e3211);
            let _e3213 = (_e3211 - _e3212);
            let _e3215 = i32(_e3212.x);
            let _e3217 = i32(_e3212.y);
            phi_13581_ = _e3215;
            if (_e3215 < 0i) {
                phi_13581_ = (_e3215 + _e3207.z);
            }
            let _e3222 = phi_13581_;
            phi_13582_ = _e3222;
            if (_e3222 >= _e3207.z) {
                phi_13582_ = (_e3222 - _e3207.z);
            }
            let _e3227 = phi_13582_;
            let _e3228 = (_e3227 + 1i);
            let _e3230 = select(_e3228, 0i, (_e3228 == _e3207.z));
            let _e3234 = min((_e3217 + 1i), (_e3207.w - 1i));
            let _e3235 = max(_e3217, 0i);
            let _e3236 = _e3207.xy;
            let _e3239 = textureLoad(global_16, (_e3236 + vec2<i32>(_e3227, _e3235)), 0i);
            let _e3243 = textureLoad(global_16, (_e3236 + vec2<i32>(_e3230, _e3235)), 0i);
            let _e3247 = textureLoad(global_16, (_e3236 + vec2<i32>(_e3227, _e3234)), 0i);
            let _e3251 = textureLoad(global_16, (_e3236 + vec2<i32>(_e3230, _e3234)), 0i);
            let _e3254 = vec3(_e3213.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3262 = local_7[(_e3205 + 1i)];
            let _e3266 = ((_e3202 * vec2<f32>(_e3262.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3267 = floor(_e3266);
            let _e3268 = (_e3266 - _e3267);
            let _e3270 = i32(_e3267.x);
            let _e3272 = i32(_e3267.y);
            phi_13588_ = _e3270;
            if (_e3270 < 0i) {
                phi_13588_ = (_e3270 + _e3262.z);
            }
            let _e3277 = phi_13588_;
            phi_13589_ = _e3277;
            if (_e3277 >= _e3262.z) {
                phi_13589_ = (_e3277 - _e3262.z);
            }
            let _e3282 = phi_13589_;
            let _e3283 = (_e3282 + 1i);
            let _e3285 = select(_e3283, 0i, (_e3283 == _e3262.z));
            let _e3289 = min((_e3272 + 1i), (_e3262.w - 1i));
            let _e3290 = max(_e3272, 0i);
            let _e3291 = _e3262.xy;
            let _e3294 = textureLoad(global_16, (_e3291 + vec2<i32>(_e3282, _e3290)), 0i);
            let _e3298 = textureLoad(global_16, (_e3291 + vec2<i32>(_e3285, _e3290)), 0i);
            let _e3302 = textureLoad(global_16, (_e3291 + vec2<i32>(_e3282, _e3289)), 0i);
            let _e3306 = textureLoad(global_16, (_e3291 + vec2<i32>(_e3285, _e3289)), 0i);
            let _e3309 = vec3(_e3268.x);
            phi_13632_ = (max(_e3178, vec3<f32>(0f, 0f, 0f)) * _e3182);
            phi_13620_ = _e3131.xy;
            phi_13596_ = (mix(mix(mix(_e3239.xyz, _e3243.xyz, _e3254), mix(_e3247.xyz, _e3251.xyz, _e3254), vec3(_e3213.y)), mix(mix(_e3294.xyz, _e3298.xyz, _e3309), mix(_e3302.xyz, _e3306.xyz, _e3309), vec3(_e3268.y)), vec3((_e3203 - f32(_e3205)))) * _e3182);
        } else {
            let _e3321 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e3026) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3334 = global_6.member_9;
            let _e3335 = _e3334.xyz;
            let _e3337 = global_6.member_8;
            let _e3338 = _e3337.xyz;
            let _e3346 = global_6.member_8[3u];
            let _e3347 = (mix(_e3335, _e3338, vec3(((_e1206.y * 0.5f) + 0.5f))) * _e3346);
            phi_13632_ = _e3347;
            phi_13620_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3321.x * _e3321.x), exp2((-9.28f * _e3067))) * _e3321.x) + _e3321.y)) + _e3321.zw);
            phi_13596_ = mix((mix(_e3335, _e3338, vec3(((reflect(-(_e1216), _e3053).y * 0.5f) + 0.5f))) * _e3346), _e3347, vec3(_e3026));
        }
        let _e3359 = phi_13632_;
        let _e3361 = phi_13620_;
        let _e3363 = phi_13596_;
        let _e3366 = global_29.member_6[3u];
        let _e3367 = (_e3366 > 0.5f);
        phi_4592_ = _e3367;
        if _e3367 {
            let _e3370 = global_6.member_33[2u];
            phi_4592_ = (_e3370 > 0.5f);
        }
        let _e3373 = phi_4592_;
        phi_13641_ = _e3363;
        if _e3373 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3376 = global_6.member_31;
                    let _e3377 = _e3376.xyz;
                    let _e3380 = global_6.member_33[0u];
                    let _e3385 = global_6.member_31[3u];
                    let _e3394 = global_6.member_32[1u];
                    let _e3400 = global_6.member_32[0u];
                    let _e3403 = (((_e3400 * (1f - smoothstep((_e3380 * 0.5f), _e3380, abs((dot(_e3377, _e1214) - _e3385))))) * smoothstep(0.5f, 0.9f, dot(_e1221, _e3377))) * (1f - smoothstep((_e3394 * 0.5f), _e3394, _e3026)));
                    if (_e3403 <= 0f) {
                        phi_13617_ = _e3363;
                        break;
                    }
                    let _e3410 = global_6.member_32[3u];
                    let _e3412 = (_e1214 + ((_e1206 - (_e3377 * dot(_e1206, _e3377))) * _e3410));
                    let _e3414 = global_6.member_30;
                    let _e3419 = (_e3414 * vec4<f32>(_e3412.x, _e3412.y, _e3412.z, 1f));
                    let _e3431 = global_6.member_32[2u];
                    phi_13616_ = 0f;
                    phi_13615_ = vec3<f32>(0f, 0f, 0f);
                    phi_13614_ = 0i;
                    loop {
                        let _e3434 = phi_13616_;
                        let _e3436 = phi_13615_;
                        let _e3438 = phi_13614_;
                        local_73 = _e3436;
                        local_74 = _e3434;
                        if (_e3438 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3440 = f32(_e3438);
                            let _e3445 = (_e3440 * 2.3999631f);
                            let _e3449 = global_6.member_33[1u];
                            let _e3454 = ((((vec2<f32>(_e3419.x, -(_e3419.y)) / vec2(_e3419.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3445) * _e3449), sin(_e3445)) * (sqrt(((_e3440 + 0.5f) * 0.083333336f)) * (_e3431 * _e3026))));
                            let _e3456 = min(_e3454, (vec2<f32>(1f, 1f) - _e3454));
                            let _e3460 = smoothstep(0f, 0.04f, min(_e3456.x, _e3456.y));
                            let _e3462 = textureSampleLevel(global_24, global_2, clamp(_e3454, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3463 = _e3462.xyz;
                            phi_13616_ = (_e3434 + (_e3462.w * _e3460));
                            phi_13615_ = (_e3436 + ((_e3463 / (vec3<f32>(1f, 1f, 1f) - min(_e3463, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3460));
                            phi_13614_ = (_e3438 + 1i);
                        }
                    }
                    let _e3474 = local_73;
                    let _e3477 = local_74;
                    phi_13617_ = mix(_e3363, ((_e3474 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3363 * (1f - (_e3477 * 0.083333336f)))), vec3(_e3403));
                    break;
                }
            }
            let _e3485 = phi_13617_;
            phi_13641_ = _e3485;
        }
        let _e3487 = phi_13641_;
        let _e3492 = ((_e3035 * _e3361.x) + vec3(_e3361.y));
        let _e3494 = ((vec3<f32>(1f, 1f, 1f) - _e3492) * _e3033);
        let _e3499 = (_e3122 + (((_e3494 * _e3359) + (_e3492 * _e3487)) * _e2015));
        switch bitcast<i32>(0u) {
            default: {
                let _e3503 = global_6.member_35[0u];
                local_94 = _e3503;
                if (_e3503 < 0.5f) {
                    phi_13766_ = 1f;
                    phi_13756_ = vec3<f32>(0f, 1f, 0f);
                    phi_13747_ = vec3<f32>(0f, 0f, 0f);
                    phi_13738_ = 1f;
                    phi_13730_ = vec3<f32>(0f, 0f, 0f);
                    phi_13723_ = vec3<f32>(0f, 0f, 0f);
                    phi_13716_ = vec2<f32>(0f, 0f);
                    phi_13715_ = false;
                    break;
                }
                let _e3505 = i32(_e3503);
                let _e3508 = global_6.member_35[1u];
                let _e3509 = i32(_e3508);
                let _e3510 = (_e3505 * _e3509);
                let _e3513 = global_6.member_35[3u];
                let _e3515 = i32((_e3513 + 0.5f));
                let _e3516 = global_9;
                let _e3522 = global_6.member_35[2u];
                let _e3526 = f32((1i << bitcast<u32>(i32(_e3522))));
                let _e3528 = (vec2<f32>(vec2<i32>(_e3516.xy)) / vec2(_e3526));
                let _e3530 = vec2<i32>(floor(_e3528));
                let _e3532 = (_e3528 - vec2<f32>(_e3530));
                let _e3533 = length(_e1215);
                let _e3536 = fwidth(_e3533);
                phi_13690_ = vec3<f32>(0f, 0f, 0f);
                phi_13685_ = vec3<f32>(0f, 0f, 0f);
                phi_13683_ = vec2<f32>(0f, 0f);
                phi_13681_ = 0f;
                phi_13678_ = vec3<f32>(0f, 0f, 0f);
                phi_13676_ = vec3<f32>(0f, 0f, 0f);
                phi_13675_ = 0f;
                phi_13674_ = 0f;
                phi_13673_ = 0i;
                loop {
                    let _e3541 = phi_13690_;
                    let _e3543 = phi_13685_;
                    let _e3545 = phi_13683_;
                    let _e3547 = phi_13681_;
                    let _e3549 = phi_13678_;
                    let _e3551 = phi_13676_;
                    let _e3553 = phi_13675_;
                    let _e3555 = phi_13674_;
                    let _e3557 = phi_13673_;
                    local_75 = _e3555;
                    local_76 = _e3555;
                    local_77 = _e3553;
                    local_78 = _e3551;
                    local_79 = _e3551;
                    local_80 = _e3551;
                    local_81 = _e3555;
                    local_82 = _e3555;
                    local_83 = _e3555;
                    local_84 = _e3549;
                    local_85 = _e3547;
                    local_86 = _e3555;
                    local_87 = _e3545;
                    local_88 = _e3543;
                    local_89 = _e3545;
                    local_90 = _e3541;
                    local_91 = _e3555;
                    local_92 = _e3555;
                    local_93 = _e3545;
                    if (_e3557 < 4i) {
                        let _e3562 = vec2<i32>((_e3557 & 1i), (_e3557 >> bitcast<u32>(1i)));
                        let _e3567 = min((_e3530 + _e3562), vec2<i32>((_e3505 - 1i), (_e3509 - 1i)));
                        let _e3571 = ((_e3567.y * _e3505) + _e3567.x);
                        let _e3574 = global_11.member[_e3571];
                        if (abs((bitcast<f32>((_e3574 & 4294967040u)) - _e3533)) > (((0.01f * _e3533) + 0.01f) + ((1.5f * _e3536) * _e3526))) {
                            phi_14753_ = _e3541;
                            phi_14751_ = _e3543;
                            phi_14749_ = _e3545;
                            phi_14746_ = _e3547;
                            phi_14743_ = _e3549;
                            phi_14739_ = _e3551;
                            phi_14734_ = _e3553;
                            phi_14729_ = _e3555;
                            continue;
                        }
                        let _e3582 = mix((vec2<f32>(1f, 1f) - _e3532), _e3532, vec2<f32>(_e3562));
                        let _e3586 = max((_e3582.x * _e3582.y), 0.01f);
                        phi_14742_ = _e3551;
                        if ((_e3515 & 1i) != 0i) {
                            let _e3597 = global_11.member[(_e3510 + _e3571)];
                            let _e3598 = unpack2x16snorm(_e3597);
                            let _e3604 = ((1f - abs(_e3598.x)) - abs(_e3598.y));
                            let _e3605 = vec3<f32>(_e3598.x, _e3598.y, _e3604);
                            phi_13695_ = _e3605;
                            if (_e3604 < 0f) {
                                let _e3615 = ((vec2<f32>(1f, 1f) - abs(_e3605.yx)) * vec2<f32>(select(-1f, 1f, (_e3598.x >= 0f)), select(-1f, 1f, (_e3598.y >= 0f))));
                                let _e3620 = vec3<f32>(_e3615.x, _e3605.y, _e3605.z);
                                phi_13695_ = vec3<f32>(_e3620.x, _e3615.y, _e3620.z);
                            }
                            let _e3627 = phi_13695_;
                            phi_14742_ = (_e3551 + (normalize(_e3627) * _e3586));
                        }
                        let _e3632 = phi_14742_;
                        phi_14748_ = _e3547;
                        phi_14745_ = _e3549;
                        if ((_e3515 & 2i) != 0i) {
                            let _e3639 = global_11.member[((2i * _e3510) + _e3571)];
                            let _e3664 = global_11.member[((3i * _e3510) + _e3571)];
                            phi_14748_ = (_e3547 + (_e3586 * bitcast<f32>(_e3664)));
                            phi_14745_ = (_e3549 + ((vec3<f32>(f32((_e3639 & 511u)), f32(((_e3639 >> bitcast<u32>(9i)) & 511u)), f32(((_e3639 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3639 >> bitcast<u32>(27i))) - 24i)))) * _e3586));
                        }
                        let _e3669 = phi_14748_;
                        let _e3671 = phi_14745_;
                        phi_14754_ = _e3541;
                        phi_14752_ = _e3543;
                        phi_14750_ = _e3545;
                        if ((_e3515 & 4i) != 0i) {
                            let _e3678 = global_11.member[((5i * _e3510) + _e3571)];
                            let _e3679 = unpack2x16float(_e3678);
                            let _e3686 = global_11.member[((4i * _e3510) + _e3571)];
                            let _e3713 = global_11.member[((6i * _e3510) + _e3571)];
                            phi_14754_ = (_e3541 + ((vec3<f32>(f32((_e3713 & 511u)), f32(((_e3713 >> bitcast<u32>(9i)) & 511u)), f32(((_e3713 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3713 >> bitcast<u32>(27i))) - 24i)))) * (_e3586 * _e3679.y)));
                            phi_14752_ = (_e3543 + ((vec3<f32>(f32((_e3686 & 511u)), f32(((_e3686 >> bitcast<u32>(9i)) & 511u)), f32(((_e3686 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3686 >> bitcast<u32>(27i))) - 24i)))) * (_e3586 * _e3679.x)));
                            phi_14750_ = (_e3545 + (_e3679 * _e3586));
                        }
                        let _e3737 = phi_14754_;
                        let _e3739 = phi_14752_;
                        let _e3741 = phi_14750_;
                        phi_14753_ = _e3737;
                        phi_14751_ = _e3739;
                        phi_14749_ = _e3741;
                        phi_14746_ = _e3669;
                        phi_14743_ = _e3671;
                        phi_14739_ = _e3632;
                        phi_14734_ = (_e3553 + (_e3586 * f32((_e3574 & 255u))));
                        phi_14729_ = (_e3555 + _e3586);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3743 = phi_14753_;
                        let _e3745 = phi_14751_;
                        let _e3747 = phi_14749_;
                        let _e3749 = phi_14746_;
                        let _e3751 = phi_14743_;
                        let _e3753 = phi_14739_;
                        let _e3755 = phi_14734_;
                        let _e3757 = phi_14729_;
                        phi_13690_ = _e3743;
                        phi_13685_ = _e3745;
                        phi_13683_ = _e3747;
                        phi_13681_ = _e3749;
                        phi_13678_ = _e3751;
                        phi_13676_ = _e3753;
                        phi_13675_ = _e3755;
                        phi_13674_ = _e3757;
                        phi_13673_ = (_e3557 + 1i);
                    }
                }
                let _e3760 = local_75;
                if (_e3760 < 0.0001f) {
                    phi_13766_ = 1f;
                    phi_13756_ = vec3<f32>(0f, 1f, 0f);
                    phi_13747_ = vec3<f32>(0f, 0f, 0f);
                    phi_13738_ = 1f;
                    phi_13730_ = vec3<f32>(0f, 0f, 0f);
                    phi_13723_ = vec3<f32>(0f, 0f, 0f);
                    phi_13716_ = vec2<f32>(0f, 0f);
                    phi_13715_ = false;
                    break;
                }
                let _e3763 = local_76;
                let _e3766 = local_77;
                let _e3769 = local_78;
                let _e3771 = local_79;
                phi_13765_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e3769, _e3771) > 0.00000001f) {
                    let _e3775 = local_80;
                    phi_13765_ = normalize(_e3775);
                }
                let _e3778 = phi_13765_;
                let _e3780 = local_81;
                let _e3782 = local_82;
                let _e3784 = local_83;
                let _e3787 = local_84;
                let _e3790 = local_85;
                let _e3792 = local_86;
                let _e3795 = local_87;
                if (_e3795.x > 0.00001f) {
                    let _e3800 = local_88;
                    phi_13686_ = (_e3800 / vec3(_e3795.x));
                } else {
                    phi_13686_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3803 = phi_13686_;
                let _e3805 = local_89;
                if (_e3805.y > 0.00001f) {
                    let _e3810 = local_90;
                    phi_13691_ = (_e3810 / vec3(_e3805.y));
                } else {
                    phi_13691_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3813 = phi_13691_;
                let _e3815 = local_91;
                let _e3817 = local_92;
                let _e3820 = local_93;
                phi_13766_ = (_e3766 / (255f * _e3763));
                phi_13756_ = _e3778;
                phi_13747_ = (_e3787 / vec3<f32>(_e3780, _e3782, _e3784));
                phi_13738_ = (_e3790 / _e3792);
                phi_13730_ = _e3803;
                phi_13723_ = _e3813;
                phi_13716_ = (_e3820 / vec2<f32>(_e3815, _e3817));
                phi_13715_ = true;
                break;
            }
        }
        let _e3823 = phi_13766_;
        let _e3825 = phi_13756_;
        let _e3827 = phi_13747_;
        let _e3829 = phi_13738_;
        let _e3831 = phi_13730_;
        let _e3833 = phi_13723_;
        let _e3835 = phi_13716_;
        let _e3837 = phi_13715_;
        phi_14152_ = _e3499;
        if _e3837 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3839 = (_e1179 <= 0f);
                    phi_11000_ = _e3839;
                    if !(_e3839) {
                        phi_11000_ = (dot(_e1177, _e1177) < 0.000001f);
                    }
                    let _e3844 = phi_11000_;
                    phi_11007_ = _e3844;
                    if !(_e3844) {
                        let _e3848 = global_6.member_35[3u];
                        phi_11007_ = ((i32((_e3848 + 0.5f)) & 4i) == 0i);
                    }
                    let _e3854 = phi_11007_;
                    if _e3854 {
                        phi_13897_ = _e3831;
                        phi_13896_ = _e3835;
                        break;
                    }
                    let _e3856 = local_94;
                    let _e3857 = i32(_e3856);
                    let _e3860 = global_6.member_35[1u];
                    let _e3861 = i32(_e3860);
                    let _e3862 = (_e3857 * _e3861);
                    let _e3863 = global_9;
                    let _e3869 = global_6.member_35[2u];
                    let _e3888 = clamp(vec2<i32>(floor((((vec2<f32>(vec2<i32>(_e3863.xy)) / vec2(f32((1i << bitcast<u32>(i32(_e3869)))))) + (vec2<f32>(_e1177.x, -(_e1177.y)) * 10f)) + vec2<f32>(0.5f, 0.5f)))), vec2<i32>(0i, 0i), vec2<i32>((_e3857 - 1i), (_e3861 - 1i)));
                    let _e3892 = ((_e3888.y * _e3857) + _e3888.x);
                    let _e3893 = length(_e1215);
                    let _e3898 = global_11.member[_e3892];
                    if (abs((bitcast<f32>((_e3898 & 4294967040u)) - _e3893)) > ((0.03f * _e3893) + 0.05f)) {
                        phi_13897_ = _e3831;
                        phi_13896_ = _e3835;
                        break;
                    }
                    let _e3908 = global_11.member[((5i * _e3862) + _e3892)];
                    if (unpack2x16float(_e3908).x <= 0.01f) {
                        phi_13897_ = _e3831;
                        phi_13896_ = _e3835;
                        break;
                    }
                    let _e3916 = global_11.member[((4i * _e3862) + _e3892)];
                    phi_13897_ = (vec3<f32>(f32((_e3916 & 511u)), f32(((_e3916 >> bitcast<u32>(9i)) & 511u)), f32(((_e3916 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3916 >> bitcast<u32>(27i))) - 24i))));
                    phi_13896_ = vec2<f32>(unpack2x16float(_e3908).x, _e3835.y);
                    break;
                }
            }
            let _e3939 = phi_13897_;
            let _e3941 = phi_13896_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3945 = global_6.member_35[3u];
                    let _e3947 = i32((_e3945 + 0.5f));
                    let _e3949 = ((_e3947 & 1i) != 0i);
                    local_95 = _e3949;
                    local_96 = _e3947;
                    if _e3949 {
                        phi_13900_ = max(vec3(_e3823), (((((((_e3033 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3823) + ((_e3033 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3823) + ((_e3033 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3823));
                    } else {
                        phi_13900_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e3964 = phi_13900_;
                    let _e3965 = (_e3359 * _e3964);
                    if ((_e3947 & 2i) == 0i) {
                        phi_13901_ = _e3965;
                        break;
                    }
                    let _e3972 = global_6.member_36[1u];
                    phi_13901_ = mix(_e3965, (_e3827 + (_e3965 * _e3829)), vec3(_e3972));
                    break;
                }
            }
            let _e3976 = phi_13901_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3981 = local_95;
                    phi_13960_ = _e3487;
                    if _e3981 {
                        let _e3984 = sqrt(clamp((1f - _e3823), 0f, 1f));
                        phi_13960_ = (_e3487 * smoothstep(((_e3984 - 0.2f) - _e3026), _e3984, dot(_e3825, reflect(-(_e1216), _e3053))));
                    }
                    let _e3991 = phi_13960_;
                    let _e3993 = local_96;
                    if ((_e3993 & 4i) == 0i) {
                        phi_13961_ = _e3991;
                        break;
                    }
                    let _e3998 = global_6.member_36[3u];
                    let _e3999 = max(_e3998, 0.01f);
                    let _e4002 = clamp((_e3026 / (0.5f * _e3999)), 0f, 1f);
                    let _e4014 = global_6.member_36[2u];
                    phi_13961_ = mix(_e3991, mix(_e3939, _e3833, vec3(_e4002)), vec3(clamp(((mix(_e3941.x, _e3941.y, _e4002) * (1f - smoothstep((0.6f * _e3999), _e3999, _e3026))) * _e4014), 0f, 1f)));
                    break;
                }
            }
            let _e4020 = phi_13961_;
            phi_14152_ = (_e3499 + (((_e3494 * (_e3976 - _e3359)) + (_e3492 * (_e4020 - _e3487))) * _e2015));
        }
        let _e4029 = phi_14152_;
        let _e4032 = global_6.member_13[3u];
        phi_14347_ = _e4029;
        if (_e4032 > 0.5f) {
            let _e4035 = global_6.member_11;
            let _e4040 = global_6.member_11[3u];
            let _e4042 = global_9;
            let _e4043 = _e4042.xy;
            let _e4045 = global_6.member_12;
            let _e4050 = global_6.member_13;
            let _e4053 = clamp(floor((_e4043 * _e4045.xy)), vec2<f32>(0f, 0f), (_e4050.xy - vec2<f32>(1f, 1f)));
            let _e4058 = global_6.member_12[2u];
            let _e4062 = global_6.member_12[3u];
            let _e4067 = global_6.member_13[2u];
            let _e4072 = global_6.member_13[1u];
            let _e4078 = global_6.member_13[0u];
            let _e4082 = u32(((((clamp(floor(((log2(max((dot(_e4035.xyz, _e1214) + _e4040), 0.000001f)) * _e4058) + _e4062)), 0f, (_e4067 - 1f)) * _e4072) + _e4053.y) * _e4078) + _e4053.x));
            let _e4089 = global_22.member[(_e4082 >> bitcast<u32>(2i))][(_e4082 & 3u)];
            let _e4090 = (_e4089 & 65535u);
            phi_14151_ = _e4029;
            phi_13996_ = _e4090;
            loop {
                let _e4094 = phi_14151_;
                let _e4096 = phi_13996_;
                local_116 = _e4094;
                if (_e4096 < (_e4090 + (_e4089 >> bitcast<u32>(16i)))) {
                    let _e4099 = (_e4096 / 3u);
                    let _e4106 = global_23.member[(_e4099 >> bitcast<u32>(2i))][(_e4099 & 3u)];
                    let _e4112 = ((_e4106 >> bitcast<u32>(((_e4096 - (_e4099 * 3u)) * 10u))) & 1023u);
                    let _e4115 = global_19.member[_e4112];
                    let _e4117 = (_e4115.xyz - _e1214);
                    let _e4118 = dot(_e4117, _e4117);
                    let _e4120 = (_e4118 * _e4115.w);
                    let _e4123 = clamp((1f - (_e4120 * _e4120)), 0f, 1f);
                    let _e4126 = (_e4117 * inverseSqrt(max(_e4118, 0.00000001f)));
                    let _e4129 = global_20.member[_e4112];
                    let _e4132 = global_21.member[_e4112];
                    let _e4140 = clamp(((dot(-(_e4126), _e4132.xyz) * _e4129.w) + _e4132.w), 0f, 1f);
                    let _e4147 = (_e4129.xyz * ((((_e4123 * _e4123) * _e4140) * _e4140) / max(_e4118, 0.0001f)));
                    phi_14149_ = _e4147;
                    if _e1224 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4151 = global_6.member_21[2u];
                                let _e4152 = u32(_e4151);
                                if (_e4112 < _e4152) {
                                    let _e4156 = global_6.member_26[_e4112];
                                    let _e4159 = global_6.member_15[_e4112];
                                    let _e4168 = (_e4156.z * max((_e4159 * vec4<f32>(_e1214.x, _e1214.y, _e1214.z, 1f)).w, 0f));
                                    let _e4171 = global_6.member_25[0u];
                                    let _e4177 = global_6.member_25[1u];
                                    let _e4180 = ((_e1214 + (_e1221 * (_e4168 * _e4171))) + (_e4126 * (_e4168 * _e4177)));
                                    let _e4185 = (_e4159 * vec4<f32>(_e4180.x, _e4180.y, _e4180.z, 1f));
                                    if (_e4185.w <= 0f) {
                                        phi_14033_ = 1f;
                                        break;
                                    }
                                    let _e4190 = (_e4185.xyz / vec3(_e4185.w));
                                    let _e4192 = (_e4190.x < 0f);
                                    phi_11555_ = _e4192;
                                    if !(_e4192) {
                                        phi_11555_ = (_e4190.x > 1f);
                                    }
                                    let _e4196 = phi_11555_;
                                    phi_11562_ = _e4196;
                                    if !(_e4196) {
                                        phi_11562_ = (_e4190.y < 0f);
                                    }
                                    let _e4201 = phi_11562_;
                                    phi_11569_ = _e4201;
                                    if !(_e4201) {
                                        phi_11569_ = (_e4190.y > 1f);
                                    }
                                    let _e4206 = phi_11569_;
                                    phi_11576_ = _e4206;
                                    if !(_e4206) {
                                        phi_11576_ = (_e4190.z > 1f);
                                    }
                                    let _e4211 = phi_11576_;
                                    if _e4211 {
                                        phi_14033_ = 1f;
                                        break;
                                    }
                                    let _e4214 = _e4156.xy;
                                    let _e4216 = global_6.member_23;
                                    let _e4217 = _e4216.zw;
                                    let _e4220 = global_6.member_25[3u];
                                    let _e4222 = (_e4214 + (_e4190.xy * _e4217));
                                    let _e4224 = global_6.member_22;
                                    let _e4225 = _e4224.xy;
                                    let _e4226 = (_e4225 * 0.5f);
                                    let _e4227 = (_e4214 + _e4226);
                                    let _e4229 = ((_e4214 + _e4217) - _e4226);
                                    let _e4234 = vec4<f32>(_e4227.x, _e4227.y, _e4229.x, _e4229.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4238 = global_6.member_25[2u];
                                            let _e4239 = i32(_e4238);
                                            if (_e4239 > 0i) {
                                                let _e4244 = global_6.member_10[3u];
                                                let _e4252 = (fract((52.982918f * fract(dot((_e4043 + vec2((5.588238f * _e4244))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_14032_ = vec2<f32>(cos(_e4252), sin(_e4252));
                                                phi_14030_ = 0f;
                                                phi_14029_ = 0f;
                                                phi_14028_ = 0i;
                                                loop {
                                                    let _e4259 = phi_14032_;
                                                    let _e4261 = phi_14030_;
                                                    let _e4263 = phi_14029_;
                                                    let _e4265 = phi_14028_;
                                                    local_97 = _e4263;
                                                    local_98 = _e4261;
                                                    if (_e4265 < _e4239) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4269 = ((f32(_e4265) + 0.5f) * (1f / f32(_e4239)));
                                                        let _e4273 = (1f - (0.5f * _e4269));
                                                        let _e4278 = clamp((_e4222 + ((_e4259 * sqrt(_e4269)) * (_e4225 * _e4220))), _e4234.xy, _e4234.zw);
                                                        let _e4283 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4278.x, _e4278.y, _e4190.z).xy, _e4190.z);
                                                        phi_14032_ = vec2<f32>(((_e4259.x * -0.7373688f) - (_e4259.y * 0.6754903f)), ((_e4259.x * 0.6754903f) + (_e4259.y * -0.7373688f)));
                                                        phi_14030_ = (_e4261 + _e4273);
                                                        phi_14029_ = (_e4263 + (_e4273 * _e4283));
                                                        phi_14028_ = (_e4265 + 1i);
                                                    }
                                                }
                                                let _e4298 = local_97;
                                                let _e4300 = local_98;
                                                phi_14031_ = (_e4298 / _e4300);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4305 = global_6.member_22[2u];
                                                    let _e4306 = i32(_e4305);
                                                    if (_e4306 <= 0i) {
                                                        let _e4310 = clamp(_e4222, _e4234.xy, _e4234.zw);
                                                        let _e4315 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4310.x, _e4310.y, _e4190.z).xy, _e4190.z);
                                                        phi_14027_ = _e4315;
                                                        break;
                                                    }
                                                    let _e4317 = ((_e4222 / _e4225) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4318 = floor(_e4317);
                                                    let _e4319 = (_e4317 - _e4318);
                                                    let _e4321 = (_e4306 == 1i);
                                                    if _e4321 {
                                                        let _e4322 = (_e4319 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e4322);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e4322);
                                                        let _e4328 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e4319) / _e4328) - vec2<f32>(1f, 1f));
                                                        let _e4332 = local_2[1i];
                                                        local_3[1i] = ((_e4319 / _e4332) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4336 = (_e4319 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e4336);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e4336);
                                                        let _e4344 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e4319 * 2f)) / _e4344) - vec2<f32>(2f, 2f));
                                                        let _e4349 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e4319) / _e4349);
                                                        let _e4352 = local_2[2i];
                                                        local_3[2i] = ((_e4319 / _e4352) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4357 = select(3i, 2i, _e4321);
                                                    phi_14020_ = 0f;
                                                    phi_14017_ = 0i;
                                                    loop {
                                                        let _e4359 = phi_14020_;
                                                        let _e4361 = phi_14017_;
                                                        local_99 = _e4359;
                                                        if (_e4361 < _e4357) {
                                                            phi_14026_ = _e4359;
                                                            phi_14023_ = 0i;
                                                            loop {
                                                                let _e4364 = phi_14026_;
                                                                let _e4366 = phi_14023_;
                                                                local_114 = _e4364;
                                                                if (_e4366 < _e4357) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4370 = local_3[_e4366][0u];
                                                                    let _e4373 = local_3[_e4361][1u];
                                                                    let _e4379 = clamp((_e4225 * ((_e4318 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4370, _e4373))), _e4234.xy, _e4234.zw);
                                                                    let _e4382 = local_2[_e4366][0u];
                                                                    let _e4385 = local_2[_e4361][1u];
                                                                    let _e4391 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4379.x, _e4379.y, _e4190.z).xy, _e4190.z);
                                                                    phi_14026_ = (_e4364 + ((_e4382 * _e4385) * _e4391));
                                                                    phi_14023_ = (_e4366 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e5144 = local_114;
                                                            phi_14020_ = _e5144;
                                                            phi_14017_ = (_e4361 + 1i);
                                                        }
                                                    }
                                                    let _e4397 = local_99;
                                                    phi_14027_ = (_e4397 * select(0.0069444445f, 0.0625f, _e4321));
                                                    break;
                                                }
                                            }
                                            let _e4400 = phi_14027_;
                                            phi_14031_ = _e4400;
                                            break;
                                        }
                                    }
                                    let _e4402 = phi_14031_;
                                    phi_14033_ = _e4402;
                                    break;
                                }
                                let _e4403 = (_e4112 - _e4152);
                                let _e4406 = global_6.member_21[3u];
                                if (_e4403 >= u32(_e4406)) {
                                    phi_14033_ = 1f;
                                    break;
                                }
                                let _e4411 = global_6.member_27[_e4403];
                                let _e4414 = global_6.member_28[_e4403];
                                let _e4416 = _e4411.xyz;
                                let _e4419 = (_e4411.w * length((_e1214 - _e4416)));
                                let _e4422 = global_6.member_25[0u];
                                let _e4428 = global_6.member_25[1u];
                                let _e4432 = (((_e1214 + (_e1221 * (_e4419 * _e4422))) + (_e4126 * (_e4419 * _e4428))) - _e4416);
                                let _e4433 = abs(_e4432);
                                let _e4436 = (_e4433.x >= _e4433.y);
                                phi_11648_ = _e4436;
                                if _e4436 {
                                    phi_11648_ = (_e4433.x >= _e4433.z);
                                }
                                let _e4440 = phi_11648_;
                                if _e4440 {
                                    phi_13999_ = select(1i, 0i, (_e4432.x > 0f));
                                    phi_13997_ = _e4433.x;
                                } else {
                                    let _e4445 = (_e4433.y >= _e4433.z);
                                    if _e4445 {
                                        phi_14000_ = select(3i, 2i, (_e4432.y > 0f));
                                    } else {
                                        phi_14000_ = select(5i, 4i, (_e4432.z > 0f));
                                    }
                                    let _e4453 = phi_14000_;
                                    phi_13999_ = _e4453;
                                    phi_13997_ = select(_e4433.z, _e4433.y, _e4445);
                                }
                                let _e4456 = phi_13999_;
                                let _e4458 = phi_13997_;
                                if (_e4458 <= 0f) {
                                    phi_14033_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4461 = local_4[_e4456];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4464 = local_5[_e4456];
                                let _e4469 = global_6.member_24[2u];
                                let _e4472 = (vec2<f32>(dot(_e4432, _e4461), dot(_e4432, _e4464)) / vec2((_e4458 * _e4469)));
                                let _e4476 = (_e4414.z + (_e4414.w / _e4458));
                                if (_e4476 > 1f) {
                                    phi_14033_ = 1f;
                                    break;
                                }
                                let _e4491 = global_6.member_24;
                                let _e4492 = _e4491.xy;
                                let _e4494 = (_e4414.xy + (vec2<f32>(f32((_e4456 - (i32(floor((f32(_e4456) / f32(3i)))) * 3i))), f32((_e4456 / 3i))) * _e4492));
                                let _e4504 = global_6.member_25[3u];
                                let _e4506 = (_e4494 + (vec2<f32>((0.5f + (0.5f * _e4472.x)), (0.5f - (0.5f * _e4472.y))) * _e4492));
                                let _e4508 = global_6.member_22;
                                let _e4509 = _e4508.xy;
                                let _e4510 = (_e4509 * 0.5f);
                                let _e4511 = (_e4494 + _e4510);
                                let _e4513 = ((_e4494 + _e4492) - _e4510);
                                let _e4518 = vec4<f32>(_e4511.x, _e4511.y, _e4513.x, _e4513.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4522 = global_6.member_25[2u];
                                        let _e4523 = i32(_e4522);
                                        if (_e4523 > 0i) {
                                            let _e4528 = global_6.member_10[3u];
                                            let _e4536 = (fract((52.982918f * fract(dot((_e4043 + vec2((5.588238f * _e4528))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_14016_ = vec2<f32>(cos(_e4536), sin(_e4536));
                                            phi_14014_ = 0f;
                                            phi_14013_ = 0f;
                                            phi_14012_ = 0i;
                                            loop {
                                                let _e4543 = phi_14016_;
                                                let _e4545 = phi_14014_;
                                                let _e4547 = phi_14013_;
                                                let _e4549 = phi_14012_;
                                                local_100 = _e4547;
                                                local_101 = _e4545;
                                                if (_e4549 < _e4523) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4553 = ((f32(_e4549) + 0.5f) * (1f / f32(_e4523)));
                                                    let _e4557 = (1f - (0.5f * _e4553));
                                                    let _e4562 = clamp((_e4506 + ((_e4543 * sqrt(_e4553)) * (_e4509 * _e4504))), _e4518.xy, _e4518.zw);
                                                    let _e4567 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4562.x, _e4562.y, _e4476).xy, _e4476);
                                                    phi_14016_ = vec2<f32>(((_e4543.x * -0.7373688f) - (_e4543.y * 0.6754903f)), ((_e4543.x * 0.6754903f) + (_e4543.y * -0.7373688f)));
                                                    phi_14014_ = (_e4545 + _e4557);
                                                    phi_14013_ = (_e4547 + (_e4557 * _e4567));
                                                    phi_14012_ = (_e4549 + 1i);
                                                }
                                            }
                                            let _e4582 = local_100;
                                            let _e4584 = local_101;
                                            phi_14015_ = (_e4582 / _e4584);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4589 = global_6.member_22[2u];
                                                let _e4590 = i32(_e4589);
                                                if (_e4590 <= 0i) {
                                                    let _e4594 = clamp(_e4506, _e4518.xy, _e4518.zw);
                                                    let _e4599 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4594.x, _e4594.y, _e4476).xy, _e4476);
                                                    phi_14011_ = _e4599;
                                                    break;
                                                }
                                                let _e4601 = ((_e4506 / _e4509) + vec2<f32>(0.5f, 0.5f));
                                                let _e4602 = floor(_e4601);
                                                let _e4603 = (_e4601 - _e4602);
                                                let _e4605 = (_e4590 == 1i);
                                                if _e4605 {
                                                    let _e4606 = (_e4603 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e4606);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e4606);
                                                    let _e4612 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e4603) / _e4612) - vec2<f32>(1f, 1f));
                                                    let _e4616 = local[1i];
                                                    local_1[1i] = ((_e4603 / _e4616) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4620 = (_e4603 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4620);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4620);
                                                    let _e4628 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e4603 * 2f)) / _e4628) - vec2<f32>(2f, 2f));
                                                    let _e4633 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e4603) / _e4633);
                                                    let _e4636 = local[2i];
                                                    local_1[2i] = ((_e4603 / _e4636) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4641 = select(3i, 2i, _e4605);
                                                phi_14004_ = 0f;
                                                phi_14001_ = 0i;
                                                loop {
                                                    let _e4643 = phi_14004_;
                                                    let _e4645 = phi_14001_;
                                                    local_102 = _e4643;
                                                    if (_e4645 < _e4641) {
                                                        phi_14010_ = _e4643;
                                                        phi_14007_ = 0i;
                                                        loop {
                                                            let _e4648 = phi_14010_;
                                                            let _e4650 = phi_14007_;
                                                            local_115 = _e4648;
                                                            if (_e4650 < _e4641) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4654 = local_1[_e4650][0u];
                                                                let _e4657 = local_1[_e4645][1u];
                                                                let _e4663 = clamp((_e4509 * ((_e4602 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4654, _e4657))), _e4518.xy, _e4518.zw);
                                                                let _e4666 = local[_e4650][0u];
                                                                let _e4669 = local[_e4645][1u];
                                                                let _e4675 = textureSampleCompare(global_8, global_7, vec3<f32>(_e4663.x, _e4663.y, _e4476).xy, _e4476);
                                                                phi_14010_ = (_e4648 + ((_e4666 * _e4669) * _e4675));
                                                                phi_14007_ = (_e4650 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e5163 = local_115;
                                                        phi_14004_ = _e5163;
                                                        phi_14001_ = (_e4645 + 1i);
                                                    }
                                                }
                                                let _e4681 = local_102;
                                                phi_14011_ = (_e4681 * select(0.0069444445f, 0.0625f, _e4605));
                                                break;
                                            }
                                        }
                                        let _e4684 = phi_14011_;
                                        phi_14015_ = _e4684;
                                        break;
                                    }
                                }
                                let _e4686 = phi_14015_;
                                phi_14033_ = _e4686;
                                break;
                            }
                        }
                        let _e4688 = phi_14033_;
                        phi_14149_ = (_e4147 * _e4688);
                    }
                    let _e4691 = phi_14149_;
                    let _e4693 = normalize((_e4126 + _e1216));
                    let _e4695 = clamp(dot(_e1206, _e4126), 0f, 1f);
                    let _e4697 = clamp(dot(_e1206, _e4693), 0f, 1f);
                    let _e4703 = (_e3035 + (_e3072 * pow((1f - clamp(dot(_e1216, _e4693), 0f, 1f)), 5f)));
                    let _e4706 = (((_e4697 * _e4697) * _e3077) + 1f);
                    local_113 = (_e4094 + (((((vec3<f32>(1f, 1f, 1f) - _e4703) * _e3033) + ((_e4703 * ((_e3075 / ((3.1415927f * _e4706) * _e4706)) * (0.5f / max(((_e4695 * _e3087) + (_e3067 * sqrt((((_e4695 * _e4695) * _e3084) + _e3075)))), 0.00001f)))) * 3.1415927f)) * _e4695) * _e4691));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5130 = local_113;
                    phi_14151_ = _e5130;
                    phi_13996_ = (_e4096 + bitcast<u32>(1i));
                }
            }
            let _e5174 = local_116;
            phi_14347_ = _e5174;
        }
        let _e4731 = phi_14347_;
        phi_14348_ = _e3030;
        phi_14343_ = _e4731;
    }
    let _e4733 = phi_14348_;
    let _e4735 = phi_14343_;
    let _e4738 = global_29.member_1[1u];
    let _e4742 = -(length(_e1215));
    let _e4745 = global_6.member_7[3u];
    let _e4751 = global_6.member_9[3u];
    phi_14414_ = (1f - exp((_e4742 * _e4745)));
    if (_e4751 != 0f) {
        let _e4755 = (_e4751 * (_e1214 - _e1213).y);
        if (abs(_e4755) < 0.0001f) {
            phi_14411_ = (1f - (0.5f * _e4755));
        } else {
            phi_14411_ = ((1f - exp(min(-(_e4755), 60f))) / _e4755);
        }
        let _e4766 = phi_14411_;
        let _e4770 = global_6.member_6[1u];
        let _e4773 = global_6.member_6[3u];
        phi_14414_ = (1f - exp(((_e4742 * (_e4745 * exp(min((-(_e4751) * (_e4770 - _e4773)), 30f)))) * _e4766)));
    }
    let _e4784 = phi_14414_;
    let _e4786 = global_6.member_7;
    let _e4789 = mix(mix(_e4735, _e4733, vec3(_e4738)), _e4786.xyz, vec3(_e4784));
    let _e4792 = global_6.member_33[3u];
    phi_14415_ = _e4789;
    if (_e4792 > 0.5f) {
        phi_14415_ = (_e4789 / (vec3<f32>(1f, 1f, 1f) + _e4789));
    }
    let _e4797 = phi_14415_;
    global_31 = vec4<f32>(_e4797.x, _e4797.y, _e4797.z, _e449);
    let _e4802 = global_33;
    let _e4803 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4803.w <= 0f) {
                phi_14551_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_14551_ = (((_e4803.xy / vec2(_e4803.w)) - (_e4802.xy / vec2(_e4802.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4817 = phi_14551_;
    global_32 = _e4817;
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
