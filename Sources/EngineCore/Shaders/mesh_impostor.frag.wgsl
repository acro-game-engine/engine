// Generated from mesh_impostor.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 1406b3c93a897ba4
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
@group(2) @binding(14) 
var global_5: texture_2d<f32>;
@group(2) @binding(17) 
var global_6: sampler;
@group(2) @binding(15) 
var global_7: texture_2d<f32>;
@group(2) @binding(23) 
var global_8: sampler;
@group(2) @binding(2) 
var<uniform> global_9: type_43;
var<private> global_10: vec3<f32>;
var<private> global_11: vec4<f32>;
var<private> global_12: vec3<f32>;
@group(2) @binding(11) 
var global_13: texture_2d<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
var<private> global_16: vec3<f32>;
@group(2) @binding(3) 
var<uniform> global_17: type_47;
var<private> global_18: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_19: type_47;
@group(2) @binding(5) 
var<uniform> global_20: type_47;
@group(2) @binding(6) 
var<uniform> global_21: type_51;
@group(2) @binding(7) 
var<uniform> global_22: type_51;
@group(2) @binding(12) 
var global_23: texture_2d<f32>;
var<private> global_24: vec4<f32>;
var<private> global_25: vec2<f32>;
var<private> global_26: vec4<f32>;
var<private> global_27: vec4<f32>;
@group(2) @binding(9) 
var global_28: texture_2d<f32>;
var<private> global_29: vec4<f32>;
var<private> global_30: bool;
var<private> global_31: vec4<f32>;
@group(2) @binding(10) 
var global_32: texture_2d<f32>;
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
    var phi_11596_: vec3<f32>;
    var phi_11598_: vec3<f32>;
    var phi_11601_: vec3<f32>;
    var phi_11607_: vec3<f32>;
    var phi_11605_: f32;
    var local_22: vec3<f32>;
    var phi_12599_: vec2<f32>;
    var phi_12524_: f32;
    var phi_11926_: vec3<f32>;
    var phi_11608_: vec3<f32>;
    var phi_12406_: vec4<f32>;
    var phi_11609_: vec3<f32>;
    var phi_11611_: vec2<f32>;
    var phi_11612_: vec3<f32>;
    var phi_11745_: vec3<f32>;
    var phi_11744_: vec3<f32>;
    var phi_11742_: vec3<f32>;
    var phi_11739_: f32;
    var phi_3650_: bool;
    var phi_11855_: vec3<f32>;
    var phi_11746_: i32;
    var phi_6319_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11748_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6509_: bool;
    var phi_6516_: bool;
    var phi_6523_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11765_: vec2<f32>;
    var phi_11763_: f32;
    var phi_11762_: f32;
    var phi_11761_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11753_: f32;
    var phi_11750_: i32;
    var phi_11759_: f32;
    var phi_11756_: i32;
    var local_33: f32;
    var phi_11760_: f32;
    var phi_11764_: f32;
    var phi_11766_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11777_: f32;
    var phi_6995_: bool;
    var phi_7002_: bool;
    var phi_7009_: bool;
    var local_38: f32;
    var phi_11795_: vec2<f32>;
    var phi_11793_: f32;
    var phi_11792_: f32;
    var phi_11791_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11783_: f32;
    var phi_11780_: i32;
    var phi_11789_: f32;
    var phi_11786_: i32;
    var local_41: f32;
    var phi_11790_: f32;
    var phi_11794_: f32;
    var phi_11796_: f32;
    var phi_11822_: f32;
    var phi_11819_: vec3<f32>;
    var phi_11821_: f32;
    var phi_11818_: vec3<f32>;
    var phi_11824_: vec3<f32>;
    var phi_11823_: f32;
    var local_42: f32;
    var local_43: f32;
    var phi_11884_: f32;
    var phi_11883_: f32;
    var phi_11882_: f32;
    var phi_11881_: i32;
    var phi_11891_: f32;
    var phi_11899_: f32;
    var phi_11895_: f32;
    var phi_11890_: f32;
    var phi_11886_: i32;
    var phi_13333_: f32;
    var phi_7498_: bool;
    var phi_7506_: bool;
    var local_44: f32;
    var phi_13337_: f32;
    var phi_13345_: f32;
    var phi_13344_: f32;
    var phi_13342_: f32;
    var phi_13334_: f32;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_11885_: f32;
    var phi_11904_: f32;
    var phi_12719_: f32;
    var phi_12718_: f32;
    var phi_12666_: vec3<f32>;
    var phi_12352_: f32;
    var phi_12460_: f32;
    var phi_12821_: f32;
    var phi_12675_: f32;
    var phi_12657_: f32;
    var phi_12703_: vec3<f32>;
    var phi_12702_: vec3<f32>;
    var phi_12707_: f32;
    var phi_12706_: f32;
    var phi_12835_: vec3<f32>;
    var phi_12739_: vec3<f32>;
    var phi_12738_: i32;
    var local_49: vec3<f32>;
    var phi_12742_: i32;
    var phi_12743_: i32;
    var phi_12749_: i32;
    var phi_12750_: i32;
    var phi_12793_: vec3<f32>;
    var phi_12781_: vec2<f32>;
    var phi_12757_: vec3<f32>;
    var phi_4176_: bool;
    var phi_12777_: f32;
    var phi_12776_: vec3<f32>;
    var phi_12775_: i32;
    var local_50: vec3<f32>;
    var local_51: f32;
    var phi_12778_: vec3<f32>;
    var phi_12802_: vec3<f32>;
    var phi_12957_: vec3<f32>;
    var phi_12838_: u32;
    var phi_10159_: bool;
    var phi_10166_: bool;
    var phi_10173_: bool;
    var phi_10180_: bool;
    var phi_12874_: vec2<f32>;
    var phi_12872_: f32;
    var phi_12871_: f32;
    var phi_12870_: i32;
    var local_52: f32;
    var local_53: f32;
    var phi_12862_: f32;
    var phi_12859_: i32;
    var phi_12868_: f32;
    var phi_12865_: i32;
    var local_54: f32;
    var phi_12869_: f32;
    var phi_12873_: f32;
    var phi_10252_: bool;
    var phi_12842_: i32;
    var phi_12841_: i32;
    var phi_12839_: f32;
    var phi_12858_: vec2<f32>;
    var phi_12856_: f32;
    var phi_12855_: f32;
    var phi_12854_: i32;
    var local_55: f32;
    var local_56: f32;
    var phi_12846_: f32;
    var phi_12843_: i32;
    var phi_12852_: f32;
    var phi_12849_: i32;
    var local_57: f32;
    var phi_12853_: f32;
    var phi_12857_: f32;
    var phi_12875_: f32;
    var phi_12955_: vec3<f32>;
    var phi_13012_: vec3<f32>;
    var phi_13000_: vec3<f32>;
    var phi_12999_: i32;
    var local_58: vec3<f32>;
    var phi_13001_: vec3<f32>;
    var phi_13011_: vec3<f32>;
    var phi_13008_: u32;
    var phi_8110_: bool;
    var phi_8117_: bool;
    var phi_8124_: bool;
    var phi_8131_: bool;
    var phi_13221_: vec2<f32>;
    var phi_13219_: f32;
    var phi_13218_: f32;
    var phi_13217_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_13209_: f32;
    var phi_13206_: i32;
    var phi_13215_: f32;
    var phi_13212_: i32;
    var local_61: f32;
    var phi_13216_: f32;
    var phi_13220_: f32;
    var phi_8203_: bool;
    var phi_13189_: i32;
    var phi_13188_: i32;
    var phi_13186_: f32;
    var phi_13205_: vec2<f32>;
    var phi_13203_: f32;
    var phi_13202_: f32;
    var phi_13201_: i32;
    var local_62: f32;
    var local_63: f32;
    var phi_13193_: f32;
    var phi_13190_: i32;
    var phi_13199_: f32;
    var phi_13196_: i32;
    var local_64: f32;
    var phi_13200_: f32;
    var phi_13204_: f32;
    var phi_13222_: f32;
    var phi_13288_: vec3<f32>;
    var phi_13010_: vec3<f32>;
    var phi_13009_: vec3<f32>;
    var phi_13055_: f32;
    var phi_13058_: f32;
    var phi_13059_: vec3<f32>;
    var phi_13185_: vec2<f32>;
    var local_65: vec2<f32>;
    var local_66: f32;
    var local_67: f32;
    var local_68: f32;
    var local_69: f32;
    var local_70: f32;
    var local_71: f32;
    var local_72: vec3<f32>;
    var local_73: f32;
    var local_74: f32;
    var local_75: vec3<f32>;
    var local_76: vec3<f32>;
    var local_77: f32;
    var local_78: f32;
    var local_79: vec3<f32>;

    let _e260 = global_24[3u];
    let _e261 = global_10;
    let _e262 = global_14;
    let _e264 = global_15;
    let _e266 = global_16;
    let _e269 = normalize(vec3<f32>(dot(_e261, _e262), dot(_e261, _e264), dot(_e261, _e266)));
    let _e270 = global_25;
    let _e271 = global_26;
    let _e272 = _e271.xy;
    let _e273 = _e271.zw;
    let _e275 = global_27[0u];
    let _e277 = floor((_e275 + 0.5f));
    let _e279 = floor((_e277 / _e260));
    let _e282 = vec2<f32>((_e277 - (_e260 * _e279)), _e279);
    let _e283 = clamp(_e270, vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e289 = vec2(_e260);
    let _e291 = textureSample(global_13, global_6, ((_e282 + vec2<f32>(_e283.x, (1f - _e283.y))) / _e289));
    let _e296 = global_27[1u];
    let _e298 = floor((_e296 + 0.5f));
    let _e300 = floor((_e298 / _e260));
    let _e303 = vec2<f32>((_e298 - (_e260 * _e300)), _e300);
    let _e304 = clamp(_e272, vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e311 = textureSample(global_13, global_6, ((_e303 + vec2<f32>(_e304.x, (1f - _e304.y))) / _e289));
    let _e316 = global_27[2u];
    let _e318 = floor((_e316 + 0.5f));
    let _e320 = floor((_e318 / _e260));
    let _e323 = vec2<f32>((_e318 - (_e260 * _e320)), _e320);
    let _e324 = clamp(_e273, vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e331 = textureSample(global_13, global_6, ((_e323 + vec2<f32>(_e324.x, (1f - _e324.y))) / _e289));
    let _e335 = global_12;
    let _e337 = vec2((_e260 - 1f));
    let _e340 = (((_e282 / _e337) * 2f) - vec2<f32>(1f, 1f));
    let _e344 = ((_e340.x + _e340.y) * 0.5f);
    let _e346 = ((_e340.x - _e340.y) * 0.5f);
    let _e352 = normalize(vec3<f32>(_e344, ((1f - abs(_e344)) - abs(_e346)), _e346));
    if (_e352.y > 0.999f) {
        phi_11596_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_11596_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e352));
    }
    let _e358 = phi_11596_;
    let _e373 = (((_e303 / _e337) * 2f) - vec2<f32>(1f, 1f));
    let _e377 = ((_e373.x + _e373.y) * 0.5f);
    let _e379 = ((_e373.x - _e373.y) * 0.5f);
    let _e385 = normalize(vec3<f32>(_e377, ((1f - abs(_e377)) - abs(_e379)), _e379));
    if (_e385.y > 0.999f) {
        phi_11598_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_11598_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e385));
    }
    let _e391 = phi_11598_;
    let _e406 = (((_e323 / _e337) * 2f) - vec2<f32>(1f, 1f));
    let _e410 = ((_e406.x + _e406.y) * 0.5f);
    let _e412 = ((_e406.x - _e406.y) * 0.5f);
    let _e418 = normalize(vec3<f32>(_e410, ((1f - abs(_e410)) - abs(_e412)), _e412));
    if (_e418.y > 0.999f) {
        phi_11601_ = vec3<f32>(1f, 0f, 0f);
    } else {
        phi_11601_ = normalize(cross(vec3<f32>(0f, 1f, 0f), _e418));
    }
    let _e424 = phi_11601_;
    let _e437 = clamp((_e270 + ((vec2<f32>(dot(_e269, _e358), dot(_e269, cross(_e352, _e358))) * ((((_e291.w * 2f) - 1f) - dot(_e335, _e352)) / max(dot(_e269, _e352), 0.25f))) * 0.5f)), vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e443 = ((_e282 + vec2<f32>(_e437.x, (1f - _e437.y))) / _e289);
    let _e444 = clamp((_e272 + ((vec2<f32>(dot(_e269, _e391), dot(_e269, cross(_e385, _e391))) * ((((_e311.w * 2f) - 1f) - dot(_e335, _e385)) / max(dot(_e269, _e385), 0.25f))) * 0.5f)), vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e450 = ((_e303 + vec2<f32>(_e444.x, (1f - _e444.y))) / _e289);
    let _e451 = clamp((_e273 + ((vec2<f32>(dot(_e269, _e424), dot(_e269, cross(_e418, _e424))) * ((((_e331.w * 2f) - 1f) - dot(_e335, _e418)) / max(dot(_e269, _e418), 0.25f))) * 0.5f)), vec2<f32>(0.004f, 0.004f), vec2<f32>(0.996f, 0.996f));
    let _e457 = ((_e323 + vec2<f32>(_e451.x, (1f - _e451.y))) / _e289);
    let _e458 = textureSample(global_28, global_6, _e443);
    let _e460 = global_24[0u];
    let _e462 = textureSample(global_28, global_6, _e450);
    let _e464 = global_24[1u];
    let _e467 = textureSample(global_28, global_6, _e457);
    let _e469 = global_24[2u];
    let _e471 = (((_e458 * _e460) + (_e462 * _e464)) + (_e467 * _e469));
    let _e472 = global_29;
    let _e473 = _e472.xyz;
    let _e475 = global_9.member;
    let _e478 = _e471.xyz;
    let _e479 = ((_e473 * _e475.xyz) * _e478);
    let _e482 = global_9.member[3u];
    let _e487 = global_9.member_6[0u];
    if ((_e482 * _e471.w) < _e487) {
        discard;
    }
    let _e490 = global_29[3u];
    let _e493 = global_9.member_1[0u];
    phi_11607_ = _e479;
    if (_e493 > 0.5f) {
        let _e495 = global_18;
        let _e498 = floor((_e495.xz * vec2<f32>(0.5f, 0.5f)));
        let _e502 = abs((_e498.x + _e498.y));
        phi_11607_ = (_e479 * select(0.75f, 1f, ((_e502 - (floor((_e502 / 2f)) * 2f)) < 0.5f)));
    }
    let _e511 = phi_11607_;
    let _e514 = global_9.member_3[3u];
    phi_12599_ = vec2<f32>(0f, 0f);
    phi_12524_ = 0f;
    phi_11926_ = _e511;
    if (_e514 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e519 = global_9.member_2[3u];
                let _e521 = vec4<f32>(_e519, _e514, 0f, 0f).xyy;
                let _e523 = floor((_e521 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e525 = (_e521 - (_e523 * 65536f));
                let _e527 = floor((_e525 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e529 = (_e525 - (_e527 * 256f));
                let _e541 = (_e523.y - 128f);
                let _e548 = (floor((_e541 * 0.03125f)) * 0.33333334f);
                let _e552 = normalize(_e261);
                let _e553 = global_11;
                let _e554 = _e553.xyz;
                let _e555 = dot(_e552, _e554);
                let _e561 = ((_e555 / max(length((_e554 - (_e552 * _e555))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e529.x, _e527.x, _e523.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_65 = (vec2<f32>(_e529.y, _e527.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e561) < -2f) {
                    phi_11605_ = 0f;
                    break;
                }
                let _e564 = (_e335 * (4f * exp2(((_e541 - (floor((_e541 / 32f)) * 32f)) * 0.33333334f))));
                let _e565 = floor(_e564);
                let _e566 = (_e564 - _e565);
                let _e570 = ((_e566 * _e566) * (vec3<f32>(3f, 3f, 3f) - (_e566 * 2f)));
                let _e572 = bitcast<vec3<u32>>(vec3<i32>(_e565));
                let _e581 = ((((_e572.x * 1597334677u) ^ (_e572.y * 3812015801u)) ^ (_e572.z * 2798796415u)) * 1597334677u);
                let _e590 = bitcast<vec3<u32>>(vec3<i32>((_e565 + vec3<f32>(1f, 0f, 0f))));
                let _e599 = ((((_e590.x * 1597334677u) ^ (_e590.y * 3812015801u)) ^ (_e590.z * 2798796415u)) * 1597334677u);
                let _e610 = bitcast<vec3<u32>>(vec3<i32>((_e565 + vec3<f32>(0f, 1f, 0f))));
                let _e619 = ((((_e610.x * 1597334677u) ^ (_e610.y * 3812015801u)) ^ (_e610.z * 2798796415u)) * 1597334677u);
                let _e628 = bitcast<vec3<u32>>(vec3<i32>((_e565 + vec3<f32>(1f, 1f, 0f))));
                let _e637 = ((((_e628.x * 1597334677u) ^ (_e628.y * 3812015801u)) ^ (_e628.z * 2798796415u)) * 1597334677u);
                let _e649 = bitcast<vec3<u32>>(vec3<i32>((_e565 + vec3<f32>(0f, 0f, 1f))));
                let _e658 = ((((_e649.x * 1597334677u) ^ (_e649.y * 3812015801u)) ^ (_e649.z * 2798796415u)) * 1597334677u);
                let _e667 = bitcast<vec3<u32>>(vec3<i32>((_e565 + vec3<f32>(1f, 0f, 1f))));
                let _e676 = ((((_e667.x * 1597334677u) ^ (_e667.y * 3812015801u)) ^ (_e667.z * 2798796415u)) * 1597334677u);
                let _e686 = bitcast<vec3<u32>>(vec3<i32>((_e565 + vec3<f32>(0f, 1f, 1f))));
                let _e695 = ((((_e686.x * 1597334677u) ^ (_e686.y * 3812015801u)) ^ (_e686.z * 2798796415u)) * 1597334677u);
                let _e704 = bitcast<vec3<u32>>(vec3<i32>((_e565 + vec3<f32>(1f, 1f, 1f))));
                let _e713 = ((((_e704.x * 1597334677u) ^ (_e704.y * 3812015801u)) ^ (_e704.z * 2798796415u)) * 1597334677u);
                let _e726 = ((_e564 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e727 = floor(_e726);
                let _e728 = (_e726 - _e727);
                let _e732 = ((_e728 * _e728) * (vec3<f32>(3f, 3f, 3f) - (_e728 * 2f)));
                let _e734 = bitcast<vec3<u32>>(vec3<i32>(_e727));
                let _e743 = ((((_e734.x * 1597334677u) ^ (_e734.y * 3812015801u)) ^ (_e734.z * 2798796415u)) * 1597334677u);
                let _e752 = bitcast<vec3<u32>>(vec3<i32>((_e727 + vec3<f32>(1f, 0f, 0f))));
                let _e761 = ((((_e752.x * 1597334677u) ^ (_e752.y * 3812015801u)) ^ (_e752.z * 2798796415u)) * 1597334677u);
                let _e772 = bitcast<vec3<u32>>(vec3<i32>((_e727 + vec3<f32>(0f, 1f, 0f))));
                let _e781 = ((((_e772.x * 1597334677u) ^ (_e772.y * 3812015801u)) ^ (_e772.z * 2798796415u)) * 1597334677u);
                let _e790 = bitcast<vec3<u32>>(vec3<i32>((_e727 + vec3<f32>(1f, 1f, 0f))));
                let _e799 = ((((_e790.x * 1597334677u) ^ (_e790.y * 3812015801u)) ^ (_e790.z * 2798796415u)) * 1597334677u);
                let _e811 = bitcast<vec3<u32>>(vec3<i32>((_e727 + vec3<f32>(0f, 0f, 1f))));
                let _e820 = ((((_e811.x * 1597334677u) ^ (_e811.y * 3812015801u)) ^ (_e811.z * 2798796415u)) * 1597334677u);
                let _e829 = bitcast<vec3<u32>>(vec3<i32>((_e727 + vec3<f32>(1f, 0f, 1f))));
                let _e838 = ((((_e829.x * 1597334677u) ^ (_e829.y * 3812015801u)) ^ (_e829.z * 2798796415u)) * 1597334677u);
                let _e848 = bitcast<vec3<u32>>(vec3<i32>((_e727 + vec3<f32>(0f, 1f, 1f))));
                let _e857 = ((((_e848.x * 1597334677u) ^ (_e848.y * 3812015801u)) ^ (_e848.z * 2798796415u)) * 1597334677u);
                let _e866 = bitcast<vec3<u32>>(vec3<i32>((_e727 + vec3<f32>(1f, 1f, 1f))));
                let _e875 = ((((_e866.x * 1597334677u) ^ (_e866.y * 3812015801u)) ^ (_e866.z * 2798796415u)) * 1597334677u);
                let _e888 = mix(0.45f, 0.05f, _e548);
                phi_11605_ = smoothstep(-(_e888), _e888, ((_e561 + -24.45f) + ((((mix(mix(mix((f32(((_e581 ^ (_e581 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e599 ^ (_e599 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e570.x), mix((f32(((_e619 ^ (_e619 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e637 ^ (_e637 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e570.x), _e570.y), mix(mix((f32(((_e658 ^ (_e658 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e676 ^ (_e676 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e570.x), mix((f32(((_e695 ^ (_e695 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e713 ^ (_e713 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e570.x), _e570.y), _e570.z) * 0.65f) + (mix(mix(mix((f32(((_e743 ^ (_e743 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e761 ^ (_e761 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e732.x), mix((f32(((_e781 ^ (_e781 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e799 ^ (_e799 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e732.x), _e732.y), mix(mix((f32(((_e820 ^ (_e820 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e838 ^ (_e838 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e732.x), mix((f32(((_e857 ^ (_e857 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e875 ^ (_e875 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e732.x), _e732.y), _e732.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e548))));
                break;
            }
        }
        let _e897 = phi_11605_;
        let _e899 = local_22;
        let _e3960 = local_65;
        phi_12599_ = _e3960;
        phi_12524_ = _e897;
        phi_11926_ = mix(_e511, ((_e473 * _e899) * mix(vec3<f32>(1f, 1f, 1f), (_e478 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e897));
    }
    let _e907 = phi_12599_;
    let _e909 = phi_12524_;
    let _e911 = phi_11926_;
    let _e912 = normalize(_e261);
    let _e915 = global_9.member_6[3u];
    let _e916 = (_e915 < -0.5f);
    phi_12406_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_11609_ = _e912;
    if _e916 {
        let _e917 = textureSample(global_23, global_6, _e270);
        let _e918 = global_11;
        let _e919 = _e918.xyz;
        let _e922 = (_e919 - (_e912 * dot(_e912, _e919)));
        phi_11608_ = _e912;
        if (dot(_e922, _e922) > 0.000000000001f) {
            let _e925 = normalize(_e922);
            let _e928 = global_11[3u];
            phi_11608_ = normalize((((_e925 * ((_e917.x * 2f) - 1f)) + ((cross(_e912, _e925) * select(1f, -1f, (_e928 < 0f))) * ((_e917.y * 2f) - 1f))) + (_e912 * ((_e917.z * 2f) - 1f))));
        }
        let _e948 = phi_11608_;
        phi_12406_ = _e917;
        phi_11609_ = _e948;
    }
    let _e950 = phi_12406_;
    let _e952 = phi_11609_;
    let _e955 = global_9.member_6[1u];
    phi_11744_ = _e952;
    if (_e955 > 0.5f) {
        let _e957 = global_11;
        let _e958 = _e957.xyz;
        let _e961 = (_e958 - (_e952 * dot(_e952, _e958)));
        phi_11745_ = _e952;
        if (dot(_e961, _e961) > 0.000000000001f) {
            let _e964 = normalize(_e961);
            let _e967 = global_11[3u];
            let _e971 = textureSample(global_13, global_6, _e443);
            let _e974 = global_9.member_6[2u];
            if (_e974 > 0.5f) {
                if (_e974 > 1.5f) {
                    phi_11611_ = _e971.xw;
                } else {
                    phi_11611_ = _e971.xy;
                }
                let _e983 = phi_11611_;
                let _e985 = ((_e983 * 2f) - vec2<f32>(1f, 1f));
                phi_11612_ = vec3<f32>(_e985.x, _e985.y, sqrt(clamp((1f - dot(_e985, _e985)), 0f, 1f)));
            } else {
                phi_11612_ = ((_e971.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e994 = phi_11612_;
            let _e997 = global_9.member_4[2u];
            let _e999 = (_e994.xy * _e997);
            phi_11745_ = normalize((((_e964 * _e999.x) + ((cross(_e952, _e964) * select(1f, -1f, (_e967 < 0f))) * _e999.y)) + (_e952 * _e994.z)));
        }
        let _e1010 = phi_11745_;
        phi_11744_ = _e1010;
    }
    let _e1012 = phi_11744_;
    let _e1013 = textureSample(global_13, global_6, _e443);
    let _e1016 = textureSample(global_13, global_6, _e450);
    let _e1020 = textureSample(global_13, global_6, _e457);
    let _e1025 = (((((_e1013.xyz * _e460) + (_e1016.xyz * _e464)) + (_e1020.xyz * _e469)) * 2f) - vec3<f32>(1f, 1f, 1f));
    phi_11742_ = _e1012;
    if (dot(_e1025, _e1025) > 0.000001f) {
        phi_11742_ = normalize((((_e262 * _e1025.x) + (_e264 * _e1025.y)) + (_e266 * _e1025.z)));
    }
    let _e1038 = phi_11742_;
    let _e1041 = global_9.member_5[3u];
    let _e1042 = (_e1041 > 0.5f);
    if _e1042 {
        let _e1045 = global_9.member_1[2u];
        phi_11739_ = clamp(_e1045, 0f, 1f);
    } else {
        phi_11739_ = 0f;
    }
    let _e1048 = phi_11739_;
    phi_3650_ = _e1042;
    if _e1042 {
        let _e1049 = global_30;
        phi_3650_ = !(_e1049);
    }
    let _e1052 = phi_3650_;
    phi_11855_ = _e1038;
    if (_e1052 && (_e1048 <= 0f)) {
        phi_11855_ = -(_e1038);
    }
    let _e1057 = phi_11855_;
    let _e1059 = global.member_4;
    let _e1061 = normalize(_e1059.xyz);
    let _e1063 = global.member_6;
    let _e1064 = _e1063.xyz;
    let _e1065 = global_18;
    let _e1066 = (_e1064 - _e1065);
    let _e1067 = normalize(_e1066);
    let _e1069 = normalize((_e1061 + _e1067));
    let _e1070 = global_30;
    let _e1072 = (_e912 * select(-1f, 1f, _e1070));
    let _e1074 = global_31[0u];
    let _e1075 = (_e1074 > 0.5f);
    let _e1078 = global.member_5[3u];
    phi_12718_ = 1f;
    phi_12666_ = _e911;
    if ((_e1078 > 0.5f) && _e1075) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1084 = global.member_21[0u];
                let _e1085 = i32(_e1084);
                let _e1087 = global.member_20;
                let _e1092 = global.member_20[3u];
                let _e1093 = (dot(_e1087.xyz, _e1065) + _e1092);
                phi_11746_ = 0i;
                local_42 = _e1093;
                local_43 = _e1093;
                local_44 = _e1093;
                loop {
                    let _e1095 = phi_11746_;
                    local_23 = _e1095;
                    local_24 = _e1095;
                    local_25 = _e1095;
                    local_26 = _e1095;
                    local_27 = _e1095;
                    local_28 = _e1095;
                    local_29 = _e1095;
                    local_34 = _e1095;
                    local_35 = _e1095;
                    local_36 = _e1095;
                    let _e1097 = (_e1095 < (_e1085 - 1i));
                    phi_6319_ = _e1097;
                    if _e1097 {
                        let _e1100 = global.member_16[_e1095];
                        phi_6319_ = (_e1093 > _e1100);
                    }
                    let _e1103 = phi_6319_;
                    if _e1103 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11746_ = (_e1095 + 1i);
                    }
                }
                let _e1107 = local_23;
                let _e1109 = global.member_16[_e1107];
                if (_e1093 > _e1109) {
                    phi_11824_ = vec3<f32>(1f, 1f, 1f);
                    phi_11823_ = 1f;
                    break;
                }
                let _e1111 = dot(_e1072, _e1061);
                let _e1115 = sqrt(max((1f - (_e1111 * _e1111)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1119 = global.member_25[2u];
                        let _e1120 = (_e1119 <= 0f);
                        local_30 = _e1119;
                        local_37 = _e1120;
                        local_38 = _e1119;
                        if _e1120 {
                            let _e1123 = global.member_22[2u];
                            phi_11748_ = _e1123;
                            break;
                        }
                        let _e1126 = global.member_14[0i];
                        let _e1129 = local_24;
                        let _e1131 = global.member_14[_e1129];
                        let _e1151 = global.member_25[3u];
                        phi_11748_ = max((_e1151 * (length(vec3<f32>(_e1131[0].x, _e1131[1].x, _e1131[2].x)) / length(vec3<f32>(_e1126[0].x, _e1126[1].x, _e1126[2].x)))), min(_e1151, 1f));
                        break;
                    }
                }
                let _e1156 = phi_11748_;
                let _e1159 = local_25;
                let _e1161 = global.member_18[_e1159];
                let _e1166 = (_e1065 + (_e1072 * (_e1161 * (1f + (_e1156 * _e1115)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1170 = local_26;
                        let _e1172 = global.member_14[_e1170];
                        let _e1177 = (_e1172 * vec4<f32>(_e1166.x, _e1166.y, _e1166.z, 1f));
                        let _e1179 = (_e1177.x < 0f);
                        phi_6509_ = _e1179;
                        if !(_e1179) {
                            phi_6509_ = (_e1177.x > 1f);
                        }
                        let _e1183 = phi_6509_;
                        phi_6516_ = _e1183;
                        if !(_e1183) {
                            phi_6516_ = (_e1177.y < 0f);
                        }
                        let _e1188 = phi_6516_;
                        phi_6523_ = _e1188;
                        if !(_e1188) {
                            phi_6523_ = (_e1177.y > 1f);
                        }
                        let _e1193 = phi_6523_;
                        if _e1193 {
                            phi_11766_ = 1f;
                            break;
                        }
                        let _e1195 = local_27;
                        let _e1199 = local_28;
                        let _e1205 = global.member_23;
                        let _e1206 = _e1205.xy;
                        let _e1207 = (vec2<f32>(f32((_e1195 & 1i)), f32((_e1199 >> bitcast<u32>(1i)))) * _e1206);
                        let _e1212 = local_29;
                        let _e1214 = global.member_19[_e1212];
                        let _e1215 = (min(_e1177.z, 1f) - _e1214);
                        let _e1218 = (_e1207 + (_e1177.xy * _e1206));
                        let _e1220 = global.member_22;
                        let _e1221 = _e1220.xy;
                        let _e1222 = (_e1221 * 0.5f);
                        let _e1223 = (_e1207 + _e1222);
                        let _e1225 = ((_e1207 + _e1206) - _e1222);
                        let _e1230 = vec4<f32>(_e1223.x, _e1223.y, _e1225.x, _e1225.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1233 = local_30;
                                let _e1234 = i32(_e1233);
                                if (_e1234 > 0i) {
                                    let _e1237 = global_3;
                                    let _e1241 = global.member_10[3u];
                                    let _e1249 = (fract((52.982918f * fract(dot((_e1237.xy + vec2((5.588238f * _e1241))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11765_ = vec2<f32>(cos(_e1249), sin(_e1249));
                                    phi_11763_ = 0f;
                                    phi_11762_ = 0f;
                                    phi_11761_ = 0i;
                                    loop {
                                        let _e1256 = phi_11765_;
                                        let _e1258 = phi_11763_;
                                        let _e1260 = phi_11762_;
                                        let _e1262 = phi_11761_;
                                        local_31 = _e1260;
                                        local_32 = _e1258;
                                        if (_e1262 < _e1234) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1266 = ((f32(_e1262) + 0.5f) * (1f / f32(_e1234)));
                                            let _e1270 = (1f - (0.5f * _e1266));
                                            let _e1275 = clamp((_e1218 + ((_e1256 * sqrt(_e1266)) * (_e1221 * _e1156))), _e1230.xy, _e1230.zw);
                                            let _e1280 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1275.x, _e1275.y, _e1215).xy, _e1215);
                                            phi_11765_ = vec2<f32>(((_e1256.x * -0.7373688f) - (_e1256.y * 0.6754903f)), ((_e1256.x * 0.6754903f) + (_e1256.y * -0.7373688f)));
                                            phi_11763_ = (_e1258 + _e1270);
                                            phi_11762_ = (_e1260 + (_e1270 * _e1280));
                                            phi_11761_ = (_e1262 + 1i);
                                        }
                                    }
                                    let _e1295 = local_31;
                                    let _e1297 = local_32;
                                    phi_11764_ = (_e1295 / _e1297);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1302 = global.member_22[2u];
                                        let _e1303 = i32(_e1302);
                                        if (_e1303 <= 0i) {
                                            let _e1307 = clamp(_e1218, _e1230.xy, _e1230.zw);
                                            let _e1312 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1307.x, _e1307.y, _e1215).xy, _e1215);
                                            phi_11760_ = _e1312;
                                            break;
                                        }
                                        let _e1314 = ((_e1218 / _e1221) + vec2<f32>(0.5f, 0.5f));
                                        let _e1315 = floor(_e1314);
                                        let _e1316 = (_e1314 - _e1315);
                                        let _e1318 = (_e1303 == 1i);
                                        if _e1318 {
                                            let _e1339 = (_e1316 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1339);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1339);
                                            let _e1345 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1316) / _e1345) - vec2<f32>(1f, 1f));
                                            let _e1349 = local_18[1i];
                                            local_19[1i] = ((_e1316 / _e1349) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1319 = (_e1316 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1319);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1319);
                                            let _e1327 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1316 * 2f)) / _e1327) - vec2<f32>(2f, 2f));
                                            let _e1332 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1316) / _e1332);
                                            let _e1335 = local_18[2i];
                                            local_19[2i] = ((_e1316 / _e1335) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1354 = select(3i, 2i, _e1318);
                                        phi_11753_ = 0f;
                                        phi_11750_ = 0i;
                                        loop {
                                            let _e1356 = phi_11753_;
                                            let _e1358 = phi_11750_;
                                            local_33 = _e1356;
                                            if (_e1358 < _e1354) {
                                                phi_11759_ = _e1356;
                                                phi_11756_ = 0i;
                                                loop {
                                                    let _e1361 = phi_11759_;
                                                    let _e1363 = phi_11756_;
                                                    local_66 = _e1361;
                                                    if (_e1363 < _e1354) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1367 = local_19[_e1363][0u];
                                                        let _e1370 = local_19[_e1358][1u];
                                                        let _e1376 = clamp((_e1221 * ((_e1315 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1367, _e1370))), _e1230.xy, _e1230.zw);
                                                        let _e1379 = local_18[_e1363][0u];
                                                        let _e1382 = local_18[_e1358][1u];
                                                        let _e1388 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1376.x, _e1376.y, _e1215).xy, _e1215);
                                                        phi_11759_ = (_e1361 + ((_e1379 * _e1382) * _e1388));
                                                        phi_11756_ = (_e1363 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3996 = local_66;
                                                phi_11753_ = _e3996;
                                                phi_11750_ = (_e1358 + 1i);
                                            }
                                        }
                                        let _e1394 = local_33;
                                        phi_11760_ = (_e1394 * select(0.0069444445f, 0.0625f, _e1318));
                                        break;
                                    }
                                }
                                let _e1397 = phi_11760_;
                                phi_11764_ = _e1397;
                                break;
                            }
                        }
                        let _e1399 = phi_11764_;
                        phi_11766_ = _e1399;
                        break;
                    }
                }
                let _e1401 = phi_11766_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1403 = local_34;
                let _e1405 = local_20[_e1403];
                let _e1408 = local_35;
                let _e1410 = global.member_17[_e1408];
                phi_11821_ = _e1401;
                phi_11818_ = _e1405;
                if (_e1093 > _e1410) {
                    let _e1414 = ((_e1093 - _e1410) / (_e1109 - _e1410));
                    let _e1416 = local_36;
                    let _e1417 = (_e1416 + 1i);
                    if (_e1417 < _e1085) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1422 = local_37;
                                if _e1422 {
                                    let _e1425 = global.member_22[2u];
                                    phi_11777_ = _e1425;
                                    break;
                                }
                                let _e1428 = global.member_14[0i];
                                let _e1431 = global.member_14[_e1417];
                                let _e1451 = global.member_25[3u];
                                phi_11777_ = max((_e1451 * (length(vec3<f32>(_e1431[0].x, _e1431[1].x, _e1431[2].x)) / length(vec3<f32>(_e1428[0].x, _e1428[1].x, _e1428[2].x)))), min(_e1451, 1f));
                                break;
                            }
                        }
                        let _e1456 = phi_11777_;
                        let _e1459 = global.member_18[_e1417];
                        let _e1464 = (_e1065 + (_e1072 * (_e1459 * (1f + (_e1456 * _e1115)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1468 = global.member_14[_e1417];
                                let _e1473 = (_e1468 * vec4<f32>(_e1464.x, _e1464.y, _e1464.z, 1f));
                                let _e1475 = (_e1473.x < 0f);
                                phi_6995_ = _e1475;
                                if !(_e1475) {
                                    phi_6995_ = (_e1473.x > 1f);
                                }
                                let _e1479 = phi_6995_;
                                phi_7002_ = _e1479;
                                if !(_e1479) {
                                    phi_7002_ = (_e1473.y < 0f);
                                }
                                let _e1484 = phi_7002_;
                                phi_7009_ = _e1484;
                                if !(_e1484) {
                                    phi_7009_ = (_e1473.y > 1f);
                                }
                                let _e1489 = phi_7009_;
                                if _e1489 {
                                    phi_11796_ = 1f;
                                    break;
                                }
                                let _e1497 = global.member_23;
                                let _e1498 = _e1497.xy;
                                let _e1499 = (vec2<f32>(f32((_e1417 & 1i)), f32((_e1417 >> bitcast<u32>(1i)))) * _e1498);
                                let _e1504 = global.member_19[_e1417];
                                let _e1505 = (min(_e1473.z, 1f) - _e1504);
                                let _e1508 = (_e1499 + (_e1473.xy * _e1498));
                                let _e1510 = global.member_22;
                                let _e1511 = _e1510.xy;
                                let _e1512 = (_e1511 * 0.5f);
                                let _e1513 = (_e1499 + _e1512);
                                let _e1515 = ((_e1499 + _e1498) - _e1512);
                                let _e1520 = vec4<f32>(_e1513.x, _e1513.y, _e1515.x, _e1515.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1523 = local_38;
                                        let _e1524 = i32(_e1523);
                                        if (_e1524 > 0i) {
                                            let _e1527 = global_3;
                                            let _e1531 = global.member_10[3u];
                                            let _e1539 = (fract((52.982918f * fract(dot((_e1527.xy + vec2((5.588238f * _e1531))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11795_ = vec2<f32>(cos(_e1539), sin(_e1539));
                                            phi_11793_ = 0f;
                                            phi_11792_ = 0f;
                                            phi_11791_ = 0i;
                                            loop {
                                                let _e1546 = phi_11795_;
                                                let _e1548 = phi_11793_;
                                                let _e1550 = phi_11792_;
                                                let _e1552 = phi_11791_;
                                                local_39 = _e1550;
                                                local_40 = _e1548;
                                                if (_e1552 < _e1524) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1556 = ((f32(_e1552) + 0.5f) * (1f / f32(_e1524)));
                                                    let _e1560 = (1f - (0.5f * _e1556));
                                                    let _e1565 = clamp((_e1508 + ((_e1546 * sqrt(_e1556)) * (_e1511 * _e1456))), _e1520.xy, _e1520.zw);
                                                    let _e1570 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1565.x, _e1565.y, _e1505).xy, _e1505);
                                                    phi_11795_ = vec2<f32>(((_e1546.x * -0.7373688f) - (_e1546.y * 0.6754903f)), ((_e1546.x * 0.6754903f) + (_e1546.y * -0.7373688f)));
                                                    phi_11793_ = (_e1548 + _e1560);
                                                    phi_11792_ = (_e1550 + (_e1560 * _e1570));
                                                    phi_11791_ = (_e1552 + 1i);
                                                }
                                            }
                                            let _e1585 = local_39;
                                            let _e1587 = local_40;
                                            phi_11794_ = (_e1585 / _e1587);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1592 = global.member_22[2u];
                                                let _e1593 = i32(_e1592);
                                                if (_e1593 <= 0i) {
                                                    let _e1597 = clamp(_e1508, _e1520.xy, _e1520.zw);
                                                    let _e1602 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1597.x, _e1597.y, _e1505).xy, _e1505);
                                                    phi_11790_ = _e1602;
                                                    break;
                                                }
                                                let _e1604 = ((_e1508 / _e1511) + vec2<f32>(0.5f, 0.5f));
                                                let _e1605 = floor(_e1604);
                                                let _e1606 = (_e1604 - _e1605);
                                                let _e1608 = (_e1593 == 1i);
                                                if _e1608 {
                                                    let _e1629 = (_e1606 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1629);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1629);
                                                    let _e1635 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1606) / _e1635) - vec2<f32>(1f, 1f));
                                                    let _e1639 = local_16[1i];
                                                    local_17[1i] = ((_e1606 / _e1639) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1609 = (_e1606 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1609);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1609);
                                                    let _e1617 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1606 * 2f)) / _e1617) - vec2<f32>(2f, 2f));
                                                    let _e1622 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1606) / _e1622);
                                                    let _e1625 = local_16[2i];
                                                    local_17[2i] = ((_e1606 / _e1625) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1644 = select(3i, 2i, _e1608);
                                                phi_11783_ = 0f;
                                                phi_11780_ = 0i;
                                                loop {
                                                    let _e1646 = phi_11783_;
                                                    let _e1648 = phi_11780_;
                                                    local_41 = _e1646;
                                                    if (_e1648 < _e1644) {
                                                        phi_11789_ = _e1646;
                                                        phi_11786_ = 0i;
                                                        loop {
                                                            let _e1651 = phi_11789_;
                                                            let _e1653 = phi_11786_;
                                                            local_67 = _e1651;
                                                            if (_e1653 < _e1644) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1657 = local_17[_e1653][0u];
                                                                let _e1660 = local_17[_e1648][1u];
                                                                let _e1666 = clamp((_e1511 * ((_e1605 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1657, _e1660))), _e1520.xy, _e1520.zw);
                                                                let _e1669 = local_16[_e1653][0u];
                                                                let _e1672 = local_16[_e1648][1u];
                                                                let _e1678 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1666.x, _e1666.y, _e1505).xy, _e1505);
                                                                phi_11789_ = (_e1651 + ((_e1669 * _e1672) * _e1678));
                                                                phi_11786_ = (_e1653 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4021 = local_67;
                                                        phi_11783_ = _e4021;
                                                        phi_11780_ = (_e1648 + 1i);
                                                    }
                                                }
                                                let _e1684 = local_41;
                                                phi_11790_ = (_e1684 * select(0.0069444445f, 0.0625f, _e1608));
                                                break;
                                            }
                                        }
                                        let _e1687 = phi_11790_;
                                        phi_11794_ = _e1687;
                                        break;
                                    }
                                }
                                let _e1689 = phi_11794_;
                                phi_11796_ = _e1689;
                                break;
                            }
                        }
                        let _e1691 = phi_11796_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1694 = local_21[_e1417];
                        phi_11822_ = mix(_e1401, _e1691, _e1414);
                        phi_11819_ = mix(_e1405, _e1694, vec3(_e1414));
                    } else {
                        phi_11822_ = mix(_e1401, 1f, _e1414);
                        phi_11819_ = _e1405;
                    }
                    let _e1698 = phi_11822_;
                    let _e1700 = phi_11819_;
                    phi_11821_ = _e1698;
                    phi_11818_ = _e1700;
                }
                let _e1702 = phi_11821_;
                let _e1704 = phi_11818_;
                let _e1707 = global.member_22[3u];
                phi_11824_ = select(vec3<f32>(1f, 1f, 1f), _e1704, vec3((_e1707 > 0.5f)));
                phi_11823_ = _e1702;
                break;
            }
        }
        let _e1712 = phi_11824_;
        let _e1714 = phi_11823_;
        phi_12719_ = _e1714;
        if (_e1714 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1718 = smoothstep(0f, 0.05f, dot(_e1057, _e1061));
                    let _e1721 = global.member_21[1u];
                    if ((_e1721 < 0.5f) || (_e1718 <= 0f)) {
                        phi_11904_ = 1f;
                        break;
                    }
                    let _e1727 = global.member_24[3u];
                    let _e1728 = i32(_e1727);
                    let _e1729 = global_3;
                    let _e1731 = vec2<i32>(_e1729.xy);
                    let _e1741 = i32(_e1721);
                    let _e1743 = local_42;
                    let _e1747 = local_43;
                    phi_11884_ = 0f;
                    phi_11883_ = 255f;
                    phi_11882_ = 0f;
                    phi_11881_ = -1i;
                    phi_11891_ = (0.1f * _e1747);
                    loop {
                        let _e1750 = phi_11884_;
                        let _e1752 = phi_11883_;
                        let _e1754 = phi_11882_;
                        let _e1756 = phi_11881_;
                        let _e1758 = phi_11891_;
                        local_45 = _e1754;
                        local_46 = _e1752;
                        local_47 = _e1754;
                        local_48 = _e1750;
                        if (_e1756 <= 1i) {
                            phi_11899_ = _e1754;
                            phi_11895_ = _e1750;
                            phi_11890_ = _e1758;
                            phi_11886_ = -1i;
                            phi_13333_ = _e1752;
                            loop {
                                let _e1761 = phi_11899_;
                                let _e1763 = phi_11895_;
                                let _e1765 = phi_11890_;
                                let _e1767 = phi_11886_;
                                let _e1769 = phi_13333_;
                                local_68 = _e1763;
                                local_69 = _e1769;
                                local_70 = _e1761;
                                local_71 = _e1765;
                                if (_e1767 <= 1i) {
                                    let _e1772 = ((_e1731 >> bitcast<vec2<u32>>(vec2(_e1728))) + vec2<i32>(_e1767, _e1756));
                                    let _e1774 = (_e1772.x < 0i);
                                    phi_7498_ = _e1774;
                                    if !(_e1774) {
                                        phi_7498_ = (_e1772.y < 0i);
                                    }
                                    let _e1779 = phi_7498_;
                                    phi_7506_ = _e1779;
                                    if !(_e1779) {
                                        phi_7506_ = (_e1772.x >= _e1741);
                                    }
                                    let _e1783 = phi_7506_;
                                    if _e1783 {
                                        phi_13345_ = _e1761;
                                        phi_13344_ = _e1763;
                                        phi_13342_ = _e1765;
                                        phi_13334_ = _e1769;
                                        continue;
                                    }
                                    let _e1788 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1731) / vec2(f32((1i << bitcast<u32>(_e1728))))) - vec2<f32>(_e1772)))), vec2<f32>(0f, 0f));
                                    let _e1791 = (_e1788.x * _e1788.y);
                                    let _e1797 = global_4.member[((_e1772.y * _e1741) + _e1772.x)];
                                    let _e1801 = local_44;
                                    let _e1803 = abs((bitcast<f32>((_e1797 & 4294967040u)) - _e1801));
                                    let _e1804 = (_e1803 < _e1765);
                                    phi_13337_ = _e1769;
                                    if _e1804 {
                                        phi_13337_ = f32((_e1797 & 255u));
                                    }
                                    let _e1808 = phi_13337_;
                                    let _e1809 = select(_e1765, _e1803, _e1804);
                                    if ((_e1791 <= 0f) || (_e1803 > ((0.005f * _e1743) + 0.001f))) {
                                        phi_13345_ = _e1761;
                                        phi_13344_ = _e1763;
                                        phi_13342_ = _e1809;
                                        phi_13334_ = _e1808;
                                        continue;
                                    }
                                    phi_13345_ = (_e1761 + _e1791);
                                    phi_13344_ = (_e1763 + (_e1791 * f32((_e1797 & 255u))));
                                    phi_13342_ = _e1809;
                                    phi_13334_ = _e1808;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e1819 = phi_13345_;
                                    let _e1821 = phi_13344_;
                                    let _e1823 = phi_13342_;
                                    let _e1825 = phi_13334_;
                                    phi_11899_ = _e1819;
                                    phi_11895_ = _e1821;
                                    phi_11890_ = _e1823;
                                    phi_11886_ = (_e1767 + 1i);
                                    phi_13333_ = _e1825;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4039 = local_68;
                            phi_11884_ = _e4039;
                            let _e4042 = local_69;
                            phi_11883_ = _e4042;
                            let _e4045 = local_70;
                            phi_11882_ = _e4045;
                            phi_11881_ = (_e1756 + 1i);
                            let _e4049 = local_71;
                            phi_11891_ = _e4049;
                        }
                    }
                    let _e1829 = local_45;
                    if (_e1829 > 0f) {
                        let _e1835 = local_47;
                        let _e1838 = local_48;
                        phi_11885_ = (_e1838 / (255f * _e1835));
                    } else {
                        let _e1832 = local_46;
                        phi_11885_ = (_e1832 * 0.003921569f);
                    }
                    let _e1841 = phi_11885_;
                    phi_11904_ = mix(1f, _e1841, _e1718);
                    break;
                }
            }
            let _e1844 = phi_11904_;
            phi_12719_ = (_e1714 * _e1844);
        }
        let _e1847 = phi_12719_;
        phi_12718_ = _e1847;
        phi_12666_ = (_e911 * _e1712);
    }
    let _e1850 = phi_12718_;
    let _e1852 = phi_12666_;
    let _e1854 = global.member_5;
    let _e1858 = global.member_4[3u];
    let _e1859 = (_e1854.xyz * _e1858);
    let _e1860 = (_e915 > 0.5f);
    if _e1860 {
        phi_12352_ = 1f;
    } else {
        let _e1863 = global_9.member_4[3u];
        let _e1864 = textureSample(global_23, global_6, _e443);
        phi_12352_ = (1f + (_e1863 * (_e1864.x - 1f)));
    }
    let _e1870 = phi_12352_;
    phi_12460_ = _e1870;
    if _e916 {
        let _e1873 = global_9.member_4[3u];
        let _e1874 = textureSample(global_32, global_6, _e443);
        phi_12460_ = ((1f + (_e1873 * (_e1874.x - 1f))) * _e950.w);
    }
    let _e1882 = phi_12460_;
    let _e1884 = global_11[3u];
    let _e1885 = abs(_e1884);
    phi_12821_ = _e1882;
    if (_e1885 > 0f) {
        phi_12821_ = (_e1882 * min(_e1885, 1f));
    }
    let _e1890 = phi_12821_;
    if !(_e1042) {
        let _e3082 = dot(_e1057, _e1061);
        let _e3089 = global_9.member_1[3u];
        let _e3093 = global_9.member_1[2u];
        let _e3100 = global.member_29[0u];
        if (_e3100 > 0.5f) {
            let _e3118 = global.member_29;
            let _e3125 = ((_e3118.z * _e1057.x) - (_e3118.w * _e1057.z));
            let _e3129 = ((_e3118.w * _e1057.x) + (_e3118.z * _e1057.z));
            let _e3133 = (1.092548f * _e3125);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1057.y), (0.488603f * _e3129), (0.488603f * _e3125), (_e3133 * _e1057.y), ((1.092548f * _e1057.y) * _e3129), (0.315392f * (((3f * _e3129) * _e3129) - 1f)), (_e3133 * _e3129), (0.546274f * ((_e3125 * _e3125) - (_e1057.y * _e1057.y))));
            phi_13000_ = vec3<f32>(0f, 0f, 0f);
            phi_12999_ = 0i;
            loop {
                let _e3148 = phi_13000_;
                let _e3150 = phi_12999_;
                local_58 = _e3148;
                if (_e3150 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3154 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e3150, 0i)), 0i);
                    let _e3157 = local_15[_e3150];
                    phi_13000_ = (_e3148 + (_e3154.xyz * _e3157));
                    phi_12999_ = (_e3150 + 1i);
                }
            }
            let _e3162 = local_58;
            let _e3166 = global.member_29[1u];
            phi_13001_ = (max(_e3162, vec3<f32>(0f, 0f, 0f)) * _e3166);
        } else {
            let _e3103 = global.member_9;
            let _e3106 = global.member_8;
            let _e3115 = global.member_8[3u];
            phi_13001_ = (mix(_e3103.xyz, _e3106.xyz, vec3(((_e1057.y * 0.5f) + 0.5f))) * _e3115);
        }
        let _e3169 = phi_13001_;
        let _e3175 = ((_e1852 * ((_e3169 * _e1890) + ((_e1859 * max(_e3082, 0f)) * _e1850))) + ((_e1859 * ((pow(max(dot(_e1057, _e1069), 0f), _e3089) * _e3093) * step(0f, _e3082))) * _e1850));
        let _e3178 = global.member_13[3u];
        phi_13010_ = _e3175;
        if (_e3178 > 0.5f) {
            let _e3181 = global.member_11;
            let _e3186 = global.member_11[3u];
            let _e3188 = global_3;
            let _e3189 = _e3188.xy;
            let _e3191 = global.member_12;
            let _e3196 = global.member_13;
            let _e3199 = clamp(floor((_e3189 * _e3191.xy)), vec2<f32>(0f, 0f), (_e3196.xy - vec2<f32>(1f, 1f)));
            let _e3204 = global.member_12[2u];
            let _e3208 = global.member_12[3u];
            let _e3213 = global.member_13[2u];
            let _e3218 = global.member_13[1u];
            let _e3224 = global.member_13[0u];
            let _e3228 = u32(((((clamp(floor(((log2(max((dot(_e3181.xyz, _e1065) + _e3186), 0.000001f)) * _e3204) + _e3208)), 0f, (_e3213 - 1f)) * _e3218) + _e3199.y) * _e3224) + _e3199.x));
            let _e3235 = global_21.member[(_e3228 >> bitcast<u32>(2i))][(_e3228 & 3u)];
            let _e3236 = (_e3235 & 65535u);
            phi_13011_ = _e3175;
            phi_13008_ = _e3236;
            loop {
                let _e3240 = phi_13011_;
                let _e3242 = phi_13008_;
                local_79 = _e3240;
                if (_e3242 < (_e3236 + (_e3235 >> bitcast<u32>(16i)))) {
                    let _e3245 = (_e3242 / 3u);
                    let _e3252 = global_22.member[(_e3245 >> bitcast<u32>(2i))][(_e3245 & 3u)];
                    let _e3258 = ((_e3252 >> bitcast<u32>(((_e3242 - (_e3245 * 3u)) * 10u))) & 1023u);
                    let _e3261 = global_17.member[_e3258];
                    let _e3263 = (_e3261.xyz - _e1065);
                    let _e3264 = dot(_e3263, _e3263);
                    let _e3266 = (_e3264 * _e3261.w);
                    let _e3269 = clamp((1f - (_e3266 * _e3266)), 0f, 1f);
                    let _e3272 = (_e3263 * inverseSqrt(max(_e3264, 0.00000001f)));
                    let _e3275 = global_19.member[_e3258];
                    let _e3278 = global_20.member[_e3258];
                    let _e3286 = clamp(((dot(-(_e3272), _e3278.xyz) * _e3275.w) + _e3278.w), 0f, 1f);
                    let _e3293 = (_e3275.xyz * ((((_e3269 * _e3269) * _e3286) * _e3286) / max(_e3264, 0.0001f)));
                    phi_13288_ = _e3293;
                    if _e1075 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3297 = global.member_21[2u];
                                let _e3298 = u32(_e3297);
                                if (_e3258 < _e3298) {
                                    let _e3302 = global.member_26[_e3258];
                                    let _e3305 = global.member_15[_e3258];
                                    let _e3314 = (_e3302.z * max((_e3305 * vec4<f32>(_e1065.x, _e1065.y, _e1065.z, 1f)).w, 0f));
                                    let _e3317 = global.member_25[0u];
                                    let _e3323 = global.member_25[1u];
                                    let _e3326 = ((_e1065 + (_e1072 * (_e3314 * _e3317))) + (_e3272 * (_e3314 * _e3323)));
                                    let _e3331 = (_e3305 * vec4<f32>(_e3326.x, _e3326.y, _e3326.z, 1f));
                                    if (_e3331.w <= 0f) {
                                        phi_13222_ = 1f;
                                        break;
                                    }
                                    let _e3336 = (_e3331.xyz / vec3(_e3331.w));
                                    let _e3338 = (_e3336.x < 0f);
                                    phi_8110_ = _e3338;
                                    if !(_e3338) {
                                        phi_8110_ = (_e3336.x > 1f);
                                    }
                                    let _e3342 = phi_8110_;
                                    phi_8117_ = _e3342;
                                    if !(_e3342) {
                                        phi_8117_ = (_e3336.y < 0f);
                                    }
                                    let _e3347 = phi_8117_;
                                    phi_8124_ = _e3347;
                                    if !(_e3347) {
                                        phi_8124_ = (_e3336.y > 1f);
                                    }
                                    let _e3352 = phi_8124_;
                                    phi_8131_ = _e3352;
                                    if !(_e3352) {
                                        phi_8131_ = (_e3336.z > 1f);
                                    }
                                    let _e3357 = phi_8131_;
                                    if _e3357 {
                                        phi_13222_ = 1f;
                                        break;
                                    }
                                    let _e3360 = _e3302.xy;
                                    let _e3362 = global.member_23;
                                    let _e3363 = _e3362.zw;
                                    let _e3366 = global.member_25[3u];
                                    let _e3368 = (_e3360 + (_e3336.xy * _e3363));
                                    let _e3370 = global.member_22;
                                    let _e3371 = _e3370.xy;
                                    let _e3372 = (_e3371 * 0.5f);
                                    let _e3373 = (_e3360 + _e3372);
                                    let _e3375 = ((_e3360 + _e3363) - _e3372);
                                    let _e3380 = vec4<f32>(_e3373.x, _e3373.y, _e3375.x, _e3375.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3384 = global.member_25[2u];
                                            let _e3385 = i32(_e3384);
                                            if (_e3385 > 0i) {
                                                let _e3390 = global.member_10[3u];
                                                let _e3398 = (fract((52.982918f * fract(dot((_e3189 + vec2((5.588238f * _e3390))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_13221_ = vec2<f32>(cos(_e3398), sin(_e3398));
                                                phi_13219_ = 0f;
                                                phi_13218_ = 0f;
                                                phi_13217_ = 0i;
                                                loop {
                                                    let _e3405 = phi_13221_;
                                                    let _e3407 = phi_13219_;
                                                    let _e3409 = phi_13218_;
                                                    let _e3411 = phi_13217_;
                                                    local_59 = _e3409;
                                                    local_60 = _e3407;
                                                    if (_e3411 < _e3385) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3415 = ((f32(_e3411) + 0.5f) * (1f / f32(_e3385)));
                                                        let _e3419 = (1f - (0.5f * _e3415));
                                                        let _e3424 = clamp((_e3368 + ((_e3405 * sqrt(_e3415)) * (_e3371 * _e3366))), _e3380.xy, _e3380.zw);
                                                        let _e3429 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3424.x, _e3424.y, _e3336.z).xy, _e3336.z);
                                                        phi_13221_ = vec2<f32>(((_e3405.x * -0.7373688f) - (_e3405.y * 0.6754903f)), ((_e3405.x * 0.6754903f) + (_e3405.y * -0.7373688f)));
                                                        phi_13219_ = (_e3407 + _e3419);
                                                        phi_13218_ = (_e3409 + (_e3419 * _e3429));
                                                        phi_13217_ = (_e3411 + 1i);
                                                    }
                                                }
                                                let _e3444 = local_59;
                                                let _e3446 = local_60;
                                                phi_13220_ = (_e3444 / _e3446);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3451 = global.member_22[2u];
                                                    let _e3452 = i32(_e3451);
                                                    if (_e3452 <= 0i) {
                                                        let _e3456 = clamp(_e3368, _e3380.xy, _e3380.zw);
                                                        let _e3461 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3456.x, _e3456.y, _e3336.z).xy, _e3336.z);
                                                        phi_13216_ = _e3461;
                                                        break;
                                                    }
                                                    let _e3463 = ((_e3368 / _e3371) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3464 = floor(_e3463);
                                                    let _e3465 = (_e3463 - _e3464);
                                                    let _e3467 = (_e3452 == 1i);
                                                    if _e3467 {
                                                        let _e3488 = (_e3465 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e3488);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e3488);
                                                        let _e3494 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e3465) / _e3494) - vec2<f32>(1f, 1f));
                                                        let _e3498 = local_11[1i];
                                                        local_12[1i] = ((_e3465 / _e3498) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3468 = (_e3465 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e3468);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e3468);
                                                        let _e3476 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e3465 * 2f)) / _e3476) - vec2<f32>(2f, 2f));
                                                        let _e3481 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e3465) / _e3481);
                                                        let _e3484 = local_11[2i];
                                                        local_12[2i] = ((_e3465 / _e3484) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3503 = select(3i, 2i, _e3467);
                                                    phi_13209_ = 0f;
                                                    phi_13206_ = 0i;
                                                    loop {
                                                        let _e3505 = phi_13209_;
                                                        let _e3507 = phi_13206_;
                                                        local_61 = _e3505;
                                                        if (_e3507 < _e3503) {
                                                            phi_13215_ = _e3505;
                                                            phi_13212_ = 0i;
                                                            loop {
                                                                let _e3510 = phi_13215_;
                                                                let _e3512 = phi_13212_;
                                                                local_77 = _e3510;
                                                                if (_e3512 < _e3503) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3516 = local_12[_e3512][0u];
                                                                    let _e3519 = local_12[_e3507][1u];
                                                                    let _e3525 = clamp((_e3371 * ((_e3464 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3516, _e3519))), _e3380.xy, _e3380.zw);
                                                                    let _e3528 = local_11[_e3512][0u];
                                                                    let _e3531 = local_11[_e3507][1u];
                                                                    let _e3537 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3525.x, _e3525.y, _e3336.z).xy, _e3336.z);
                                                                    phi_13215_ = (_e3510 + ((_e3528 * _e3531) * _e3537));
                                                                    phi_13212_ = (_e3512 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4167 = local_77;
                                                            phi_13209_ = _e4167;
                                                            phi_13206_ = (_e3507 + 1i);
                                                        }
                                                    }
                                                    let _e3543 = local_61;
                                                    phi_13216_ = (_e3543 * select(0.0069444445f, 0.0625f, _e3467));
                                                    break;
                                                }
                                            }
                                            let _e3546 = phi_13216_;
                                            phi_13220_ = _e3546;
                                            break;
                                        }
                                    }
                                    let _e3548 = phi_13220_;
                                    phi_13222_ = _e3548;
                                    break;
                                }
                                let _e3549 = (_e3258 - _e3298);
                                let _e3552 = global.member_21[3u];
                                if (_e3549 >= u32(_e3552)) {
                                    phi_13222_ = 1f;
                                    break;
                                }
                                let _e3557 = global.member_27[_e3549];
                                let _e3560 = global.member_28[_e3549];
                                let _e3562 = _e3557.xyz;
                                let _e3565 = (_e3557.w * length((_e1065 - _e3562)));
                                let _e3568 = global.member_25[0u];
                                let _e3574 = global.member_25[1u];
                                let _e3578 = (((_e1065 + (_e1072 * (_e3565 * _e3568))) + (_e3272 * (_e3565 * _e3574))) - _e3562);
                                let _e3579 = abs(_e3578);
                                let _e3582 = (_e3579.x >= _e3579.y);
                                phi_8203_ = _e3582;
                                if _e3582 {
                                    phi_8203_ = (_e3579.x >= _e3579.z);
                                }
                                let _e3586 = phi_8203_;
                                if _e3586 {
                                    phi_13188_ = select(1i, 0i, (_e3578.x > 0f));
                                    phi_13186_ = _e3579.x;
                                } else {
                                    let _e3588 = (_e3579.y >= _e3579.z);
                                    if _e3588 {
                                        phi_13189_ = select(3i, 2i, (_e3578.y > 0f));
                                    } else {
                                        phi_13189_ = select(5i, 4i, (_e3578.z > 0f));
                                    }
                                    let _e3596 = phi_13189_;
                                    phi_13188_ = _e3596;
                                    phi_13186_ = select(_e3579.z, _e3579.y, _e3588);
                                }
                                let _e3602 = phi_13188_;
                                let _e3604 = phi_13186_;
                                if (_e3604 <= 0f) {
                                    phi_13222_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3607 = local_13[_e3602];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3610 = local_14[_e3602];
                                let _e3615 = global.member_24[2u];
                                let _e3618 = (vec2<f32>(dot(_e3578, _e3607), dot(_e3578, _e3610)) / vec2((_e3604 * _e3615)));
                                let _e3622 = (_e3560.z + (_e3560.w / _e3604));
                                if (_e3622 > 1f) {
                                    phi_13222_ = 1f;
                                    break;
                                }
                                let _e3637 = global.member_24;
                                let _e3638 = _e3637.xy;
                                let _e3640 = (_e3560.xy + (vec2<f32>(f32((_e3602 - (i32(floor((f32(_e3602) / f32(3i)))) * 3i))), f32((_e3602 / 3i))) * _e3638));
                                let _e3650 = global.member_25[3u];
                                let _e3652 = (_e3640 + (vec2<f32>((0.5f + (0.5f * _e3618.x)), (0.5f - (0.5f * _e3618.y))) * _e3638));
                                let _e3654 = global.member_22;
                                let _e3655 = _e3654.xy;
                                let _e3656 = (_e3655 * 0.5f);
                                let _e3657 = (_e3640 + _e3656);
                                let _e3659 = ((_e3640 + _e3638) - _e3656);
                                let _e3664 = vec4<f32>(_e3657.x, _e3657.y, _e3659.x, _e3659.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3668 = global.member_25[2u];
                                        let _e3669 = i32(_e3668);
                                        if (_e3669 > 0i) {
                                            let _e3674 = global.member_10[3u];
                                            let _e3682 = (fract((52.982918f * fract(dot((_e3189 + vec2((5.588238f * _e3674))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_13205_ = vec2<f32>(cos(_e3682), sin(_e3682));
                                            phi_13203_ = 0f;
                                            phi_13202_ = 0f;
                                            phi_13201_ = 0i;
                                            loop {
                                                let _e3689 = phi_13205_;
                                                let _e3691 = phi_13203_;
                                                let _e3693 = phi_13202_;
                                                let _e3695 = phi_13201_;
                                                local_62 = _e3693;
                                                local_63 = _e3691;
                                                if (_e3695 < _e3669) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3699 = ((f32(_e3695) + 0.5f) * (1f / f32(_e3669)));
                                                    let _e3703 = (1f - (0.5f * _e3699));
                                                    let _e3708 = clamp((_e3652 + ((_e3689 * sqrt(_e3699)) * (_e3655 * _e3650))), _e3664.xy, _e3664.zw);
                                                    let _e3713 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3708.x, _e3708.y, _e3622).xy, _e3622);
                                                    phi_13205_ = vec2<f32>(((_e3689.x * -0.7373688f) - (_e3689.y * 0.6754903f)), ((_e3689.x * 0.6754903f) + (_e3689.y * -0.7373688f)));
                                                    phi_13203_ = (_e3691 + _e3703);
                                                    phi_13202_ = (_e3693 + (_e3703 * _e3713));
                                                    phi_13201_ = (_e3695 + 1i);
                                                }
                                            }
                                            let _e3728 = local_62;
                                            let _e3730 = local_63;
                                            phi_13204_ = (_e3728 / _e3730);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3735 = global.member_22[2u];
                                                let _e3736 = i32(_e3735);
                                                if (_e3736 <= 0i) {
                                                    let _e3740 = clamp(_e3652, _e3664.xy, _e3664.zw);
                                                    let _e3745 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3740.x, _e3740.y, _e3622).xy, _e3622);
                                                    phi_13200_ = _e3745;
                                                    break;
                                                }
                                                let _e3747 = ((_e3652 / _e3655) + vec2<f32>(0.5f, 0.5f));
                                                let _e3748 = floor(_e3747);
                                                let _e3749 = (_e3747 - _e3748);
                                                let _e3751 = (_e3736 == 1i);
                                                if _e3751 {
                                                    let _e3772 = (_e3749 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e3772);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e3772);
                                                    let _e3778 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e3749) / _e3778) - vec2<f32>(1f, 1f));
                                                    let _e3782 = local_9[1i];
                                                    local_10[1i] = ((_e3749 / _e3782) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3752 = (_e3749 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e3752);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e3752);
                                                    let _e3760 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e3749 * 2f)) / _e3760) - vec2<f32>(2f, 2f));
                                                    let _e3765 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e3749) / _e3765);
                                                    let _e3768 = local_9[2i];
                                                    local_10[2i] = ((_e3749 / _e3768) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3787 = select(3i, 2i, _e3751);
                                                phi_13193_ = 0f;
                                                phi_13190_ = 0i;
                                                loop {
                                                    let _e3789 = phi_13193_;
                                                    let _e3791 = phi_13190_;
                                                    local_64 = _e3789;
                                                    if (_e3791 < _e3787) {
                                                        phi_13199_ = _e3789;
                                                        phi_13196_ = 0i;
                                                        loop {
                                                            let _e3794 = phi_13199_;
                                                            let _e3796 = phi_13196_;
                                                            local_78 = _e3794;
                                                            if (_e3796 < _e3787) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3800 = local_10[_e3796][0u];
                                                                let _e3803 = local_10[_e3791][1u];
                                                                let _e3809 = clamp((_e3655 * ((_e3748 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3800, _e3803))), _e3664.xy, _e3664.zw);
                                                                let _e3812 = local_9[_e3796][0u];
                                                                let _e3815 = local_9[_e3791][1u];
                                                                let _e3821 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3809.x, _e3809.y, _e3622).xy, _e3622);
                                                                phi_13199_ = (_e3794 + ((_e3812 * _e3815) * _e3821));
                                                                phi_13196_ = (_e3796 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4186 = local_78;
                                                        phi_13193_ = _e4186;
                                                        phi_13190_ = (_e3791 + 1i);
                                                    }
                                                }
                                                let _e3827 = local_64;
                                                phi_13200_ = (_e3827 * select(0.0069444445f, 0.0625f, _e3751));
                                                break;
                                            }
                                        }
                                        let _e3830 = phi_13200_;
                                        phi_13204_ = _e3830;
                                        break;
                                    }
                                }
                                let _e3832 = phi_13204_;
                                phi_13222_ = _e3832;
                                break;
                            }
                        }
                        let _e3834 = phi_13222_;
                        phi_13288_ = (_e3293 * _e3834);
                    }
                    let _e3837 = phi_13288_;
                    let _e3838 = dot(_e1057, _e3272);
                    local_76 = (_e3240 + (((_e1852 * max(_e3838, 0f)) * _e3837) + (_e3837 * ((pow(max(dot(_e1057, normalize((_e3272 + _e1067))), 0f), _e3089) * _e3093) * step(0f, _e3838)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4153 = local_76;
                    phi_13011_ = _e4153;
                    phi_13008_ = (_e3242 + bitcast<u32>(1i));
                }
            }
            let _e4197 = local_79;
            phi_13010_ = _e4197;
        }
        let _e3856 = phi_13010_;
        phi_13009_ = _e3856;
    } else {
        let _e1892 = textureSample(global_32, global_6, _e443);
        let _e1895 = global_9.member_4[0u];
        let _e1898 = clamp((_e1895 * _e1892.z), 0f, 1f);
        let _e1901 = global_9.member_4[1u];
        let _e1904 = clamp((_e1901 * _e1892.y), 0.045f, 1f);
        phi_12675_ = _e1898;
        phi_12657_ = _e1904;
        if (_e909 > 0f) {
            phi_12675_ = mix(_e1898, _e907.y, _e909);
            phi_12657_ = mix(_e1904, max(_e907.x, 0.045f), _e909);
        }
        let _e1912 = phi_12675_;
        let _e1914 = phi_12657_;
        let _e1915 = (_e1914 * _e1914);
        let _e1917 = (_e1852 * (1f - _e1912));
        let _e1919 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1852, vec3(_e1912));
        let _e1920 = (_e1048 > 0f);
        phi_12702_ = _e1057;
        if _e1920 {
            let _e1921 = dpdx(_e1065);
            let _e1922 = dpdy(_e1065);
            let _e1923 = cross(_e1921, _e1922);
            phi_12703_ = _e1057;
            if (dot(_e1923, _e1923) > 0.00000000000000000001f) {
                phi_12703_ = normalize(((normalize(_e1923) * select(1f, -1f, (dot(_e1923, _e1067) < 0f))) + (_e1057 - _e912)));
            }
            let _e1935 = phi_12703_;
            phi_12702_ = _e1935;
        }
        let _e1937 = phi_12702_;
        let _e1939 = max(dot(_e1937, _e1067), 0.0001f);
        let _e1942 = dot(_e1937, _e1061);
        let _e1943 = clamp(_e1942, 0f, 1f);
        let _e1945 = clamp(dot(_e1937, _e1069), 0f, 1f);
        let _e1947 = clamp(dot(_e1067, _e1069), 0f, 1f);
        phi_12707_ = _e1939;
        phi_12706_ = _e1947;
        if _e1920 {
            phi_12707_ = max(_e1939, 0.5f);
            phi_12706_ = max(_e1947, 0.5f);
        }
        let _e1951 = phi_12707_;
        let _e1953 = phi_12706_;
        let _e1956 = (vec3<f32>(1f, 1f, 1f) - _e1919);
        let _e1958 = (_e1919 + (_e1956 * pow((1f - _e1953), 5f)));
        let _e1959 = (_e1915 * _e1915);
        let _e1961 = (_e1959 - 1f);
        let _e1963 = (((_e1945 * _e1945) * _e1961) + 1f);
        let _e1968 = (1f - _e1959);
        let _e1971 = sqrt((((_e1951 * _e1951) * _e1968) + _e1959));
        let _e1990 = ((((((vec3<f32>(1f, 1f, 1f) - _e1958) * _e1917) * clamp(dot(_e1057, _e1061), 0f, 1f)) + (((_e1958 * ((_e1959 / ((3.1415927f * _e1963) * _e1963)) * (0.5f / max(((_e1943 * _e1971) + (_e1951 * sqrt((((_e1943 * _e1943) * _e1968) + _e1959)))), 0.00001f)))) * 3.1415927f) * _e1943)) * _e1859) * _e1850);
        phi_12835_ = _e1990;
        if _e1920 {
            phi_12835_ = (_e1990 + (((((_e1917 * _e1859) * _e1850) * _e1048) * clamp(-(_e1942), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1067), _e1061), 0f, 1f), 3f)))));
        }
        let _e2006 = phi_12835_;
        let _e2009 = global.member_29[0u];
        if (_e2009 > 0.5f) {
            let _e2053 = textureSample(global_7, global_8, (((vec2<f32>(_e1951, _e1914) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2056 = global.member_29;
            let _e2063 = ((_e2056.z * _e1057.x) - (_e2056.w * _e1057.z));
            let _e2067 = ((_e2056.w * _e1057.x) + (_e2056.z * _e1057.z));
            let _e2071 = (1.092548f * _e2063);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1057.y), (0.488603f * _e2067), (0.488603f * _e2063), (_e2071 * _e1057.y), ((1.092548f * _e1057.y) * _e2067), (0.315392f * (((3f * _e2067) * _e2067) - 1f)), (_e2071 * _e2067), (0.546274f * ((_e2063 * _e2063) - (_e1057.y * _e1057.y))));
            phi_12739_ = vec3<f32>(0f, 0f, 0f);
            phi_12738_ = 0i;
            loop {
                let _e2086 = phi_12739_;
                let _e2088 = phi_12738_;
                local_49 = _e2086;
                if (_e2088 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2092 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2088, 0i)), 0i);
                    let _e2095 = local_8[_e2088];
                    phi_12739_ = (_e2086 + (_e2092.xyz * _e2095));
                    phi_12738_ = (_e2088 + 1i);
                }
            }
            let _e2100 = local_49;
            let _e2104 = global.member_29[1u];
            let _e2107 = reflect(-(_e1067), _e1937);
            let _e2124 = vec2<f32>(((atan2(((_e2056.z * _e2107.x) - (_e2056.w * _e2107.z)), -(((_e2056.w * _e2107.x) + (_e2056.z * _e2107.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2107.y, -1f, 1f)) * 0.31830987f));
            let _e2125 = (_e1914 * 5f);
            let _e2127 = min(i32(_e2125), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2129 = local_6[_e2127];
            let _e2133 = ((_e2124 * vec2<f32>(_e2129.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2134 = floor(_e2133);
            let _e2135 = (_e2133 - _e2134);
            let _e2137 = i32(_e2134.x);
            let _e2139 = i32(_e2134.y);
            phi_12742_ = _e2137;
            if (_e2137 < 0i) {
                phi_12742_ = (_e2137 + _e2129.z);
            }
            let _e2144 = phi_12742_;
            phi_12743_ = _e2144;
            if (_e2144 >= _e2129.z) {
                phi_12743_ = (_e2144 - _e2129.z);
            }
            let _e2149 = phi_12743_;
            let _e2150 = (_e2149 + 1i);
            let _e2152 = select(_e2150, 0i, (_e2150 == _e2129.z));
            let _e2156 = min((_e2139 + 1i), (_e2129.w - 1i));
            let _e2157 = max(_e2139, 0i);
            let _e2158 = _e2129.xy;
            let _e2161 = textureLoad(global_5, (_e2158 + vec2<i32>(_e2149, _e2157)), 0i);
            let _e2165 = textureLoad(global_5, (_e2158 + vec2<i32>(_e2152, _e2157)), 0i);
            let _e2169 = textureLoad(global_5, (_e2158 + vec2<i32>(_e2149, _e2156)), 0i);
            let _e2173 = textureLoad(global_5, (_e2158 + vec2<i32>(_e2152, _e2156)), 0i);
            let _e2176 = vec3(_e2135.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2184 = local_7[(_e2127 + 1i)];
            let _e2188 = ((_e2124 * vec2<f32>(_e2184.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2189 = floor(_e2188);
            let _e2190 = (_e2188 - _e2189);
            let _e2192 = i32(_e2189.x);
            let _e2194 = i32(_e2189.y);
            phi_12749_ = _e2192;
            if (_e2192 < 0i) {
                phi_12749_ = (_e2192 + _e2184.z);
            }
            let _e2199 = phi_12749_;
            phi_12750_ = _e2199;
            if (_e2199 >= _e2184.z) {
                phi_12750_ = (_e2199 - _e2184.z);
            }
            let _e2204 = phi_12750_;
            let _e2205 = (_e2204 + 1i);
            let _e2207 = select(_e2205, 0i, (_e2205 == _e2184.z));
            let _e2211 = min((_e2194 + 1i), (_e2184.w - 1i));
            let _e2212 = max(_e2194, 0i);
            let _e2213 = _e2184.xy;
            let _e2216 = textureLoad(global_5, (_e2213 + vec2<i32>(_e2204, _e2212)), 0i);
            let _e2220 = textureLoad(global_5, (_e2213 + vec2<i32>(_e2207, _e2212)), 0i);
            let _e2224 = textureLoad(global_5, (_e2213 + vec2<i32>(_e2204, _e2211)), 0i);
            let _e2228 = textureLoad(global_5, (_e2213 + vec2<i32>(_e2207, _e2211)), 0i);
            let _e2231 = vec3(_e2190.x);
            phi_12793_ = (max(_e2100, vec3<f32>(0f, 0f, 0f)) * _e2104);
            phi_12781_ = _e2053.xy;
            phi_12757_ = (mix(mix(mix(_e2161.xyz, _e2165.xyz, _e2176), mix(_e2169.xyz, _e2173.xyz, _e2176), vec3(_e2135.y)), mix(mix(_e2216.xyz, _e2220.xyz, _e2231), mix(_e2224.xyz, _e2228.xyz, _e2231), vec3(_e2190.y)), vec3((_e2125 - f32(_e2127)))) * _e2104);
        } else {
            let _e2012 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e1914) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2025 = global.member_9;
            let _e2026 = _e2025.xyz;
            let _e2028 = global.member_8;
            let _e2029 = _e2028.xyz;
            let _e2037 = global.member_8[3u];
            let _e2038 = (mix(_e2026, _e2029, vec3(((_e1057.y * 0.5f) + 0.5f))) * _e2037);
            phi_12793_ = _e2038;
            phi_12781_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2012.x * _e2012.x), exp2((-9.28f * _e1951))) * _e2012.x) + _e2012.y)) + _e2012.zw);
            phi_12757_ = mix((mix(_e2026, _e2029, vec3(((reflect(-(_e1067), _e1937).y * 0.5f) + 0.5f))) * _e2037), _e2038, vec3(_e1914));
        }
        let _e2243 = phi_12793_;
        let _e2245 = phi_12781_;
        let _e2247 = phi_12757_;
        phi_4176_ = _e1860;
        if _e1860 {
            let _e2250 = global.member_33[2u];
            phi_4176_ = (_e2250 > 0.5f);
        }
        let _e2253 = phi_4176_;
        phi_12802_ = _e2247;
        if _e2253 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2256 = global.member_31;
                    let _e2257 = _e2256.xyz;
                    let _e2260 = global.member_33[0u];
                    let _e2265 = global.member_31[3u];
                    let _e2274 = global.member_32[1u];
                    let _e2280 = global.member_32[0u];
                    let _e2283 = (((_e2280 * (1f - smoothstep((_e2260 * 0.5f), _e2260, abs((dot(_e2257, _e1065) - _e2265))))) * smoothstep(0.5f, 0.9f, dot(_e1072, _e2257))) * (1f - smoothstep((_e2274 * 0.5f), _e2274, _e1914)));
                    if (_e2283 <= 0f) {
                        phi_12778_ = _e2247;
                        break;
                    }
                    let _e2290 = global.member_32[3u];
                    let _e2292 = (_e1065 + ((_e1057 - (_e2257 * dot(_e1057, _e2257))) * _e2290));
                    let _e2294 = global.member_30;
                    let _e2299 = (_e2294 * vec4<f32>(_e2292.x, _e2292.y, _e2292.z, 1f));
                    let _e2311 = global.member_32[2u];
                    phi_12777_ = 0f;
                    phi_12776_ = vec3<f32>(0f, 0f, 0f);
                    phi_12775_ = 0i;
                    loop {
                        let _e2314 = phi_12777_;
                        let _e2316 = phi_12776_;
                        let _e2318 = phi_12775_;
                        local_50 = _e2316;
                        local_51 = _e2314;
                        if (_e2318 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2320 = f32(_e2318);
                            let _e2325 = (_e2320 * 2.3999631f);
                            let _e2329 = global.member_33[1u];
                            let _e2334 = ((((vec2<f32>(_e2299.x, -(_e2299.y)) / vec2(_e2299.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2325) * _e2329), sin(_e2325)) * (sqrt(((_e2320 + 0.5f) * 0.083333336f)) * (_e2311 * _e1914))));
                            let _e2336 = min(_e2334, (vec2<f32>(1f, 1f) - _e2334));
                            let _e2340 = smoothstep(0f, 0.04f, min(_e2336.x, _e2336.y));
                            let _e2342 = textureSampleLevel(global_23, global_6, clamp(_e2334, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2343 = _e2342.xyz;
                            phi_12777_ = (_e2314 + (_e2342.w * _e2340));
                            phi_12776_ = (_e2316 + ((_e2343 / (vec3<f32>(1f, 1f, 1f) - min(_e2343, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2340));
                            phi_12775_ = (_e2318 + 1i);
                        }
                    }
                    let _e2354 = local_50;
                    let _e2357 = local_51;
                    phi_12778_ = mix(_e2247, ((_e2354 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2247 * (1f - (_e2357 * 0.083333336f)))), vec3(_e2283));
                    break;
                }
            }
            let _e2365 = phi_12778_;
            phi_12802_ = _e2365;
        }
        let _e2367 = phi_12802_;
        let _e2372 = ((_e1919 * _e2245.x) + vec3(_e2245.y));
        let _e2379 = (_e2006 + (((((vec3<f32>(1f, 1f, 1f) - _e2372) * _e1917) * _e2243) + (_e2372 * _e2367)) * _e1890));
        let _e2382 = global.member_13[3u];
        phi_13012_ = _e2379;
        if (_e2382 > 0.5f) {
            let _e2385 = global.member_11;
            let _e2390 = global.member_11[3u];
            let _e2392 = global_3;
            let _e2393 = _e2392.xy;
            let _e2395 = global.member_12;
            let _e2400 = global.member_13;
            let _e2403 = clamp(floor((_e2393 * _e2395.xy)), vec2<f32>(0f, 0f), (_e2400.xy - vec2<f32>(1f, 1f)));
            let _e2408 = global.member_12[2u];
            let _e2412 = global.member_12[3u];
            let _e2417 = global.member_13[2u];
            let _e2422 = global.member_13[1u];
            let _e2428 = global.member_13[0u];
            let _e2432 = u32(((((clamp(floor(((log2(max((dot(_e2385.xyz, _e1065) + _e2390), 0.000001f)) * _e2408) + _e2412)), 0f, (_e2417 - 1f)) * _e2422) + _e2403.y) * _e2428) + _e2403.x));
            let _e2439 = global_21.member[(_e2432 >> bitcast<u32>(2i))][(_e2432 & 3u)];
            let _e2440 = (_e2439 & 65535u);
            phi_12957_ = _e2379;
            phi_12838_ = _e2440;
            loop {
                let _e2444 = phi_12957_;
                let _e2446 = phi_12838_;
                local_75 = _e2444;
                if (_e2446 < (_e2440 + (_e2439 >> bitcast<u32>(16i)))) {
                    let _e2449 = (_e2446 / 3u);
                    let _e2456 = global_22.member[(_e2449 >> bitcast<u32>(2i))][(_e2449 & 3u)];
                    let _e2462 = ((_e2456 >> bitcast<u32>(((_e2446 - (_e2449 * 3u)) * 10u))) & 1023u);
                    let _e2465 = global_17.member[_e2462];
                    let _e2467 = (_e2465.xyz - _e1065);
                    let _e2468 = dot(_e2467, _e2467);
                    let _e2470 = (_e2468 * _e2465.w);
                    let _e2473 = clamp((1f - (_e2470 * _e2470)), 0f, 1f);
                    let _e2476 = (_e2467 * inverseSqrt(max(_e2468, 0.00000001f)));
                    let _e2479 = global_19.member[_e2462];
                    let _e2482 = global_20.member[_e2462];
                    let _e2490 = clamp(((dot(-(_e2476), _e2482.xyz) * _e2479.w) + _e2482.w), 0f, 1f);
                    let _e2497 = (_e2479.xyz * ((((_e2473 * _e2473) * _e2490) * _e2490) / max(_e2468, 0.0001f)));
                    phi_12955_ = _e2497;
                    if _e1075 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2501 = global.member_21[2u];
                                let _e2502 = u32(_e2501);
                                if (_e2462 < _e2502) {
                                    let _e2506 = global.member_26[_e2462];
                                    let _e2509 = global.member_15[_e2462];
                                    let _e2518 = (_e2506.z * max((_e2509 * vec4<f32>(_e1065.x, _e1065.y, _e1065.z, 1f)).w, 0f));
                                    let _e2521 = global.member_25[0u];
                                    let _e2527 = global.member_25[1u];
                                    let _e2530 = ((_e1065 + (_e1072 * (_e2518 * _e2521))) + (_e2476 * (_e2518 * _e2527)));
                                    let _e2535 = (_e2509 * vec4<f32>(_e2530.x, _e2530.y, _e2530.z, 1f));
                                    if (_e2535.w <= 0f) {
                                        phi_12875_ = 1f;
                                        break;
                                    }
                                    let _e2540 = (_e2535.xyz / vec3(_e2535.w));
                                    let _e2542 = (_e2540.x < 0f);
                                    phi_10159_ = _e2542;
                                    if !(_e2542) {
                                        phi_10159_ = (_e2540.x > 1f);
                                    }
                                    let _e2546 = phi_10159_;
                                    phi_10166_ = _e2546;
                                    if !(_e2546) {
                                        phi_10166_ = (_e2540.y < 0f);
                                    }
                                    let _e2551 = phi_10166_;
                                    phi_10173_ = _e2551;
                                    if !(_e2551) {
                                        phi_10173_ = (_e2540.y > 1f);
                                    }
                                    let _e2556 = phi_10173_;
                                    phi_10180_ = _e2556;
                                    if !(_e2556) {
                                        phi_10180_ = (_e2540.z > 1f);
                                    }
                                    let _e2561 = phi_10180_;
                                    if _e2561 {
                                        phi_12875_ = 1f;
                                        break;
                                    }
                                    let _e2564 = _e2506.xy;
                                    let _e2566 = global.member_23;
                                    let _e2567 = _e2566.zw;
                                    let _e2570 = global.member_25[3u];
                                    let _e2572 = (_e2564 + (_e2540.xy * _e2567));
                                    let _e2574 = global.member_22;
                                    let _e2575 = _e2574.xy;
                                    let _e2576 = (_e2575 * 0.5f);
                                    let _e2577 = (_e2564 + _e2576);
                                    let _e2579 = ((_e2564 + _e2567) - _e2576);
                                    let _e2584 = vec4<f32>(_e2577.x, _e2577.y, _e2579.x, _e2579.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2588 = global.member_25[2u];
                                            let _e2589 = i32(_e2588);
                                            if (_e2589 > 0i) {
                                                let _e2594 = global.member_10[3u];
                                                let _e2602 = (fract((52.982918f * fract(dot((_e2393 + vec2((5.588238f * _e2594))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12874_ = vec2<f32>(cos(_e2602), sin(_e2602));
                                                phi_12872_ = 0f;
                                                phi_12871_ = 0f;
                                                phi_12870_ = 0i;
                                                loop {
                                                    let _e2609 = phi_12874_;
                                                    let _e2611 = phi_12872_;
                                                    let _e2613 = phi_12871_;
                                                    let _e2615 = phi_12870_;
                                                    local_52 = _e2613;
                                                    local_53 = _e2611;
                                                    if (_e2615 < _e2589) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2619 = ((f32(_e2615) + 0.5f) * (1f / f32(_e2589)));
                                                        let _e2623 = (1f - (0.5f * _e2619));
                                                        let _e2628 = clamp((_e2572 + ((_e2609 * sqrt(_e2619)) * (_e2575 * _e2570))), _e2584.xy, _e2584.zw);
                                                        let _e2633 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2628.x, _e2628.y, _e2540.z).xy, _e2540.z);
                                                        phi_12874_ = vec2<f32>(((_e2609.x * -0.7373688f) - (_e2609.y * 0.6754903f)), ((_e2609.x * 0.6754903f) + (_e2609.y * -0.7373688f)));
                                                        phi_12872_ = (_e2611 + _e2623);
                                                        phi_12871_ = (_e2613 + (_e2623 * _e2633));
                                                        phi_12870_ = (_e2615 + 1i);
                                                    }
                                                }
                                                let _e2648 = local_52;
                                                let _e2650 = local_53;
                                                phi_12873_ = (_e2648 / _e2650);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2655 = global.member_22[2u];
                                                    let _e2656 = i32(_e2655);
                                                    if (_e2656 <= 0i) {
                                                        let _e2660 = clamp(_e2572, _e2584.xy, _e2584.zw);
                                                        let _e2665 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2660.x, _e2660.y, _e2540.z).xy, _e2540.z);
                                                        phi_12869_ = _e2665;
                                                        break;
                                                    }
                                                    let _e2667 = ((_e2572 / _e2575) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2668 = floor(_e2667);
                                                    let _e2669 = (_e2667 - _e2668);
                                                    let _e2671 = (_e2656 == 1i);
                                                    if _e2671 {
                                                        let _e2692 = (_e2669 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e2692);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e2692);
                                                        let _e2698 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e2669) / _e2698) - vec2<f32>(1f, 1f));
                                                        let _e2702 = local_2[1i];
                                                        local_3[1i] = ((_e2669 / _e2702) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2672 = (_e2669 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e2672);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e2672);
                                                        let _e2680 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e2669 * 2f)) / _e2680) - vec2<f32>(2f, 2f));
                                                        let _e2685 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e2669) / _e2685);
                                                        let _e2688 = local_2[2i];
                                                        local_3[2i] = ((_e2669 / _e2688) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2707 = select(3i, 2i, _e2671);
                                                    phi_12862_ = 0f;
                                                    phi_12859_ = 0i;
                                                    loop {
                                                        let _e2709 = phi_12862_;
                                                        let _e2711 = phi_12859_;
                                                        local_54 = _e2709;
                                                        if (_e2711 < _e2707) {
                                                            phi_12868_ = _e2709;
                                                            phi_12865_ = 0i;
                                                            loop {
                                                                let _e2714 = phi_12868_;
                                                                let _e2716 = phi_12865_;
                                                                local_73 = _e2714;
                                                                if (_e2716 < _e2707) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2720 = local_3[_e2716][0u];
                                                                    let _e2723 = local_3[_e2711][1u];
                                                                    let _e2729 = clamp((_e2575 * ((_e2668 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2720, _e2723))), _e2584.xy, _e2584.zw);
                                                                    let _e2732 = local_2[_e2716][0u];
                                                                    let _e2735 = local_2[_e2711][1u];
                                                                    let _e2741 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2729.x, _e2729.y, _e2540.z).xy, _e2540.z);
                                                                    phi_12868_ = (_e2714 + ((_e2732 * _e2735) * _e2741));
                                                                    phi_12865_ = (_e2716 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4116 = local_73;
                                                            phi_12862_ = _e4116;
                                                            phi_12859_ = (_e2711 + 1i);
                                                        }
                                                    }
                                                    let _e2747 = local_54;
                                                    phi_12869_ = (_e2747 * select(0.0069444445f, 0.0625f, _e2671));
                                                    break;
                                                }
                                            }
                                            let _e2750 = phi_12869_;
                                            phi_12873_ = _e2750;
                                            break;
                                        }
                                    }
                                    let _e2752 = phi_12873_;
                                    phi_12875_ = _e2752;
                                    break;
                                }
                                let _e2753 = (_e2462 - _e2502);
                                let _e2756 = global.member_21[3u];
                                if (_e2753 >= u32(_e2756)) {
                                    phi_12875_ = 1f;
                                    break;
                                }
                                let _e2761 = global.member_27[_e2753];
                                let _e2764 = global.member_28[_e2753];
                                let _e2766 = _e2761.xyz;
                                let _e2769 = (_e2761.w * length((_e1065 - _e2766)));
                                let _e2772 = global.member_25[0u];
                                let _e2778 = global.member_25[1u];
                                let _e2782 = (((_e1065 + (_e1072 * (_e2769 * _e2772))) + (_e2476 * (_e2769 * _e2778))) - _e2766);
                                let _e2783 = abs(_e2782);
                                let _e2786 = (_e2783.x >= _e2783.y);
                                phi_10252_ = _e2786;
                                if _e2786 {
                                    phi_10252_ = (_e2783.x >= _e2783.z);
                                }
                                let _e2790 = phi_10252_;
                                if _e2790 {
                                    phi_12841_ = select(1i, 0i, (_e2782.x > 0f));
                                    phi_12839_ = _e2783.x;
                                } else {
                                    let _e2792 = (_e2783.y >= _e2783.z);
                                    if _e2792 {
                                        phi_12842_ = select(3i, 2i, (_e2782.y > 0f));
                                    } else {
                                        phi_12842_ = select(5i, 4i, (_e2782.z > 0f));
                                    }
                                    let _e2800 = phi_12842_;
                                    phi_12841_ = _e2800;
                                    phi_12839_ = select(_e2783.z, _e2783.y, _e2792);
                                }
                                let _e2806 = phi_12841_;
                                let _e2808 = phi_12839_;
                                if (_e2808 <= 0f) {
                                    phi_12875_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2811 = local_4[_e2806];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2814 = local_5[_e2806];
                                let _e2819 = global.member_24[2u];
                                let _e2822 = (vec2<f32>(dot(_e2782, _e2811), dot(_e2782, _e2814)) / vec2((_e2808 * _e2819)));
                                let _e2826 = (_e2764.z + (_e2764.w / _e2808));
                                if (_e2826 > 1f) {
                                    phi_12875_ = 1f;
                                    break;
                                }
                                let _e2841 = global.member_24;
                                let _e2842 = _e2841.xy;
                                let _e2844 = (_e2764.xy + (vec2<f32>(f32((_e2806 - (i32(floor((f32(_e2806) / f32(3i)))) * 3i))), f32((_e2806 / 3i))) * _e2842));
                                let _e2854 = global.member_25[3u];
                                let _e2856 = (_e2844 + (vec2<f32>((0.5f + (0.5f * _e2822.x)), (0.5f - (0.5f * _e2822.y))) * _e2842));
                                let _e2858 = global.member_22;
                                let _e2859 = _e2858.xy;
                                let _e2860 = (_e2859 * 0.5f);
                                let _e2861 = (_e2844 + _e2860);
                                let _e2863 = ((_e2844 + _e2842) - _e2860);
                                let _e2868 = vec4<f32>(_e2861.x, _e2861.y, _e2863.x, _e2863.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2872 = global.member_25[2u];
                                        let _e2873 = i32(_e2872);
                                        if (_e2873 > 0i) {
                                            let _e2878 = global.member_10[3u];
                                            let _e2886 = (fract((52.982918f * fract(dot((_e2393 + vec2((5.588238f * _e2878))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12858_ = vec2<f32>(cos(_e2886), sin(_e2886));
                                            phi_12856_ = 0f;
                                            phi_12855_ = 0f;
                                            phi_12854_ = 0i;
                                            loop {
                                                let _e2893 = phi_12858_;
                                                let _e2895 = phi_12856_;
                                                let _e2897 = phi_12855_;
                                                let _e2899 = phi_12854_;
                                                local_55 = _e2897;
                                                local_56 = _e2895;
                                                if (_e2899 < _e2873) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2903 = ((f32(_e2899) + 0.5f) * (1f / f32(_e2873)));
                                                    let _e2907 = (1f - (0.5f * _e2903));
                                                    let _e2912 = clamp((_e2856 + ((_e2893 * sqrt(_e2903)) * (_e2859 * _e2854))), _e2868.xy, _e2868.zw);
                                                    let _e2917 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2912.x, _e2912.y, _e2826).xy, _e2826);
                                                    phi_12858_ = vec2<f32>(((_e2893.x * -0.7373688f) - (_e2893.y * 0.6754903f)), ((_e2893.x * 0.6754903f) + (_e2893.y * -0.7373688f)));
                                                    phi_12856_ = (_e2895 + _e2907);
                                                    phi_12855_ = (_e2897 + (_e2907 * _e2917));
                                                    phi_12854_ = (_e2899 + 1i);
                                                }
                                            }
                                            let _e2932 = local_55;
                                            let _e2934 = local_56;
                                            phi_12857_ = (_e2932 / _e2934);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2939 = global.member_22[2u];
                                                let _e2940 = i32(_e2939);
                                                if (_e2940 <= 0i) {
                                                    let _e2944 = clamp(_e2856, _e2868.xy, _e2868.zw);
                                                    let _e2949 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2944.x, _e2944.y, _e2826).xy, _e2826);
                                                    phi_12853_ = _e2949;
                                                    break;
                                                }
                                                let _e2951 = ((_e2856 / _e2859) + vec2<f32>(0.5f, 0.5f));
                                                let _e2952 = floor(_e2951);
                                                let _e2953 = (_e2951 - _e2952);
                                                let _e2955 = (_e2940 == 1i);
                                                if _e2955 {
                                                    let _e2976 = (_e2953 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e2976);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e2976);
                                                    let _e2982 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e2953) / _e2982) - vec2<f32>(1f, 1f));
                                                    let _e2986 = local[1i];
                                                    local_1[1i] = ((_e2953 / _e2986) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2956 = (_e2953 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e2956);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e2956);
                                                    let _e2964 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e2953 * 2f)) / _e2964) - vec2<f32>(2f, 2f));
                                                    let _e2969 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e2953) / _e2969);
                                                    let _e2972 = local[2i];
                                                    local_1[2i] = ((_e2953 / _e2972) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2991 = select(3i, 2i, _e2955);
                                                phi_12846_ = 0f;
                                                phi_12843_ = 0i;
                                                loop {
                                                    let _e2993 = phi_12846_;
                                                    let _e2995 = phi_12843_;
                                                    local_57 = _e2993;
                                                    if (_e2995 < _e2991) {
                                                        phi_12852_ = _e2993;
                                                        phi_12849_ = 0i;
                                                        loop {
                                                            let _e2998 = phi_12852_;
                                                            let _e3000 = phi_12849_;
                                                            local_74 = _e2998;
                                                            if (_e3000 < _e2991) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3004 = local_1[_e3000][0u];
                                                                let _e3007 = local_1[_e2995][1u];
                                                                let _e3013 = clamp((_e2859 * ((_e2952 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3004, _e3007))), _e2868.xy, _e2868.zw);
                                                                let _e3016 = local[_e3000][0u];
                                                                let _e3019 = local[_e2995][1u];
                                                                let _e3025 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3013.x, _e3013.y, _e2826).xy, _e2826);
                                                                phi_12852_ = (_e2998 + ((_e3016 * _e3019) * _e3025));
                                                                phi_12849_ = (_e3000 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4135 = local_74;
                                                        phi_12846_ = _e4135;
                                                        phi_12843_ = (_e2995 + 1i);
                                                    }
                                                }
                                                let _e3031 = local_57;
                                                phi_12853_ = (_e3031 * select(0.0069444445f, 0.0625f, _e2955));
                                                break;
                                            }
                                        }
                                        let _e3034 = phi_12853_;
                                        phi_12857_ = _e3034;
                                        break;
                                    }
                                }
                                let _e3036 = phi_12857_;
                                phi_12875_ = _e3036;
                                break;
                            }
                        }
                        let _e3038 = phi_12875_;
                        phi_12955_ = (_e2497 * _e3038);
                    }
                    let _e3041 = phi_12955_;
                    let _e3043 = normalize((_e2476 + _e1067));
                    let _e3045 = clamp(dot(_e1057, _e2476), 0f, 1f);
                    let _e3047 = clamp(dot(_e1057, _e3043), 0f, 1f);
                    let _e3053 = (_e1919 + (_e1956 * pow((1f - clamp(dot(_e1067, _e3043), 0f, 1f)), 5f)));
                    let _e3056 = (((_e3047 * _e3047) * _e1961) + 1f);
                    local_72 = (_e2444 + (((((vec3<f32>(1f, 1f, 1f) - _e3053) * _e1917) + ((_e3053 * ((_e1959 / ((3.1415927f * _e3056) * _e3056)) * (0.5f / max(((_e3045 * _e1971) + (_e1951 * sqrt((((_e3045 * _e3045) * _e1968) + _e1959)))), 0.00001f)))) * 3.1415927f)) * _e3045) * _e3041));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4102 = local_72;
                    phi_12957_ = _e4102;
                    phi_12838_ = (_e2446 + bitcast<u32>(1i));
                }
            }
            let _e4146 = local_75;
            phi_13012_ = _e4146;
        }
        let _e3081 = phi_13012_;
        phi_13009_ = _e3081;
    }
    let _e3858 = phi_13009_;
    let _e3861 = global_9.member_1[1u];
    let _e3865 = global_9.member_5;
    let _e3867 = textureSample(global_33, global_6, _e443);
    let _e3870 = global_31;
    let _e3876 = -(length(_e1066));
    let _e3879 = global.member_7[3u];
    let _e3885 = global.member_9[3u];
    phi_13058_ = (1f - exp((_e3876 * _e3879)));
    if (_e3885 != 0f) {
        let _e3889 = (_e3885 * (_e1065 - _e1064).y);
        if (abs(_e3889) < 0.0001f) {
            phi_13055_ = (1f - (0.5f * _e3889));
        } else {
            phi_13055_ = ((1f - exp(min(-(_e3889), 60f))) / _e3889);
        }
        let _e3900 = phi_13055_;
        let _e3904 = global.member_6[1u];
        let _e3907 = global.member_6[3u];
        phi_13058_ = (1f - exp(((_e3876 * (_e3879 * exp(min((-(_e3885) * (_e3904 - _e3907)), 30f)))) * _e3900)));
    }
    let _e3918 = phi_13058_;
    let _e3920 = global.member_7;
    let _e3923 = mix((mix(_e3858, _e1852, vec3(_e3861)) + ((_e3865.xyz * _e3867.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3870.yzw))), _e3920.xyz, vec3(_e3918));
    let _e3926 = global.member_33[3u];
    phi_13059_ = _e3923;
    if (_e3926 > 0.5f) {
        phi_13059_ = (_e3923 / (vec3<f32>(1f, 1f, 1f) + _e3923));
    }
    let _e3931 = phi_13059_;
    global_34 = vec4<f32>(_e3931.x, _e3931.y, _e3931.z, _e490);
    let _e3936 = global_36;
    let _e3937 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3937.w <= 0f) {
                phi_13185_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_13185_ = (((_e3937.xy / vec2(_e3937.w)) - (_e3936.xy / vec2(_e3936.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3951 = phi_13185_;
    global_35 = _e3951;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(10) param_8: vec4<f32>, @location(2) param_9: vec2<f32>, @location(9) param_10: vec4<f32>, @location(14) param_11: vec4<f32>, @location(3) param_12: vec4<f32>, @builtin(front_facing) param_13: bool, @location(5) param_14: vec4<f32>, @location(6) param_15: vec4<f32>, @location(7) param_16: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    global_14 = param_4;
    global_15 = param_5;
    global_16 = param_6;
    global_18 = param_7;
    global_24 = param_8;
    global_25 = param_9;
    global_26 = param_10;
    global_27 = param_11;
    global_29 = param_12;
    global_30 = param_13;
    global_31 = param_14;
    global_36 = param_15;
    global_37 = param_16;
    function_();
    let _e36 = global_34;
    let _e37 = global_35;
    return FragmentOutput(_e36, _e37);
}
