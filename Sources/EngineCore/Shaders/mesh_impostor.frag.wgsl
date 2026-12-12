// Generated from mesh_impostor.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: b824d813f70c8c0a
// glsl-fnv1a64: 04fd9354d86b7400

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

struct type_47 {
    member: array<vec4<f32>, 1024>,
}

struct type_51 {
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
@group(2) @binding(11) 
var global_14: texture_2d<f32>;
var<private> global_15: vec3<f32>;
var<private> global_16: vec3<f32>;
var<private> global_17: vec3<f32>;
@group(2) @binding(3) 
var<uniform> global_18: type_47;
var<private> global_19: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_20: type_47;
@group(2) @binding(5) 
var<uniform> global_21: type_47;
@group(2) @binding(6) 
var<uniform> global_22: type_51;
@group(2) @binding(7) 
var<uniform> global_23: type_51;
@group(2) @binding(12) 
var global_24: texture_2d<f32>;
var<private> global_25: vec4<f32>;
var<private> global_26: vec2<f32>;
var<private> global_27: vec4<f32>;
var<private> global_28: vec4<f32>;
@group(2) @binding(9) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
var<private> global_31: bool;
var<private> global_32: vec4<f32>;
@group(2) @binding(10) 
var global_33: texture_2d<f32>;
@group(2) @binding(13) 
var global_34: texture_2d<f32>;
var<private> global_35: vec4<f32>;
var<private> global_36: vec2<f32>;
var<private> global_37: vec4<f32>;
var<private> global_38: vec4<f32>;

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
    var phi_13469_: vec3<f32>;
    var phi_13471_: vec3<f32>;
    var phi_13474_: vec3<f32>;
    var phi_13480_: vec3<f32>;
    var phi_13478_: f32;
    var local_22: vec3<f32>;
    var phi_14472_: vec2<f32>;
    var phi_14397_: f32;
    var phi_13799_: vec3<f32>;
    var phi_13481_: vec3<f32>;
    var phi_14279_: vec4<f32>;
    var phi_13482_: vec3<f32>;
    var phi_13484_: vec2<f32>;
    var phi_13485_: vec3<f32>;
    var phi_13618_: vec3<f32>;
    var phi_13617_: vec3<f32>;
    var phi_13615_: vec3<f32>;
    var phi_13612_: f32;
    var phi_4229_: bool;
    var phi_13728_: vec3<f32>;
    var phi_13619_: i32;
    var phi_6988_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_13621_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_7178_: bool;
    var phi_7185_: bool;
    var phi_7192_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_13638_: vec2<f32>;
    var phi_13636_: f32;
    var phi_13635_: f32;
    var phi_13634_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_13626_: f32;
    var phi_13623_: i32;
    var phi_13632_: f32;
    var phi_13629_: i32;
    var local_33: f32;
    var phi_13633_: f32;
    var phi_13637_: f32;
    var phi_13639_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_13650_: f32;
    var phi_7664_: bool;
    var phi_7671_: bool;
    var phi_7678_: bool;
    var local_38: f32;
    var phi_13668_: vec2<f32>;
    var phi_13666_: f32;
    var phi_13665_: f32;
    var phi_13664_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_13656_: f32;
    var phi_13653_: i32;
    var phi_13662_: f32;
    var phi_13659_: i32;
    var local_41: f32;
    var phi_13663_: f32;
    var phi_13667_: f32;
    var phi_13669_: f32;
    var phi_13695_: f32;
    var phi_13692_: vec3<f32>;
    var phi_13694_: f32;
    var phi_13691_: vec3<f32>;
    var phi_13697_: vec3<f32>;
    var phi_13696_: f32;
    var local_42: f32;
    var local_43: f32;
    var phi_13757_: f32;
    var phi_13756_: f32;
    var phi_13755_: f32;
    var phi_13754_: i32;
    var phi_13764_: f32;
    var phi_13772_: f32;
    var phi_13768_: f32;
    var phi_13763_: f32;
    var phi_13759_: i32;
    var phi_15609_: f32;
    var phi_8167_: bool;
    var phi_8175_: bool;
    var local_44: f32;
    var phi_15613_: f32;
    var phi_15621_: f32;
    var phi_15620_: f32;
    var phi_15618_: f32;
    var phi_15610_: f32;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_13758_: f32;
    var phi_13777_: f32;
    var phi_14592_: f32;
    var phi_14591_: f32;
    var phi_14539_: vec3<f32>;
    var phi_14225_: f32;
    var phi_14333_: f32;
    var phi_14694_: f32;
    var phi_14548_: f32;
    var phi_14530_: f32;
    var phi_14576_: vec3<f32>;
    var phi_14575_: vec3<f32>;
    var phi_14580_: f32;
    var phi_14579_: f32;
    var phi_14708_: vec3<f32>;
    var phi_14612_: vec3<f32>;
    var phi_14611_: i32;
    var local_49: vec3<f32>;
    var phi_14615_: i32;
    var phi_14616_: i32;
    var phi_14622_: i32;
    var phi_14623_: i32;
    var phi_14666_: vec3<f32>;
    var phi_14654_: vec2<f32>;
    var phi_14630_: vec3<f32>;
    var phi_4780_: bool;
    var phi_14650_: f32;
    var phi_14649_: vec3<f32>;
    var phi_14648_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_14651_: vec3<f32>;
    var phi_14675_: vec3<f32>;
    var phi_14728_: vec3<f32>;
    var phi_14723_: vec3<f32>;
    var phi_14721_: vec2<f32>;
    var phi_14719_: f32;
    var phi_14716_: vec3<f32>;
    var phi_14714_: vec3<f32>;
    var phi_14713_: f32;
    var phi_14712_: f32;
    var phi_14711_: i32;
    var phi_14733_: vec3<f32>;
    var phi_15635_: vec3<f32>;
    var phi_15641_: f32;
    var phi_15638_: vec3<f32>;
    var phi_15647_: vec3<f32>;
    var phi_15645_: vec3<f32>;
    var phi_15643_: vec2<f32>;
    var phi_15646_: vec3<f32>;
    var phi_15644_: vec3<f32>;
    var phi_15642_: vec2<f32>;
    var phi_15639_: f32;
    var phi_15636_: vec3<f32>;
    var phi_15632_: vec3<f32>;
    var phi_15627_: f32;
    var phi_15622_: f32;
    var local_52: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: vec3<f32>;
    var local_56: vec3<f32>;
    var local_57: vec3<f32>;
    var phi_14803_: vec3<f32>;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: vec3<f32>;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec2<f32>;
    var local_65: vec3<f32>;
    var phi_14724_: vec3<f32>;
    var local_66: vec2<f32>;
    var local_67: vec3<f32>;
    var phi_14729_: vec3<f32>;
    var local_68: f32;
    var local_69: f32;
    var local_70: vec2<f32>;
    var phi_14804_: f32;
    var phi_14794_: vec3<f32>;
    var phi_14785_: vec3<f32>;
    var phi_14776_: f32;
    var phi_14768_: vec3<f32>;
    var phi_14761_: vec3<f32>;
    var phi_14754_: vec2<f32>;
    var phi_14753_: bool;
    var phi_14814_: vec3<f32>;
    var phi_14815_: vec3<f32>;
    var local_71: bool;
    var phi_14854_: vec3<f32>;
    var local_72: i32;
    var phi_14855_: vec3<f32>;
    var phi_15034_: vec3<f32>;
    var phi_15033_: vec3<f32>;
    var phi_14884_: u32;
    var phi_11935_: bool;
    var phi_11942_: bool;
    var phi_11949_: bool;
    var phi_11956_: bool;
    var phi_14920_: vec2<f32>;
    var phi_14918_: f32;
    var phi_14917_: f32;
    var phi_14916_: i32;
    var local_73: f32;
    var local_74: f32;
    var phi_14908_: f32;
    var phi_14905_: i32;
    var phi_14914_: f32;
    var phi_14911_: i32;
    var local_75: f32;
    var phi_14915_: f32;
    var phi_14919_: f32;
    var phi_12028_: bool;
    var phi_14888_: i32;
    var phi_14887_: i32;
    var phi_14885_: f32;
    var phi_14904_: vec2<f32>;
    var phi_14902_: f32;
    var phi_14901_: f32;
    var phi_14900_: i32;
    var local_76: f32;
    var local_77: f32;
    var phi_14892_: f32;
    var phi_14889_: i32;
    var phi_14898_: f32;
    var phi_14895_: i32;
    var local_78: f32;
    var phi_14899_: f32;
    var phi_14903_: f32;
    var phi_14921_: f32;
    var phi_15031_: vec3<f32>;
    var phi_15229_: vec3<f32>;
    var phi_15077_: vec3<f32>;
    var phi_15076_: i32;
    var local_79: vec3<f32>;
    var phi_15078_: vec3<f32>;
    var phi_15093_: f32;
    var phi_15090_: vec3<f32>;
    var phi_15087_: f32;
    var phi_15086_: f32;
    var phi_15085_: i32;
    var phi_15669_: f32;
    var phi_15666_: vec3<f32>;
    var phi_15667_: f32;
    var phi_15664_: vec3<f32>;
    var phi_15655_: f32;
    var phi_15650_: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: f32;
    var local_84: f32;
    var local_85: f32;
    var local_86: vec3<f32>;
    var local_87: f32;
    var local_88: f32;
    var phi_15178_: f32;
    var phi_15159_: vec3<f32>;
    var phi_15150_: f32;
    var phi_15127_: bool;
    var phi_15198_: vec3<f32>;
    var phi_15199_: vec3<f32>;
    var phi_15227_: vec3<f32>;
    var phi_15228_: vec3<f32>;
    var phi_15224_: u32;
    var phi_9289_: bool;
    var phi_9296_: bool;
    var phi_9303_: bool;
    var phi_9310_: bool;
    var phi_15484_: vec2<f32>;
    var phi_15482_: f32;
    var phi_15481_: f32;
    var phi_15480_: i32;
    var local_89: f32;
    var local_90: f32;
    var phi_15472_: f32;
    var phi_15469_: i32;
    var phi_15478_: f32;
    var phi_15475_: i32;
    var local_91: f32;
    var phi_15479_: f32;
    var phi_15483_: f32;
    var phi_9382_: bool;
    var phi_15452_: i32;
    var phi_15451_: i32;
    var phi_15449_: f32;
    var phi_15468_: vec2<f32>;
    var phi_15466_: f32;
    var phi_15465_: f32;
    var phi_15464_: i32;
    var local_92: f32;
    var local_93: f32;
    var phi_15456_: f32;
    var phi_15453_: i32;
    var phi_15462_: f32;
    var phi_15459_: i32;
    var local_94: f32;
    var phi_15463_: f32;
    var phi_15467_: f32;
    var phi_15485_: f32;
    var phi_15564_: vec3<f32>;
    var phi_15226_: vec3<f32>;
    var phi_15225_: vec3<f32>;
    var phi_15290_: f32;
    var phi_15293_: f32;
    var phi_15294_: vec3<f32>;
    var phi_15448_: vec2<f32>;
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

    let _e277 = global_25[3u];
    let _e278 = global_11;
    let _e279 = global_15;
    let _e281 = global_16;
    let _e283 = global_17;
    let _e286 = normalize(vec3<f32>(dot(_e278, _e279), dot(_e278, _e281), dot(_e278, _e283)));
    let _e287 = global_26;
    let _e288 = global_27;
    let _e289 = _e288.xy;
    let _e290 = _e288.zw;
    let _e292 = global_28[0u];
    let _e294 = floor((_e292 + 0.5f));
    let _e296 = floor((_e294 / _e277));
    let _e299 = vec2<f32>((_e294 - (_e277 * _e296)), _e296);
    let _e300 = clamp(_e287, vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e306 = vec2(_e277);
    let _e308 = textureSample(global_14, global_7, ((_e299 + vec2<f32>(_e300.x, (1f - _e300.y))) / _e306));
    let _e313 = global_28[1u];
    let _e315 = floor((_e313 + 0.5f));
    let _e317 = floor((_e315 / _e277));
    let _e320 = vec2<f32>((_e315 - (_e277 * _e317)), _e317);
    let _e321 = clamp(_e289, vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e328 = textureSample(global_14, global_7, ((_e320 + vec2<f32>(_e321.x, (1f - _e321.y))) / _e306));
    let _e333 = global_28[2u];
    let _e335 = floor((_e333 + 0.5f));
    let _e337 = floor((_e335 / _e277));
    let _e340 = vec2<f32>((_e335 - (_e277 * _e337)), _e337);
    let _e341 = clamp(_e290, vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e348 = textureSample(global_14, global_7, ((_e340 + vec2<f32>(_e341.x, (1f - _e341.y))) / _e306));
    let _e352 = global_13;
    let _e354 = vec2((_e277 - 1f));
    let _e357 = (((_e299 / _e354) * 2f) - vec2<f32>(1f, 1f));
    let _e361 = ((_e357.x + _e357.y) * 0.5f);
    let _e363 = ((_e357.x - _e357.y) * 0.5f);
    let _e369 = normalize(vec3<f32>(_e361, ((1f - abs(_e361)) - abs(_e363)), _e363));
    if (_e369.y > 0.999f) {
        phi_13469_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_13469_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e369));
    }
    let _e375 = phi_13469_;
    let _e390 = (((_e320 / _e354) * 2f) - vec2<f32>(1f, 1f));
    let _e394 = ((_e390.x + _e390.y) * 0.5f);
    let _e396 = ((_e390.x - _e390.y) * 0.5f);
    let _e402 = normalize(vec3<f32>(_e394, ((1f - abs(_e394)) - abs(_e396)), _e396));
    if (_e402.y > 0.999f) {
        phi_13471_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_13471_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e402));
    }
    let _e408 = phi_13471_;
    let _e423 = (((_e340 / _e354) * 2f) - vec2<f32>(1f, 1f));
    let _e427 = ((_e423.x + _e423.y) * 0.5f);
    let _e429 = ((_e423.x - _e423.y) * 0.5f);
    let _e435 = normalize(vec3<f32>(_e427, ((1f - abs(_e427)) - abs(_e429)), _e429));
    if (_e435.y > 0.999f) {
        phi_13474_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_13474_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e435));
    }
    let _e441 = phi_13474_;
    let _e454 = clamp((_e287 + ((vec2<f32>(dot(_e286, _e375), dot(_e286, cross(_e369, _e375))) * ((((_e308.w * 2f) - 1f) - dot(_e352, _e369)) / max(dot(_e286, _e369), 0.25f))) * 0.5f)), vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e460 = ((_e299 + vec2<f32>(_e454.x, (1f - _e454.y))) / _e306);
    let _e461 = clamp((_e289 + ((vec2<f32>(dot(_e286, _e408), dot(_e286, cross(_e402, _e408))) * ((((_e328.w * 2f) - 1f) - dot(_e352, _e402)) / max(dot(_e286, _e402), 0.25f))) * 0.5f)), vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e467 = ((_e320 + vec2<f32>(_e461.x, (1f - _e461.y))) / _e306);
    let _e468 = clamp((_e290 + ((vec2<f32>(dot(_e286, _e441), dot(_e286, cross(_e435, _e441))) * ((((_e348.w * 2f) - 1f) - dot(_e352, _e435)) / max(dot(_e286, _e435), 0.25f))) * 0.5f)), vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e474 = ((_e340 + vec2<f32>(_e468.x, (1f - _e468.y))) / _e306);
    let _e475 = textureSample(global_29, global_7, _e460);
    let _e477 = global_25[0u];
    let _e479 = textureSample(global_29, global_7, _e467);
    let _e481 = global_25[1u];
    let _e484 = textureSample(global_29, global_7, _e474);
    let _e486 = global_25[2u];
    let _e488 = (((_e475 * _e477) + (_e479 * _e481)) + (_e484 * _e486));
    let _e489 = global_30;
    let _e490 = _e489.xyz;
    let _e492 = global_10.member;
    let _e495 = _e488.xyz;
    let _e496 = ((_e490 * _e492.xyz) * _e495);
    let _e499 = global_10.member[3u];
    let _e504 = global_10.member_6[0u];
    if ((_e499 * _e488.w) < _e504) {
        discard;
    }
    let _e507 = global_30[3u];
    let _e510 = global_10.member_1[0u];
    phi_13480_ = _e496;
    if (_e510 > 0.5f) {
        let _e512 = global_19;
        let _e515 = floor((_e512.xz * vec2<f32>(0.5f, 0.5f)));
        let _e519 = abs((_e515.x + _e515.y));
        phi_13480_ = (_e496 * select(0.75f, 1f, ((_e519 - (floor((_e519 / 2f)) * 2f)) < 0.5f)));
    }
    let _e528 = phi_13480_;
    let _e531 = global_10.member_3[3u];
    phi_14472_ = vec2<f32>(0f, 0f);
    phi_14397_ = 0f;
    phi_13799_ = _e528;
    if (_e531 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e536 = global_10.member_2[3u];
                let _e538 = vec4<f32>(_e536, _e531, 0f, 0f).xyy;
                let _e540 = floor((_e538 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e542 = (_e538 - (_e540 * 65536f));
                let _e544 = floor((_e542 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e546 = (_e542 - (_e544 * 256f));
                let _e558 = (_e540.y - 128f);
                let _e565 = (floor((_e558 * 0.03125f)) * 0.33333334f);
                let _e569 = normalize(_e278);
                let _e570 = global_12;
                let _e571 = _e570.xyz;
                let _e572 = dot(_e569, _e571);
                let _e578 = ((_e572 / max(length((_e571 - (_e569 * _e572))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e546.x, _e544.x, _e540.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_95 = (vec2<f32>(_e546.y, _e544.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e578) < -2f) {
                    phi_13478_ = 0f;
                    break;
                }
                let _e581 = (_e352 * (4f * exp2(((_e558 - (floor((_e558 / 32f)) * 32f)) * 0.33333334f))));
                let _e582 = floor(_e581);
                let _e583 = (_e581 - _e582);
                let _e587 = ((_e583 * _e583) * (vec3<f32>(3f, 3f, 3f) - (_e583 * 2f)));
                let _e589 = bitcast<vec3<u32>>(vec3<i32>(_e582));
                let _e598 = ((((_e589.x * 1597334677u) ^ (_e589.y * 3812015801u)) ^ (_e589.z * 2798796415u)) * 1597334677u);
                let _e607 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(1f, 0f, 0f))));
                let _e616 = ((((_e607.x * 1597334677u) ^ (_e607.y * 3812015801u)) ^ (_e607.z * 2798796415u)) * 1597334677u);
                let _e627 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(0f, 1f, 0f))));
                let _e636 = ((((_e627.x * 1597334677u) ^ (_e627.y * 3812015801u)) ^ (_e627.z * 2798796415u)) * 1597334677u);
                let _e645 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(1f, 1f, 0f))));
                let _e654 = ((((_e645.x * 1597334677u) ^ (_e645.y * 3812015801u)) ^ (_e645.z * 2798796415u)) * 1597334677u);
                let _e666 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(0f, 0f, 1f))));
                let _e675 = ((((_e666.x * 1597334677u) ^ (_e666.y * 3812015801u)) ^ (_e666.z * 2798796415u)) * 1597334677u);
                let _e684 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(1f, 0f, 1f))));
                let _e693 = ((((_e684.x * 1597334677u) ^ (_e684.y * 3812015801u)) ^ (_e684.z * 2798796415u)) * 1597334677u);
                let _e703 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(0f, 1f, 1f))));
                let _e712 = ((((_e703.x * 1597334677u) ^ (_e703.y * 3812015801u)) ^ (_e703.z * 2798796415u)) * 1597334677u);
                let _e721 = bitcast<vec3<u32>>(vec3<i32>((_e582 + vec3<f32>(1f, 1f, 1f))));
                let _e730 = ((((_e721.x * 1597334677u) ^ (_e721.y * 3812015801u)) ^ (_e721.z * 2798796415u)) * 1597334677u);
                let _e743 = ((_e581 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e744 = floor(_e743);
                let _e745 = (_e743 - _e744);
                let _e749 = ((_e745 * _e745) * (vec3<f32>(3f, 3f, 3f) - (_e745 * 2f)));
                let _e751 = bitcast<vec3<u32>>(vec3<i32>(_e744));
                let _e760 = ((((_e751.x * 1597334677u) ^ (_e751.y * 3812015801u)) ^ (_e751.z * 2798796415u)) * 1597334677u);
                let _e769 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(1f, 0f, 0f))));
                let _e778 = ((((_e769.x * 1597334677u) ^ (_e769.y * 3812015801u)) ^ (_e769.z * 2798796415u)) * 1597334677u);
                let _e789 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(0f, 1f, 0f))));
                let _e798 = ((((_e789.x * 1597334677u) ^ (_e789.y * 3812015801u)) ^ (_e789.z * 2798796415u)) * 1597334677u);
                let _e807 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(1f, 1f, 0f))));
                let _e816 = ((((_e807.x * 1597334677u) ^ (_e807.y * 3812015801u)) ^ (_e807.z * 2798796415u)) * 1597334677u);
                let _e828 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(0f, 0f, 1f))));
                let _e837 = ((((_e828.x * 1597334677u) ^ (_e828.y * 3812015801u)) ^ (_e828.z * 2798796415u)) * 1597334677u);
                let _e846 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(1f, 0f, 1f))));
                let _e855 = ((((_e846.x * 1597334677u) ^ (_e846.y * 3812015801u)) ^ (_e846.z * 2798796415u)) * 1597334677u);
                let _e865 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(0f, 1f, 1f))));
                let _e874 = ((((_e865.x * 1597334677u) ^ (_e865.y * 3812015801u)) ^ (_e865.z * 2798796415u)) * 1597334677u);
                let _e883 = bitcast<vec3<u32>>(vec3<i32>((_e744 + vec3<f32>(1f, 1f, 1f))));
                let _e892 = ((((_e883.x * 1597334677u) ^ (_e883.y * 3812015801u)) ^ (_e883.z * 2798796415u)) * 1597334677u);
                let _e905 = mix(0.45f, 0.05f, _e565);
                phi_13478_ = smoothstep(-(_e905), _e905, ((_e578 + -24.45f) + ((((mix(mix(mix((f32(((_e598 ^ (_e598 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e616 ^ (_e616 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e587.x), mix((f32(((_e636 ^ (_e636 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e654 ^ (_e654 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e587.x), _e587.y), mix(mix((f32(((_e675 ^ (_e675 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e693 ^ (_e693 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e587.x), mix((f32(((_e712 ^ (_e712 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e730 ^ (_e730 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e587.x), _e587.y), _e587.z) * 0.65f) + (mix(mix(mix((f32(((_e760 ^ (_e760 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e778 ^ (_e778 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e749.x), mix((f32(((_e798 ^ (_e798 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e816 ^ (_e816 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e749.x), _e749.y), mix(mix((f32(((_e837 ^ (_e837 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e855 ^ (_e855 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e749.x), mix((f32(((_e874 ^ (_e874 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e892 ^ (_e892 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e749.x), _e749.y), _e749.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e565))));
                break;
            }
        }
        let _e914 = phi_13478_;
        let _e916 = local_22;
        let _e4608 = local_95;
        phi_14472_ = _e4608;
        phi_14397_ = _e914;
        phi_13799_ = mix(_e528, ((_e490 * _e916) * mix(vec3<f32>(1f, 1f, 1f), (_e495 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e914));
    }
    let _e924 = phi_14472_;
    let _e926 = phi_14397_;
    let _e928 = phi_13799_;
    let _e929 = normalize(_e278);
    let _e932 = global_10.member_6[3u];
    let _e933 = (_e932 < -0.5f);
    phi_14279_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_13482_ = _e929;
    if _e933 {
        let _e934 = textureSample(global_24, global_7, _e287);
        let _e935 = global_12;
        let _e936 = _e935.xyz;
        let _e939 = (_e936 - (_e929 * dot(_e929, _e936)));
        phi_13481_ = _e929;
        if (dot(_e939, _e939) > 0.000000000001f) {
            let _e942 = normalize(_e939);
            let _e945 = global_12[3u];
            phi_13481_ = normalize((((_e942 * ((_e934.x * 2f) - 1f)) + ((cross(_e929, _e942) * select(1f, -1f, (_e945 < 0f))) * ((_e934.y * 2f) - 1f))) + (_e929 * ((_e934.z * 2f) - 1f))));
        }
        let _e965 = phi_13481_;
        phi_14279_ = _e934;
        phi_13482_ = _e965;
    }
    let _e967 = phi_14279_;
    let _e969 = phi_13482_;
    let _e972 = global_10.member_6[1u];
    phi_13617_ = _e969;
    if (_e972 > 0.5f) {
        let _e974 = global_12;
        let _e975 = _e974.xyz;
        let _e978 = (_e975 - (_e969 * dot(_e969, _e975)));
        phi_13618_ = _e969;
        if (dot(_e978, _e978) > 0.000000000001f) {
            let _e981 = normalize(_e978);
            let _e984 = global_12[3u];
            let _e988 = textureSample(global_14, global_7, _e460);
            let _e991 = global_10.member_6[2u];
            if (_e991 > 0.5f) {
                if (_e991 > 1.5f) {
                    phi_13484_ = _e988.xw;
                } else {
                    phi_13484_ = _e988.xy;
                }
                let _e1000 = phi_13484_;
                let _e1002 = ((_e1000 * 2f) - vec2<f32>(1f, 1f));
                phi_13485_ = vec3<f32>(_e1002.x, _e1002.y, sqrt(clamp((1f - dot(_e1002, _e1002)), 0f, 1f)));
            } else {
                phi_13485_ = ((_e988.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1011 = phi_13485_;
            let _e1014 = global_10.member_4[2u];
            let _e1016 = (_e1011.xy * _e1014);
            phi_13618_ = normalize((((_e981 * _e1016.x) + ((cross(_e969, _e981) * select(1f, -1f, (_e984 < 0f))) * _e1016.y)) + (_e969 * _e1011.z)));
        }
        let _e1027 = phi_13618_;
        phi_13617_ = _e1027;
    }
    let _e1029 = phi_13617_;
    let _e1030 = textureSample(global_14, global_7, _e460);
    let _e1033 = textureSample(global_14, global_7, _e467);
    let _e1037 = textureSample(global_14, global_7, _e474);
    let _e1042 = (((((_e1030.xyz * _e477) + (_e1033.xyz * _e481)) + (_e1037.xyz * _e486)) * 2f) - vec3<f32>(1f, 1f, 1f));
    phi_13615_ = _e1029;
    if (dot(_e1042, _e1042) > 0.000001f) {
        phi_13615_ = normalize((((_e279 * _e1042.x) + (_e281 * _e1042.y)) + (_e283 * _e1042.z)));
    }
    let _e1055 = phi_13615_;
    let _e1058 = global_10.member_5[3u];
    let _e1059 = (_e1058 > 0.5f);
    if _e1059 {
        let _e1062 = global_10.member_1[2u];
        phi_13612_ = clamp(_e1062, 0f, 1f);
    } else {
        phi_13612_ = 0f;
    }
    let _e1065 = phi_13612_;
    phi_4229_ = _e1059;
    if _e1059 {
        let _e1066 = global_31;
        phi_4229_ = !(_e1066);
    }
    let _e1069 = phi_4229_;
    phi_13728_ = _e1055;
    if (_e1069 && (_e1065 <= 0f)) {
        phi_13728_ = -(_e1055);
    }
    let _e1074 = phi_13728_;
    let _e1076 = global.member_4;
    let _e1078 = normalize(_e1076.xyz);
    let _e1080 = global.member_6;
    let _e1081 = _e1080.xyz;
    let _e1082 = global_19;
    let _e1083 = (_e1081 - _e1082);
    let _e1084 = normalize(_e1083);
    let _e1086 = normalize((_e1078 + _e1084));
    let _e1087 = global_31;
    let _e1089 = (_e929 * select(-1f, 1f, _e1087));
    let _e1091 = global_32[0u];
    let _e1092 = (_e1091 > 0.5f);
    let _e1095 = global.member_5[3u];
    phi_14591_ = 1f;
    phi_14539_ = _e928;
    if ((_e1095 > 0.5f) && _e1092) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1101 = global.member_21[0u];
                let _e1102 = i32(_e1101);
                let _e1104 = global.member_20;
                let _e1109 = global.member_20[3u];
                let _e1110 = (dot(_e1104.xyz, _e1082) + _e1109);
                phi_13619_ = 0i;
                local_42 = _e1110;
                local_43 = _e1110;
                local_44 = _e1110;
                loop {
                    let _e1112 = phi_13619_;
                    local_23 = _e1112;
                    local_24 = _e1112;
                    local_25 = _e1112;
                    local_26 = _e1112;
                    local_27 = _e1112;
                    local_28 = _e1112;
                    local_29 = _e1112;
                    local_34 = _e1112;
                    local_35 = _e1112;
                    local_36 = _e1112;
                    let _e1114 = (_e1112 < (_e1102 - 1i));
                    phi_6988_ = _e1114;
                    if _e1114 {
                        let _e1117 = global.member_16[_e1112];
                        phi_6988_ = (_e1110 > _e1117);
                    }
                    let _e1120 = phi_6988_;
                    if _e1120 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_13619_ = (_e1112 + 1i);
                    }
                }
                let _e1124 = local_23;
                let _e1126 = global.member_16[_e1124];
                if (_e1110 > _e1126) {
                    phi_13697_ = vec3<f32>(1f, 1f, 1f);
                    phi_13696_ = 1f;
                    break;
                }
                let _e1128 = dot(_e1089, _e1078);
                let _e1132 = sqrt(max((1f - (_e1128 * _e1128)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1136 = global.member_25[2u];
                        let _e1137 = (_e1136 <= 0f);
                        local_30 = _e1136;
                        local_37 = _e1137;
                        local_38 = _e1136;
                        if _e1137 {
                            let _e1140 = global.member_22[2u];
                            phi_13621_ = _e1140;
                            break;
                        }
                        let _e1143 = global.member_14[0i];
                        let _e1146 = local_24;
                        let _e1148 = global.member_14[_e1146];
                        let _e1168 = global.member_25[3u];
                        phi_13621_ = max((_e1168 * (length(vec3<f32>(_e1148[0].x, _e1148[1].x, _e1148[2].x)) / length(vec3<f32>(_e1143[0].x, _e1143[1].x, _e1143[2].x)))), min(_e1168, 1f));
                        break;
                    }
                }
                let _e1173 = phi_13621_;
                let _e1176 = local_25;
                let _e1178 = global.member_18[_e1176];
                let _e1183 = (_e1082 + (_e1089 * (_e1178 * (1f + (_e1173 * _e1132)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1187 = local_26;
                        let _e1189 = global.member_14[_e1187];
                        let _e1194 = (_e1189 * vec4<f32>(_e1183.x, _e1183.y, _e1183.z, 1f));
                        let _e1196 = (_e1194.x < 0f);
                        phi_7178_ = _e1196;
                        if !(_e1196) {
                            phi_7178_ = (_e1194.x > 1f);
                        }
                        let _e1200 = phi_7178_;
                        phi_7185_ = _e1200;
                        if !(_e1200) {
                            phi_7185_ = (_e1194.y < 0f);
                        }
                        let _e1205 = phi_7185_;
                        phi_7192_ = _e1205;
                        if !(_e1205) {
                            phi_7192_ = (_e1194.y > 1f);
                        }
                        let _e1210 = phi_7192_;
                        if _e1210 {
                            phi_13639_ = 1f;
                            break;
                        }
                        let _e1212 = local_27;
                        let _e1216 = local_28;
                        let _e1222 = global.member_23;
                        let _e1223 = _e1222.xy;
                        let _e1224 = (vec2<f32>(f32((_e1212 & 1i)), f32((_e1216 >> bitcast<u32>(1i)))) * _e1223);
                        let _e1229 = local_29;
                        let _e1231 = global.member_19[_e1229];
                        let _e1232 = (min(_e1194.z, 1f) - _e1231);
                        let _e1235 = (_e1224 + (_e1194.xy * _e1223));
                        let _e1237 = global.member_22;
                        let _e1238 = _e1237.xy;
                        let _e1239 = (_e1238 * 0.5f);
                        let _e1240 = (_e1224 + _e1239);
                        let _e1242 = ((_e1224 + _e1223) - _e1239);
                        let _e1247 = vec4<f32>(_e1240.x, _e1240.y, _e1242.x, _e1242.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1250 = local_30;
                                let _e1251 = i32(_e1250);
                                if (_e1251 > 0i) {
                                    let _e1254 = global_3;
                                    let _e1258 = global.member_10[3u];
                                    let _e1266 = (fract((52.982918f * fract(dot((_e1254.xy + vec2((5.588238f * _e1258))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_13638_ = vec2<f32>(cos(_e1266), sin(_e1266));
                                    phi_13636_ = 0f;
                                    phi_13635_ = 0f;
                                    phi_13634_ = 0i;
                                    loop {
                                        let _e1273 = phi_13638_;
                                        let _e1275 = phi_13636_;
                                        let _e1277 = phi_13635_;
                                        let _e1279 = phi_13634_;
                                        local_31 = _e1277;
                                        local_32 = _e1275;
                                        if (_e1279 < _e1251) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1283 = ((f32(_e1279) + 0.5f) * (1f / f32(_e1251)));
                                            let _e1287 = (1f - (0.5f * _e1283));
                                            let _e1292 = clamp((_e1235 + ((_e1273 * sqrt(_e1283)) * (_e1238 * _e1173))), _e1247.xy, _e1247.zw);
                                            let _e1297 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1292.x, _e1292.y, _e1232).xy, _e1232);
                                            phi_13638_ = vec2<f32>(((_e1273.x * -0.7373688f) - (_e1273.y * 0.6754903f)), ((_e1273.x * 0.6754903f) + (_e1273.y * -0.7373688f)));
                                            phi_13636_ = (_e1275 + _e1287);
                                            phi_13635_ = (_e1277 + (_e1287 * _e1297));
                                            phi_13634_ = (_e1279 + 1i);
                                        }
                                    }
                                    let _e1312 = local_31;
                                    let _e1314 = local_32;
                                    phi_13637_ = (_e1312 / _e1314);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1319 = global.member_22[2u];
                                        let _e1320 = i32(_e1319);
                                        if (_e1320 <= 0i) {
                                            let _e1324 = clamp(_e1235, _e1247.xy, _e1247.zw);
                                            let _e1329 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1324.x, _e1324.y, _e1232).xy, _e1232);
                                            phi_13633_ = _e1329;
                                            break;
                                        }
                                        let _e1331 = ((_e1235 / _e1238) + vec2<f32>(0.5f, 0.5f));
                                        let _e1332 = floor(_e1331);
                                        let _e1333 = (_e1331 - _e1332);
                                        let _e1335 = (_e1320 == 1i);
                                        if _e1335 {
                                            let _e1356 = (_e1333 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1356);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1356);
                                            let _e1362 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1333) / _e1362) - vec2<f32>(1f, 1f));
                                            let _e1366 = local_18[1i];
                                            local_19[1i] = ((_e1333 / _e1366) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1336 = (_e1333 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1336);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1336);
                                            let _e1344 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1333 * 2f)) / _e1344) - vec2<f32>(2f, 2f));
                                            let _e1349 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1333) / _e1349);
                                            let _e1352 = local_18[2i];
                                            local_19[2i] = ((_e1333 / _e1352) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1371 = select(3i, 2i, _e1335);
                                        phi_13626_ = 0f;
                                        phi_13623_ = 0i;
                                        loop {
                                            let _e1373 = phi_13626_;
                                            let _e1375 = phi_13623_;
                                            local_33 = _e1373;
                                            if (_e1375 < _e1371) {
                                                phi_13632_ = _e1373;
                                                phi_13629_ = 0i;
                                                loop {
                                                    let _e1378 = phi_13632_;
                                                    let _e1380 = phi_13629_;
                                                    local_96 = _e1378;
                                                    if (_e1380 < _e1371) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1384 = local_19[_e1380][0u];
                                                        let _e1387 = local_19[_e1375][1u];
                                                        let _e1393 = clamp((_e1238 * ((_e1332 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1384, _e1387))), _e1247.xy, _e1247.zw);
                                                        let _e1396 = local_18[_e1380][0u];
                                                        let _e1399 = local_18[_e1375][1u];
                                                        let _e1405 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1393.x, _e1393.y, _e1232).xy, _e1232);
                                                        phi_13632_ = (_e1378 + ((_e1396 * _e1399) * _e1405));
                                                        phi_13629_ = (_e1380 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4644 = local_96;
                                                phi_13626_ = _e4644;
                                                phi_13623_ = (_e1375 + 1i);
                                            }
                                        }
                                        let _e1411 = local_33;
                                        phi_13633_ = (_e1411 * select(0.0069444445f, 0.0625f, _e1335));
                                        break;
                                    }
                                }
                                let _e1414 = phi_13633_;
                                phi_13637_ = _e1414;
                                break;
                            }
                        }
                        let _e1416 = phi_13637_;
                        phi_13639_ = _e1416;
                        break;
                    }
                }
                let _e1418 = phi_13639_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1420 = local_34;
                let _e1422 = local_20[_e1420];
                let _e1425 = local_35;
                let _e1427 = global.member_17[_e1425];
                phi_13694_ = _e1418;
                phi_13691_ = _e1422;
                if (_e1110 > _e1427) {
                    let _e1431 = ((_e1110 - _e1427) / (_e1126 - _e1427));
                    let _e1433 = local_36;
                    let _e1434 = (_e1433 + 1i);
                    if (_e1434 < _e1102) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1439 = local_37;
                                if _e1439 {
                                    let _e1442 = global.member_22[2u];
                                    phi_13650_ = _e1442;
                                    break;
                                }
                                let _e1445 = global.member_14[0i];
                                let _e1448 = global.member_14[_e1434];
                                let _e1468 = global.member_25[3u];
                                phi_13650_ = max((_e1468 * (length(vec3<f32>(_e1448[0].x, _e1448[1].x, _e1448[2].x)) / length(vec3<f32>(_e1445[0].x, _e1445[1].x, _e1445[2].x)))), min(_e1468, 1f));
                                break;
                            }
                        }
                        let _e1473 = phi_13650_;
                        let _e1476 = global.member_18[_e1434];
                        let _e1481 = (_e1082 + (_e1089 * (_e1476 * (1f + (_e1473 * _e1132)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1485 = global.member_14[_e1434];
                                let _e1490 = (_e1485 * vec4<f32>(_e1481.x, _e1481.y, _e1481.z, 1f));
                                let _e1492 = (_e1490.x < 0f);
                                phi_7664_ = _e1492;
                                if !(_e1492) {
                                    phi_7664_ = (_e1490.x > 1f);
                                }
                                let _e1496 = phi_7664_;
                                phi_7671_ = _e1496;
                                if !(_e1496) {
                                    phi_7671_ = (_e1490.y < 0f);
                                }
                                let _e1501 = phi_7671_;
                                phi_7678_ = _e1501;
                                if !(_e1501) {
                                    phi_7678_ = (_e1490.y > 1f);
                                }
                                let _e1506 = phi_7678_;
                                if _e1506 {
                                    phi_13669_ = 1f;
                                    break;
                                }
                                let _e1514 = global.member_23;
                                let _e1515 = _e1514.xy;
                                let _e1516 = (vec2<f32>(f32((_e1434 & 1i)), f32((_e1434 >> bitcast<u32>(1i)))) * _e1515);
                                let _e1521 = global.member_19[_e1434];
                                let _e1522 = (min(_e1490.z, 1f) - _e1521);
                                let _e1525 = (_e1516 + (_e1490.xy * _e1515));
                                let _e1527 = global.member_22;
                                let _e1528 = _e1527.xy;
                                let _e1529 = (_e1528 * 0.5f);
                                let _e1530 = (_e1516 + _e1529);
                                let _e1532 = ((_e1516 + _e1515) - _e1529);
                                let _e1537 = vec4<f32>(_e1530.x, _e1530.y, _e1532.x, _e1532.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1540 = local_38;
                                        let _e1541 = i32(_e1540);
                                        if (_e1541 > 0i) {
                                            let _e1544 = global_3;
                                            let _e1548 = global.member_10[3u];
                                            let _e1556 = (fract((52.982918f * fract(dot((_e1544.xy + vec2((5.588238f * _e1548))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_13668_ = vec2<f32>(cos(_e1556), sin(_e1556));
                                            phi_13666_ = 0f;
                                            phi_13665_ = 0f;
                                            phi_13664_ = 0i;
                                            loop {
                                                let _e1563 = phi_13668_;
                                                let _e1565 = phi_13666_;
                                                let _e1567 = phi_13665_;
                                                let _e1569 = phi_13664_;
                                                local_39 = _e1567;
                                                local_40 = _e1565;
                                                if (_e1569 < _e1541) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1573 = ((f32(_e1569) + 0.5f) * (1f / f32(_e1541)));
                                                    let _e1577 = (1f - (0.5f * _e1573));
                                                    let _e1582 = clamp((_e1525 + ((_e1563 * sqrt(_e1573)) * (_e1528 * _e1473))), _e1537.xy, _e1537.zw);
                                                    let _e1587 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1582.x, _e1582.y, _e1522).xy, _e1522);
                                                    phi_13668_ = vec2<f32>(((_e1563.x * -0.7373688f) - (_e1563.y * 0.6754903f)), ((_e1563.x * 0.6754903f) + (_e1563.y * -0.7373688f)));
                                                    phi_13666_ = (_e1565 + _e1577);
                                                    phi_13665_ = (_e1567 + (_e1577 * _e1587));
                                                    phi_13664_ = (_e1569 + 1i);
                                                }
                                            }
                                            let _e1602 = local_39;
                                            let _e1604 = local_40;
                                            phi_13667_ = (_e1602 / _e1604);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1609 = global.member_22[2u];
                                                let _e1610 = i32(_e1609);
                                                if (_e1610 <= 0i) {
                                                    let _e1614 = clamp(_e1525, _e1537.xy, _e1537.zw);
                                                    let _e1619 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1614.x, _e1614.y, _e1522).xy, _e1522);
                                                    phi_13663_ = _e1619;
                                                    break;
                                                }
                                                let _e1621 = ((_e1525 / _e1528) + vec2<f32>(0.5f, 0.5f));
                                                let _e1622 = floor(_e1621);
                                                let _e1623 = (_e1621 - _e1622);
                                                let _e1625 = (_e1610 == 1i);
                                                if _e1625 {
                                                    let _e1646 = (_e1623 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1646);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1646);
                                                    let _e1652 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1623) / _e1652) - vec2<f32>(1f, 1f));
                                                    let _e1656 = local_16[1i];
                                                    local_17[1i] = ((_e1623 / _e1656) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1626 = (_e1623 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1626);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1626);
                                                    let _e1634 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1623 * 2f)) / _e1634) - vec2<f32>(2f, 2f));
                                                    let _e1639 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1623) / _e1639);
                                                    let _e1642 = local_16[2i];
                                                    local_17[2i] = ((_e1623 / _e1642) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1661 = select(3i, 2i, _e1625);
                                                phi_13656_ = 0f;
                                                phi_13653_ = 0i;
                                                loop {
                                                    let _e1663 = phi_13656_;
                                                    let _e1665 = phi_13653_;
                                                    local_41 = _e1663;
                                                    if (_e1665 < _e1661) {
                                                        phi_13662_ = _e1663;
                                                        phi_13659_ = 0i;
                                                        loop {
                                                            let _e1668 = phi_13662_;
                                                            let _e1670 = phi_13659_;
                                                            local_97 = _e1668;
                                                            if (_e1670 < _e1661) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1674 = local_17[_e1670][0u];
                                                                let _e1677 = local_17[_e1665][1u];
                                                                let _e1683 = clamp((_e1528 * ((_e1622 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1674, _e1677))), _e1537.xy, _e1537.zw);
                                                                let _e1686 = local_16[_e1670][0u];
                                                                let _e1689 = local_16[_e1665][1u];
                                                                let _e1695 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1683.x, _e1683.y, _e1522).xy, _e1522);
                                                                phi_13662_ = (_e1668 + ((_e1686 * _e1689) * _e1695));
                                                                phi_13659_ = (_e1670 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4669 = local_97;
                                                        phi_13656_ = _e4669;
                                                        phi_13653_ = (_e1665 + 1i);
                                                    }
                                                }
                                                let _e1701 = local_41;
                                                phi_13663_ = (_e1701 * select(0.0069444445f, 0.0625f, _e1625));
                                                break;
                                            }
                                        }
                                        let _e1704 = phi_13663_;
                                        phi_13667_ = _e1704;
                                        break;
                                    }
                                }
                                let _e1706 = phi_13667_;
                                phi_13669_ = _e1706;
                                break;
                            }
                        }
                        let _e1708 = phi_13669_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1711 = local_21[_e1434];
                        phi_13695_ = mix(_e1418, _e1708, _e1431);
                        phi_13692_ = mix(_e1422, _e1711, vec3(_e1431));
                    } else {
                        phi_13695_ = mix(_e1418, 1f, _e1431);
                        phi_13692_ = _e1422;
                    }
                    let _e1715 = phi_13695_;
                    let _e1717 = phi_13692_;
                    phi_13694_ = _e1715;
                    phi_13691_ = _e1717;
                }
                let _e1719 = phi_13694_;
                let _e1721 = phi_13691_;
                let _e1724 = global.member_22[3u];
                phi_13697_ = select(vec3<f32>(1f, 1f, 1f), _e1721, vec3((_e1724 > 0.5f)));
                phi_13696_ = _e1719;
                break;
            }
        }
        let _e1729 = phi_13697_;
        let _e1731 = phi_13696_;
        phi_14592_ = _e1731;
        if (_e1731 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1735 = smoothstep(0f, 0.05f, dot(_e1074, _e1078));
                    let _e1738 = global.member_21[1u];
                    if ((_e1738 < 0.5f) || (_e1735 <= 0f)) {
                        phi_13777_ = 1f;
                        break;
                    }
                    let _e1744 = global.member_24[3u];
                    let _e1745 = i32(_e1744);
                    let _e1746 = global_3;
                    let _e1748 = vec2<i32>(_e1746.xy);
                    let _e1758 = i32(_e1738);
                    let _e1760 = local_42;
                    let _e1764 = local_43;
                    phi_13757_ = 0f;
                    phi_13756_ = 255f;
                    phi_13755_ = 0f;
                    phi_13754_ = -1i;
                    phi_13764_ = (0.1f * _e1764);
                    loop {
                        let _e1767 = phi_13757_;
                        let _e1769 = phi_13756_;
                        let _e1771 = phi_13755_;
                        let _e1773 = phi_13754_;
                        let _e1775 = phi_13764_;
                        local_45 = _e1771;
                        local_46 = _e1769;
                        local_47 = _e1771;
                        local_48 = _e1767;
                        if (_e1773 <= 1i) {
                            phi_13772_ = _e1771;
                            phi_13768_ = _e1767;
                            phi_13763_ = _e1775;
                            phi_13759_ = -1i;
                            phi_15609_ = _e1769;
                            loop {
                                let _e1778 = phi_13772_;
                                let _e1780 = phi_13768_;
                                let _e1782 = phi_13763_;
                                let _e1784 = phi_13759_;
                                let _e1786 = phi_15609_;
                                local_98 = _e1780;
                                local_99 = _e1786;
                                local_100 = _e1778;
                                local_101 = _e1782;
                                if (_e1784 <= 1i) {
                                    let _e1789 = ((_e1748 >> bitcast<vec2<u32>>(vec2(_e1745))) + vec2<i32>(_e1784, _e1773));
                                    let _e1791 = (_e1789.x < 0i);
                                    phi_8167_ = _e1791;
                                    if !(_e1791) {
                                        phi_8167_ = (_e1789.y < 0i);
                                    }
                                    let _e1796 = phi_8167_;
                                    phi_8175_ = _e1796;
                                    if !(_e1796) {
                                        phi_8175_ = (_e1789.x >= _e1758);
                                    }
                                    let _e1800 = phi_8175_;
                                    if _e1800 {
                                        phi_15621_ = _e1778;
                                        phi_15620_ = _e1780;
                                        phi_15618_ = _e1782;
                                        phi_15610_ = _e1786;
                                        continue;
                                    }
                                    let _e1805 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1748) / vec2(f32((1i << bitcast<u32>(_e1745))))) - vec2<f32>(_e1789)))), vec2<f32>(0f, 0f));
                                    let _e1808 = (_e1805.x * _e1805.y);
                                    let _e1814 = global_4.member[((_e1789.y * _e1758) + _e1789.x)];
                                    let _e1818 = local_44;
                                    let _e1820 = abs((bitcast<f32>((_e1814 & 4294967040u)) - _e1818));
                                    let _e1821 = (_e1820 < _e1782);
                                    phi_15613_ = _e1786;
                                    if _e1821 {
                                        phi_15613_ = f32((_e1814 & 255u));
                                    }
                                    let _e1825 = phi_15613_;
                                    let _e1826 = select(_e1782, _e1820, _e1821);
                                    if ((_e1808 <= 0f) || (_e1820 > ((0.005f * _e1760) + 0.001f))) {
                                        phi_15621_ = _e1778;
                                        phi_15620_ = _e1780;
                                        phi_15618_ = _e1826;
                                        phi_15610_ = _e1825;
                                        continue;
                                    }
                                    phi_15621_ = (_e1778 + _e1808);
                                    phi_15620_ = (_e1780 + (_e1808 * f32((_e1814 & 255u))));
                                    phi_15618_ = _e1826;
                                    phi_15610_ = _e1825;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e1836 = phi_15621_;
                                    let _e1838 = phi_15620_;
                                    let _e1840 = phi_15618_;
                                    let _e1842 = phi_15610_;
                                    phi_13772_ = _e1836;
                                    phi_13768_ = _e1838;
                                    phi_13763_ = _e1840;
                                    phi_13759_ = (_e1784 + 1i);
                                    phi_15609_ = _e1842;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4687 = local_98;
                            phi_13757_ = _e4687;
                            let _e4690 = local_99;
                            phi_13756_ = _e4690;
                            let _e4693 = local_100;
                            phi_13755_ = _e4693;
                            phi_13754_ = (_e1773 + 1i);
                            let _e4697 = local_101;
                            phi_13764_ = _e4697;
                        }
                    }
                    let _e1846 = local_45;
                    if (_e1846 > 0f) {
                        let _e1852 = local_47;
                        let _e1855 = local_48;
                        phi_13758_ = (_e1855 / (255f * _e1852));
                    } else {
                        let _e1849 = local_46;
                        phi_13758_ = (_e1849 * 0.003921569f);
                    }
                    let _e1858 = phi_13758_;
                    phi_13777_ = mix(1f, _e1858, _e1735);
                    break;
                }
            }
            let _e1861 = phi_13777_;
            phi_14592_ = (_e1731 * _e1861);
        }
        let _e1864 = phi_14592_;
        phi_14591_ = _e1864;
        phi_14539_ = (_e928 * _e1729);
    }
    let _e1867 = phi_14591_;
    let _e1869 = phi_14539_;
    let _e1871 = global.member_5;
    let _e1875 = global.member_4[3u];
    let _e1876 = (_e1871.xyz * _e1875);
    let _e1877 = (_e932 > 0.5f);
    if _e1877 {
        phi_14225_ = 1f;
    } else {
        let _e1880 = global_10.member_4[3u];
        let _e1881 = textureSample(global_24, global_7, _e460);
        phi_14225_ = (1f + (_e1880 * (_e1881.x - 1f)));
    }
    let _e1887 = phi_14225_;
    phi_14333_ = _e1887;
    if _e933 {
        let _e1890 = global_10.member_4[3u];
        let _e1891 = textureSample(global_33, global_7, _e460);
        phi_14333_ = ((1f + (_e1890 * (_e1891.x - 1f))) * _e967.w);
    }
    let _e1899 = phi_14333_;
    let _e1901 = global_12[3u];
    let _e1902 = abs(_e1901);
    phi_14694_ = _e1899;
    if (_e1902 > 0f) {
        phi_14694_ = (_e1899 * min(_e1902, 1f));
    }
    let _e1907 = phi_14694_;
    if !(_e1059) {
        let _e3525 = dot(_e1074, _e1078);
        let _e3532 = global_10.member_1[3u];
        let _e3536 = global_10.member_1[2u];
        let _e3543 = global.member_29[0u];
        if (_e3543 > 0.5f) {
            let _e3561 = global.member_29;
            let _e3568 = ((_e3561.z * _e1074.x) - (_e3561.w * _e1074.z));
            let _e3572 = ((_e3561.w * _e1074.x) + (_e3561.z * _e1074.z));
            let _e3576 = (1.092548f * _e3568);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1074.y), (0.488603f * _e3572), (0.488603f * _e3568), (_e3576 * _e1074.y), ((1.092548f * _e1074.y) * _e3572), (0.315392f * (((3f * _e3572) * _e3572) - 1f)), (_e3576 * _e3572), (0.546274f * ((_e3568 * _e3568) - (_e1074.y * _e1074.y))));
            phi_15077_ = vec3<f32>(0f, 0f, 0f);
            phi_15076_ = 0i;
            loop {
                let _e3591 = phi_15077_;
                let _e3593 = phi_15076_;
                local_79 = _e3591;
                if (_e3593 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3597 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e3593, 0i)), 0i);
                    let _e3600 = local_15[_e3593];
                    phi_15077_ = (_e3591 + (_e3597.xyz * _e3600));
                    phi_15076_ = (_e3593 + 1i);
                }
            }
            let _e3605 = local_79;
            let _e3609 = global.member_29[1u];
            phi_15078_ = (max(_e3605, vec3<f32>(0f, 0f, 0f)) * _e3609);
        } else {
            let _e3546 = global.member_9;
            let _e3549 = global.member_8;
            let _e3558 = global.member_8[3u];
            phi_15078_ = (mix(_e3546.xyz, _e3549.xyz, vec3(((_e1074.y * 0.5f) + 0.5f))) * _e3558);
        }
        let _e3612 = phi_15078_;
        let _e3618 = ((_e1869 * ((_e3612 * _e1907) + ((_e1876 * max(_e3525, 0f)) * _e1867))) + ((_e1876 * ((pow(max(dot(_e1074, _e1086), 0f), _e3532) * _e3536) * step(0f, _e3525))) * _e1867));
        switch bitcast<i32>(0u) {
            default: {
                let _e3622 = global.member_35[0u];
                if (_e3622 < 0.5f) {
                    phi_15178_ = 1f;
                    phi_15159_ = vec3<f32>(0f, 0f, 0f);
                    phi_15150_ = 1f;
                    phi_15127_ = false;
                    break;
                }
                let _e3624 = i32(_e3622);
                let _e3627 = global.member_35[1u];
                let _e3628 = i32(_e3627);
                let _e3629 = (_e3624 * _e3628);
                let _e3632 = global.member_35[3u];
                let _e3635 = global_3;
                let _e3641 = global.member_35[2u];
                let _e3645 = f32((1i << bitcast<u32>(i32(_e3641))));
                let _e3647 = (vec2<f32>(vec2<i32>(_e3635.xy)) / vec2(_e3645));
                let _e3649 = vec2<i32>(floor(_e3647));
                let _e3651 = (_e3647 - vec2<f32>(_e3649));
                let _e3652 = length(_e1083);
                let _e3655 = fwidth(_e3652);
                phi_15093_ = 0f;
                phi_15090_ = vec3<f32>(0f, 0f, 0f);
                phi_15087_ = 0f;
                phi_15086_ = 0f;
                phi_15085_ = 0i;
                loop {
                    let _e3660 = phi_15093_;
                    let _e3662 = phi_15090_;
                    let _e3664 = phi_15087_;
                    let _e3666 = phi_15086_;
                    let _e3668 = phi_15085_;
                    local_80 = _e3666;
                    local_81 = _e3666;
                    local_82 = _e3664;
                    local_83 = _e3666;
                    local_84 = _e3666;
                    local_85 = _e3666;
                    local_86 = _e3662;
                    local_87 = _e3660;
                    local_88 = _e3666;
                    if (_e3668 < 4i) {
                        let _e3673 = vec2<i32>((_e3668 & 1i), (_e3668 >> bitcast<u32>(1i)));
                        let _e3678 = min((_e3649 + _e3673), vec2<i32>((_e3624 - 1i), (_e3628 - 1i)));
                        let _e3682 = ((_e3678.y * _e3624) + _e3678.x);
                        let _e3685 = global_5.member[_e3682];
                        if (abs((bitcast<f32>((_e3685 & 4294967040u)) - _e3652)) > (((0.01f * _e3652) + 0.01f) + ((1.5f * _e3655) * _e3645))) {
                            phi_15667_ = _e3660;
                            phi_15664_ = _e3662;
                            phi_15655_ = _e3664;
                            phi_15650_ = _e3666;
                            continue;
                        }
                        let _e3693 = mix((vec2<f32>(1f, 1f) - _e3651), _e3651, vec2<f32>(_e3673));
                        let _e3697 = max((_e3693.x * _e3693.y), 0.01f);
                        phi_15669_ = _e3660;
                        phi_15666_ = _e3662;
                        if ((i32((_e3632 + 0.5f)) & 2i) != 0i) {
                            let _e3709 = global_5.member[((2i * _e3629) + _e3682)];
                            let _e3734 = global_5.member[((3i * _e3629) + _e3682)];
                            phi_15669_ = (_e3660 + (_e3697 * bitcast<f32>(_e3734)));
                            phi_15666_ = (_e3662 + ((vec3<f32>(f32((_e3709 & 511u)), f32(((_e3709 >> bitcast<u32>(9i)) & 511u)), f32(((_e3709 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3709 >> bitcast<u32>(27i))) - 24i)))) * _e3697));
                        }
                        let _e3739 = phi_15669_;
                        let _e3741 = phi_15666_;
                        phi_15667_ = _e3739;
                        phi_15664_ = _e3741;
                        phi_15655_ = (_e3664 + (_e3697 * f32((_e3685 & 255u))));
                        phi_15650_ = (_e3666 + _e3697);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3743 = phi_15667_;
                        let _e3745 = phi_15664_;
                        let _e3747 = phi_15655_;
                        let _e3749 = phi_15650_;
                        phi_15093_ = _e3743;
                        phi_15090_ = _e3745;
                        phi_15087_ = _e3747;
                        phi_15086_ = _e3749;
                        phi_15085_ = (_e3668 + 1i);
                    }
                }
                let _e3752 = local_80;
                if (_e3752 < 0.0001f) {
                    phi_15178_ = 1f;
                    phi_15159_ = vec3<f32>(0f, 0f, 0f);
                    phi_15150_ = 1f;
                    phi_15127_ = false;
                    break;
                }
                let _e3755 = local_81;
                let _e3758 = local_82;
                let _e3761 = local_83;
                let _e3763 = local_84;
                let _e3765 = local_85;
                let _e3768 = local_86;
                let _e3771 = local_87;
                let _e3773 = local_88;
                phi_15178_ = (_e3758 / (255f * _e3755));
                phi_15159_ = (_e3768 / vec3<f32>(_e3761, _e3763, _e3765));
                phi_15150_ = (_e3771 / _e3773);
                phi_15127_ = true;
                break;
            }
        }
        let _e3776 = phi_15178_;
        let _e3778 = phi_15159_;
        let _e3780 = phi_15150_;
        let _e3782 = phi_15127_;
        phi_15227_ = _e3618;
        if _e3782 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3786 = global.member_35[3u];
                    let _e3788 = i32((_e3786 + 0.5f));
                    if ((_e3788 & 1i) != 0i) {
                        phi_15198_ = max(vec3(_e3776), (((((((_e1869 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3776) + ((_e1869 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3776) + ((_e1869 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3776));
                    } else {
                        phi_15198_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e3805 = phi_15198_;
                    let _e3806 = (_e3612 * _e3805);
                    if ((_e3788 & 2i) == 0i) {
                        phi_15199_ = _e3806;
                        break;
                    }
                    let _e3813 = global.member_36[1u];
                    phi_15199_ = mix(_e3806, (_e3778 + (_e3806 * _e3780)), vec3(_e3813));
                    break;
                }
            }
            let _e3817 = phi_15199_;
            phi_15227_ = (_e3618 + ((_e1869 * (_e3817 - _e3612)) * _e1907));
        }
        let _e3823 = phi_15227_;
        let _e3826 = global.member_13[3u];
        phi_15226_ = _e3823;
        if (_e3826 > 0.5f) {
            let _e3829 = global.member_11;
            let _e3834 = global.member_11[3u];
            let _e3836 = global_3;
            let _e3837 = _e3836.xy;
            let _e3839 = global.member_12;
            let _e3844 = global.member_13;
            let _e3847 = clamp(floor((_e3837 * _e3839.xy)), vec2<f32>(0f, 0f), (_e3844.xy - vec2<f32>(1f, 1f)));
            let _e3852 = global.member_12[2u];
            let _e3856 = global.member_12[3u];
            let _e3861 = global.member_13[2u];
            let _e3866 = global.member_13[1u];
            let _e3872 = global.member_13[0u];
            let _e3876 = u32(((((clamp(floor(((log2(max((dot(_e3829.xyz, _e1082) + _e3834), 0.000001f)) * _e3852) + _e3856)), 0f, (_e3861 - 1f)) * _e3866) + _e3847.y) * _e3872) + _e3847.x));
            let _e3883 = global_22.member[(_e3876 >> bitcast<u32>(2i))][(_e3876 & 3u)];
            let _e3884 = (_e3883 & 65535u);
            phi_15228_ = _e3823;
            phi_15224_ = _e3884;
            loop {
                let _e3888 = phi_15228_;
                let _e3890 = phi_15224_;
                local_109 = _e3888;
                if (_e3890 < (_e3884 + (_e3883 >> bitcast<u32>(16i)))) {
                    let _e3893 = (_e3890 / 3u);
                    let _e3900 = global_23.member[(_e3893 >> bitcast<u32>(2i))][(_e3893 & 3u)];
                    let _e3906 = ((_e3900 >> bitcast<u32>(((_e3890 - (_e3893 * 3u)) * 10u))) & 1023u);
                    let _e3909 = global_18.member[_e3906];
                    let _e3911 = (_e3909.xyz - _e1082);
                    let _e3912 = dot(_e3911, _e3911);
                    let _e3914 = (_e3912 * _e3909.w);
                    let _e3917 = clamp((1f - (_e3914 * _e3914)), 0f, 1f);
                    let _e3920 = (_e3911 * inverseSqrt(max(_e3912, 0.00000001f)));
                    let _e3923 = global_20.member[_e3906];
                    let _e3926 = global_21.member[_e3906];
                    let _e3934 = clamp(((dot(-(_e3920), _e3926.xyz) * _e3923.w) + _e3926.w), 0f, 1f);
                    let _e3941 = (_e3923.xyz * ((((_e3917 * _e3917) * _e3934) * _e3934) / max(_e3912, 0.0001f)));
                    phi_15564_ = _e3941;
                    if _e1092 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3945 = global.member_21[2u];
                                let _e3946 = u32(_e3945);
                                if (_e3906 < _e3946) {
                                    let _e3950 = global.member_26[_e3906];
                                    let _e3953 = global.member_15[_e3906];
                                    let _e3962 = (_e3950.z * max((_e3953 * vec4<f32>(_e1082.x, _e1082.y, _e1082.z, 1f)).w, 0f));
                                    let _e3965 = global.member_25[0u];
                                    let _e3971 = global.member_25[1u];
                                    let _e3974 = ((_e1082 + (_e1089 * (_e3962 * _e3965))) + (_e3920 * (_e3962 * _e3971)));
                                    let _e3979 = (_e3953 * vec4<f32>(_e3974.x, _e3974.y, _e3974.z, 1f));
                                    if (_e3979.w <= 0f) {
                                        phi_15485_ = 1f;
                                        break;
                                    }
                                    let _e3984 = (_e3979.xyz / vec3(_e3979.w));
                                    let _e3986 = (_e3984.x < 0f);
                                    phi_9289_ = _e3986;
                                    if !(_e3986) {
                                        phi_9289_ = (_e3984.x > 1f);
                                    }
                                    let _e3990 = phi_9289_;
                                    phi_9296_ = _e3990;
                                    if !(_e3990) {
                                        phi_9296_ = (_e3984.y < 0f);
                                    }
                                    let _e3995 = phi_9296_;
                                    phi_9303_ = _e3995;
                                    if !(_e3995) {
                                        phi_9303_ = (_e3984.y > 1f);
                                    }
                                    let _e4000 = phi_9303_;
                                    phi_9310_ = _e4000;
                                    if !(_e4000) {
                                        phi_9310_ = (_e3984.z > 1f);
                                    }
                                    let _e4005 = phi_9310_;
                                    if _e4005 {
                                        phi_15485_ = 1f;
                                        break;
                                    }
                                    let _e4008 = _e3950.xy;
                                    let _e4010 = global.member_23;
                                    let _e4011 = _e4010.zw;
                                    let _e4014 = global.member_25[3u];
                                    let _e4016 = (_e4008 + (_e3984.xy * _e4011));
                                    let _e4018 = global.member_22;
                                    let _e4019 = _e4018.xy;
                                    let _e4020 = (_e4019 * 0.5f);
                                    let _e4021 = (_e4008 + _e4020);
                                    let _e4023 = ((_e4008 + _e4011) - _e4020);
                                    let _e4028 = vec4<f32>(_e4021.x, _e4021.y, _e4023.x, _e4023.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4032 = global.member_25[2u];
                                            let _e4033 = i32(_e4032);
                                            if (_e4033 > 0i) {
                                                let _e4038 = global.member_10[3u];
                                                let _e4046 = (fract((52.982918f * fract(dot((_e3837 + vec2((5.588238f * _e4038))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_15484_ = vec2<f32>(cos(_e4046), sin(_e4046));
                                                phi_15482_ = 0f;
                                                phi_15481_ = 0f;
                                                phi_15480_ = 0i;
                                                loop {
                                                    let _e4053 = phi_15484_;
                                                    let _e4055 = phi_15482_;
                                                    let _e4057 = phi_15481_;
                                                    let _e4059 = phi_15480_;
                                                    local_89 = _e4057;
                                                    local_90 = _e4055;
                                                    if (_e4059 < _e4033) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4063 = ((f32(_e4059) + 0.5f) * (1f / f32(_e4033)));
                                                        let _e4067 = (1f - (0.5f * _e4063));
                                                        let _e4072 = clamp((_e4016 + ((_e4053 * sqrt(_e4063)) * (_e4019 * _e4014))), _e4028.xy, _e4028.zw);
                                                        let _e4077 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4072.x, _e4072.y, _e3984.z).xy, _e3984.z);
                                                        phi_15484_ = vec2<f32>(((_e4053.x * -0.7373688f) - (_e4053.y * 0.6754903f)), ((_e4053.x * 0.6754903f) + (_e4053.y * -0.7373688f)));
                                                        phi_15482_ = (_e4055 + _e4067);
                                                        phi_15481_ = (_e4057 + (_e4067 * _e4077));
                                                        phi_15480_ = (_e4059 + 1i);
                                                    }
                                                }
                                                let _e4092 = local_89;
                                                let _e4094 = local_90;
                                                phi_15483_ = (_e4092 / _e4094);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4099 = global.member_22[2u];
                                                    let _e4100 = i32(_e4099);
                                                    if (_e4100 <= 0i) {
                                                        let _e4104 = clamp(_e4016, _e4028.xy, _e4028.zw);
                                                        let _e4109 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4104.x, _e4104.y, _e3984.z).xy, _e3984.z);
                                                        phi_15479_ = _e4109;
                                                        break;
                                                    }
                                                    let _e4111 = ((_e4016 / _e4019) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4112 = floor(_e4111);
                                                    let _e4113 = (_e4111 - _e4112);
                                                    let _e4115 = (_e4100 == 1i);
                                                    if _e4115 {
                                                        let _e4136 = (_e4113 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e4136);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e4136);
                                                        let _e4142 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e4113) / _e4142) - vec2<f32>(1f, 1f));
                                                        let _e4146 = local_11[1i];
                                                        local_12[1i] = ((_e4113 / _e4146) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4116 = (_e4113 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e4116);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e4116);
                                                        let _e4124 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e4113 * 2f)) / _e4124) - vec2<f32>(2f, 2f));
                                                        let _e4129 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e4113) / _e4129);
                                                        let _e4132 = local_11[2i];
                                                        local_12[2i] = ((_e4113 / _e4132) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4151 = select(3i, 2i, _e4115);
                                                    phi_15472_ = 0f;
                                                    phi_15469_ = 0i;
                                                    loop {
                                                        let _e4153 = phi_15472_;
                                                        let _e4155 = phi_15469_;
                                                        local_91 = _e4153;
                                                        if (_e4155 < _e4151) {
                                                            phi_15478_ = _e4153;
                                                            phi_15475_ = 0i;
                                                            loop {
                                                                let _e4158 = phi_15478_;
                                                                let _e4160 = phi_15475_;
                                                                local_107 = _e4158;
                                                                if (_e4160 < _e4151) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4164 = local_12[_e4160][0u];
                                                                    let _e4167 = local_12[_e4155][1u];
                                                                    let _e4173 = clamp((_e4019 * ((_e4112 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4164, _e4167))), _e4028.xy, _e4028.zw);
                                                                    let _e4176 = local_11[_e4160][0u];
                                                                    let _e4179 = local_11[_e4155][1u];
                                                                    let _e4185 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4173.x, _e4173.y, _e3984.z).xy, _e3984.z);
                                                                    phi_15478_ = (_e4158 + ((_e4176 * _e4179) * _e4185));
                                                                    phi_15475_ = (_e4160 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4903 = local_107;
                                                            phi_15472_ = _e4903;
                                                            phi_15469_ = (_e4155 + 1i);
                                                        }
                                                    }
                                                    let _e4191 = local_91;
                                                    phi_15479_ = (_e4191 * select(0.0069444445f, 0.0625f, _e4115));
                                                    break;
                                                }
                                            }
                                            let _e4194 = phi_15479_;
                                            phi_15483_ = _e4194;
                                            break;
                                        }
                                    }
                                    let _e4196 = phi_15483_;
                                    phi_15485_ = _e4196;
                                    break;
                                }
                                let _e4197 = (_e3906 - _e3946);
                                let _e4200 = global.member_21[3u];
                                if (_e4197 >= u32(_e4200)) {
                                    phi_15485_ = 1f;
                                    break;
                                }
                                let _e4205 = global.member_27[_e4197];
                                let _e4208 = global.member_28[_e4197];
                                let _e4210 = _e4205.xyz;
                                let _e4213 = (_e4205.w * length((_e1082 - _e4210)));
                                let _e4216 = global.member_25[0u];
                                let _e4222 = global.member_25[1u];
                                let _e4226 = (((_e1082 + (_e1089 * (_e4213 * _e4216))) + (_e3920 * (_e4213 * _e4222))) - _e4210);
                                let _e4227 = abs(_e4226);
                                let _e4230 = (_e4227.x >= _e4227.y);
                                phi_9382_ = _e4230;
                                if _e4230 {
                                    phi_9382_ = (_e4227.x >= _e4227.z);
                                }
                                let _e4234 = phi_9382_;
                                if _e4234 {
                                    phi_15451_ = select(1i, 0i, (_e4226.x > 0f));
                                    phi_15449_ = _e4227.x;
                                } else {
                                    let _e4236 = (_e4227.y >= _e4227.z);
                                    if _e4236 {
                                        phi_15452_ = select(3i, 2i, (_e4226.y > 0f));
                                    } else {
                                        phi_15452_ = select(5i, 4i, (_e4226.z > 0f));
                                    }
                                    let _e4244 = phi_15452_;
                                    phi_15451_ = _e4244;
                                    phi_15449_ = select(_e4227.z, _e4227.y, _e4236);
                                }
                                let _e4250 = phi_15451_;
                                let _e4252 = phi_15449_;
                                if (_e4252 <= 0f) {
                                    phi_15485_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4255 = local_13[_e4250];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4258 = local_14[_e4250];
                                let _e4263 = global.member_24[2u];
                                let _e4266 = (vec2<f32>(dot(_e4226, _e4255), dot(_e4226, _e4258)) / vec2((_e4252 * _e4263)));
                                let _e4270 = (_e4208.z + (_e4208.w / _e4252));
                                if (_e4270 > 1f) {
                                    phi_15485_ = 1f;
                                    break;
                                }
                                let _e4285 = global.member_24;
                                let _e4286 = _e4285.xy;
                                let _e4288 = (_e4208.xy + (vec2<f32>(f32((_e4250 - (i32(floor((f32(_e4250) / f32(3i)))) * 3i))), f32((_e4250 / 3i))) * _e4286));
                                let _e4298 = global.member_25[3u];
                                let _e4300 = (_e4288 + (vec2<f32>((0.5f + (0.5f * _e4266.x)), (0.5f - (0.5f * _e4266.y))) * _e4286));
                                let _e4302 = global.member_22;
                                let _e4303 = _e4302.xy;
                                let _e4304 = (_e4303 * 0.5f);
                                let _e4305 = (_e4288 + _e4304);
                                let _e4307 = ((_e4288 + _e4286) - _e4304);
                                let _e4312 = vec4<f32>(_e4305.x, _e4305.y, _e4307.x, _e4307.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4316 = global.member_25[2u];
                                        let _e4317 = i32(_e4316);
                                        if (_e4317 > 0i) {
                                            let _e4322 = global.member_10[3u];
                                            let _e4330 = (fract((52.982918f * fract(dot((_e3837 + vec2((5.588238f * _e4322))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_15468_ = vec2<f32>(cos(_e4330), sin(_e4330));
                                            phi_15466_ = 0f;
                                            phi_15465_ = 0f;
                                            phi_15464_ = 0i;
                                            loop {
                                                let _e4337 = phi_15468_;
                                                let _e4339 = phi_15466_;
                                                let _e4341 = phi_15465_;
                                                let _e4343 = phi_15464_;
                                                local_92 = _e4341;
                                                local_93 = _e4339;
                                                if (_e4343 < _e4317) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4347 = ((f32(_e4343) + 0.5f) * (1f / f32(_e4317)));
                                                    let _e4351 = (1f - (0.5f * _e4347));
                                                    let _e4356 = clamp((_e4300 + ((_e4337 * sqrt(_e4347)) * (_e4303 * _e4298))), _e4312.xy, _e4312.zw);
                                                    let _e4361 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4356.x, _e4356.y, _e4270).xy, _e4270);
                                                    phi_15468_ = vec2<f32>(((_e4337.x * -0.7373688f) - (_e4337.y * 0.6754903f)), ((_e4337.x * 0.6754903f) + (_e4337.y * -0.7373688f)));
                                                    phi_15466_ = (_e4339 + _e4351);
                                                    phi_15465_ = (_e4341 + (_e4351 * _e4361));
                                                    phi_15464_ = (_e4343 + 1i);
                                                }
                                            }
                                            let _e4376 = local_92;
                                            let _e4378 = local_93;
                                            phi_15467_ = (_e4376 / _e4378);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4383 = global.member_22[2u];
                                                let _e4384 = i32(_e4383);
                                                if (_e4384 <= 0i) {
                                                    let _e4388 = clamp(_e4300, _e4312.xy, _e4312.zw);
                                                    let _e4393 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4388.x, _e4388.y, _e4270).xy, _e4270);
                                                    phi_15463_ = _e4393;
                                                    break;
                                                }
                                                let _e4395 = ((_e4300 / _e4303) + vec2<f32>(0.5f, 0.5f));
                                                let _e4396 = floor(_e4395);
                                                let _e4397 = (_e4395 - _e4396);
                                                let _e4399 = (_e4384 == 1i);
                                                if _e4399 {
                                                    let _e4420 = (_e4397 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e4420);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e4420);
                                                    let _e4426 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e4397) / _e4426) - vec2<f32>(1f, 1f));
                                                    let _e4430 = local_9[1i];
                                                    local_10[1i] = ((_e4397 / _e4430) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4400 = (_e4397 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e4400);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e4400);
                                                    let _e4408 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e4397 * 2f)) / _e4408) - vec2<f32>(2f, 2f));
                                                    let _e4413 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e4397) / _e4413);
                                                    let _e4416 = local_9[2i];
                                                    local_10[2i] = ((_e4397 / _e4416) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4435 = select(3i, 2i, _e4399);
                                                phi_15456_ = 0f;
                                                phi_15453_ = 0i;
                                                loop {
                                                    let _e4437 = phi_15456_;
                                                    let _e4439 = phi_15453_;
                                                    local_94 = _e4437;
                                                    if (_e4439 < _e4435) {
                                                        phi_15462_ = _e4437;
                                                        phi_15459_ = 0i;
                                                        loop {
                                                            let _e4442 = phi_15462_;
                                                            let _e4444 = phi_15459_;
                                                            local_108 = _e4442;
                                                            if (_e4444 < _e4435) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4448 = local_10[_e4444][0u];
                                                                let _e4451 = local_10[_e4439][1u];
                                                                let _e4457 = clamp((_e4303 * ((_e4396 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4448, _e4451))), _e4312.xy, _e4312.zw);
                                                                let _e4460 = local_9[_e4444][0u];
                                                                let _e4463 = local_9[_e4439][1u];
                                                                let _e4469 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4457.x, _e4457.y, _e4270).xy, _e4270);
                                                                phi_15462_ = (_e4442 + ((_e4460 * _e4463) * _e4469));
                                                                phi_15459_ = (_e4444 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4922 = local_108;
                                                        phi_15456_ = _e4922;
                                                        phi_15453_ = (_e4439 + 1i);
                                                    }
                                                }
                                                let _e4475 = local_94;
                                                phi_15463_ = (_e4475 * select(0.0069444445f, 0.0625f, _e4399));
                                                break;
                                            }
                                        }
                                        let _e4478 = phi_15463_;
                                        phi_15467_ = _e4478;
                                        break;
                                    }
                                }
                                let _e4480 = phi_15467_;
                                phi_15485_ = _e4480;
                                break;
                            }
                        }
                        let _e4482 = phi_15485_;
                        phi_15564_ = (_e3941 * _e4482);
                    }
                    let _e4485 = phi_15564_;
                    let _e4486 = dot(_e1074, _e3920);
                    local_106 = (_e3888 + (((_e1869 * max(_e4486, 0f)) * _e4485) + (_e4485 * ((pow(max(dot(_e1074, normalize((_e3920 + _e1084))), 0f), _e3532) * _e3536) * step(0f, _e4486)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4889 = local_106;
                    phi_15228_ = _e4889;
                    phi_15224_ = (_e3890 + bitcast<u32>(1i));
                }
            }
            let _e4933 = local_109;
            phi_15226_ = _e4933;
        }
        let _e4504 = phi_15226_;
        phi_15225_ = _e4504;
    } else {
        let _e1909 = textureSample(global_33, global_7, _e460);
        let _e1912 = global_10.member_4[0u];
        let _e1915 = clamp((_e1912 * _e1909.z), 0f, 1f);
        let _e1918 = global_10.member_4[1u];
        let _e1921 = clamp((_e1918 * _e1909.y), 0.045f, 1f);
        phi_14548_ = _e1915;
        phi_14530_ = _e1921;
        if (_e926 > 0f) {
            phi_14548_ = mix(_e1915, _e924.y, _e926);
            phi_14530_ = mix(_e1921, max(_e924.x, 0.045f), _e926);
        }
        let _e1929 = phi_14548_;
        let _e1931 = phi_14530_;
        let _e1932 = (_e1931 * _e1931);
        let _e1934 = (_e1869 * (1f - _e1929));
        let _e1936 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1869, vec3(_e1929));
        let _e1937 = (_e1065 > 0f);
        phi_14575_ = _e1074;
        if _e1937 {
            let _e1938 = dpdx(_e1082);
            let _e1939 = dpdy(_e1082);
            let _e1940 = cross(_e1938, _e1939);
            phi_14576_ = _e1074;
            if (dot(_e1940, _e1940) > 0.00000000000000000001f) {
                phi_14576_ = normalize(((normalize(_e1940) * select(1f, -1f, (dot(_e1940, _e1084) < 0f))) + (_e1074 - _e929)));
            }
            let _e1952 = phi_14576_;
            phi_14575_ = _e1952;
        }
        let _e1954 = phi_14575_;
        let _e1956 = max(dot(_e1954, _e1084), 0.0001f);
        let _e1959 = dot(_e1954, _e1078);
        let _e1960 = clamp(_e1959, 0f, 1f);
        let _e1962 = clamp(dot(_e1954, _e1086), 0f, 1f);
        let _e1964 = clamp(dot(_e1084, _e1086), 0f, 1f);
        phi_14580_ = _e1956;
        phi_14579_ = _e1964;
        if _e1937 {
            phi_14580_ = max(_e1956, 0.5f);
            phi_14579_ = max(_e1964, 0.5f);
        }
        let _e1968 = phi_14580_;
        let _e1970 = phi_14579_;
        let _e1973 = (vec3<f32>(1f, 1f, 1f) - _e1936);
        let _e1975 = (_e1936 + (_e1973 * pow((1f - _e1970), 5f)));
        let _e1976 = (_e1932 * _e1932);
        let _e1978 = (_e1976 - 1f);
        let _e1980 = (((_e1962 * _e1962) * _e1978) + 1f);
        let _e1985 = (1f - _e1976);
        let _e1988 = sqrt((((_e1968 * _e1968) * _e1985) + _e1976));
        let _e2007 = ((((((vec3<f32>(1f, 1f, 1f) - _e1975) * _e1934) * clamp(dot(_e1074, _e1078), 0f, 1f)) + (((_e1975 * ((_e1976 / ((3.1415927f * _e1980) * _e1980)) * (0.5f / max(((_e1960 * _e1988) + (_e1968 * sqrt((((_e1960 * _e1960) * _e1985) + _e1976)))), 0.00001f)))) * 3.1415927f) * _e1960)) * _e1876) * _e1867);
        phi_14708_ = _e2007;
        if _e1937 {
            phi_14708_ = (_e2007 + (((((_e1934 * _e1876) * _e1867) * _e1065) * clamp(-(_e1959), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1084), _e1078), 0f, 1f), 3f)))));
        }
        let _e2023 = phi_14708_;
        let _e2026 = global.member_29[0u];
        if (_e2026 > 0.5f) {
            let _e2070 = textureSample(global_8, global_9, (((vec2<f32>(_e1968, _e1931) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2073 = global.member_29;
            let _e2080 = ((_e2073.z * _e1074.x) - (_e2073.w * _e1074.z));
            let _e2084 = ((_e2073.w * _e1074.x) + (_e2073.z * _e1074.z));
            let _e2088 = (1.092548f * _e2080);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1074.y), (0.488603f * _e2084), (0.488603f * _e2080), (_e2088 * _e1074.y), ((1.092548f * _e1074.y) * _e2084), (0.315392f * (((3f * _e2084) * _e2084) - 1f)), (_e2088 * _e2084), (0.546274f * ((_e2080 * _e2080) - (_e1074.y * _e1074.y))));
            phi_14612_ = vec3<f32>(0f, 0f, 0f);
            phi_14611_ = 0i;
            loop {
                let _e2103 = phi_14612_;
                let _e2105 = phi_14611_;
                local_49 = _e2103;
                if (_e2105 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2109 = textureLoad(global_6, (vec2<i32>(496i, 256i) + vec2<i32>(_e2105, 0i)), 0i);
                    let _e2112 = local_8[_e2105];
                    phi_14612_ = (_e2103 + (_e2109.xyz * _e2112));
                    phi_14611_ = (_e2105 + 1i);
                }
            }
            let _e2117 = local_49;
            let _e2121 = global.member_29[1u];
            let _e2124 = reflect(-(_e1084), _e1954);
            let _e2141 = vec2<f32>(((atan2(((_e2073.z * _e2124.x) - (_e2073.w * _e2124.z)), -(((_e2073.w * _e2124.x) + (_e2073.z * _e2124.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2124.y, -1f, 1f)) * 0.31830987f));
            let _e2142 = (_e1931 * 5f);
            let _e2144 = min(i32(_e2142), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2146 = local_6[_e2144];
            let _e2150 = ((_e2141 * vec2<f32>(_e2146.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2151 = floor(_e2150);
            let _e2152 = (_e2150 - _e2151);
            let _e2154 = i32(_e2151.x);
            let _e2156 = i32(_e2151.y);
            phi_14615_ = _e2154;
            if (_e2154 < 0i) {
                phi_14615_ = (_e2154 + _e2146.z);
            }
            let _e2161 = phi_14615_;
            phi_14616_ = _e2161;
            if (_e2161 >= _e2146.z) {
                phi_14616_ = (_e2161 - _e2146.z);
            }
            let _e2166 = phi_14616_;
            let _e2167 = (_e2166 + 1i);
            let _e2169 = select(_e2167, 0i, (_e2167 == _e2146.z));
            let _e2173 = min((_e2156 + 1i), (_e2146.w - 1i));
            let _e2174 = max(_e2156, 0i);
            let _e2175 = _e2146.xy;
            let _e2178 = textureLoad(global_6, (_e2175 + vec2<i32>(_e2166, _e2174)), 0i);
            let _e2182 = textureLoad(global_6, (_e2175 + vec2<i32>(_e2169, _e2174)), 0i);
            let _e2186 = textureLoad(global_6, (_e2175 + vec2<i32>(_e2166, _e2173)), 0i);
            let _e2190 = textureLoad(global_6, (_e2175 + vec2<i32>(_e2169, _e2173)), 0i);
            let _e2193 = vec3(_e2152.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2201 = local_7[(_e2144 + 1i)];
            let _e2205 = ((_e2141 * vec2<f32>(_e2201.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2206 = floor(_e2205);
            let _e2207 = (_e2205 - _e2206);
            let _e2209 = i32(_e2206.x);
            let _e2211 = i32(_e2206.y);
            phi_14622_ = _e2209;
            if (_e2209 < 0i) {
                phi_14622_ = (_e2209 + _e2201.z);
            }
            let _e2216 = phi_14622_;
            phi_14623_ = _e2216;
            if (_e2216 >= _e2201.z) {
                phi_14623_ = (_e2216 - _e2201.z);
            }
            let _e2221 = phi_14623_;
            let _e2222 = (_e2221 + 1i);
            let _e2224 = select(_e2222, 0i, (_e2222 == _e2201.z));
            let _e2228 = min((_e2211 + 1i), (_e2201.w - 1i));
            let _e2229 = max(_e2211, 0i);
            let _e2230 = _e2201.xy;
            let _e2233 = textureLoad(global_6, (_e2230 + vec2<i32>(_e2221, _e2229)), 0i);
            let _e2237 = textureLoad(global_6, (_e2230 + vec2<i32>(_e2224, _e2229)), 0i);
            let _e2241 = textureLoad(global_6, (_e2230 + vec2<i32>(_e2221, _e2228)), 0i);
            let _e2245 = textureLoad(global_6, (_e2230 + vec2<i32>(_e2224, _e2228)), 0i);
            let _e2248 = vec3(_e2207.x);
            phi_14666_ = (max(_e2117, vec3<f32>(0f, 0f, 0f)) * _e2121);
            phi_14654_ = _e2070.xy;
            phi_14630_ = (mix(mix(mix(_e2178.xyz, _e2182.xyz, _e2193), mix(_e2186.xyz, _e2190.xyz, _e2193), vec3(_e2152.y)), mix(mix(_e2233.xyz, _e2237.xyz, _e2248), mix(_e2241.xyz, _e2245.xyz, _e2248), vec3(_e2207.y)), vec3((_e2142 - f32(_e2144)))) * _e2121);
        } else {
            let _e2029 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e1931) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2042 = global.member_9;
            let _e2043 = _e2042.xyz;
            let _e2045 = global.member_8;
            let _e2046 = _e2045.xyz;
            let _e2054 = global.member_8[3u];
            let _e2055 = (mix(_e2043, _e2046, vec3(((_e1074.y * 0.5f) + 0.5f))) * _e2054);
            phi_14666_ = _e2055;
            phi_14654_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2029.x * _e2029.x), exp2((-9.28f * _e1968))) * _e2029.x) + _e2029.y)) + _e2029.zw);
            phi_14630_ = mix((mix(_e2043, _e2046, vec3(((reflect(-(_e1084), _e1954).y * 0.5f) + 0.5f))) * _e2054), _e2055, vec3(_e1931));
        }
        let _e2260 = phi_14666_;
        let _e2262 = phi_14654_;
        let _e2264 = phi_14630_;
        phi_4780_ = _e1877;
        if _e1877 {
            let _e2267 = global.member_33[2u];
            phi_4780_ = (_e2267 > 0.5f);
        }
        let _e2270 = phi_4780_;
        phi_14675_ = _e2264;
        if _e2270 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2273 = global.member_31;
                    let _e2274 = _e2273.xyz;
                    let _e2277 = global.member_33[0u];
                    let _e2282 = global.member_31[3u];
                    let _e2291 = global.member_32[1u];
                    let _e2297 = global.member_32[0u];
                    let _e2300 = (((_e2297 * (1f - smoothstep((_e2277 * 0.5f), _e2277, abs((dot(_e2274, _e1082) - _e2282))))) * smoothstep(0.5f, 0.9f, dot(_e1089, _e2274))) * (1f - smoothstep((_e2291 * 0.5f), _e2291, _e1931)));
                    if (_e2300 <= 0f) {
                        phi_14651_ = _e2264;
                        break;
                    }
                    let _e2307 = global.member_32[3u];
                    let _e2309 = (_e1082 + ((_e1074 - (_e2274 * dot(_e1074, _e2274))) * _e2307));
                    let _e2311 = global.member_30;
                    let _e2316 = (_e2311 * vec4<f32>(_e2309.x, _e2309.y, _e2309.z, 1f));
                    let _e2328 = global.member_32[2u];
                    phi_14650_ = 0f;
                    phi_14649_ = vec3<f32>(0f, 0f, 0f);
                    phi_14648_ = 0i;
                    loop {
                        let _e2331 = phi_14650_;
                        let _e2333 = phi_14649_;
                        let _e2335 = phi_14648_;
                        local_50 = _e2333;
                        local_51 = _e2331;
                        if (_e2335 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2337 = f32(_e2335);
                            let _e2342 = (_e2337 * 2.3999631f);
                            let _e2346 = global.member_33[1u];
                            let _e2351 = ((((vec2<f32>(_e2316.x, -(_e2316.y)) / vec2(_e2316.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2342) * _e2346), sin(_e2342)) * (sqrt(((_e2337 + 0.5f) * 0.083333336f)) * (_e2328 * _e1931))));
                            let _e2353 = min(_e2351, (vec2<f32>(1f, 1f) - _e2351));
                            let _e2357 = smoothstep(0f, 0.04f, min(_e2353.x, _e2353.y));
                            let _e2359 = textureSampleLevel(global_24, global_7, clamp(_e2351, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2360 = _e2359.xyz;
                            phi_14650_ = (_e2331 + (_e2359.w * _e2357));
                            phi_14649_ = (_e2333 + ((_e2360 / (vec3<f32>(1f, 1f, 1f) - min(_e2360, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2357));
                            phi_14648_ = (_e2335 + 1i);
                        }
                    }
                    let _e2371 = local_50;
                    let _e2374 = local_51;
                    phi_14651_ = mix(_e2264, ((_e2371 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2264 * (1f - (_e2374 * 0.083333336f)))), vec3(_e2300));
                    break;
                }
            }
            let _e2382 = phi_14651_;
            phi_14675_ = _e2382;
        }
        let _e2384 = phi_14675_;
        let _e2389 = ((_e1936 * _e2262.x) + vec3(_e2262.y));
        let _e2391 = ((vec3<f32>(1f, 1f, 1f) - _e2389) * _e1934);
        let _e2396 = (_e2023 + (((_e2391 * _e2260) + (_e2389 * _e2384)) * _e1907));
        switch bitcast<i32>(0u) {
            default: {
                let _e2400 = global.member_35[0u];
                if (_e2400 < 0.5f) {
                    phi_14804_ = 1f;
                    phi_14794_ = vec3<f32>(0f, 1f, 0f);
                    phi_14785_ = vec3<f32>(0f, 0f, 0f);
                    phi_14776_ = 1f;
                    phi_14768_ = vec3<f32>(0f, 0f, 0f);
                    phi_14761_ = vec3<f32>(0f, 0f, 0f);
                    phi_14754_ = vec2<f32>(0f, 0f);
                    phi_14753_ = false;
                    break;
                }
                let _e2402 = i32(_e2400);
                let _e2405 = global.member_35[1u];
                let _e2406 = i32(_e2405);
                let _e2407 = (_e2402 * _e2406);
                let _e2410 = global.member_35[3u];
                let _e2412 = i32((_e2410 + 0.5f));
                let _e2413 = global_3;
                let _e2419 = global.member_35[2u];
                let _e2423 = f32((1i << bitcast<u32>(i32(_e2419))));
                let _e2425 = (vec2<f32>(vec2<i32>(_e2413.xy)) / vec2(_e2423));
                let _e2427 = vec2<i32>(floor(_e2425));
                let _e2429 = (_e2425 - vec2<f32>(_e2427));
                let _e2430 = length(_e1083);
                let _e2433 = fwidth(_e2430);
                phi_14728_ = vec3<f32>(0f, 0f, 0f);
                phi_14723_ = vec3<f32>(0f, 0f, 0f);
                phi_14721_ = vec2<f32>(0f, 0f);
                phi_14719_ = 0f;
                phi_14716_ = vec3<f32>(0f, 0f, 0f);
                phi_14714_ = vec3<f32>(0f, 0f, 0f);
                phi_14713_ = 0f;
                phi_14712_ = 0f;
                phi_14711_ = 0i;
                loop {
                    let _e2438 = phi_14728_;
                    let _e2440 = phi_14723_;
                    let _e2442 = phi_14721_;
                    let _e2444 = phi_14719_;
                    let _e2446 = phi_14716_;
                    let _e2448 = phi_14714_;
                    let _e2450 = phi_14713_;
                    let _e2452 = phi_14712_;
                    let _e2454 = phi_14711_;
                    local_52 = _e2452;
                    local_53 = _e2452;
                    local_54 = _e2450;
                    local_55 = _e2448;
                    local_56 = _e2448;
                    local_57 = _e2448;
                    local_58 = _e2452;
                    local_59 = _e2452;
                    local_60 = _e2452;
                    local_61 = _e2446;
                    local_62 = _e2444;
                    local_63 = _e2452;
                    local_64 = _e2442;
                    local_65 = _e2440;
                    local_66 = _e2442;
                    local_67 = _e2438;
                    local_68 = _e2452;
                    local_69 = _e2452;
                    local_70 = _e2442;
                    if (_e2454 < 4i) {
                        let _e2459 = vec2<i32>((_e2454 & 1i), (_e2454 >> bitcast<u32>(1i)));
                        let _e2464 = min((_e2427 + _e2459), vec2<i32>((_e2402 - 1i), (_e2406 - 1i)));
                        let _e2468 = ((_e2464.y * _e2402) + _e2464.x);
                        let _e2471 = global_5.member[_e2468];
                        if (abs((bitcast<f32>((_e2471 & 4294967040u)) - _e2430)) > (((0.01f * _e2430) + 0.01f) + ((1.5f * _e2433) * _e2423))) {
                            phi_15646_ = _e2438;
                            phi_15644_ = _e2440;
                            phi_15642_ = _e2442;
                            phi_15639_ = _e2444;
                            phi_15636_ = _e2446;
                            phi_15632_ = _e2448;
                            phi_15627_ = _e2450;
                            phi_15622_ = _e2452;
                            continue;
                        }
                        let _e2479 = mix((vec2<f32>(1f, 1f) - _e2429), _e2429, vec2<f32>(_e2459));
                        let _e2483 = max((_e2479.x * _e2479.y), 0.01f);
                        phi_15635_ = _e2448;
                        if ((_e2412 & 1i) != 0i) {
                            let _e2494 = global_5.member[(_e2407 + _e2468)];
                            let _e2495 = unpack2x16snorm(_e2494);
                            let _e2501 = ((1f - abs(_e2495.x)) - abs(_e2495.y));
                            let _e2502 = vec3<f32>(_e2495.x, _e2495.y, _e2501);
                            phi_14733_ = _e2502;
                            if (_e2501 < 0f) {
                                let _e2512 = ((vec2<f32>(1f, 1f) - abs(_e2502.yx)) * vec2<f32>(select(-1f, 1f, (_e2495.x >= 0f)), select(-1f, 1f, (_e2495.y >= 0f))));
                                let _e2517 = vec3<f32>(_e2512.x, _e2502.y, _e2502.z);
                                phi_14733_ = vec3<f32>(_e2517.x, _e2512.y, _e2517.z);
                            }
                            let _e2524 = phi_14733_;
                            phi_15635_ = (_e2448 + (normalize(_e2524) * _e2483));
                        }
                        let _e2529 = phi_15635_;
                        phi_15641_ = _e2444;
                        phi_15638_ = _e2446;
                        if ((_e2412 & 2i) != 0i) {
                            let _e2536 = global_5.member[((2i * _e2407) + _e2468)];
                            let _e2561 = global_5.member[((3i * _e2407) + _e2468)];
                            phi_15641_ = (_e2444 + (_e2483 * bitcast<f32>(_e2561)));
                            phi_15638_ = (_e2446 + ((vec3<f32>(f32((_e2536 & 511u)), f32(((_e2536 >> bitcast<u32>(9i)) & 511u)), f32(((_e2536 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2536 >> bitcast<u32>(27i))) - 24i)))) * _e2483));
                        }
                        let _e2566 = phi_15641_;
                        let _e2568 = phi_15638_;
                        phi_15647_ = _e2438;
                        phi_15645_ = _e2440;
                        phi_15643_ = _e2442;
                        if ((_e2412 & 4i) != 0i) {
                            let _e2575 = global_5.member[((5i * _e2407) + _e2468)];
                            let _e2576 = unpack2x16float(_e2575);
                            let _e2583 = global_5.member[((4i * _e2407) + _e2468)];
                            let _e2610 = global_5.member[((6i * _e2407) + _e2468)];
                            phi_15647_ = (_e2438 + ((vec3<f32>(f32((_e2610 & 511u)), f32(((_e2610 >> bitcast<u32>(9i)) & 511u)), f32(((_e2610 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2610 >> bitcast<u32>(27i))) - 24i)))) * (_e2483 * _e2576.y)));
                            phi_15645_ = (_e2440 + ((vec3<f32>(f32((_e2583 & 511u)), f32(((_e2583 >> bitcast<u32>(9i)) & 511u)), f32(((_e2583 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2583 >> bitcast<u32>(27i))) - 24i)))) * (_e2483 * _e2576.x)));
                            phi_15643_ = (_e2442 + (_e2576 * _e2483));
                        }
                        let _e2634 = phi_15647_;
                        let _e2636 = phi_15645_;
                        let _e2638 = phi_15643_;
                        phi_15646_ = _e2634;
                        phi_15644_ = _e2636;
                        phi_15642_ = _e2638;
                        phi_15639_ = _e2566;
                        phi_15636_ = _e2568;
                        phi_15632_ = _e2529;
                        phi_15627_ = (_e2450 + (_e2483 * f32((_e2471 & 255u))));
                        phi_15622_ = (_e2452 + _e2483);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2640 = phi_15646_;
                        let _e2642 = phi_15644_;
                        let _e2644 = phi_15642_;
                        let _e2646 = phi_15639_;
                        let _e2648 = phi_15636_;
                        let _e2650 = phi_15632_;
                        let _e2652 = phi_15627_;
                        let _e2654 = phi_15622_;
                        phi_14728_ = _e2640;
                        phi_14723_ = _e2642;
                        phi_14721_ = _e2644;
                        phi_14719_ = _e2646;
                        phi_14716_ = _e2648;
                        phi_14714_ = _e2650;
                        phi_14713_ = _e2652;
                        phi_14712_ = _e2654;
                        phi_14711_ = (_e2454 + 1i);
                    }
                }
                let _e2657 = local_52;
                if (_e2657 < 0.0001f) {
                    phi_14804_ = 1f;
                    phi_14794_ = vec3<f32>(0f, 1f, 0f);
                    phi_14785_ = vec3<f32>(0f, 0f, 0f);
                    phi_14776_ = 1f;
                    phi_14768_ = vec3<f32>(0f, 0f, 0f);
                    phi_14761_ = vec3<f32>(0f, 0f, 0f);
                    phi_14754_ = vec2<f32>(0f, 0f);
                    phi_14753_ = false;
                    break;
                }
                let _e2660 = local_53;
                let _e2663 = local_54;
                let _e2666 = local_55;
                let _e2668 = local_56;
                phi_14803_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e2666, _e2668) > 0.00000001f) {
                    let _e2672 = local_57;
                    phi_14803_ = normalize(_e2672);
                }
                let _e2675 = phi_14803_;
                let _e2677 = local_58;
                let _e2679 = local_59;
                let _e2681 = local_60;
                let _e2684 = local_61;
                let _e2687 = local_62;
                let _e2689 = local_63;
                let _e2692 = local_64;
                if (_e2692.x > 0.00001f) {
                    let _e2697 = local_65;
                    phi_14724_ = (_e2697 / vec3(_e2692.x));
                } else {
                    phi_14724_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e2700 = phi_14724_;
                let _e2702 = local_66;
                if (_e2702.y > 0.00001f) {
                    let _e2707 = local_67;
                    phi_14729_ = (_e2707 / vec3(_e2702.y));
                } else {
                    phi_14729_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e2710 = phi_14729_;
                let _e2712 = local_68;
                let _e2714 = local_69;
                let _e2717 = local_70;
                phi_14804_ = (_e2663 / (255f * _e2660));
                phi_14794_ = _e2675;
                phi_14785_ = (_e2684 / vec3<f32>(_e2677, _e2679, _e2681));
                phi_14776_ = (_e2687 / _e2689);
                phi_14768_ = _e2700;
                phi_14761_ = _e2710;
                phi_14754_ = (_e2717 / vec2<f32>(_e2712, _e2714));
                phi_14753_ = true;
                break;
            }
        }
        let _e2720 = phi_14804_;
        let _e2722 = phi_14794_;
        let _e2724 = phi_14785_;
        let _e2726 = phi_14776_;
        let _e2728 = phi_14768_;
        let _e2730 = phi_14761_;
        let _e2732 = phi_14754_;
        let _e2734 = phi_14753_;
        phi_15034_ = _e2396;
        if _e2734 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2738 = global.member_35[3u];
                    let _e2740 = i32((_e2738 + 0.5f));
                    let _e2742 = ((_e2740 & 1i) != 0i);
                    local_71 = _e2742;
                    local_72 = _e2740;
                    if _e2742 {
                        phi_14814_ = max(vec3(_e2720), (((((((_e1934 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e2720) + ((_e1934 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e2720) + ((_e1934 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e2720));
                    } else {
                        phi_14814_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e2757 = phi_14814_;
                    let _e2758 = (_e2260 * _e2757);
                    if ((_e2740 & 2i) == 0i) {
                        phi_14815_ = _e2758;
                        break;
                    }
                    let _e2765 = global.member_36[1u];
                    phi_14815_ = mix(_e2758, (_e2724 + (_e2758 * _e2726)), vec3(_e2765));
                    break;
                }
            }
            let _e2769 = phi_14815_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e2774 = local_71;
                    phi_14854_ = _e2384;
                    if _e2774 {
                        let _e2777 = sqrt(clamp((1f - _e2720), 0f, 1f));
                        phi_14854_ = (_e2384 * smoothstep(((_e2777 - 0.2f) - _e1931), _e2777, dot(_e2722, reflect(-(_e1084), _e1954))));
                    }
                    let _e2784 = phi_14854_;
                    let _e2786 = local_72;
                    if ((_e2786 & 4i) == 0i) {
                        phi_14855_ = _e2784;
                        break;
                    }
                    let _e2791 = global.member_36[3u];
                    let _e2792 = max(_e2791, 0.01f);
                    let _e2795 = clamp((_e1931 / (0.5f * _e2792)), 0f, 1f);
                    let _e2807 = global.member_36[2u];
                    phi_14855_ = mix(_e2784, mix(_e2728, _e2730, vec3(_e2795)), vec3(clamp(((mix(_e2732.x, _e2732.y, _e2795) * (1f - smoothstep((0.6f * _e2792), _e2792, _e1931))) * _e2807), 0f, 1f)));
                    break;
                }
            }
            let _e2813 = phi_14855_;
            phi_15034_ = (_e2396 + (((_e2391 * (_e2769 - _e2260)) + (_e2389 * (_e2813 - _e2384))) * _e1907));
        }
        let _e2822 = phi_15034_;
        let _e2825 = global.member_13[3u];
        phi_15229_ = _e2822;
        if (_e2825 > 0.5f) {
            let _e2828 = global.member_11;
            let _e2833 = global.member_11[3u];
            let _e2835 = global_3;
            let _e2836 = _e2835.xy;
            let _e2838 = global.member_12;
            let _e2843 = global.member_13;
            let _e2846 = clamp(floor((_e2836 * _e2838.xy)), vec2<f32>(0f, 0f), (_e2843.xy - vec2<f32>(1f, 1f)));
            let _e2851 = global.member_12[2u];
            let _e2855 = global.member_12[3u];
            let _e2860 = global.member_13[2u];
            let _e2865 = global.member_13[1u];
            let _e2871 = global.member_13[0u];
            let _e2875 = u32(((((clamp(floor(((log2(max((dot(_e2828.xyz, _e1082) + _e2833), 0.000001f)) * _e2851) + _e2855)), 0f, (_e2860 - 1f)) * _e2865) + _e2846.y) * _e2871) + _e2846.x));
            let _e2882 = global_22.member[(_e2875 >> bitcast<u32>(2i))][(_e2875 & 3u)];
            let _e2883 = (_e2882 & 65535u);
            phi_15033_ = _e2822;
            phi_14884_ = _e2883;
            loop {
                let _e2887 = phi_15033_;
                let _e2889 = phi_14884_;
                local_105 = _e2887;
                if (_e2889 < (_e2883 + (_e2882 >> bitcast<u32>(16i)))) {
                    let _e2892 = (_e2889 / 3u);
                    let _e2899 = global_23.member[(_e2892 >> bitcast<u32>(2i))][(_e2892 & 3u)];
                    let _e2905 = ((_e2899 >> bitcast<u32>(((_e2889 - (_e2892 * 3u)) * 10u))) & 1023u);
                    let _e2908 = global_18.member[_e2905];
                    let _e2910 = (_e2908.xyz - _e1082);
                    let _e2911 = dot(_e2910, _e2910);
                    let _e2913 = (_e2911 * _e2908.w);
                    let _e2916 = clamp((1f - (_e2913 * _e2913)), 0f, 1f);
                    let _e2919 = (_e2910 * inverseSqrt(max(_e2911, 0.00000001f)));
                    let _e2922 = global_20.member[_e2905];
                    let _e2925 = global_21.member[_e2905];
                    let _e2933 = clamp(((dot(-(_e2919), _e2925.xyz) * _e2922.w) + _e2925.w), 0f, 1f);
                    let _e2940 = (_e2922.xyz * ((((_e2916 * _e2916) * _e2933) * _e2933) / max(_e2911, 0.0001f)));
                    phi_15031_ = _e2940;
                    if _e1092 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2944 = global.member_21[2u];
                                let _e2945 = u32(_e2944);
                                if (_e2905 < _e2945) {
                                    let _e2949 = global.member_26[_e2905];
                                    let _e2952 = global.member_15[_e2905];
                                    let _e2961 = (_e2949.z * max((_e2952 * vec4<f32>(_e1082.x, _e1082.y, _e1082.z, 1f)).w, 0f));
                                    let _e2964 = global.member_25[0u];
                                    let _e2970 = global.member_25[1u];
                                    let _e2973 = ((_e1082 + (_e1089 * (_e2961 * _e2964))) + (_e2919 * (_e2961 * _e2970)));
                                    let _e2978 = (_e2952 * vec4<f32>(_e2973.x, _e2973.y, _e2973.z, 1f));
                                    if (_e2978.w <= 0f) {
                                        phi_14921_ = 1f;
                                        break;
                                    }
                                    let _e2983 = (_e2978.xyz / vec3(_e2978.w));
                                    let _e2985 = (_e2983.x < 0f);
                                    phi_11935_ = _e2985;
                                    if !(_e2985) {
                                        phi_11935_ = (_e2983.x > 1f);
                                    }
                                    let _e2989 = phi_11935_;
                                    phi_11942_ = _e2989;
                                    if !(_e2989) {
                                        phi_11942_ = (_e2983.y < 0f);
                                    }
                                    let _e2994 = phi_11942_;
                                    phi_11949_ = _e2994;
                                    if !(_e2994) {
                                        phi_11949_ = (_e2983.y > 1f);
                                    }
                                    let _e2999 = phi_11949_;
                                    phi_11956_ = _e2999;
                                    if !(_e2999) {
                                        phi_11956_ = (_e2983.z > 1f);
                                    }
                                    let _e3004 = phi_11956_;
                                    if _e3004 {
                                        phi_14921_ = 1f;
                                        break;
                                    }
                                    let _e3007 = _e2949.xy;
                                    let _e3009 = global.member_23;
                                    let _e3010 = _e3009.zw;
                                    let _e3013 = global.member_25[3u];
                                    let _e3015 = (_e3007 + (_e2983.xy * _e3010));
                                    let _e3017 = global.member_22;
                                    let _e3018 = _e3017.xy;
                                    let _e3019 = (_e3018 * 0.5f);
                                    let _e3020 = (_e3007 + _e3019);
                                    let _e3022 = ((_e3007 + _e3010) - _e3019);
                                    let _e3027 = vec4<f32>(_e3020.x, _e3020.y, _e3022.x, _e3022.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3031 = global.member_25[2u];
                                            let _e3032 = i32(_e3031);
                                            if (_e3032 > 0i) {
                                                let _e3037 = global.member_10[3u];
                                                let _e3045 = (fract((52.982918f * fract(dot((_e2836 + vec2((5.588238f * _e3037))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_14920_ = vec2<f32>(cos(_e3045), sin(_e3045));
                                                phi_14918_ = 0f;
                                                phi_14917_ = 0f;
                                                phi_14916_ = 0i;
                                                loop {
                                                    let _e3052 = phi_14920_;
                                                    let _e3054 = phi_14918_;
                                                    let _e3056 = phi_14917_;
                                                    let _e3058 = phi_14916_;
                                                    local_73 = _e3056;
                                                    local_74 = _e3054;
                                                    if (_e3058 < _e3032) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3062 = ((f32(_e3058) + 0.5f) * (1f / f32(_e3032)));
                                                        let _e3066 = (1f - (0.5f * _e3062));
                                                        let _e3071 = clamp((_e3015 + ((_e3052 * sqrt(_e3062)) * (_e3018 * _e3013))), _e3027.xy, _e3027.zw);
                                                        let _e3076 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3071.x, _e3071.y, _e2983.z).xy, _e2983.z);
                                                        phi_14920_ = vec2<f32>(((_e3052.x * -0.7373688f) - (_e3052.y * 0.6754903f)), ((_e3052.x * 0.6754903f) + (_e3052.y * -0.7373688f)));
                                                        phi_14918_ = (_e3054 + _e3066);
                                                        phi_14917_ = (_e3056 + (_e3066 * _e3076));
                                                        phi_14916_ = (_e3058 + 1i);
                                                    }
                                                }
                                                let _e3091 = local_73;
                                                let _e3093 = local_74;
                                                phi_14919_ = (_e3091 / _e3093);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3098 = global.member_22[2u];
                                                    let _e3099 = i32(_e3098);
                                                    if (_e3099 <= 0i) {
                                                        let _e3103 = clamp(_e3015, _e3027.xy, _e3027.zw);
                                                        let _e3108 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3103.x, _e3103.y, _e2983.z).xy, _e2983.z);
                                                        phi_14915_ = _e3108;
                                                        break;
                                                    }
                                                    let _e3110 = ((_e3015 / _e3018) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3111 = floor(_e3110);
                                                    let _e3112 = (_e3110 - _e3111);
                                                    let _e3114 = (_e3099 == 1i);
                                                    if _e3114 {
                                                        let _e3135 = (_e3112 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3135);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3135);
                                                        let _e3141 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3112) / _e3141) - vec2<f32>(1f, 1f));
                                                        let _e3145 = local_2[1i];
                                                        local_3[1i] = ((_e3112 / _e3145) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3115 = (_e3112 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3115);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3115);
                                                        let _e3123 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3112 * 2f)) / _e3123) - vec2<f32>(2f, 2f));
                                                        let _e3128 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3112) / _e3128);
                                                        let _e3131 = local_2[2i];
                                                        local_3[2i] = ((_e3112 / _e3131) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3150 = select(3i, 2i, _e3114);
                                                    phi_14908_ = 0f;
                                                    phi_14905_ = 0i;
                                                    loop {
                                                        let _e3152 = phi_14908_;
                                                        let _e3154 = phi_14905_;
                                                        local_75 = _e3152;
                                                        if (_e3154 < _e3150) {
                                                            phi_14914_ = _e3152;
                                                            phi_14911_ = 0i;
                                                            loop {
                                                                let _e3157 = phi_14914_;
                                                                let _e3159 = phi_14911_;
                                                                local_103 = _e3157;
                                                                if (_e3159 < _e3150) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3163 = local_3[_e3159][0u];
                                                                    let _e3166 = local_3[_e3154][1u];
                                                                    let _e3172 = clamp((_e3018 * ((_e3111 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3163, _e3166))), _e3027.xy, _e3027.zw);
                                                                    let _e3175 = local_2[_e3159][0u];
                                                                    let _e3178 = local_2[_e3154][1u];
                                                                    let _e3184 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3172.x, _e3172.y, _e2983.z).xy, _e2983.z);
                                                                    phi_14914_ = (_e3157 + ((_e3175 * _e3178) * _e3184));
                                                                    phi_14911_ = (_e3159 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4825 = local_103;
                                                            phi_14908_ = _e4825;
                                                            phi_14905_ = (_e3154 + 1i);
                                                        }
                                                    }
                                                    let _e3190 = local_75;
                                                    phi_14915_ = (_e3190 * select(0.0069444445f, 0.0625f, _e3114));
                                                    break;
                                                }
                                            }
                                            let _e3193 = phi_14915_;
                                            phi_14919_ = _e3193;
                                            break;
                                        }
                                    }
                                    let _e3195 = phi_14919_;
                                    phi_14921_ = _e3195;
                                    break;
                                }
                                let _e3196 = (_e2905 - _e2945);
                                let _e3199 = global.member_21[3u];
                                if (_e3196 >= u32(_e3199)) {
                                    phi_14921_ = 1f;
                                    break;
                                }
                                let _e3204 = global.member_27[_e3196];
                                let _e3207 = global.member_28[_e3196];
                                let _e3209 = _e3204.xyz;
                                let _e3212 = (_e3204.w * length((_e1082 - _e3209)));
                                let _e3215 = global.member_25[0u];
                                let _e3221 = global.member_25[1u];
                                let _e3225 = (((_e1082 + (_e1089 * (_e3212 * _e3215))) + (_e2919 * (_e3212 * _e3221))) - _e3209);
                                let _e3226 = abs(_e3225);
                                let _e3229 = (_e3226.x >= _e3226.y);
                                phi_12028_ = _e3229;
                                if _e3229 {
                                    phi_12028_ = (_e3226.x >= _e3226.z);
                                }
                                let _e3233 = phi_12028_;
                                if _e3233 {
                                    phi_14887_ = select(1i, 0i, (_e3225.x > 0f));
                                    phi_14885_ = _e3226.x;
                                } else {
                                    let _e3235 = (_e3226.y >= _e3226.z);
                                    if _e3235 {
                                        phi_14888_ = select(3i, 2i, (_e3225.y > 0f));
                                    } else {
                                        phi_14888_ = select(5i, 4i, (_e3225.z > 0f));
                                    }
                                    let _e3243 = phi_14888_;
                                    phi_14887_ = _e3243;
                                    phi_14885_ = select(_e3226.z, _e3226.y, _e3235);
                                }
                                let _e3249 = phi_14887_;
                                let _e3251 = phi_14885_;
                                if (_e3251 <= 0f) {
                                    phi_14921_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3254 = local_4[_e3249];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3257 = local_5[_e3249];
                                let _e3262 = global.member_24[2u];
                                let _e3265 = (vec2<f32>(dot(_e3225, _e3254), dot(_e3225, _e3257)) / vec2((_e3251 * _e3262)));
                                let _e3269 = (_e3207.z + (_e3207.w / _e3251));
                                if (_e3269 > 1f) {
                                    phi_14921_ = 1f;
                                    break;
                                }
                                let _e3284 = global.member_24;
                                let _e3285 = _e3284.xy;
                                let _e3287 = (_e3207.xy + (vec2<f32>(f32((_e3249 - (i32(floor((f32(_e3249) / f32(3i)))) * 3i))), f32((_e3249 / 3i))) * _e3285));
                                let _e3297 = global.member_25[3u];
                                let _e3299 = (_e3287 + (vec2<f32>((0.5f + (0.5f * _e3265.x)), (0.5f - (0.5f * _e3265.y))) * _e3285));
                                let _e3301 = global.member_22;
                                let _e3302 = _e3301.xy;
                                let _e3303 = (_e3302 * 0.5f);
                                let _e3304 = (_e3287 + _e3303);
                                let _e3306 = ((_e3287 + _e3285) - _e3303);
                                let _e3311 = vec4<f32>(_e3304.x, _e3304.y, _e3306.x, _e3306.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3315 = global.member_25[2u];
                                        let _e3316 = i32(_e3315);
                                        if (_e3316 > 0i) {
                                            let _e3321 = global.member_10[3u];
                                            let _e3329 = (fract((52.982918f * fract(dot((_e2836 + vec2((5.588238f * _e3321))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_14904_ = vec2<f32>(cos(_e3329), sin(_e3329));
                                            phi_14902_ = 0f;
                                            phi_14901_ = 0f;
                                            phi_14900_ = 0i;
                                            loop {
                                                let _e3336 = phi_14904_;
                                                let _e3338 = phi_14902_;
                                                let _e3340 = phi_14901_;
                                                let _e3342 = phi_14900_;
                                                local_76 = _e3340;
                                                local_77 = _e3338;
                                                if (_e3342 < _e3316) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3346 = ((f32(_e3342) + 0.5f) * (1f / f32(_e3316)));
                                                    let _e3350 = (1f - (0.5f * _e3346));
                                                    let _e3355 = clamp((_e3299 + ((_e3336 * sqrt(_e3346)) * (_e3302 * _e3297))), _e3311.xy, _e3311.zw);
                                                    let _e3360 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3355.x, _e3355.y, _e3269).xy, _e3269);
                                                    phi_14904_ = vec2<f32>(((_e3336.x * -0.7373688f) - (_e3336.y * 0.6754903f)), ((_e3336.x * 0.6754903f) + (_e3336.y * -0.7373688f)));
                                                    phi_14902_ = (_e3338 + _e3350);
                                                    phi_14901_ = (_e3340 + (_e3350 * _e3360));
                                                    phi_14900_ = (_e3342 + 1i);
                                                }
                                            }
                                            let _e3375 = local_76;
                                            let _e3377 = local_77;
                                            phi_14903_ = (_e3375 / _e3377);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3382 = global.member_22[2u];
                                                let _e3383 = i32(_e3382);
                                                if (_e3383 <= 0i) {
                                                    let _e3387 = clamp(_e3299, _e3311.xy, _e3311.zw);
                                                    let _e3392 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3387.x, _e3387.y, _e3269).xy, _e3269);
                                                    phi_14899_ = _e3392;
                                                    break;
                                                }
                                                let _e3394 = ((_e3299 / _e3302) + vec2<f32>(0.5f, 0.5f));
                                                let _e3395 = floor(_e3394);
                                                let _e3396 = (_e3394 - _e3395);
                                                let _e3398 = (_e3383 == 1i);
                                                if _e3398 {
                                                    let _e3419 = (_e3396 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3419);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3419);
                                                    let _e3425 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3396) / _e3425) - vec2<f32>(1f, 1f));
                                                    let _e3429 = local[1i];
                                                    local_1[1i] = ((_e3396 / _e3429) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3399 = (_e3396 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3399);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3399);
                                                    let _e3407 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3396 * 2f)) / _e3407) - vec2<f32>(2f, 2f));
                                                    let _e3412 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3396) / _e3412);
                                                    let _e3415 = local[2i];
                                                    local_1[2i] = ((_e3396 / _e3415) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3434 = select(3i, 2i, _e3398);
                                                phi_14892_ = 0f;
                                                phi_14889_ = 0i;
                                                loop {
                                                    let _e3436 = phi_14892_;
                                                    let _e3438 = phi_14889_;
                                                    local_78 = _e3436;
                                                    if (_e3438 < _e3434) {
                                                        phi_14898_ = _e3436;
                                                        phi_14895_ = 0i;
                                                        loop {
                                                            let _e3441 = phi_14898_;
                                                            let _e3443 = phi_14895_;
                                                            local_104 = _e3441;
                                                            if (_e3443 < _e3434) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3447 = local_1[_e3443][0u];
                                                                let _e3450 = local_1[_e3438][1u];
                                                                let _e3456 = clamp((_e3302 * ((_e3395 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3447, _e3450))), _e3311.xy, _e3311.zw);
                                                                let _e3459 = local[_e3443][0u];
                                                                let _e3462 = local[_e3438][1u];
                                                                let _e3468 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3456.x, _e3456.y, _e3269).xy, _e3269);
                                                                phi_14898_ = (_e3441 + ((_e3459 * _e3462) * _e3468));
                                                                phi_14895_ = (_e3443 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4844 = local_104;
                                                        phi_14892_ = _e4844;
                                                        phi_14889_ = (_e3438 + 1i);
                                                    }
                                                }
                                                let _e3474 = local_78;
                                                phi_14899_ = (_e3474 * select(0.0069444445f, 0.0625f, _e3398));
                                                break;
                                            }
                                        }
                                        let _e3477 = phi_14899_;
                                        phi_14903_ = _e3477;
                                        break;
                                    }
                                }
                                let _e3479 = phi_14903_;
                                phi_14921_ = _e3479;
                                break;
                            }
                        }
                        let _e3481 = phi_14921_;
                        phi_15031_ = (_e2940 * _e3481);
                    }
                    let _e3484 = phi_15031_;
                    let _e3486 = normalize((_e2919 + _e1084));
                    let _e3488 = clamp(dot(_e1074, _e2919), 0f, 1f);
                    let _e3490 = clamp(dot(_e1074, _e3486), 0f, 1f);
                    let _e3496 = (_e1936 + (_e1973 * pow((1f - clamp(dot(_e1084, _e3486), 0f, 1f)), 5f)));
                    let _e3499 = (((_e3490 * _e3490) * _e1978) + 1f);
                    local_102 = (_e2887 + (((((vec3<f32>(1f, 1f, 1f) - _e3496) * _e1934) + ((_e3496 * ((_e1976 / ((3.1415927f * _e3499) * _e3499)) * (0.5f / max(((_e3488 * _e1988) + (_e1968 * sqrt((((_e3488 * _e3488) * _e1985) + _e1976)))), 0.00001f)))) * 3.1415927f)) * _e3488) * _e3484));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4811 = local_102;
                    phi_15033_ = _e4811;
                    phi_14884_ = (_e2889 + bitcast<u32>(1i));
                }
            }
            let _e4855 = local_105;
            phi_15229_ = _e4855;
        }
        let _e3524 = phi_15229_;
        phi_15225_ = _e3524;
    }
    let _e4506 = phi_15225_;
    let _e4509 = global_10.member_1[1u];
    let _e4513 = global_10.member_5;
    let _e4515 = textureSample(global_34, global_7, _e460);
    let _e4518 = global_32;
    let _e4524 = -(length(_e1083));
    let _e4527 = global.member_7[3u];
    let _e4533 = global.member_9[3u];
    phi_15293_ = (1f - exp((_e4524 * _e4527)));
    if (_e4533 != 0f) {
        let _e4537 = (_e4533 * (_e1082 - _e1081).y);
        if (abs(_e4537) < 0.0001f) {
            phi_15290_ = (1f - (0.5f * _e4537));
        } else {
            phi_15290_ = ((1f - exp(min(-(_e4537), 60f))) / _e4537);
        }
        let _e4548 = phi_15290_;
        let _e4552 = global.member_6[1u];
        let _e4555 = global.member_6[3u];
        phi_15293_ = (1f - exp(((_e4524 * (_e4527 * exp(min((-(_e4533) * (_e4552 - _e4555)), 30f)))) * _e4548)));
    }
    let _e4566 = phi_15293_;
    let _e4568 = global.member_7;
    let _e4571 = mix((mix(_e4506, _e1869, vec3(_e4509)) + ((_e4513.xyz * _e4515.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4518.yzw))), _e4568.xyz, vec3(_e4566));
    let _e4574 = global.member_33[3u];
    phi_15294_ = _e4571;
    if (_e4574 > 0.5f) {
        phi_15294_ = (_e4571 / (vec3<f32>(1f, 1f, 1f) + _e4571));
    }
    let _e4579 = phi_15294_;
    global_35 = vec4<f32>(_e4579.x, _e4579.y, _e4579.z, _e507);
    let _e4584 = global_37;
    let _e4585 = global_38;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4585.w <= 0f) {
                phi_15448_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_15448_ = (((_e4585.xy / vec2(_e4585.w)) - (_e4584.xy / vec2(_e4584.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4599 = phi_15448_;
    global_36 = _e4599;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(10) param_8: vec4<f32>, @location(2) param_9: vec2<f32>, @location(9) param_10: vec4<f32>, @location(14) param_11: vec4<f32>, @location(3) param_12: vec4<f32>, @builtin(front_facing) param_13: bool, @location(5) param_14: vec4<f32>, @location(6) param_15: vec4<f32>, @location(7) param_16: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_11 = param_1;
    global_12 = param_2;
    global_13 = param_3;
    global_15 = param_4;
    global_16 = param_5;
    global_17 = param_6;
    global_19 = param_7;
    global_25 = param_8;
    global_26 = param_9;
    global_27 = param_10;
    global_28 = param_11;
    global_30 = param_12;
    global_31 = param_13;
    global_32 = param_14;
    global_37 = param_15;
    global_38 = param_16;
    function_();
    let _e36 = global_35;
    let _e37 = global_36;
    return FragmentOutput(_e36, _e37);
}
