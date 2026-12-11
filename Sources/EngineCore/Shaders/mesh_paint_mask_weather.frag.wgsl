// Generated from mesh_paint_mask_weather.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: ae22508cf601f653
// glsl-fnv1a64: 9b1bbad6afc604e2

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
    var phi_26455_: vec2<f32>;
    var phi_26456_: vec2<f32>;
    var phi_26457_: vec2<f32>;
    var phi_26458_: vec2<f32>;
    var phi_26459_: vec2<f32>;
    var phi_26460_: vec2<f32>;
    var phi_26461_: vec2<f32>;
    var phi_26462_: vec2<f32>;
    var phi_26463_: vec2<f32>;
    var phi_26464_: vec4<f32>;
    var phi_26465_: vec4<f32>;
    var phi_26466_: vec4<f32>;
    var phi_26637_: vec4<f32>;
    var phi_26615_: vec2<f32>;
    var phi_26588_: vec4<f32>;
    var phi_26568_: vec2<f32>;
    var phi_26543_: vec4<f32>;
    var phi_26524_: vec2<f32>;
    var phi_26505_: vec3<f32>;
    var phi_26485_: vec3<f32>;
    var phi_26467_: vec4<f32>;
    var phi_26470_: vec3<f32>;
    var phi_26468_: f32;
    var local_29: vec3<f32>;
    var phi_27639_: vec2<f32>;
    var phi_27554_: f32;
    var phi_26665_: vec3<f32>;
    var phi_26473_: vec3<f32>;
    var phi_26500_: vec3<f32>;
    var phi_27426_: vec4<f32>;
    var phi_26482_: vec3<f32>;
    var phi_26474_: vec3<f32>;
    var phi_26555_: vec2<f32>;
    var phi_26556_: vec3<f32>;
    var phi_26606_: vec3<f32>;
    var phi_26599_: vec2<f32>;
    var phi_26600_: vec3<f32>;
    var phi_26655_: vec3<f32>;
    var phi_26648_: vec2<f32>;
    var phi_26649_: vec3<f32>;
    var phi_26656_: vec3<f32>;
    var phi_26476_: vec2<f32>;
    var phi_26477_: vec3<f32>;
    var phi_26659_: vec3<f32>;
    var phi_26658_: vec3<f32>;
    var phi_26657_: vec3<f32>;
    var phi_8315_: bool;
    var phi_8322_: bool;
    var phi_8329_: bool;
    var phi_26678_: i32;
    var phi_26679_: f32;
    var phi_26686_: vec2<f32>;
    var phi_26685_: i32;
    var local_30: vec2<f32>;
    var phi_26687_: vec2<f32>;
    var phi_26695_: vec3<f32>;
    var phi_26696_: vec3<f32>;
    var phi_26711_: vec3<f32>;
    var phi_26708_: vec3<f32>;
    var phi_27936_: f32;
    var phi_27839_: f32;
    var phi_27738_: f32;
    var phi_26710_: vec3<f32>;
    var phi_26707_: vec3<f32>;
    var phi_26712_: f32;
    var phi_5424_: bool;
    var phi_26824_: vec3<f32>;
    var phi_26715_: i32;
    var phi_9368_: bool;
    var local_31: i32;
    var local_32: i32;
    var phi_26717_: f32;
    var local_33: i32;
    var local_34: i32;
    var phi_9558_: bool;
    var phi_9565_: bool;
    var phi_9572_: bool;
    var local_35: i32;
    var local_36: i32;
    var local_37: i32;
    var local_38: f32;
    var phi_26734_: vec2<f32>;
    var phi_26732_: f32;
    var phi_26731_: f32;
    var phi_26730_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_26722_: f32;
    var phi_26719_: i32;
    var phi_26728_: f32;
    var phi_26725_: i32;
    var local_41: f32;
    var phi_26729_: f32;
    var phi_26733_: f32;
    var phi_26735_: f32;
    var local_42: i32;
    var local_43: i32;
    var local_44: i32;
    var local_45: bool;
    var phi_26746_: f32;
    var phi_10044_: bool;
    var phi_10051_: bool;
    var phi_10058_: bool;
    var local_46: f32;
    var phi_26764_: vec2<f32>;
    var phi_26762_: f32;
    var phi_26761_: f32;
    var phi_26760_: i32;
    var local_47: f32;
    var local_48: f32;
    var phi_26752_: f32;
    var phi_26749_: i32;
    var phi_26758_: f32;
    var phi_26755_: i32;
    var local_49: f32;
    var phi_26759_: f32;
    var phi_26763_: f32;
    var phi_26765_: f32;
    var phi_26791_: f32;
    var phi_26788_: vec3<f32>;
    var phi_26790_: f32;
    var phi_26787_: vec3<f32>;
    var phi_26793_: vec3<f32>;
    var phi_26792_: f32;
    var local_50: f32;
    var local_51: f32;
    var phi_26853_: f32;
    var phi_26852_: f32;
    var phi_26851_: f32;
    var phi_26850_: i32;
    var phi_26860_: f32;
    var phi_26868_: f32;
    var phi_26864_: f32;
    var phi_26859_: f32;
    var phi_26855_: i32;
    var phi_29238_: f32;
    var phi_10547_: bool;
    var phi_10555_: bool;
    var local_52: f32;
    var phi_29242_: f32;
    var phi_29250_: f32;
    var phi_29249_: f32;
    var phi_29247_: f32;
    var phi_29239_: f32;
    var local_53: f32;
    var local_54: f32;
    var local_55: f32;
    var local_56: f32;
    var phi_26854_: f32;
    var phi_26873_: f32;
    var phi_28071_: f32;
    var phi_28070_: f32;
    var phi_27715_: vec3<f32>;
    var phi_27243_: vec4<f32>;
    var phi_27369_: vec4<f32>;
    var phi_27370_: vec4<f32>;
    var phi_27371_: vec4<f32>;
    var phi_27372_: f32;
    var phi_27397_: vec4<f32>;
    var phi_27409_: vec4<f32>;
    var phi_27410_: vec4<f32>;
    var phi_27411_: vec4<f32>;
    var phi_27490_: f32;
    var phi_28174_: f32;
    var phi_28731_: vec3<f32>;
    var phi_28730_: i32;
    var local_57: vec3<f32>;
    var phi_28732_: vec3<f32>;
    var phi_28742_: vec3<f32>;
    var phi_28741_: i32;
    var local_58: vec3<f32>;
    var phi_28743_: vec3<f32>;
    var phi_28749_: vec3<f32>;
    var phi_28748_: i32;
    var phi_29231_: f32;
    var phi_29282_: vec3<f32>;
    var phi_29281_: vec3<f32>;
    var local_59: vec3<f32>;
    var phi_28759_: vec3<f32>;
    var phi_28760_: vec3<f32>;
    var phi_28756_: u32;
    var phi_14074_: bool;
    var phi_14081_: bool;
    var phi_14088_: bool;
    var phi_14095_: bool;
    var phi_29124_: vec2<f32>;
    var phi_29122_: f32;
    var phi_29121_: f32;
    var phi_29120_: i32;
    var local_60: f32;
    var local_61: f32;
    var phi_29112_: f32;
    var phi_29109_: i32;
    var phi_29118_: f32;
    var phi_29115_: i32;
    var local_62: f32;
    var phi_29119_: f32;
    var phi_29123_: f32;
    var phi_14167_: bool;
    var phi_29092_: i32;
    var phi_29091_: i32;
    var phi_29089_: f32;
    var phi_29108_: vec2<f32>;
    var phi_29106_: f32;
    var phi_29105_: f32;
    var phi_29104_: i32;
    var local_63: f32;
    var local_64: f32;
    var phi_29096_: f32;
    var phi_29093_: i32;
    var phi_29102_: f32;
    var phi_29099_: i32;
    var local_65: f32;
    var phi_29103_: f32;
    var phi_29107_: f32;
    var phi_29125_: f32;
    var phi_29188_: vec3<f32>;
    var phi_28758_: vec3<f32>;
    var phi_27520_: vec4<f32>;
    var phi_27534_: vec4<f32>;
    var phi_27535_: vec4<f32>;
    var phi_27536_: vec4<f32>;
    var phi_27725_: f32;
    var phi_27724_: f32;
    var phi_28025_: f32;
    var phi_28024_: f32;
    var phi_28023_: vec3<f32>;
    var phi_28054_: vec3<f32>;
    var phi_28053_: vec3<f32>;
    var phi_28058_: f32;
    var phi_28057_: f32;
    var phi_28188_: vec3<f32>;
    var phi_28091_: vec3<f32>;
    var phi_28090_: i32;
    var local_66: vec3<f32>;
    var phi_28094_: i32;
    var phi_28095_: i32;
    var phi_28101_: i32;
    var phi_28102_: i32;
    var phi_28145_: vec3<f32>;
    var phi_28133_: vec2<f32>;
    var phi_28109_: vec3<f32>;
    var phi_6006_: bool;
    var phi_28129_: f32;
    var phi_28128_: vec3<f32>;
    var phi_28127_: i32;
    var local_67: vec3<f32>;
    var local_68: f32;
    var phi_28130_: vec3<f32>;
    var phi_28154_: vec3<f32>;
    var phi_28195_: vec3<f32>;
    var phi_28194_: i32;
    var phi_28725_: f32;
    var phi_29252_: vec3<f32>;
    var phi_29251_: vec3<f32>;
    var phi_28196_: vec3<f32>;
    var phi_28219_: i32;
    var phi_28220_: i32;
    var phi_28226_: i32;
    var phi_28227_: i32;
    var phi_28233_: vec3<f32>;
    var phi_28315_: vec3<f32>;
    var phi_28249_: f32;
    var phi_28248_: i32;
    var phi_28250_: f32;
    var phi_28251_: vec3<f32>;
    var phi_28252_: vec3<f32>;
    var phi_28253_: i32;
    var phi_28254_: i32;
    var phi_28260_: vec2<u32>;
    var phi_28262_: vec2<u32>;
    var phi_28265_: vec2<u32>;
    var phi_28266_: vec2<u32>;
    var phi_28267_: i32;
    var phi_28268_: i32;
    var phi_28274_: vec2<u32>;
    var phi_28276_: vec2<u32>;
    var phi_28279_: vec2<u32>;
    var phi_28280_: vec2<u32>;
    var phi_29266_: vec3<f32>;
    var phi_29265_: f32;
    var local_69: f32;
    var local_70: vec3<f32>;
    var phi_6124_: bool;
    var phi_28390_: f32;
    var phi_28389_: vec3<f32>;
    var phi_28388_: i32;
    var local_71: vec3<f32>;
    var local_72: f32;
    var phi_28391_: vec3<f32>;
    var phi_28425_: vec3<f32>;
    var phi_28424_: vec3<f32>;
    var phi_28683_: vec3<f32>;
    var phi_28682_: vec3<f32>;
    var phi_28526_: u32;
    var phi_20474_: bool;
    var phi_20481_: bool;
    var phi_20488_: bool;
    var phi_20495_: bool;
    var phi_28562_: vec2<f32>;
    var phi_28560_: f32;
    var phi_28559_: f32;
    var phi_28558_: i32;
    var local_73: f32;
    var local_74: f32;
    var phi_28550_: f32;
    var phi_28547_: i32;
    var phi_28556_: f32;
    var phi_28553_: i32;
    var local_75: f32;
    var phi_28557_: f32;
    var phi_28561_: f32;
    var phi_20567_: bool;
    var phi_28530_: i32;
    var phi_28529_: i32;
    var phi_28527_: f32;
    var phi_28546_: vec2<f32>;
    var phi_28544_: f32;
    var phi_28543_: f32;
    var phi_28542_: i32;
    var local_76: f32;
    var local_77: f32;
    var phi_28534_: f32;
    var phi_28531_: i32;
    var phi_28540_: f32;
    var phi_28537_: i32;
    var local_78: f32;
    var phi_28541_: f32;
    var phi_28545_: f32;
    var phi_28563_: f32;
    var phi_28680_: vec3<f32>;
    var phi_28761_: vec3<f32>;
    var phi_28762_: vec3<f32>;
    var phi_28757_: vec3<f32>;
    var phi_28844_: f32;
    var phi_28847_: f32;
    var phi_28857_: vec3<f32>;
    var phi_28856_: i32;
    var local_79: vec3<f32>;
    var phi_28858_: vec3<f32>;
    var phi_28862_: vec3<f32>;
    var phi_28861_: i32;
    var phi_29084_: f32;
    var phi_29296_: vec3<f32>;
    var phi_29295_: vec3<f32>;
    var phi_28863_: vec3<f32>;
    var phi_28898_: vec3<f32>;
    var phi_28899_: vec3<f32>;
    var phi_29083_: vec2<f32>;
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
            phi_26455_ = _e383.yz;
        } else {
            phi_26455_ = vec2<f32>(_e383.z, -(_e383.y));
        }
        let _e400 = phi_26455_;
        let _e401 = (_e400 + _e390);
        let _e402 = (_e360 > 1.5f);
        if _e402 {
            phi_26456_ = _e383.zx;
        } else {
            phi_26456_ = _e383.xz;
        }
        let _e406 = phi_26456_;
        let _e407 = (_e406 + _e390);
        if _e393 {
            phi_26457_ = _e383.yx;
        } else {
            phi_26457_ = vec2<f32>(_e383.x, -(_e383.y));
        }
        let _e414 = phi_26457_;
        let _e415 = (_e414 + _e390);
        if _e393 {
            phi_26458_ = _e385.yz;
        } else {
            phi_26458_ = vec2<f32>(_e385.z, -(_e385.y));
        }
        let _e422 = phi_26458_;
        if _e393 {
            phi_26459_ = _e387.yz;
        } else {
            phi_26459_ = vec2<f32>(_e387.z, -(_e387.y));
        }
        let _e429 = phi_26459_;
        let _e434 = vec4<f32>(_e422.x, _e422.y, _e429.x, _e429.y);
        if _e402 {
            phi_26460_ = _e385.zx;
        } else {
            phi_26460_ = _e385.xz;
        }
        let _e438 = phi_26460_;
        if _e402 {
            phi_26461_ = _e387.zx;
        } else {
            phi_26461_ = _e387.xz;
        }
        let _e442 = phi_26461_;
        let _e447 = vec4<f32>(_e438.x, _e438.y, _e442.x, _e442.y);
        if _e393 {
            phi_26462_ = _e385.yx;
        } else {
            phi_26462_ = vec2<f32>(_e385.x, -(_e385.y));
        }
        let _e454 = phi_26462_;
        if _e393 {
            phi_26463_ = _e387.yx;
        } else {
            phi_26463_ = vec2<f32>(_e387.x, -(_e387.y));
        }
        let _e461 = phi_26463_;
        let _e466 = vec4<f32>(_e454.x, _e454.y, _e461.x, _e461.y);
        phi_26464_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e381.x > 0f) {
            let _e471 = textureSampleGrad(global_28, global_11, _e401, _e434.xy, _e434.zw);
            phi_26464_ = (_e471 * _e381.x);
        }
        let _e474 = phi_26464_;
        phi_26465_ = _e474;
        if (_e381.y > 0f) {
            let _e479 = textureSampleGrad(global_28, global_11, _e407, _e447.xy, _e447.zw);
            phi_26465_ = (_e474 + (_e479 * _e381.y));
        }
        let _e483 = phi_26465_;
        phi_26466_ = _e483;
        if (_e381.z > 0f) {
            let _e488 = textureSampleGrad(global_28, global_11, _e415, _e466.xy, _e466.zw);
            phi_26466_ = (_e483 + (_e488 * _e381.z));
        }
        let _e492 = phi_26466_;
        phi_26637_ = _e466;
        phi_26615_ = _e415;
        phi_26588_ = _e447;
        phi_26568_ = _e407;
        phi_26543_ = _e434;
        phi_26524_ = _e401;
        phi_26505_ = _e381;
        phi_26485_ = _e369;
        phi_26467_ = _e492;
    } else {
        let _e493 = textureSample(global_28, global_11, _e353);
        phi_26637_ = vec4<f32>();
        phi_26615_ = vec2<f32>();
        phi_26588_ = vec4<f32>();
        phi_26568_ = vec2<f32>();
        phi_26543_ = vec4<f32>();
        phi_26524_ = vec2<f32>();
        phi_26505_ = vec3<f32>();
        phi_26485_ = vec3<f32>();
        phi_26467_ = _e493;
    }
    let _e495 = phi_26637_;
    let _e497 = phi_26615_;
    let _e499 = phi_26588_;
    let _e501 = phi_26568_;
    let _e503 = phi_26543_;
    let _e505 = phi_26524_;
    let _e507 = phi_26505_;
    let _e509 = phi_26485_;
    let _e511 = phi_26467_;
    let _e512 = global_29;
    let _e513 = _e512.xyz;
    let _e515 = global_14.member;
    let _e518 = _e511.xyz;
    let _e522 = global_14.member[3u];
    let _e527 = global_14.member_6[0u];
    if ((_e522 * _e511.w) < _e527) {
        discard;
    }
    let _e530 = global_29[3u];
    let _e531 = global_30;
    let _e533 = (((_e513 * _e515.xyz) * _e518) * _e531.xyz);
    let _e535 = global_30[3u];
    let _e539 = global_14.member_1[0u];
    phi_26470_ = _e533;
    if (_e539 > 0.5f) {
        let _e541 = global_9;
        let _e544 = floor((_e541.xz * vec2<f32>(0.5f, 0.5f)));
        let _e548 = abs((_e544.x + _e544.y));
        phi_26470_ = (_e533 * select(0.75f, 1f, ((_e548 - (floor((_e548 / 2f)) * 2f)) < 0.5f)));
    }
    let _e557 = phi_26470_;
    let _e560 = global_14.member_3[3u];
    phi_27639_ = vec2<f32>(0f, 0f);
    phi_27554_ = 0f;
    phi_26665_ = _e557;
    if (_e560 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e565 = global_14.member_2[3u];
                let _e567 = vec4<f32>(_e565, _e560, 0f, 0f).xyy;
                let _e569 = floor((_e567 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e571 = (_e567 - (_e569 * 65536f));
                let _e573 = floor((_e571 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e575 = (_e571 - (_e573 * 256f));
                let _e587 = (_e569.y - 128f);
                let _e594 = (floor((_e587 * 0.03125f)) * 0.33333334f);
                let _e598 = global_7;
                let _e599 = normalize(_e598);
                let _e600 = global_15;
                let _e601 = _e600.xyz;
                let _e602 = dot(_e599, _e601);
                let _e608 = ((_e602 / max(length((_e601 - (_e599 * _e602))), 0.000001f)) * 25.5f);
                local_29 = ((vec3<f32>(_e575.x, _e573.x, _e569.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_80 = (vec2<f32>(_e575.y, _e573.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e608) < -2f) {
                    phi_26468_ = 0f;
                    break;
                }
                let _e611 = global_16;
                let _e612 = (_e611 * (4f * exp2(((_e587 - (floor((_e587 / 32f)) * 32f)) * 0.33333334f))));
                let _e613 = floor(_e612);
                let _e614 = (_e612 - _e613);
                let _e618 = ((_e614 * _e614) * (vec3<f32>(3f, 3f, 3f) - (_e614 * 2f)));
                let _e620 = bitcast<vec3<u32>>(vec3<i32>(_e613));
                let _e629 = ((((_e620.x * 1597334677u) ^ (_e620.y * 3812015801u)) ^ (_e620.z * 2798796415u)) * 1597334677u);
                let _e638 = bitcast<vec3<u32>>(vec3<i32>((_e613 + vec3<f32>(1f, 0f, 0f))));
                let _e647 = ((((_e638.x * 1597334677u) ^ (_e638.y * 3812015801u)) ^ (_e638.z * 2798796415u)) * 1597334677u);
                let _e658 = bitcast<vec3<u32>>(vec3<i32>((_e613 + vec3<f32>(0f, 1f, 0f))));
                let _e667 = ((((_e658.x * 1597334677u) ^ (_e658.y * 3812015801u)) ^ (_e658.z * 2798796415u)) * 1597334677u);
                let _e676 = bitcast<vec3<u32>>(vec3<i32>((_e613 + vec3<f32>(1f, 1f, 0f))));
                let _e685 = ((((_e676.x * 1597334677u) ^ (_e676.y * 3812015801u)) ^ (_e676.z * 2798796415u)) * 1597334677u);
                let _e697 = bitcast<vec3<u32>>(vec3<i32>((_e613 + vec3<f32>(0f, 0f, 1f))));
                let _e706 = ((((_e697.x * 1597334677u) ^ (_e697.y * 3812015801u)) ^ (_e697.z * 2798796415u)) * 1597334677u);
                let _e715 = bitcast<vec3<u32>>(vec3<i32>((_e613 + vec3<f32>(1f, 0f, 1f))));
                let _e724 = ((((_e715.x * 1597334677u) ^ (_e715.y * 3812015801u)) ^ (_e715.z * 2798796415u)) * 1597334677u);
                let _e734 = bitcast<vec3<u32>>(vec3<i32>((_e613 + vec3<f32>(0f, 1f, 1f))));
                let _e743 = ((((_e734.x * 1597334677u) ^ (_e734.y * 3812015801u)) ^ (_e734.z * 2798796415u)) * 1597334677u);
                let _e752 = bitcast<vec3<u32>>(vec3<i32>((_e613 + vec3<f32>(1f, 1f, 1f))));
                let _e761 = ((((_e752.x * 1597334677u) ^ (_e752.y * 3812015801u)) ^ (_e752.z * 2798796415u)) * 1597334677u);
                let _e774 = ((_e612 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e775 = floor(_e774);
                let _e776 = (_e774 - _e775);
                let _e780 = ((_e776 * _e776) * (vec3<f32>(3f, 3f, 3f) - (_e776 * 2f)));
                let _e782 = bitcast<vec3<u32>>(vec3<i32>(_e775));
                let _e791 = ((((_e782.x * 1597334677u) ^ (_e782.y * 3812015801u)) ^ (_e782.z * 2798796415u)) * 1597334677u);
                let _e800 = bitcast<vec3<u32>>(vec3<i32>((_e775 + vec3<f32>(1f, 0f, 0f))));
                let _e809 = ((((_e800.x * 1597334677u) ^ (_e800.y * 3812015801u)) ^ (_e800.z * 2798796415u)) * 1597334677u);
                let _e820 = bitcast<vec3<u32>>(vec3<i32>((_e775 + vec3<f32>(0f, 1f, 0f))));
                let _e829 = ((((_e820.x * 1597334677u) ^ (_e820.y * 3812015801u)) ^ (_e820.z * 2798796415u)) * 1597334677u);
                let _e838 = bitcast<vec3<u32>>(vec3<i32>((_e775 + vec3<f32>(1f, 1f, 0f))));
                let _e847 = ((((_e838.x * 1597334677u) ^ (_e838.y * 3812015801u)) ^ (_e838.z * 2798796415u)) * 1597334677u);
                let _e859 = bitcast<vec3<u32>>(vec3<i32>((_e775 + vec3<f32>(0f, 0f, 1f))));
                let _e868 = ((((_e859.x * 1597334677u) ^ (_e859.y * 3812015801u)) ^ (_e859.z * 2798796415u)) * 1597334677u);
                let _e877 = bitcast<vec3<u32>>(vec3<i32>((_e775 + vec3<f32>(1f, 0f, 1f))));
                let _e886 = ((((_e877.x * 1597334677u) ^ (_e877.y * 3812015801u)) ^ (_e877.z * 2798796415u)) * 1597334677u);
                let _e896 = bitcast<vec3<u32>>(vec3<i32>((_e775 + vec3<f32>(0f, 1f, 1f))));
                let _e905 = ((((_e896.x * 1597334677u) ^ (_e896.y * 3812015801u)) ^ (_e896.z * 2798796415u)) * 1597334677u);
                let _e914 = bitcast<vec3<u32>>(vec3<i32>((_e775 + vec3<f32>(1f, 1f, 1f))));
                let _e923 = ((((_e914.x * 1597334677u) ^ (_e914.y * 3812015801u)) ^ (_e914.z * 2798796415u)) * 1597334677u);
                let _e936 = mix(0.45f, 0.05f, _e594);
                phi_26468_ = smoothstep(-(_e936), _e936, ((_e608 + -24.45f) + ((((mix(mix(mix((f32(((_e629 ^ (_e629 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e647 ^ (_e647 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e618.x), mix((f32(((_e667 ^ (_e667 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e685 ^ (_e685 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e618.x), _e618.y), mix(mix((f32(((_e706 ^ (_e706 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e724 ^ (_e724 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e618.x), mix((f32(((_e743 ^ (_e743 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e761 ^ (_e761 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e618.x), _e618.y), _e618.z) * 0.65f) + (mix(mix(mix((f32(((_e791 ^ (_e791 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e809 ^ (_e809 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e780.x), mix((f32(((_e829 ^ (_e829 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e847 ^ (_e847 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e780.x), _e780.y), mix(mix((f32(((_e868 ^ (_e868 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e886 ^ (_e886 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e780.x), mix((f32(((_e905 ^ (_e905 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e923 ^ (_e923 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e780.x), _e780.y), _e780.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e594))));
                break;
            }
        }
        let _e945 = phi_26468_;
        let _e947 = local_29;
        let _e9762 = local_80;
        phi_27639_ = _e9762;
        phi_27554_ = _e945;
        phi_26665_ = mix(_e557, ((_e513 * _e947) * mix(vec3<f32>(1f, 1f, 1f), (_e518 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e945));
    }
    let _e955 = phi_27639_;
    let _e957 = phi_27554_;
    let _e959 = phi_26665_;
    let _e960 = global_7;
    let _e961 = normalize(_e960);
    let _e964 = global_14.member_6[3u];
    let _e965 = (_e964 < -0.5f);
    phi_27426_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_26482_ = _e509;
    phi_26474_ = _e961;
    if _e965 {
        let _e966 = textureSample(global_26, global_11, _e339);
        let _e967 = global_15;
        let _e968 = _e967.xyz;
        let _e971 = (_e968 - (_e961 * dot(_e961, _e968)));
        phi_26473_ = _e961;
        if (dot(_e971, _e971) > 0.000000000001f) {
            let _e974 = normalize(_e971);
            let _e977 = global_15[3u];
            phi_26473_ = normalize((((_e974 * ((_e966.x * 2f) - 1f)) + ((cross(_e961, _e974) * select(1f, -1f, (_e977 < 0f))) * ((_e966.y * 2f) - 1f))) + (_e961 * ((_e966.z * 2f) - 1f))));
        }
        let _e997 = phi_26473_;
        phi_26500_ = _e509;
        if _e357 {
            let _e998 = global_17;
            let _e999 = global_18;
            let _e1000 = global_19;
            phi_26500_ = normalize((transpose(mat3x3<f32>(_e998, _e999, _e1000)) * _e997));
        }
        let _e1006 = phi_26500_;
        phi_27426_ = _e966;
        phi_26482_ = _e1006;
        phi_26474_ = _e997;
    }
    let _e1008 = phi_27426_;
    let _e1010 = phi_26482_;
    let _e1012 = phi_26474_;
    let _e1015 = global_14.member_6[1u];
    let _e1016 = (_e1015 > 0.5f);
    if (_e1016 && _e357) {
        let _e1020 = global_14.member_7[1u];
        let _e1023 = ((_e1020 > 0.5f) && (_e1020 < 1.5f));
        let _e1025 = sign((_e1010 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_26606_ = vec3<f32>(0f, 0f, 0f);
        if (_e507.x > 0f) {
            let _e1028 = vec3(_e1023);
            let _e1029 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1028);
            let _e1030 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1028);
            let _e1032 = vec3<f32>(_e1025.x, 0f, 0f);
            let _e1035 = textureSampleGrad(global_20, global_11, _e505, _e503.xy, _e503.zw);
            let _e1038 = global_14.member_6[2u];
            if (_e1038 > 0.5f) {
                if (_e1038 > 1.5f) {
                    phi_26555_ = _e1035.xw;
                } else {
                    phi_26555_ = _e1035.xy;
                }
                let _e1044 = phi_26555_;
                let _e1046 = ((_e1044 * 2f) - vec2<f32>(1f, 1f));
                phi_26556_ = vec3<f32>(_e1046.x, _e1046.y, sqrt(clamp((1f - dot(_e1046, _e1046)), 0f, 1f)));
            } else {
                phi_26556_ = ((_e1035.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1058 = phi_26556_;
            let _e1061 = global_14.member_4[2u];
            let _e1063 = (_e1058.xy * _e1061);
            let _e1068 = vec3<f32>(_e1063.x, _e1058.y, _e1058.z);
            let _e1078 = (vec3<f32>(dot(_e1010, _e1029), dot(_e1010, _e1030), dot(_e1010, _e1032)) + vec3<f32>(0f, 0f, 1f));
            let _e1079 = (vec3<f32>(_e1068.x, _e1063.y, _e1068.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1085 = (((_e1078 * dot(_e1078, _e1079)) / vec3(_e1078.z)) - _e1079);
            phi_26606_ = ((((_e1029 * _e1085.x) + (_e1030 * _e1085.y)) + (_e1032 * _e1085.z)) * _e507.x);
        }
        let _e1096 = phi_26606_;
        phi_26655_ = _e1096;
        if (_e507.y > 0f) {
            let _e1100 = vec3((_e1020 > 1.5f));
            let _e1101 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1100);
            let _e1102 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1100);
            let _e1104 = vec3<f32>(0f, _e1025.y, 0f);
            let _e1107 = textureSampleGrad(global_20, global_11, _e501, _e499.xy, _e499.zw);
            let _e1110 = global_14.member_6[2u];
            if (_e1110 > 0.5f) {
                if (_e1110 > 1.5f) {
                    phi_26599_ = _e1107.xw;
                } else {
                    phi_26599_ = _e1107.xy;
                }
                let _e1116 = phi_26599_;
                let _e1118 = ((_e1116 * 2f) - vec2<f32>(1f, 1f));
                phi_26600_ = vec3<f32>(_e1118.x, _e1118.y, sqrt(clamp((1f - dot(_e1118, _e1118)), 0f, 1f)));
            } else {
                phi_26600_ = ((_e1107.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1130 = phi_26600_;
            let _e1133 = global_14.member_4[2u];
            let _e1135 = (_e1130.xy * _e1133);
            let _e1140 = vec3<f32>(_e1135.x, _e1130.y, _e1130.z);
            let _e1150 = (vec3<f32>(dot(_e1010, _e1101), dot(_e1010, _e1102), dot(_e1010, _e1104)) + vec3<f32>(0f, 0f, 1f));
            let _e1151 = (vec3<f32>(_e1140.x, _e1135.y, _e1140.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1157 = (((_e1150 * dot(_e1150, _e1151)) / vec3(_e1150.z)) - _e1151);
            phi_26655_ = (_e1096 + ((((_e1101 * _e1157.x) + (_e1102 * _e1157.y)) + (_e1104 * _e1157.z)) * _e507.y));
        }
        let _e1169 = phi_26655_;
        phi_26656_ = _e1169;
        if (_e507.z > 0f) {
            let _e1172 = vec3(_e1023);
            let _e1173 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1172);
            let _e1174 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1172);
            let _e1176 = vec3<f32>(0f, 0f, _e1025.z);
            let _e1179 = textureSampleGrad(global_20, global_11, _e497, _e495.xy, _e495.zw);
            let _e1182 = global_14.member_6[2u];
            if (_e1182 > 0.5f) {
                if (_e1182 > 1.5f) {
                    phi_26648_ = _e1179.xw;
                } else {
                    phi_26648_ = _e1179.xy;
                }
                let _e1188 = phi_26648_;
                let _e1190 = ((_e1188 * 2f) - vec2<f32>(1f, 1f));
                phi_26649_ = vec3<f32>(_e1190.x, _e1190.y, sqrt(clamp((1f - dot(_e1190, _e1190)), 0f, 1f)));
            } else {
                phi_26649_ = ((_e1179.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1202 = phi_26649_;
            let _e1205 = global_14.member_4[2u];
            let _e1207 = (_e1202.xy * _e1205);
            let _e1212 = vec3<f32>(_e1207.x, _e1202.y, _e1202.z);
            let _e1222 = (vec3<f32>(dot(_e1010, _e1173), dot(_e1010, _e1174), dot(_e1010, _e1176)) + vec3<f32>(0f, 0f, 1f));
            let _e1223 = (vec3<f32>(_e1212.x, _e1207.y, _e1212.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1229 = (((_e1222 * dot(_e1222, _e1223)) / vec3(_e1222.z)) - _e1223);
            phi_26656_ = (_e1169 + ((((_e1173 * _e1229.x) + (_e1174 * _e1229.y)) + (_e1176 * _e1229.z)) * _e507.z));
        }
        let _e1241 = phi_26656_;
        let _e1242 = global_17;
        let _e1243 = global_18;
        let _e1244 = global_19;
        let _e1247 = cross(_e1242, _e1243);
        phi_26657_ = normalize(((mat3x3<f32>(cross(_e1243, _e1244), cross(_e1244, _e1242), _e1247) * _e1241) * select(1f, -1f, (dot(_e1247, _e1244) < 0f))));
    } else {
        phi_26658_ = _e1012;
        if _e1016 {
            let _e1255 = global_15;
            let _e1256 = _e1255.xyz;
            let _e1259 = (_e1256 - (_e1012 * dot(_e1012, _e1256)));
            phi_26659_ = _e1012;
            if (dot(_e1259, _e1259) > 0.000000000001f) {
                let _e1262 = normalize(_e1259);
                let _e1265 = global_15[3u];
                let _e1269 = textureSample(global_20, global_11, _e353);
                let _e1272 = global_14.member_6[2u];
                if (_e1272 > 0.5f) {
                    if (_e1272 > 1.5f) {
                        phi_26476_ = _e1269.xw;
                    } else {
                        phi_26476_ = _e1269.xy;
                    }
                    let _e1278 = phi_26476_;
                    let _e1280 = ((_e1278 * 2f) - vec2<f32>(1f, 1f));
                    phi_26477_ = vec3<f32>(_e1280.x, _e1280.y, sqrt(clamp((1f - dot(_e1280, _e1280)), 0f, 1f)));
                } else {
                    phi_26477_ = ((_e1269.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1292 = phi_26477_;
                let _e1295 = global_14.member_4[2u];
                let _e1297 = (_e1292.xy * _e1295);
                phi_26659_ = normalize((((_e1262 * _e1297.x) + ((cross(_e1012, _e1262) * select(1f, -1f, (_e1265 < 0f))) * _e1297.y)) + (_e1012 * _e1292.z)));
            }
            let _e1308 = phi_26659_;
            phi_26658_ = _e1308;
        }
        let _e1310 = phi_26658_;
        phi_26657_ = _e1310;
    }
    let _e1312 = phi_26657_;
    switch bitcast<i32>(0u) {
        default: {
            let _e1316 = global.member_36[0u];
            let _e1319 = global.member_36[1u];
            let _e1322 = global.member_36[2u];
            if (((_e1316 + _e1319) + _e1322) <= 0f) {
                phi_27936_ = 0f;
                phi_27839_ = 0f;
                phi_27738_ = 0f;
                phi_26710_ = _e959;
                phi_26707_ = _e1312;
                break;
            }
            let _e1326 = global_8;
            let _e1328 = (_e961 * select(-1f, 1f, _e1326));
            let _e1329 = global_9;
            switch bitcast<i32>(0u) {
                default: {
                    let _e1333 = global.member_37[0u];
                    if (_e1333 < 0.5f) {
                        phi_26679_ = 1f;
                        break;
                    }
                    let _e1336 = global.member_35;
                    let _e1338 = (_e1329 + (_e1328 * 0.04f));
                    let _e1343 = (_e1336 * vec4<f32>(_e1338.x, _e1338.y, _e1338.z, 1f));
                    let _e1345 = (_e1343.x <= 0f);
                    phi_8315_ = _e1345;
                    if !(_e1345) {
                        phi_8315_ = (_e1343.y <= 0f);
                    }
                    let _e1350 = phi_8315_;
                    phi_8322_ = _e1350;
                    if !(_e1350) {
                        phi_8322_ = (_e1343.x >= 1f);
                    }
                    let _e1354 = phi_8322_;
                    phi_8329_ = _e1354;
                    if !(_e1354) {
                        phi_8329_ = (_e1343.y >= 1f);
                    }
                    let _e1359 = phi_8329_;
                    if _e1359 {
                        phi_26679_ = 1f;
                        break;
                    }
                    let _e1362 = ((_e1343.xy * _e1333) - vec2<f32>(0.5f, 0.5f));
                    let _e1363 = floor(_e1362);
                    let _e1364 = (_e1362 - _e1363);
                    let _e1365 = i32(_e1333);
                    phi_26678_ = 0i;
                    loop {
                        let _e1367 = phi_26678_;
                        if (_e1367 < 4i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1377 = clamp((vec2<i32>(_e1363) + vec2<i32>((_e1367 & 1i), (_e1367 >> bitcast<u32>(1i)))), vec2<i32>(0i, 0i), vec2((_e1365 - 1i)));
                            let _e1384 = global_6.member[((_e1377.y * _e1365) + _e1377.x)];
                            let _e1388 = global.member_37[3u];
                            local_28[_e1367] = select(0f, 1f, (_e1343.z <= (_e1384 + _e1388)));
                            phi_26678_ = (_e1367 + 1i);
                        }
                    }
                    let _e1395 = local_28[0i];
                    let _e1397 = local_28[1i];
                    let _e1401 = local_28[2i];
                    let _e1403 = local_28[3i];
                    phi_26679_ = mix(mix(_e1395, _e1397, _e1364.x), mix(_e1401, _e1403, _e1364.x), _e1364.y);
                    break;
                }
            }
            let _e1408 = phi_26679_;
            if (_e1408 <= 0f) {
                phi_27936_ = 0f;
                phi_27839_ = 0f;
                phi_27738_ = 0f;
                phi_26710_ = _e959;
                phi_26707_ = _e1312;
                break;
            }
            let _e1411 = _e1329.xz;
            let _e1412 = (_e1411 * 1.3f);
            let _e1413 = floor(_e1412);
            let _e1414 = (_e1412 - _e1413);
            let _e1418 = ((_e1414 * _e1414) * (vec2<f32>(3f, 3f) - (_e1414 * 2f)));
            let _e1422 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1413)) + vec2<i32>(32768i, 32768i)));
            let _e1428 = (((_e1422.x * 1597334677u) ^ (_e1422.y * 3812015801u)) * 1597334677u);
            let _e1439 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1413 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1445 = (((_e1439.x * 1597334677u) ^ (_e1439.y * 3812015801u)) * 1597334677u);
            let _e1458 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1413 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1464 = (((_e1458.x * 1597334677u) ^ (_e1458.y * 3812015801u)) * 1597334677u);
            let _e1475 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1413 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1481 = (((_e1475.x * 1597334677u) ^ (_e1475.y * 3812015801u)) * 1597334677u);
            let _e1492 = (_e1411 * 6.1f);
            let _e1493 = floor(_e1492);
            let _e1494 = (_e1492 - _e1493);
            let _e1498 = ((_e1494 * _e1494) * (vec2<f32>(3f, 3f) - (_e1494 * 2f)));
            let _e1502 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1493)) + vec2<i32>(32768i, 32768i)));
            let _e1508 = (((_e1502.x * 1597334677u) ^ (_e1502.y * 3812015801u)) * 1597334677u);
            let _e1519 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1493 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1525 = (((_e1519.x * 1597334677u) ^ (_e1519.y * 3812015801u)) * 1597334677u);
            let _e1538 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1493 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1544 = (((_e1538.x * 1597334677u) ^ (_e1538.y * 3812015801u)) * 1597334677u);
            let _e1555 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1493 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1561 = (((_e1555.x * 1597334677u) ^ (_e1555.y * 3812015801u)) * 1597334677u);
            let _e1575 = (((mix(mix((f32(((_e1428 ^ (_e1428 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1445 ^ (_e1445 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1418.x), mix((f32(((_e1464 ^ (_e1464 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1481 ^ (_e1481 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1418.x), _e1418.y) * 0.65f) + (mix(mix((f32(((_e1508 ^ (_e1508 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1525 ^ (_e1525 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1498.x), mix((f32(((_e1544 ^ (_e1544 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1561 ^ (_e1561 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1498.x), _e1498.y) * 0.35f)) - 0.5f);
            let _e1582 = ((_e1322 * _e1408) * smoothstep(0f, 0.18f, ((mix(_e1328.y, _e1312.y, 0.35f) + (_e1575 * 0.4f)) - mix(1.05f, 0.05f, _e1322))));
            let _e1587 = (1f - _e1582);
            let _e1589 = (_e1411 * 0.35f);
            let _e1590 = floor(_e1589);
            let _e1591 = (_e1589 - _e1590);
            let _e1595 = ((_e1591 * _e1591) * (vec2<f32>(3f, 3f) - (_e1591 * 2f)));
            let _e1599 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1590)) + vec2<i32>(32768i, 32768i)));
            let _e1605 = (((_e1599.x * 1597334677u) ^ (_e1599.y * 3812015801u)) * 1597334677u);
            let _e1616 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1590 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1622 = (((_e1616.x * 1597334677u) ^ (_e1616.y * 3812015801u)) * 1597334677u);
            let _e1635 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1590 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1641 = (((_e1635.x * 1597334677u) ^ (_e1635.y * 3812015801u)) * 1597334677u);
            let _e1652 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1590 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1658 = (((_e1652.x * 1597334677u) ^ (_e1652.y * 3812015801u)) * 1597334677u);
            let _e1669 = (_e1411 * 1.4f);
            let _e1670 = floor(_e1669);
            let _e1671 = (_e1669 - _e1670);
            let _e1675 = ((_e1671 * _e1671) * (vec2<f32>(3f, 3f) - (_e1671 * 2f)));
            let _e1679 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1670)) + vec2<i32>(32768i, 32768i)));
            let _e1685 = (((_e1679.x * 1597334677u) ^ (_e1679.y * 3812015801u)) * 1597334677u);
            let _e1696 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1670 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
            let _e1702 = (((_e1696.x * 1597334677u) ^ (_e1696.y * 3812015801u)) * 1597334677u);
            let _e1715 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1670 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1721 = (((_e1715.x * 1597334677u) ^ (_e1715.y * 3812015801u)) * 1597334677u);
            let _e1732 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1670 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
            let _e1738 = (((_e1732.x * 1597334677u) ^ (_e1732.y * 3812015801u)) * 1597334677u);
            let _e1757 = (((clamp((((_e1319 * 0.85f) - ((mix(mix((f32(((_e1605 ^ (_e1605 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1622 ^ (_e1622 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1595.x), mix((f32(((_e1641 ^ (_e1641 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1658 ^ (_e1658 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1595.x), _e1595.y) * 0.7f) + (mix(mix((f32(((_e1685 ^ (_e1685 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1702 ^ (_e1702 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1675.x), mix((f32(((_e1721 ^ (_e1721 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1738 ^ (_e1738 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1675.x), _e1675.y) * 0.3f))) * 8.333334f), 0f, 1f) * smoothstep(0.94f, 0.99f, _e1328.y)) * _e1408) * _e1587);
            phi_26695_ = _e1312;
            if (_e1757 > 0f) {
                let _e1762 = global.member_37[1u];
                if (_e1762 > 0f) {
                    let _e1766 = global.member_36[3u];
                    phi_26686_ = vec2<f32>(0f, 0f);
                    phi_26685_ = 0i;
                    loop {
                        let _e1768 = phi_26686_;
                        let _e1770 = phi_26685_;
                        local_30 = _e1768;
                        if (_e1770 < 2i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e1772 = f32(_e1770);
                            let _e1775 = ((_e1411 * 2.5f) + (vec2<f32>(0.37f, 0.71f) * _e1772));
                            let _e1776 = floor(_e1775);
                            let _e1784 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1776 + vec2<f32>(3.1f, 3.1f)) + vec2((_e1772 * 11f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1790 = (((_e1784.x * 1597334677u) ^ (_e1784.y * 3812015801u)) * 1597334677u);
                            let _e1804 = bitcast<vec2<u32>>((vec2<i32>(floor(((_e1776 + vec2<f32>(5.7f, 5.7f)) + vec2((_e1772 * 13f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1810 = (((_e1804.x * 1597334677u) ^ (_e1804.y * 3812015801u)) * 1597334677u);
                            let _e1821 = (fract(_e1775) - ((vec2<f32>((f32(((_e1790 ^ (_e1790 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1810 ^ (_e1810 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f)) * 0.5f) + vec2<f32>(0.25f, 0.25f)));
                            let _e1822 = length(_e1821);
                            let _e1825 = clamp((1f - (_e1822 * 2.6f)), 0f, 1f);
                            let _e1832 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1776 + vec2((_e1772 * 17f))))) + vec2<i32>(32768i, 32768i)));
                            let _e1838 = (((_e1832.x * 1597334677u) ^ (_e1832.y * 3812015801u)) * 1597334677u);
                            let _e1849 = fract(((f32(((_e1838 ^ (_e1838 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f) + (_e1766 * (1f + (0.13f * _e1772)))));
                            phi_26686_ = (_e1768 + (((_e1821 / vec2(max(_e1822, 0.0001f))) * ((clamp(((0.2f + (_e1762 * 0.8f)) - _e1849), 0f, 1f) * _e1825) * sin((clamp((((_e1849 - 1f) + _e1825) * 9f), 0f, 3f) * 3.1415927f)))) * 0.35f));
                            phi_26685_ = (_e1770 + 1i);
                        }
                    }
                    let _e1870 = local_30;
                    phi_26687_ = (_e1870 * _e1762);
                } else {
                    phi_26687_ = vec2<f32>(0f, 0f);
                }
                let _e1873 = phi_26687_;
                phi_26695_ = normalize(mix(_e1312, normalize((_e1328 + vec3<f32>(_e1873.x, 0f, _e1873.y))), vec3(_e1757)));
            }
            let _e1883 = phi_26695_;
            phi_26711_ = _e959;
            phi_26708_ = _e1883;
            if (_e1582 > 0f) {
                let _e1885 = (_e1492 + vec2<f32>(7f, 7f));
                let _e1886 = floor(_e1885);
                let _e1887 = (_e1885 - _e1886);
                let _e1891 = ((_e1887 * _e1887) * (vec2<f32>(3f, 3f) - (_e1887 * 2f)));
                let _e1895 = bitcast<vec2<u32>>((vec2<i32>(floor(_e1886)) + vec2<i32>(32768i, 32768i)));
                let _e1901 = (((_e1895.x * 1597334677u) ^ (_e1895.y * 3812015801u)) * 1597334677u);
                let _e1912 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1886 + vec2<f32>(1f, 0f)))) + vec2<i32>(32768i, 32768i)));
                let _e1918 = (((_e1912.x * 1597334677u) ^ (_e1912.y * 3812015801u)) * 1597334677u);
                let _e1931 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1886 + vec2<f32>(0f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1937 = (((_e1931.x * 1597334677u) ^ (_e1931.y * 3812015801u)) * 1597334677u);
                let _e1948 = bitcast<vec2<u32>>((vec2<i32>(floor((_e1886 + vec2<f32>(1f, 1f)))) + vec2<i32>(32768i, 32768i)));
                let _e1954 = (((_e1948.x * 1597334677u) ^ (_e1948.y * 3812015801u)) * 1597334677u);
                let _e1975 = global.member_37[2u];
                if (_e1975 > 0f) {
                    phi_26696_ = (vec3(_e1975) * vec3<f32>(1f, 0.95f, 0.9f));
                } else {
                    phi_26696_ = vec3<f32>(0.86f, 0.88f, 0.92f);
                }
                let _e1980 = phi_26696_;
                phi_26711_ = mix(_e959, _e1980, vec3(_e1582));
                phi_26708_ = normalize(mix(_e1883, normalize((vec3<f32>(0f, 1f, 0f) + (vec3<f32>(_e1575, 0f, (mix(mix((f32(((_e1901 ^ (_e1901 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1918 ^ (_e1918 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1891.x), mix((f32(((_e1937 ^ (_e1937 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1954 ^ (_e1954 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e1891.x), _e1891.y) - 0.5f)) * 0.25f))), vec3((_e1582 * 0.85f))));
            }
            let _e1984 = phi_26711_;
            let _e1986 = phi_26708_;
            phi_27936_ = _e1757;
            phi_27839_ = _e1582;
            phi_27738_ = max((((_e1316 * _e1408) * mix(0.55f, 1f, clamp(_e1328.y, 0f, 1f))) * _e1587), _e1757);
            phi_26710_ = _e1984;
            phi_26707_ = _e1986;
            break;
        }
    }
    let _e1988 = phi_27936_;
    let _e1990 = phi_27839_;
    let _e1992 = phi_27738_;
    let _e1994 = phi_26710_;
    let _e1996 = phi_26707_;
    let _e1999 = global_14.member_5[3u];
    let _e2000 = (_e1999 > 0.5f);
    if _e2000 {
        let _e2003 = global_14.member_1[2u];
        phi_26712_ = clamp(_e2003, 0f, 1f);
    } else {
        phi_26712_ = 0f;
    }
    let _e2006 = phi_26712_;
    phi_5424_ = _e2000;
    if _e2000 {
        let _e2007 = global_8;
        phi_5424_ = !(_e2007);
    }
    let _e2010 = phi_5424_;
    phi_26824_ = _e1996;
    if (_e2010 && (_e2006 <= 0f)) {
        phi_26824_ = -(_e1996);
    }
    let _e2015 = phi_26824_;
    let _e2017 = global.member_4;
    let _e2019 = normalize(_e2017.xyz);
    let _e2021 = global.member_6;
    let _e2022 = _e2021.xyz;
    let _e2023 = global_9;
    let _e2024 = (_e2022 - _e2023);
    let _e2025 = normalize(_e2024);
    let _e2027 = normalize((_e2019 + _e2025));
    let _e2028 = global_8;
    let _e2030 = (_e961 * select(-1f, 1f, _e2028));
    let _e2032 = global_31[0u];
    let _e2033 = (_e2032 > 0.5f);
    let _e2036 = global.member_5[3u];
    phi_28070_ = 1f;
    phi_27715_ = _e1994;
    if ((_e2036 > 0.5f) && _e2033) {
        switch bitcast<i32>(0u) {
            default: {
                let _e2042 = global.member_21[0u];
                let _e2043 = i32(_e2042);
                let _e2045 = global.member_20;
                let _e2050 = global.member_20[3u];
                let _e2051 = (dot(_e2045.xyz, _e2023) + _e2050);
                phi_26715_ = 0i;
                local_50 = _e2051;
                local_51 = _e2051;
                local_52 = _e2051;
                loop {
                    let _e2053 = phi_26715_;
                    local_31 = _e2053;
                    local_32 = _e2053;
                    local_33 = _e2053;
                    local_34 = _e2053;
                    local_35 = _e2053;
                    local_36 = _e2053;
                    local_37 = _e2053;
                    local_42 = _e2053;
                    local_43 = _e2053;
                    local_44 = _e2053;
                    let _e2055 = (_e2053 < (_e2043 - 1i));
                    phi_9368_ = _e2055;
                    if _e2055 {
                        let _e2058 = global.member_16[_e2053];
                        phi_9368_ = (_e2051 > _e2058);
                    }
                    let _e2061 = phi_9368_;
                    if _e2061 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_26715_ = (_e2053 + 1i);
                    }
                }
                let _e2065 = local_31;
                let _e2067 = global.member_16[_e2065];
                if (_e2051 > _e2067) {
                    phi_26793_ = vec3<f32>(1f, 1f, 1f);
                    phi_26792_ = 1f;
                    break;
                }
                let _e2069 = dot(_e2030, _e2019);
                let _e2073 = sqrt(max((1f - (_e2069 * _e2069)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2077 = global.member_25[2u];
                        let _e2078 = (_e2077 <= 0f);
                        local_38 = _e2077;
                        local_45 = _e2078;
                        local_46 = _e2077;
                        if _e2078 {
                            let _e2081 = global.member_22[2u];
                            phi_26717_ = _e2081;
                            break;
                        }
                        let _e2084 = global.member_14[0i];
                        let _e2087 = local_32;
                        let _e2089 = global.member_14[_e2087];
                        let _e2109 = global.member_25[3u];
                        phi_26717_ = max((_e2109 * (length(vec3<f32>(_e2089[0].x, _e2089[1].x, _e2089[2].x)) / length(vec3<f32>(_e2084[0].x, _e2084[1].x, _e2084[2].x)))), min(_e2109, 1f));
                        break;
                    }
                }
                let _e2114 = phi_26717_;
                let _e2117 = local_33;
                let _e2119 = global.member_18[_e2117];
                let _e2124 = (_e2023 + (_e2030 * (_e2119 * (1f + (_e2114 * _e2073)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e2128 = local_34;
                        let _e2130 = global.member_14[_e2128];
                        let _e2135 = (_e2130 * vec4<f32>(_e2124.x, _e2124.y, _e2124.z, 1f));
                        let _e2137 = (_e2135.x < 0f);
                        phi_9558_ = _e2137;
                        if !(_e2137) {
                            phi_9558_ = (_e2135.x > 1f);
                        }
                        let _e2141 = phi_9558_;
                        phi_9565_ = _e2141;
                        if !(_e2141) {
                            phi_9565_ = (_e2135.y < 0f);
                        }
                        let _e2146 = phi_9565_;
                        phi_9572_ = _e2146;
                        if !(_e2146) {
                            phi_9572_ = (_e2135.y > 1f);
                        }
                        let _e2151 = phi_9572_;
                        if _e2151 {
                            phi_26735_ = 1f;
                            break;
                        }
                        let _e2153 = local_35;
                        let _e2157 = local_36;
                        let _e2163 = global.member_23;
                        let _e2164 = _e2163.xy;
                        let _e2165 = (vec2<f32>(f32((_e2153 & 1i)), f32((_e2157 >> bitcast<u32>(1i)))) * _e2164);
                        let _e2170 = local_37;
                        let _e2172 = global.member_19[_e2170];
                        let _e2173 = (min(_e2135.z, 1f) - _e2172);
                        let _e2176 = (_e2165 + (_e2135.xy * _e2164));
                        let _e2178 = global.member_22;
                        let _e2179 = _e2178.xy;
                        let _e2180 = (_e2179 * 0.5f);
                        let _e2181 = (_e2165 + _e2180);
                        let _e2183 = ((_e2165 + _e2164) - _e2180);
                        let _e2188 = vec4<f32>(_e2181.x, _e2181.y, _e2183.x, _e2183.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2191 = local_38;
                                let _e2192 = i32(_e2191);
                                if (_e2192 > 0i) {
                                    let _e2195 = global_3;
                                    let _e2199 = global.member_10[3u];
                                    let _e2207 = (fract((52.982918f * fract(dot((_e2195.xy + vec2((5.588238f * _e2199))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_26734_ = vec2<f32>(cos(_e2207), sin(_e2207));
                                    phi_26732_ = 0f;
                                    phi_26731_ = 0f;
                                    phi_26730_ = 0i;
                                    loop {
                                        let _e2214 = phi_26734_;
                                        let _e2216 = phi_26732_;
                                        let _e2218 = phi_26731_;
                                        let _e2220 = phi_26730_;
                                        local_39 = _e2218;
                                        local_40 = _e2216;
                                        if (_e2220 < _e2192) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e2224 = ((f32(_e2220) + 0.5f) * (1f / f32(_e2192)));
                                            let _e2228 = (1f - (0.5f * _e2224));
                                            let _e2233 = clamp((_e2176 + ((_e2214 * sqrt(_e2224)) * (_e2179 * _e2114))), _e2188.xy, _e2188.zw);
                                            let _e2238 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2233.x, _e2233.y, _e2173).xy, _e2173);
                                            phi_26734_ = vec2<f32>(((_e2214.x * -0.7373688f) - (_e2214.y * 0.6754903f)), ((_e2214.x * 0.6754903f) + (_e2214.y * -0.7373688f)));
                                            phi_26732_ = (_e2216 + _e2228);
                                            phi_26731_ = (_e2218 + (_e2228 * _e2238));
                                            phi_26730_ = (_e2220 + 1i);
                                        }
                                    }
                                    let _e2253 = local_39;
                                    let _e2255 = local_40;
                                    phi_26733_ = (_e2253 / _e2255);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2260 = global.member_22[2u];
                                        let _e2261 = i32(_e2260);
                                        if (_e2261 <= 0i) {
                                            let _e2265 = clamp(_e2176, _e2188.xy, _e2188.zw);
                                            let _e2270 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2265.x, _e2265.y, _e2173).xy, _e2173);
                                            phi_26729_ = _e2270;
                                            break;
                                        }
                                        let _e2272 = ((_e2176 / _e2179) + vec2<f32>(0.5f, 0.5f));
                                        let _e2273 = floor(_e2272);
                                        let _e2274 = (_e2272 - _e2273);
                                        let _e2276 = (_e2261 == 1i);
                                        if _e2276 {
                                            let _e2277 = (_e2274 * 2f);
                                            local_24[0i] = (vec2<f32>(3f, 3f) - _e2277);
                                            local_24[1i] = (vec2<f32>(1f, 1f) + _e2277);
                                            let _e2283 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(2f, 2f) - _e2274) / _e2283) - vec2<f32>(1f, 1f));
                                            let _e2287 = local_24[1i];
                                            local_25[1i] = ((_e2274 / _e2287) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e2291 = (_e2274 * 3f);
                                            local_24[0i] = (vec2<f32>(4f, 4f) - _e2291);
                                            local_24[1i] = vec2<f32>(7f, 7f);
                                            local_24[2i] = (vec2<f32>(1f, 1f) + _e2291);
                                            let _e2299 = local_24[0i];
                                            local_25[0i] = (((vec2<f32>(3f, 3f) - (_e2274 * 2f)) / _e2299) - vec2<f32>(2f, 2f));
                                            let _e2304 = local_24[1i];
                                            local_25[1i] = ((vec2<f32>(3f, 3f) + _e2274) / _e2304);
                                            let _e2307 = local_24[2i];
                                            local_25[2i] = ((_e2274 / _e2307) + vec2<f32>(2f, 2f));
                                        }
                                        let _e2312 = select(3i, 2i, _e2276);
                                        phi_26722_ = 0f;
                                        phi_26719_ = 0i;
                                        loop {
                                            let _e2314 = phi_26722_;
                                            let _e2316 = phi_26719_;
                                            local_41 = _e2314;
                                            if (_e2316 < _e2312) {
                                                phi_26728_ = _e2314;
                                                phi_26725_ = 0i;
                                                loop {
                                                    let _e2319 = phi_26728_;
                                                    let _e2321 = phi_26725_;
                                                    local_81 = _e2319;
                                                    if (_e2321 < _e2312) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2325 = local_25[_e2321][0u];
                                                        let _e2328 = local_25[_e2316][1u];
                                                        let _e2334 = clamp((_e2179 * ((_e2273 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2325, _e2328))), _e2188.xy, _e2188.zw);
                                                        let _e2337 = local_24[_e2321][0u];
                                                        let _e2340 = local_24[_e2316][1u];
                                                        let _e2346 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2334.x, _e2334.y, _e2173).xy, _e2173);
                                                        phi_26728_ = (_e2319 + ((_e2337 * _e2340) * _e2346));
                                                        phi_26725_ = (_e2321 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e9827 = local_81;
                                                phi_26722_ = _e9827;
                                                phi_26719_ = (_e2316 + 1i);
                                            }
                                        }
                                        let _e2352 = local_41;
                                        phi_26729_ = (_e2352 * select(0.0069444445f, 0.0625f, _e2276));
                                        break;
                                    }
                                }
                                let _e2355 = phi_26729_;
                                phi_26733_ = _e2355;
                                break;
                            }
                        }
                        let _e2357 = phi_26733_;
                        phi_26735_ = _e2357;
                        break;
                    }
                }
                let _e2359 = phi_26735_;
                local_26 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e2361 = local_42;
                let _e2363 = local_26[_e2361];
                let _e2366 = local_43;
                let _e2368 = global.member_17[_e2366];
                phi_26790_ = _e2359;
                phi_26787_ = _e2363;
                if (_e2051 > _e2368) {
                    let _e2372 = ((_e2051 - _e2368) / (_e2067 - _e2368));
                    let _e2374 = local_44;
                    let _e2375 = (_e2374 + 1i);
                    if (_e2375 < _e2043) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2379 = local_45;
                                if _e2379 {
                                    let _e2382 = global.member_22[2u];
                                    phi_26746_ = _e2382;
                                    break;
                                }
                                let _e2385 = global.member_14[0i];
                                let _e2388 = global.member_14[_e2375];
                                let _e2408 = global.member_25[3u];
                                phi_26746_ = max((_e2408 * (length(vec3<f32>(_e2388[0].x, _e2388[1].x, _e2388[2].x)) / length(vec3<f32>(_e2385[0].x, _e2385[1].x, _e2385[2].x)))), min(_e2408, 1f));
                                break;
                            }
                        }
                        let _e2413 = phi_26746_;
                        let _e2416 = global.member_18[_e2375];
                        let _e2421 = (_e2023 + (_e2030 * (_e2416 * (1f + (_e2413 * _e2073)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2425 = global.member_14[_e2375];
                                let _e2430 = (_e2425 * vec4<f32>(_e2421.x, _e2421.y, _e2421.z, 1f));
                                let _e2432 = (_e2430.x < 0f);
                                phi_10044_ = _e2432;
                                if !(_e2432) {
                                    phi_10044_ = (_e2430.x > 1f);
                                }
                                let _e2436 = phi_10044_;
                                phi_10051_ = _e2436;
                                if !(_e2436) {
                                    phi_10051_ = (_e2430.y < 0f);
                                }
                                let _e2441 = phi_10051_;
                                phi_10058_ = _e2441;
                                if !(_e2441) {
                                    phi_10058_ = (_e2430.y > 1f);
                                }
                                let _e2446 = phi_10058_;
                                if _e2446 {
                                    phi_26765_ = 1f;
                                    break;
                                }
                                let _e2454 = global.member_23;
                                let _e2455 = _e2454.xy;
                                let _e2456 = (vec2<f32>(f32((_e2375 & 1i)), f32((_e2375 >> bitcast<u32>(1i)))) * _e2455);
                                let _e2461 = global.member_19[_e2375];
                                let _e2462 = (min(_e2430.z, 1f) - _e2461);
                                let _e2465 = (_e2456 + (_e2430.xy * _e2455));
                                let _e2467 = global.member_22;
                                let _e2468 = _e2467.xy;
                                let _e2469 = (_e2468 * 0.5f);
                                let _e2470 = (_e2456 + _e2469);
                                let _e2472 = ((_e2456 + _e2455) - _e2469);
                                let _e2477 = vec4<f32>(_e2470.x, _e2470.y, _e2472.x, _e2472.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2480 = local_46;
                                        let _e2481 = i32(_e2480);
                                        if (_e2481 > 0i) {
                                            let _e2484 = global_3;
                                            let _e2488 = global.member_10[3u];
                                            let _e2496 = (fract((52.982918f * fract(dot((_e2484.xy + vec2((5.588238f * _e2488))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_26764_ = vec2<f32>(cos(_e2496), sin(_e2496));
                                            phi_26762_ = 0f;
                                            phi_26761_ = 0f;
                                            phi_26760_ = 0i;
                                            loop {
                                                let _e2503 = phi_26764_;
                                                let _e2505 = phi_26762_;
                                                let _e2507 = phi_26761_;
                                                let _e2509 = phi_26760_;
                                                local_47 = _e2507;
                                                local_48 = _e2505;
                                                if (_e2509 < _e2481) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2513 = ((f32(_e2509) + 0.5f) * (1f / f32(_e2481)));
                                                    let _e2517 = (1f - (0.5f * _e2513));
                                                    let _e2522 = clamp((_e2465 + ((_e2503 * sqrt(_e2513)) * (_e2468 * _e2413))), _e2477.xy, _e2477.zw);
                                                    let _e2527 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2522.x, _e2522.y, _e2462).xy, _e2462);
                                                    phi_26764_ = vec2<f32>(((_e2503.x * -0.7373688f) - (_e2503.y * 0.6754903f)), ((_e2503.x * 0.6754903f) + (_e2503.y * -0.7373688f)));
                                                    phi_26762_ = (_e2505 + _e2517);
                                                    phi_26761_ = (_e2507 + (_e2517 * _e2527));
                                                    phi_26760_ = (_e2509 + 1i);
                                                }
                                            }
                                            let _e2542 = local_47;
                                            let _e2544 = local_48;
                                            phi_26763_ = (_e2542 / _e2544);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2549 = global.member_22[2u];
                                                let _e2550 = i32(_e2549);
                                                if (_e2550 <= 0i) {
                                                    let _e2554 = clamp(_e2465, _e2477.xy, _e2477.zw);
                                                    let _e2559 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2554.x, _e2554.y, _e2462).xy, _e2462);
                                                    phi_26759_ = _e2559;
                                                    break;
                                                }
                                                let _e2561 = ((_e2465 / _e2468) + vec2<f32>(0.5f, 0.5f));
                                                let _e2562 = floor(_e2561);
                                                let _e2563 = (_e2561 - _e2562);
                                                let _e2565 = (_e2550 == 1i);
                                                if _e2565 {
                                                    let _e2566 = (_e2563 * 2f);
                                                    local_22[0i] = (vec2<f32>(3f, 3f) - _e2566);
                                                    local_22[1i] = (vec2<f32>(1f, 1f) + _e2566);
                                                    let _e2572 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(2f, 2f) - _e2563) / _e2572) - vec2<f32>(1f, 1f));
                                                    let _e2576 = local_22[1i];
                                                    local_23[1i] = ((_e2563 / _e2576) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2580 = (_e2563 * 3f);
                                                    local_22[0i] = (vec2<f32>(4f, 4f) - _e2580);
                                                    local_22[1i] = vec2<f32>(7f, 7f);
                                                    local_22[2i] = (vec2<f32>(1f, 1f) + _e2580);
                                                    let _e2588 = local_22[0i];
                                                    local_23[0i] = (((vec2<f32>(3f, 3f) - (_e2563 * 2f)) / _e2588) - vec2<f32>(2f, 2f));
                                                    let _e2593 = local_22[1i];
                                                    local_23[1i] = ((vec2<f32>(3f, 3f) + _e2563) / _e2593);
                                                    let _e2596 = local_22[2i];
                                                    local_23[2i] = ((_e2563 / _e2596) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2601 = select(3i, 2i, _e2565);
                                                phi_26752_ = 0f;
                                                phi_26749_ = 0i;
                                                loop {
                                                    let _e2603 = phi_26752_;
                                                    let _e2605 = phi_26749_;
                                                    local_49 = _e2603;
                                                    if (_e2605 < _e2601) {
                                                        phi_26758_ = _e2603;
                                                        phi_26755_ = 0i;
                                                        loop {
                                                            let _e2608 = phi_26758_;
                                                            let _e2610 = phi_26755_;
                                                            local_82 = _e2608;
                                                            if (_e2610 < _e2601) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2614 = local_23[_e2610][0u];
                                                                let _e2617 = local_23[_e2605][1u];
                                                                let _e2623 = clamp((_e2468 * ((_e2562 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2614, _e2617))), _e2477.xy, _e2477.zw);
                                                                let _e2626 = local_22[_e2610][0u];
                                                                let _e2629 = local_22[_e2605][1u];
                                                                let _e2635 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2623.x, _e2623.y, _e2462).xy, _e2462);
                                                                phi_26758_ = (_e2608 + ((_e2626 * _e2629) * _e2635));
                                                                phi_26755_ = (_e2610 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9852 = local_82;
                                                        phi_26752_ = _e9852;
                                                        phi_26749_ = (_e2605 + 1i);
                                                    }
                                                }
                                                let _e2641 = local_49;
                                                phi_26759_ = (_e2641 * select(0.0069444445f, 0.0625f, _e2565));
                                                break;
                                            }
                                        }
                                        let _e2644 = phi_26759_;
                                        phi_26763_ = _e2644;
                                        break;
                                    }
                                }
                                let _e2646 = phi_26763_;
                                phi_26765_ = _e2646;
                                break;
                            }
                        }
                        let _e2648 = phi_26765_;
                        local_27 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2651 = local_27[_e2375];
                        phi_26791_ = mix(_e2359, _e2648, _e2372);
                        phi_26788_ = mix(_e2363, _e2651, vec3(_e2372));
                    } else {
                        phi_26791_ = mix(_e2359, 1f, _e2372);
                        phi_26788_ = _e2363;
                    }
                    let _e2656 = phi_26791_;
                    let _e2658 = phi_26788_;
                    phi_26790_ = _e2656;
                    phi_26787_ = _e2658;
                }
                let _e2660 = phi_26790_;
                let _e2662 = phi_26787_;
                let _e2665 = global.member_22[3u];
                phi_26793_ = select(vec3<f32>(1f, 1f, 1f), _e2662, vec3((_e2665 > 0.5f)));
                phi_26792_ = _e2660;
                break;
            }
        }
        let _e2670 = phi_26793_;
        let _e2672 = phi_26792_;
        phi_28071_ = _e2672;
        if (_e2672 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2676 = smoothstep(0f, 0.05f, dot(_e2015, _e2019));
                    let _e2679 = global.member_21[1u];
                    if ((_e2679 < 0.5f) || (_e2676 <= 0f)) {
                        phi_26873_ = 1f;
                        break;
                    }
                    let _e2685 = global.member_24[3u];
                    let _e2686 = i32(_e2685);
                    let _e2687 = global_3;
                    let _e2689 = vec2<i32>(_e2687.xy);
                    let _e2699 = i32(_e2679);
                    let _e2701 = local_50;
                    let _e2705 = local_51;
                    phi_26853_ = 0f;
                    phi_26852_ = 255f;
                    phi_26851_ = 0f;
                    phi_26850_ = -1i;
                    phi_26860_ = (0.1f * _e2705);
                    loop {
                        let _e2708 = phi_26853_;
                        let _e2710 = phi_26852_;
                        let _e2712 = phi_26851_;
                        let _e2714 = phi_26850_;
                        let _e2716 = phi_26860_;
                        local_53 = _e2712;
                        local_54 = _e2712;
                        local_55 = _e2708;
                        local_56 = _e2710;
                        if (_e2714 <= 1i) {
                            phi_26868_ = _e2712;
                            phi_26864_ = _e2708;
                            phi_26859_ = _e2716;
                            phi_26855_ = -1i;
                            phi_29238_ = _e2710;
                            loop {
                                let _e2719 = phi_26868_;
                                let _e2721 = phi_26864_;
                                let _e2723 = phi_26859_;
                                let _e2725 = phi_26855_;
                                let _e2727 = phi_29238_;
                                local_83 = _e2721;
                                local_84 = _e2727;
                                local_85 = _e2719;
                                local_86 = _e2723;
                                if (_e2725 <= 1i) {
                                    let _e2730 = ((_e2689 >> bitcast<vec2<u32>>(vec2(_e2686))) + vec2<i32>(_e2725, _e2714));
                                    let _e2732 = (_e2730.x < 0i);
                                    phi_10547_ = _e2732;
                                    if !(_e2732) {
                                        phi_10547_ = (_e2730.y < 0i);
                                    }
                                    let _e2737 = phi_10547_;
                                    phi_10555_ = _e2737;
                                    if !(_e2737) {
                                        phi_10555_ = (_e2730.x >= _e2699);
                                    }
                                    let _e2741 = phi_10555_;
                                    if _e2741 {
                                        phi_29250_ = _e2719;
                                        phi_29249_ = _e2721;
                                        phi_29247_ = _e2723;
                                        phi_29239_ = _e2727;
                                        continue;
                                    }
                                    let _e2746 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2689) / vec2(f32((1i << bitcast<u32>(_e2686))))) - vec2<f32>(_e2730)))), vec2<f32>(0f, 0f));
                                    let _e2749 = (_e2746.x * _e2746.y);
                                    let _e2755 = global_4.member[((_e2730.y * _e2699) + _e2730.x)];
                                    let _e2759 = local_52;
                                    let _e2761 = abs((bitcast<f32>((_e2755 & 4294967040u)) - _e2759));
                                    let _e2762 = (_e2761 < _e2723);
                                    phi_29242_ = _e2727;
                                    if _e2762 {
                                        phi_29242_ = f32((_e2755 & 255u));
                                    }
                                    let _e2766 = phi_29242_;
                                    let _e2767 = select(_e2723, _e2761, _e2762);
                                    if ((_e2749 <= 0f) || (_e2761 > ((0.005f * _e2701) + 0.001f))) {
                                        phi_29250_ = _e2719;
                                        phi_29249_ = _e2721;
                                        phi_29247_ = _e2767;
                                        phi_29239_ = _e2766;
                                        continue;
                                    }
                                    phi_29250_ = (_e2719 + _e2749);
                                    phi_29249_ = (_e2721 + (_e2749 * f32((_e2755 & 255u))));
                                    phi_29247_ = _e2767;
                                    phi_29239_ = _e2766;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2777 = phi_29250_;
                                    let _e2779 = phi_29249_;
                                    let _e2781 = phi_29247_;
                                    let _e2783 = phi_29239_;
                                    phi_26868_ = _e2777;
                                    phi_26864_ = _e2779;
                                    phi_26859_ = _e2781;
                                    phi_26855_ = (_e2725 + 1i);
                                    phi_29238_ = _e2783;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e9870 = local_83;
                            phi_26853_ = _e9870;
                            let _e9873 = local_84;
                            phi_26852_ = _e9873;
                            let _e9876 = local_85;
                            phi_26851_ = _e9876;
                            phi_26850_ = (_e2714 + 1i);
                            let _e9880 = local_86;
                            phi_26860_ = _e9880;
                        }
                    }
                    let _e2787 = local_53;
                    if (_e2787 > 0f) {
                        let _e2790 = local_54;
                        let _e2793 = local_55;
                        phi_26854_ = (_e2793 / (255f * _e2790));
                    } else {
                        let _e2796 = local_56;
                        phi_26854_ = (_e2796 * 0.003921569f);
                    }
                    let _e2799 = phi_26854_;
                    phi_26873_ = mix(1f, _e2799, _e2676);
                    break;
                }
            }
            let _e2802 = phi_26873_;
            phi_28071_ = (_e2672 * _e2802);
        }
        let _e2805 = phi_28071_;
        phi_28070_ = _e2805;
        phi_27715_ = (_e1994 * _e2670);
    }
    let _e2808 = phi_28070_;
    let _e2810 = phi_27715_;
    let _e2812 = global.member_5;
    let _e2816 = global.member_4[3u];
    let _e2817 = (_e2812.xyz * _e2816);
    let _e2818 = (_e964 > 0.5f);
    if _e2818 {
        phi_27372_ = 1f;
    } else {
        let _e2821 = global_14.member_4[3u];
        if _e357 {
            phi_27243_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e507.x > 0f) {
                let _e2826 = textureSampleGrad(global_26, global_11, _e505, _e503.xy, _e503.zw);
                phi_27243_ = (_e2826 * _e507.x);
            }
            let _e2829 = phi_27243_;
            phi_27369_ = _e2829;
            if (_e507.y > 0f) {
                let _e2834 = textureSampleGrad(global_26, global_11, _e501, _e499.xy, _e499.zw);
                phi_27369_ = (_e2829 + (_e2834 * _e507.y));
            }
            let _e2838 = phi_27369_;
            phi_27370_ = _e2838;
            if (_e507.z > 0f) {
                let _e2843 = textureSampleGrad(global_26, global_11, _e497, _e495.xy, _e495.zw);
                phi_27370_ = (_e2838 + (_e2843 * _e507.z));
            }
            let _e2847 = phi_27370_;
            phi_27371_ = _e2847;
        } else {
            let _e2848 = textureSample(global_26, global_11, _e353);
            phi_27371_ = _e2848;
        }
        let _e2850 = phi_27371_;
        phi_27372_ = (1f + (_e2821 * (_e2850.x - 1f)));
    }
    let _e2856 = phi_27372_;
    phi_27490_ = _e2856;
    if _e965 {
        let _e2859 = global_14.member_4[3u];
        if _e357 {
            phi_27397_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e507.x > 0f) {
                let _e2864 = textureSampleGrad(global_32, global_11, _e505, _e503.xy, _e503.zw);
                phi_27397_ = (_e2864 * _e507.x);
            }
            let _e2867 = phi_27397_;
            phi_27409_ = _e2867;
            if (_e507.y > 0f) {
                let _e2872 = textureSampleGrad(global_32, global_11, _e501, _e499.xy, _e499.zw);
                phi_27409_ = (_e2867 + (_e2872 * _e507.y));
            }
            let _e2876 = phi_27409_;
            phi_27410_ = _e2876;
            if (_e507.z > 0f) {
                let _e2881 = textureSampleGrad(global_32, global_11, _e497, _e495.xy, _e495.zw);
                phi_27410_ = (_e2876 + (_e2881 * _e507.z));
            }
            let _e2885 = phi_27410_;
            phi_27411_ = _e2885;
        } else {
            let _e2886 = textureSample(global_32, global_11, _e353);
            phi_27411_ = _e2886;
        }
        let _e2888 = phi_27411_;
        phi_27490_ = ((1f + (_e2859 * (_e2888.x - 1f))) * _e1008.w);
    }
    let _e2896 = phi_27490_;
    let _e2898 = global_15[3u];
    let _e2899 = abs(_e2898);
    phi_28174_ = _e2896;
    if (_e2899 > 0f) {
        phi_28174_ = (_e2896 * min(_e2899, 1f));
    }
    let _e2904 = phi_28174_;
    if !(_e2000) {
        let _e2907 = (_e2810 * mix(1f, 0.55f, _e1992));
        let _e2908 = dot(_e2015, _e2019);
        let _e2915 = global_14.member_1[3u];
        let _e2919 = global_14.member_1[2u];
        let _e2926 = global.member_29[0u];
        let _e2927 = (_e2926 > 0.5f);
        if _e2927 {
            let _e2929 = global.member_29;
            let _e2936 = ((_e2929.z * _e2015.x) - (_e2929.w * _e2015.z));
            let _e2940 = ((_e2929.w * _e2015.x) + (_e2929.z * _e2015.z));
            let _e2944 = (1.092548f * _e2936);
            local_21 = array<f32, 9>(0.282095f, (0.488603f * _e2015.y), (0.488603f * _e2940), (0.488603f * _e2936), (_e2944 * _e2015.y), ((1.092548f * _e2015.y) * _e2940), (0.315392f * (((3f * _e2940) * _e2940) - 1f)), (_e2944 * _e2940), (0.546274f * ((_e2936 * _e2936) - (_e2015.y * _e2015.y))));
            phi_28731_ = vec3<f32>(0f, 0f, 0f);
            phi_28730_ = 0i;
            loop {
                let _e2959 = phi_28731_;
                let _e2961 = phi_28730_;
                local_57 = _e2959;
                if (_e2961 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2965 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e2961, 0i)), 0i);
                    let _e2968 = local_21[_e2961];
                    phi_28731_ = (_e2959 + (_e2965.xyz * _e2968));
                    phi_28730_ = (_e2961 + 1i);
                }
            }
            let _e2973 = local_57;
            let _e2977 = global.member_29[1u];
            phi_28732_ = (max(_e2973, vec3<f32>(0f, 0f, 0f)) * _e2977);
        } else {
            let _e2980 = global.member_9;
            let _e2983 = global.member_8;
            let _e2992 = global.member_8[3u];
            phi_28732_ = (mix(_e2980.xyz, _e2983.xyz, vec3(((_e2015.y * 0.5f) + 0.5f))) * _e2992);
        }
        let _e2995 = phi_28732_;
        let _e3001 = ((_e2907 * ((_e2995 * _e2904) + ((_e2817 * max(_e2908, 0f)) * _e2808))) + ((_e2817 * ((pow(max(dot(_e2015, _e2027), 0f), _e2915) * _e2919) * step(0f, _e2908))) * _e2808));
        let _e3004 = global.member_34[1u];
        phi_28759_ = _e3001;
        if (_e3004 > 0.5f) {
            if _e2927 {
                let _e3007 = global.member_29;
                let _e3014 = ((_e3007.z * _e2015.x) - (_e3007.w * _e2015.z));
                let _e3018 = ((_e3007.w * _e2015.x) + (_e3007.z * _e2015.z));
                let _e3022 = (1.092548f * _e3014);
                local_20 = array<f32, 9>(0.282095f, (0.488603f * _e2015.y), (0.488603f * _e3018), (0.488603f * _e3014), (_e3022 * _e2015.y), ((1.092548f * _e2015.y) * _e3018), (0.315392f * (((3f * _e3018) * _e3018) - 1f)), (_e3022 * _e3018), (0.546274f * ((_e3014 * _e3014) - (_e2015.y * _e2015.y))));
                phi_28742_ = vec3<f32>(0f, 0f, 0f);
                phi_28741_ = 0i;
                loop {
                    let _e3037 = phi_28742_;
                    let _e3039 = phi_28741_;
                    local_58 = _e3037;
                    if (_e3039 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3043 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e3039, 0i)), 0i);
                        let _e3046 = local_20[_e3039];
                        phi_28742_ = (_e3037 + (_e3043.xyz * _e3046));
                        phi_28741_ = (_e3039 + 1i);
                    }
                }
                let _e3051 = local_58;
                let _e3055 = global.member_29[1u];
                phi_28743_ = (max(_e3051, vec3<f32>(0f, 0f, 0f)) * _e3055);
            } else {
                let _e3058 = global.member_9;
                let _e3061 = global.member_8;
                let _e3070 = global.member_8[3u];
                phi_28743_ = (mix(_e3058.xyz, _e3061.xyz, vec3(((_e2015.y * 0.5f) + 0.5f))) * _e3070);
            }
            let _e3073 = phi_28743_;
            let _e3077 = global.member_34[0u];
            phi_28749_ = _e3073;
            phi_28748_ = 0i;
            loop {
                let _e3080 = phi_28749_;
                let _e3082 = phi_28748_;
                local_59 = _e3080;
                if (_e3082 < i32(_e3004)) {
                    let _e3085 = (8i * (i32(_e3077) + _e3082));
                    let _e3089 = global_5.member[(_e3085 + 3i)];
                    let _e3090 = bitcast<vec4<f32>>(_e3089);
                    let _e3093 = global_5.member[_e3085];
                    let _e3094 = bitcast<vec4<f32>>(_e3093);
                    let _e3098 = global_5.member[(_e3085 + 1i)];
                    let _e3099 = bitcast<vec4<f32>>(_e3098);
                    let _e3103 = global_5.member[(_e3085 + 2i)];
                    let _e3104 = bitcast<vec4<f32>>(_e3103);
                    let _e3105 = _e3094.xyz;
                    let _e3109 = _e3099.xyz;
                    let _e3113 = _e3104.xyz;
                    let _e3117 = vec3<f32>((dot(_e3105, _e2023) + _e3094.w), (dot(_e3109, _e2023) + _e3099.w), (dot(_e3113, _e2023) + _e3104.w));
                    let _e3118 = _e3090.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e3122 = (_e3118 - abs(_e3117));
                            let _e3127 = min(_e3122.x, min(_e3122.y, _e3122.z));
                            if (_e3127 <= 0f) {
                                phi_29231_ = 0f;
                                break;
                            }
                            if (_e3090.w <= 0f) {
                                phi_29231_ = 1f;
                                break;
                            }
                            let _e3131 = min((_e3127 / _e3090.w), 1f);
                            phi_29231_ = ((_e3131 * _e3131) * (3f - (2f * _e3131)));
                            break;
                        }
                    }
                    let _e3137 = phi_29231_;
                    if (_e3137 <= 0f) {
                        phi_29281_ = _e3080;
                        continue;
                    }
                    let _e3142 = global_5.member[(_e3085 + 4i)];
                    let _e3144 = bitcast<vec4<f32>>(_e3142).xyz;
                    let _e3148 = global_5.member[(_e3085 + 5i)];
                    let _e3149 = bitcast<vec4<f32>>(_e3148);
                    let _e3154 = global_5.member[(_e3085 + 6i)][0u];
                    let _e3155 = bitcast<i32>(_e3154);
                    let _e3156 = dot(_e3105, _e2015);
                    let _e3157 = dot(_e3109, _e2015);
                    let _e3158 = dot(_e3113, _e2015);
                    let _e3159 = vec3<f32>(_e3156, _e3157, _e3158);
                    let _e3165 = ((_e2023 + (_e2015 * _e3149.x)) + (_e2025 * _e3149.y));
                    let _e3180 = clamp(((((vec3<f32>((dot(_e3105, _e3165) + _e3094.w), (dot(_e3109, _e3165) + _e3099.w), (dot(_e3113, _e3165) + _e3104.w)) + _e3118) / max((_e3118 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e3144) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e3144 - vec3<f32>(1f, 1f, 1f)));
                    let _e3181 = vec3<i32>(_e3144);
                    let _e3185 = min(vec3<i32>(_e3180), max((_e3181 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e3187 = (_e3180 - vec3<f32>(_e3185));
                    let _e3188 = (0.488603f * _e3157);
                    let _e3189 = (0.488603f * _e3158);
                    let _e3190 = (0.488603f * _e3156);
                    let _e3191 = (1.092548f * _e3156);
                    let _e3192 = (_e3191 * _e3157);
                    let _e3194 = ((1.092548f * _e3157) * _e3158);
                    let _e3198 = (0.315392f * (((3f * _e3158) * _e3158) - 1f));
                    let _e3199 = (_e3191 * _e3158);
                    let _e3203 = (0.546274f * ((_e3156 * _e3156) - (_e3157 * _e3157)));
                    let _e3204 = (_e3181 - vec3<i32>(1i, 1i, 1i));
                    let _e3205 = min(_e3185, _e3204);
                    let _e3216 = (_e3155 + ((_e3205.x + (_e3181.x * (_e3205.y + (_e3181.y * _e3205.z)))) * 4i));
                    let _e3217 = (vec3<f32>(1f, 1f, 1f) - _e3187);
                    let _e3224 = ((((((vec3<f32>(_e3205) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3144) * _e3118) * 2f) - _e3118) - _e3117);
                    let _e3230 = (dot((_e3224 * inverseSqrt(max(dot(_e3224, _e3224), 0.0000000001f))), _e3159) + 1f);
                    let _e3233 = (_e3217.x * _e3217.y);
                    let _e3240 = (_e3216 + 3i);
                    let _e3244 = global_5.member[_e3240][1u];
                    let _e3249 = (((_e3233 * _e3217.z) * ((0.25f * (_e3230 * _e3230)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3244).y > 0.5f)));
                    let _e3252 = global_5.member[_e3216];
                    let _e3256 = global_5.member[(_e3216 + 1i)];
                    let _e3260 = global_5.member[(_e3216 + 2i)];
                    let _e3263 = global_5.member[_e3240];
                    let _e3265 = unpack2x16float(_e3252.x);
                    let _e3267 = unpack2x16float(_e3252.y);
                    let _e3269 = unpack2x16float(_e3252.z);
                    let _e3271 = unpack2x16float(_e3252.w);
                    let _e3273 = unpack2x16float(_e3256.x);
                    let _e3275 = unpack2x16float(_e3256.y);
                    let _e3277 = unpack2x16float(_e3256.z);
                    let _e3279 = unpack2x16float(_e3256.w);
                    let _e3281 = unpack2x16float(_e3260.x);
                    let _e3283 = unpack2x16float(_e3260.y);
                    let _e3285 = unpack2x16float(_e3260.z);
                    let _e3287 = unpack2x16float(_e3260.w);
                    let _e3289 = unpack2x16float(_e3263.x);
                    let _e3345 = ((((((((((vec3<f32>(_e3265.x, _e3265.y, _e3267.x) * 0.282095f) + (vec3<f32>(_e3267.y, _e3269.x, _e3269.y) * _e3188)) + (vec3<f32>(_e3271.x, _e3271.y, _e3273.x) * _e3189)) + (vec3<f32>(_e3273.y, _e3275.x, _e3275.y) * _e3190)) + (vec3<f32>(_e3277.x, _e3277.y, _e3279.x) * _e3192)) + (vec3<f32>(_e3279.y, _e3281.x, _e3281.y) * _e3194)) + (vec3<f32>(_e3283.x, _e3283.y, _e3285.x) * _e3198)) + (vec3<f32>(_e3285.y, _e3287.x, _e3287.y) * _e3199)) + (vec3<f32>(_e3289.x, _e3289.y, unpack2x16float(_e3263.y).x) * _e3203)) * _e3249);
                    let _e3351 = min((_e3185 + vec3<i32>(1i, 0i, 0i)), _e3204);
                    let _e3360 = (_e3155 + ((_e3351.x + (_e3181.x * (_e3351.y + (_e3181.y * _e3351.z)))) * 4i));
                    let _e3367 = ((((((vec3<f32>(_e3351) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3144) * _e3118) * 2f) - _e3118) - _e3117);
                    let _e3373 = (dot((_e3367 * inverseSqrt(max(dot(_e3367, _e3367), 0.0000000001f))), _e3159) + 1f);
                    let _e3375 = (_e3187.x * _e3217.y);
                    let _e3381 = (_e3360 + 3i);
                    let _e3385 = global_5.member[_e3381][1u];
                    let _e3390 = (((_e3375 * _e3217.z) * ((0.25f * (_e3373 * _e3373)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3385).y > 0.5f)));
                    let _e3393 = global_5.member[_e3360];
                    let _e3397 = global_5.member[(_e3360 + 1i)];
                    let _e3401 = global_5.member[(_e3360 + 2i)];
                    let _e3404 = global_5.member[_e3381];
                    let _e3406 = unpack2x16float(_e3393.x);
                    let _e3408 = unpack2x16float(_e3393.y);
                    let _e3410 = unpack2x16float(_e3393.z);
                    let _e3412 = unpack2x16float(_e3393.w);
                    let _e3414 = unpack2x16float(_e3397.x);
                    let _e3416 = unpack2x16float(_e3397.y);
                    let _e3418 = unpack2x16float(_e3397.z);
                    let _e3420 = unpack2x16float(_e3397.w);
                    let _e3422 = unpack2x16float(_e3401.x);
                    let _e3424 = unpack2x16float(_e3401.y);
                    let _e3426 = unpack2x16float(_e3401.z);
                    let _e3428 = unpack2x16float(_e3401.w);
                    let _e3430 = unpack2x16float(_e3404.x);
                    let _e3486 = ((((((((((vec3<f32>(_e3406.x, _e3406.y, _e3408.x) * 0.282095f) + (vec3<f32>(_e3408.y, _e3410.x, _e3410.y) * _e3188)) + (vec3<f32>(_e3412.x, _e3412.y, _e3414.x) * _e3189)) + (vec3<f32>(_e3414.y, _e3416.x, _e3416.y) * _e3190)) + (vec3<f32>(_e3418.x, _e3418.y, _e3420.x) * _e3192)) + (vec3<f32>(_e3420.y, _e3422.x, _e3422.y) * _e3194)) + (vec3<f32>(_e3424.x, _e3424.y, _e3426.x) * _e3198)) + (vec3<f32>(_e3426.y, _e3428.x, _e3428.y) * _e3199)) + (vec3<f32>(_e3430.x, _e3430.y, unpack2x16float(_e3404.y).x) * _e3203)) * _e3390);
                    let _e3493 = min((_e3185 + vec3<i32>(0i, 1i, 0i)), _e3204);
                    let _e3502 = (_e3155 + ((_e3493.x + (_e3181.x * (_e3493.y + (_e3181.y * _e3493.z)))) * 4i));
                    let _e3509 = ((((((vec3<f32>(_e3493) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3144) * _e3118) * 2f) - _e3118) - _e3117);
                    let _e3515 = (dot((_e3509 * inverseSqrt(max(dot(_e3509, _e3509), 0.0000000001f))), _e3159) + 1f);
                    let _e3517 = (_e3217.x * _e3187.y);
                    let _e3523 = (_e3502 + 3i);
                    let _e3527 = global_5.member[_e3523][1u];
                    let _e3532 = (((_e3517 * _e3217.z) * ((0.25f * (_e3515 * _e3515)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3527).y > 0.5f)));
                    let _e3535 = global_5.member[_e3502];
                    let _e3539 = global_5.member[(_e3502 + 1i)];
                    let _e3543 = global_5.member[(_e3502 + 2i)];
                    let _e3546 = global_5.member[_e3523];
                    let _e3548 = unpack2x16float(_e3535.x);
                    let _e3550 = unpack2x16float(_e3535.y);
                    let _e3552 = unpack2x16float(_e3535.z);
                    let _e3554 = unpack2x16float(_e3535.w);
                    let _e3556 = unpack2x16float(_e3539.x);
                    let _e3558 = unpack2x16float(_e3539.y);
                    let _e3560 = unpack2x16float(_e3539.z);
                    let _e3562 = unpack2x16float(_e3539.w);
                    let _e3564 = unpack2x16float(_e3543.x);
                    let _e3566 = unpack2x16float(_e3543.y);
                    let _e3568 = unpack2x16float(_e3543.z);
                    let _e3570 = unpack2x16float(_e3543.w);
                    let _e3572 = unpack2x16float(_e3546.x);
                    let _e3628 = ((((((((((vec3<f32>(_e3548.x, _e3548.y, _e3550.x) * 0.282095f) + (vec3<f32>(_e3550.y, _e3552.x, _e3552.y) * _e3188)) + (vec3<f32>(_e3554.x, _e3554.y, _e3556.x) * _e3189)) + (vec3<f32>(_e3556.y, _e3558.x, _e3558.y) * _e3190)) + (vec3<f32>(_e3560.x, _e3560.y, _e3562.x) * _e3192)) + (vec3<f32>(_e3562.y, _e3564.x, _e3564.y) * _e3194)) + (vec3<f32>(_e3566.x, _e3566.y, _e3568.x) * _e3198)) + (vec3<f32>(_e3568.y, _e3570.x, _e3570.y) * _e3199)) + (vec3<f32>(_e3572.x, _e3572.y, unpack2x16float(_e3546.y).x) * _e3203)) * _e3532);
                    let _e3635 = min((_e3185 + vec3<i32>(1i, 1i, 0i)), _e3204);
                    let _e3644 = (_e3155 + ((_e3635.x + (_e3181.x * (_e3635.y + (_e3181.y * _e3635.z)))) * 4i));
                    let _e3651 = ((((((vec3<f32>(_e3635) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3144) * _e3118) * 2f) - _e3118) - _e3117);
                    let _e3657 = (dot((_e3651 * inverseSqrt(max(dot(_e3651, _e3651), 0.0000000001f))), _e3159) + 1f);
                    let _e3658 = (_e3187.x * _e3187.y);
                    let _e3664 = (_e3644 + 3i);
                    let _e3668 = global_5.member[_e3664][1u];
                    let _e3673 = (((_e3658 * _e3217.z) * ((0.25f * (_e3657 * _e3657)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3668).y > 0.5f)));
                    let _e3676 = global_5.member[_e3644];
                    let _e3680 = global_5.member[(_e3644 + 1i)];
                    let _e3684 = global_5.member[(_e3644 + 2i)];
                    let _e3687 = global_5.member[_e3664];
                    let _e3689 = unpack2x16float(_e3676.x);
                    let _e3691 = unpack2x16float(_e3676.y);
                    let _e3693 = unpack2x16float(_e3676.z);
                    let _e3695 = unpack2x16float(_e3676.w);
                    let _e3697 = unpack2x16float(_e3680.x);
                    let _e3699 = unpack2x16float(_e3680.y);
                    let _e3701 = unpack2x16float(_e3680.z);
                    let _e3703 = unpack2x16float(_e3680.w);
                    let _e3705 = unpack2x16float(_e3684.x);
                    let _e3707 = unpack2x16float(_e3684.y);
                    let _e3709 = unpack2x16float(_e3684.z);
                    let _e3711 = unpack2x16float(_e3684.w);
                    let _e3713 = unpack2x16float(_e3687.x);
                    let _e3769 = ((((((((((vec3<f32>(_e3689.x, _e3689.y, _e3691.x) * 0.282095f) + (vec3<f32>(_e3691.y, _e3693.x, _e3693.y) * _e3188)) + (vec3<f32>(_e3695.x, _e3695.y, _e3697.x) * _e3189)) + (vec3<f32>(_e3697.y, _e3699.x, _e3699.y) * _e3190)) + (vec3<f32>(_e3701.x, _e3701.y, _e3703.x) * _e3192)) + (vec3<f32>(_e3703.y, _e3705.x, _e3705.y) * _e3194)) + (vec3<f32>(_e3707.x, _e3707.y, _e3709.x) * _e3198)) + (vec3<f32>(_e3709.y, _e3711.x, _e3711.y) * _e3199)) + (vec3<f32>(_e3713.x, _e3713.y, unpack2x16float(_e3687.y).x) * _e3203)) * _e3673);
                    let _e3776 = min((_e3185 + vec3<i32>(0i, 0i, 1i)), _e3204);
                    let _e3785 = (_e3155 + ((_e3776.x + (_e3181.x * (_e3776.y + (_e3181.y * _e3776.z)))) * 4i));
                    let _e3792 = ((((((vec3<f32>(_e3776) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3144) * _e3118) * 2f) - _e3118) - _e3117);
                    let _e3798 = (dot((_e3792 * inverseSqrt(max(dot(_e3792, _e3792), 0.0000000001f))), _e3159) + 1f);
                    let _e3805 = (_e3785 + 3i);
                    let _e3809 = global_5.member[_e3805][1u];
                    let _e3814 = (((_e3233 * _e3187.z) * ((0.25f * (_e3798 * _e3798)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3809).y > 0.5f)));
                    let _e3817 = global_5.member[_e3785];
                    let _e3821 = global_5.member[(_e3785 + 1i)];
                    let _e3825 = global_5.member[(_e3785 + 2i)];
                    let _e3828 = global_5.member[_e3805];
                    let _e3830 = unpack2x16float(_e3817.x);
                    let _e3832 = unpack2x16float(_e3817.y);
                    let _e3834 = unpack2x16float(_e3817.z);
                    let _e3836 = unpack2x16float(_e3817.w);
                    let _e3838 = unpack2x16float(_e3821.x);
                    let _e3840 = unpack2x16float(_e3821.y);
                    let _e3842 = unpack2x16float(_e3821.z);
                    let _e3844 = unpack2x16float(_e3821.w);
                    let _e3846 = unpack2x16float(_e3825.x);
                    let _e3848 = unpack2x16float(_e3825.y);
                    let _e3850 = unpack2x16float(_e3825.z);
                    let _e3852 = unpack2x16float(_e3825.w);
                    let _e3854 = unpack2x16float(_e3828.x);
                    let _e3910 = ((((((((((vec3<f32>(_e3830.x, _e3830.y, _e3832.x) * 0.282095f) + (vec3<f32>(_e3832.y, _e3834.x, _e3834.y) * _e3188)) + (vec3<f32>(_e3836.x, _e3836.y, _e3838.x) * _e3189)) + (vec3<f32>(_e3838.y, _e3840.x, _e3840.y) * _e3190)) + (vec3<f32>(_e3842.x, _e3842.y, _e3844.x) * _e3192)) + (vec3<f32>(_e3844.y, _e3846.x, _e3846.y) * _e3194)) + (vec3<f32>(_e3848.x, _e3848.y, _e3850.x) * _e3198)) + (vec3<f32>(_e3850.y, _e3852.x, _e3852.y) * _e3199)) + (vec3<f32>(_e3854.x, _e3854.y, unpack2x16float(_e3828.y).x) * _e3203)) * _e3814);
                    let _e3917 = min((_e3185 + vec3<i32>(1i, 0i, 1i)), _e3204);
                    let _e3926 = (_e3155 + ((_e3917.x + (_e3181.x * (_e3917.y + (_e3181.y * _e3917.z)))) * 4i));
                    let _e3933 = ((((((vec3<f32>(_e3917) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3144) * _e3118) * 2f) - _e3118) - _e3117);
                    let _e3939 = (dot((_e3933 * inverseSqrt(max(dot(_e3933, _e3933), 0.0000000001f))), _e3159) + 1f);
                    let _e3945 = (_e3926 + 3i);
                    let _e3949 = global_5.member[_e3945][1u];
                    let _e3954 = (((_e3375 * _e3187.z) * ((0.25f * (_e3939 * _e3939)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3949).y > 0.5f)));
                    let _e3957 = global_5.member[_e3926];
                    let _e3961 = global_5.member[(_e3926 + 1i)];
                    let _e3965 = global_5.member[(_e3926 + 2i)];
                    let _e3968 = global_5.member[_e3945];
                    let _e3970 = unpack2x16float(_e3957.x);
                    let _e3972 = unpack2x16float(_e3957.y);
                    let _e3974 = unpack2x16float(_e3957.z);
                    let _e3976 = unpack2x16float(_e3957.w);
                    let _e3978 = unpack2x16float(_e3961.x);
                    let _e3980 = unpack2x16float(_e3961.y);
                    let _e3982 = unpack2x16float(_e3961.z);
                    let _e3984 = unpack2x16float(_e3961.w);
                    let _e3986 = unpack2x16float(_e3965.x);
                    let _e3988 = unpack2x16float(_e3965.y);
                    let _e3990 = unpack2x16float(_e3965.z);
                    let _e3992 = unpack2x16float(_e3965.w);
                    let _e3994 = unpack2x16float(_e3968.x);
                    let _e4050 = ((((((((((vec3<f32>(_e3970.x, _e3970.y, _e3972.x) * 0.282095f) + (vec3<f32>(_e3972.y, _e3974.x, _e3974.y) * _e3188)) + (vec3<f32>(_e3976.x, _e3976.y, _e3978.x) * _e3189)) + (vec3<f32>(_e3978.y, _e3980.x, _e3980.y) * _e3190)) + (vec3<f32>(_e3982.x, _e3982.y, _e3984.x) * _e3192)) + (vec3<f32>(_e3984.y, _e3986.x, _e3986.y) * _e3194)) + (vec3<f32>(_e3988.x, _e3988.y, _e3990.x) * _e3198)) + (vec3<f32>(_e3990.y, _e3992.x, _e3992.y) * _e3199)) + (vec3<f32>(_e3994.x, _e3994.y, unpack2x16float(_e3968.y).x) * _e3203)) * _e3954);
                    let _e4057 = min((_e3185 + vec3<i32>(0i, 1i, 1i)), _e3204);
                    let _e4066 = (_e3155 + ((_e4057.x + (_e3181.x * (_e4057.y + (_e3181.y * _e4057.z)))) * 4i));
                    let _e4073 = ((((((vec3<f32>(_e4057) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3144) * _e3118) * 2f) - _e3118) - _e3117);
                    let _e4079 = (dot((_e4073 * inverseSqrt(max(dot(_e4073, _e4073), 0.0000000001f))), _e3159) + 1f);
                    let _e4085 = (_e4066 + 3i);
                    let _e4089 = global_5.member[_e4085][1u];
                    let _e4094 = (((_e3517 * _e3187.z) * ((0.25f * (_e4079 * _e4079)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4089).y > 0.5f)));
                    let _e4097 = global_5.member[_e4066];
                    let _e4101 = global_5.member[(_e4066 + 1i)];
                    let _e4105 = global_5.member[(_e4066 + 2i)];
                    let _e4108 = global_5.member[_e4085];
                    let _e4110 = unpack2x16float(_e4097.x);
                    let _e4112 = unpack2x16float(_e4097.y);
                    let _e4114 = unpack2x16float(_e4097.z);
                    let _e4116 = unpack2x16float(_e4097.w);
                    let _e4118 = unpack2x16float(_e4101.x);
                    let _e4120 = unpack2x16float(_e4101.y);
                    let _e4122 = unpack2x16float(_e4101.z);
                    let _e4124 = unpack2x16float(_e4101.w);
                    let _e4126 = unpack2x16float(_e4105.x);
                    let _e4128 = unpack2x16float(_e4105.y);
                    let _e4130 = unpack2x16float(_e4105.z);
                    let _e4132 = unpack2x16float(_e4105.w);
                    let _e4134 = unpack2x16float(_e4108.x);
                    let _e4190 = ((((((((((vec3<f32>(_e4110.x, _e4110.y, _e4112.x) * 0.282095f) + (vec3<f32>(_e4112.y, _e4114.x, _e4114.y) * _e3188)) + (vec3<f32>(_e4116.x, _e4116.y, _e4118.x) * _e3189)) + (vec3<f32>(_e4118.y, _e4120.x, _e4120.y) * _e3190)) + (vec3<f32>(_e4122.x, _e4122.y, _e4124.x) * _e3192)) + (vec3<f32>(_e4124.y, _e4126.x, _e4126.y) * _e3194)) + (vec3<f32>(_e4128.x, _e4128.y, _e4130.x) * _e3198)) + (vec3<f32>(_e4130.y, _e4132.x, _e4132.y) * _e3199)) + (vec3<f32>(_e4134.x, _e4134.y, unpack2x16float(_e4108.y).x) * _e3203)) * _e4094);
                    let _e4197 = min((_e3185 + vec3<i32>(1i, 1i, 1i)), _e3204);
                    let _e4206 = (_e3155 + ((_e4197.x + (_e3181.x * (_e4197.y + (_e3181.y * _e4197.z)))) * 4i));
                    let _e4213 = ((((((vec3<f32>(_e4197) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e3144) * _e3118) * 2f) - _e3118) - _e3117);
                    let _e4219 = (dot((_e4213 * inverseSqrt(max(dot(_e4213, _e4213), 0.0000000001f))), _e3159) + 1f);
                    let _e4225 = (_e4206 + 3i);
                    let _e4229 = global_5.member[_e4225][1u];
                    let _e4234 = (((_e3658 * _e3187.z) * ((0.25f * (_e4219 * _e4219)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e4229).y > 0.5f)));
                    let _e4237 = global_5.member[_e4206];
                    let _e4241 = global_5.member[(_e4206 + 1i)];
                    let _e4245 = global_5.member[(_e4206 + 2i)];
                    let _e4248 = global_5.member[_e4225];
                    let _e4250 = unpack2x16float(_e4237.x);
                    let _e4252 = unpack2x16float(_e4237.y);
                    let _e4254 = unpack2x16float(_e4237.z);
                    let _e4256 = unpack2x16float(_e4237.w);
                    let _e4258 = unpack2x16float(_e4241.x);
                    let _e4260 = unpack2x16float(_e4241.y);
                    let _e4262 = unpack2x16float(_e4241.z);
                    let _e4264 = unpack2x16float(_e4241.w);
                    let _e4266 = unpack2x16float(_e4245.x);
                    let _e4268 = unpack2x16float(_e4245.y);
                    let _e4270 = unpack2x16float(_e4245.z);
                    let _e4272 = unpack2x16float(_e4245.w);
                    let _e4274 = unpack2x16float(_e4248.x);
                    let _e4330 = ((((((((((vec3<f32>(_e4250.x, _e4250.y, _e4252.x) * 0.282095f) + (vec3<f32>(_e4252.y, _e4254.x, _e4254.y) * _e3188)) + (vec3<f32>(_e4256.x, _e4256.y, _e4258.x) * _e3189)) + (vec3<f32>(_e4258.y, _e4260.x, _e4260.y) * _e3190)) + (vec3<f32>(_e4262.x, _e4262.y, _e4264.x) * _e3192)) + (vec3<f32>(_e4264.y, _e4266.x, _e4266.y) * _e3194)) + (vec3<f32>(_e4268.x, _e4268.y, _e4270.x) * _e3198)) + (vec3<f32>(_e4270.y, _e4272.x, _e4272.y) * _e3199)) + (vec3<f32>(_e4274.x, _e4274.y, unpack2x16float(_e4248.y).x) * _e3203)) * _e4234);
                    let _e4335 = (((((((vec4<f32>(_e3345.x, _e3345.y, _e3345.z, _e3249) + vec4<f32>(_e3486.x, _e3486.y, _e3486.z, _e3390)) + vec4<f32>(_e3628.x, _e3628.y, _e3628.z, _e3532)) + vec4<f32>(_e3769.x, _e3769.y, _e3769.z, _e3673)) + vec4<f32>(_e3910.x, _e3910.y, _e3910.z, _e3814)) + vec4<f32>(_e4050.x, _e4050.y, _e4050.z, _e3954)) + vec4<f32>(_e4190.x, _e4190.y, _e4190.z, _e4094)) + vec4<f32>(_e4330.x, _e4330.y, _e4330.z, _e4234));
                    phi_29282_ = _e3080;
                    if (_e4335.w > 0.00001f) {
                        phi_29282_ = mix(_e3080, ((max(_e4335.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e4335.w)) * _e3149.z), vec3(_e3137));
                    }
                    let _e4347 = phi_29282_;
                    phi_29281_ = _e4347;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4349 = phi_29281_;
                    phi_28749_ = _e4349;
                    phi_28748_ = (_e3082 + 1i);
                }
            }
            let _e4352 = local_59;
            phi_28759_ = (_e3001 + ((_e2907 * (_e4352 - _e3073)) * _e2904));
        }
        let _e4358 = phi_28759_;
        let _e4361 = global.member_13[3u];
        phi_28758_ = _e4358;
        if (_e4361 > 0.5f) {
            let _e4364 = global.member_11;
            let _e4369 = global.member_11[3u];
            let _e4371 = global_3;
            let _e4372 = _e4371.xy;
            let _e4374 = global.member_12;
            let _e4379 = global.member_13;
            let _e4382 = clamp(floor((_e4372 * _e4374.xy)), vec2<f32>(0f, 0f), (_e4379.xy - vec2<f32>(1f, 1f)));
            let _e4387 = global.member_12[2u];
            let _e4391 = global.member_12[3u];
            let _e4396 = global.member_13[2u];
            let _e4401 = global.member_13[1u];
            let _e4407 = global.member_13[0u];
            let _e4411 = u32(((((clamp(floor(((log2(max((dot(_e4364.xyz, _e2023) + _e4369), 0.000001f)) * _e4387) + _e4391)), 0f, (_e4396 - 1f)) * _e4401) + _e4382.y) * _e4407) + _e4382.x));
            let _e4418 = global_24.member[(_e4411 >> bitcast<u32>(2i))][(_e4411 & 3u)];
            let _e4419 = (_e4418 & 65535u);
            phi_28760_ = _e4358;
            phi_28756_ = _e4419;
            loop {
                let _e4423 = phi_28760_;
                let _e4425 = phi_28756_;
                local_90 = _e4423;
                if (_e4425 < (_e4419 + (_e4418 >> bitcast<u32>(16i)))) {
                    let _e4428 = (_e4425 / 3u);
                    let _e4435 = global_25.member[(_e4428 >> bitcast<u32>(2i))][(_e4428 & 3u)];
                    let _e4441 = ((_e4435 >> bitcast<u32>(((_e4425 - (_e4428 * 3u)) * 10u))) & 1023u);
                    let _e4444 = global_21.member[_e4441];
                    let _e4446 = (_e4444.xyz - _e2023);
                    let _e4447 = dot(_e4446, _e4446);
                    let _e4449 = (_e4447 * _e4444.w);
                    let _e4452 = clamp((1f - (_e4449 * _e4449)), 0f, 1f);
                    let _e4455 = (_e4446 * inverseSqrt(max(_e4447, 0.00000001f)));
                    let _e4458 = global_22.member[_e4441];
                    let _e4461 = global_23.member[_e4441];
                    let _e4469 = clamp(((dot(-(_e4455), _e4461.xyz) * _e4458.w) + _e4461.w), 0f, 1f);
                    let _e4476 = (_e4458.xyz * ((((_e4452 * _e4452) * _e4469) * _e4469) / max(_e4447, 0.0001f)));
                    phi_29188_ = _e4476;
                    if _e2033 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4480 = global.member_21[2u];
                                let _e4481 = u32(_e4480);
                                if (_e4441 < _e4481) {
                                    let _e4485 = global.member_26[_e4441];
                                    let _e4488 = global.member_15[_e4441];
                                    let _e4497 = (_e4485.z * max((_e4488 * vec4<f32>(_e2023.x, _e2023.y, _e2023.z, 1f)).w, 0f));
                                    let _e4500 = global.member_25[0u];
                                    let _e4506 = global.member_25[1u];
                                    let _e4509 = ((_e2023 + (_e2030 * (_e4497 * _e4500))) + (_e4455 * (_e4497 * _e4506)));
                                    let _e4514 = (_e4488 * vec4<f32>(_e4509.x, _e4509.y, _e4509.z, 1f));
                                    if (_e4514.w <= 0f) {
                                        phi_29125_ = 1f;
                                        break;
                                    }
                                    let _e4519 = (_e4514.xyz / vec3(_e4514.w));
                                    let _e4521 = (_e4519.x < 0f);
                                    phi_14074_ = _e4521;
                                    if !(_e4521) {
                                        phi_14074_ = (_e4519.x > 1f);
                                    }
                                    let _e4525 = phi_14074_;
                                    phi_14081_ = _e4525;
                                    if !(_e4525) {
                                        phi_14081_ = (_e4519.y < 0f);
                                    }
                                    let _e4530 = phi_14081_;
                                    phi_14088_ = _e4530;
                                    if !(_e4530) {
                                        phi_14088_ = (_e4519.y > 1f);
                                    }
                                    let _e4535 = phi_14088_;
                                    phi_14095_ = _e4535;
                                    if !(_e4535) {
                                        phi_14095_ = (_e4519.z > 1f);
                                    }
                                    let _e4540 = phi_14095_;
                                    if _e4540 {
                                        phi_29125_ = 1f;
                                        break;
                                    }
                                    let _e4543 = _e4485.xy;
                                    let _e4545 = global.member_23;
                                    let _e4546 = _e4545.zw;
                                    let _e4549 = global.member_25[3u];
                                    let _e4551 = (_e4543 + (_e4519.xy * _e4546));
                                    let _e4553 = global.member_22;
                                    let _e4554 = _e4553.xy;
                                    let _e4555 = (_e4554 * 0.5f);
                                    let _e4556 = (_e4543 + _e4555);
                                    let _e4558 = ((_e4543 + _e4546) - _e4555);
                                    let _e4563 = vec4<f32>(_e4556.x, _e4556.y, _e4558.x, _e4558.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4567 = global.member_25[2u];
                                            let _e4568 = i32(_e4567);
                                            if (_e4568 > 0i) {
                                                let _e4573 = global.member_10[3u];
                                                let _e4581 = (fract((52.982918f * fract(dot((_e4372 + vec2((5.588238f * _e4573))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_29124_ = vec2<f32>(cos(_e4581), sin(_e4581));
                                                phi_29122_ = 0f;
                                                phi_29121_ = 0f;
                                                phi_29120_ = 0i;
                                                loop {
                                                    let _e4588 = phi_29124_;
                                                    let _e4590 = phi_29122_;
                                                    let _e4592 = phi_29121_;
                                                    let _e4594 = phi_29120_;
                                                    local_60 = _e4592;
                                                    local_61 = _e4590;
                                                    if (_e4594 < _e4568) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4598 = ((f32(_e4594) + 0.5f) * (1f / f32(_e4568)));
                                                        let _e4602 = (1f - (0.5f * _e4598));
                                                        let _e4607 = clamp((_e4551 + ((_e4588 * sqrt(_e4598)) * (_e4554 * _e4549))), _e4563.xy, _e4563.zw);
                                                        let _e4612 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4607.x, _e4607.y, _e4519.z).xy, _e4519.z);
                                                        phi_29124_ = vec2<f32>(((_e4588.x * -0.7373688f) - (_e4588.y * 0.6754903f)), ((_e4588.x * 0.6754903f) + (_e4588.y * -0.7373688f)));
                                                        phi_29122_ = (_e4590 + _e4602);
                                                        phi_29121_ = (_e4592 + (_e4602 * _e4612));
                                                        phi_29120_ = (_e4594 + 1i);
                                                    }
                                                }
                                                let _e4627 = local_60;
                                                let _e4629 = local_61;
                                                phi_29123_ = (_e4627 / _e4629);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4634 = global.member_22[2u];
                                                    let _e4635 = i32(_e4634);
                                                    if (_e4635 <= 0i) {
                                                        let _e4639 = clamp(_e4551, _e4563.xy, _e4563.zw);
                                                        let _e4644 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4639.x, _e4639.y, _e4519.z).xy, _e4519.z);
                                                        phi_29119_ = _e4644;
                                                        break;
                                                    }
                                                    let _e4646 = ((_e4551 / _e4554) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4647 = floor(_e4646);
                                                    let _e4648 = (_e4646 - _e4647);
                                                    let _e4650 = (_e4635 == 1i);
                                                    if _e4650 {
                                                        let _e4651 = (_e4648 * 2f);
                                                        local_16[0i] = (vec2<f32>(3f, 3f) - _e4651);
                                                        local_16[1i] = (vec2<f32>(1f, 1f) + _e4651);
                                                        let _e4657 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(2f, 2f) - _e4648) / _e4657) - vec2<f32>(1f, 1f));
                                                        let _e4661 = local_16[1i];
                                                        local_17[1i] = ((_e4648 / _e4661) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4665 = (_e4648 * 3f);
                                                        local_16[0i] = (vec2<f32>(4f, 4f) - _e4665);
                                                        local_16[1i] = vec2<f32>(7f, 7f);
                                                        local_16[2i] = (vec2<f32>(1f, 1f) + _e4665);
                                                        let _e4673 = local_16[0i];
                                                        local_17[0i] = (((vec2<f32>(3f, 3f) - (_e4648 * 2f)) / _e4673) - vec2<f32>(2f, 2f));
                                                        let _e4678 = local_16[1i];
                                                        local_17[1i] = ((vec2<f32>(3f, 3f) + _e4648) / _e4678);
                                                        let _e4681 = local_16[2i];
                                                        local_17[2i] = ((_e4648 / _e4681) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4686 = select(3i, 2i, _e4650);
                                                    phi_29112_ = 0f;
                                                    phi_29109_ = 0i;
                                                    loop {
                                                        let _e4688 = phi_29112_;
                                                        let _e4690 = phi_29109_;
                                                        local_62 = _e4688;
                                                        if (_e4690 < _e4686) {
                                                            phi_29118_ = _e4688;
                                                            phi_29115_ = 0i;
                                                            loop {
                                                                let _e4693 = phi_29118_;
                                                                let _e4695 = phi_29115_;
                                                                local_88 = _e4693;
                                                                if (_e4695 < _e4686) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4699 = local_17[_e4695][0u];
                                                                    let _e4702 = local_17[_e4690][1u];
                                                                    let _e4708 = clamp((_e4554 * ((_e4647 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4699, _e4702))), _e4563.xy, _e4563.zw);
                                                                    let _e4711 = local_16[_e4695][0u];
                                                                    let _e4714 = local_16[_e4690][1u];
                                                                    let _e4720 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4708.x, _e4708.y, _e4519.z).xy, _e4519.z);
                                                                    phi_29118_ = (_e4693 + ((_e4711 * _e4714) * _e4720));
                                                                    phi_29115_ = (_e4695 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9945 = local_88;
                                                            phi_29112_ = _e9945;
                                                            phi_29109_ = (_e4690 + 1i);
                                                        }
                                                    }
                                                    let _e4726 = local_62;
                                                    phi_29119_ = (_e4726 * select(0.0069444445f, 0.0625f, _e4650));
                                                    break;
                                                }
                                            }
                                            let _e4729 = phi_29119_;
                                            phi_29123_ = _e4729;
                                            break;
                                        }
                                    }
                                    let _e4731 = phi_29123_;
                                    phi_29125_ = _e4731;
                                    break;
                                }
                                let _e4732 = (_e4441 - _e4481);
                                let _e4735 = global.member_21[3u];
                                if (_e4732 >= u32(_e4735)) {
                                    phi_29125_ = 1f;
                                    break;
                                }
                                let _e4740 = global.member_27[_e4732];
                                let _e4743 = global.member_28[_e4732];
                                let _e4745 = _e4740.xyz;
                                let _e4748 = (_e4740.w * length((_e2023 - _e4745)));
                                let _e4751 = global.member_25[0u];
                                let _e4757 = global.member_25[1u];
                                let _e4761 = (((_e2023 + (_e2030 * (_e4748 * _e4751))) + (_e4455 * (_e4748 * _e4757))) - _e4745);
                                let _e4762 = abs(_e4761);
                                let _e4765 = (_e4762.x >= _e4762.y);
                                phi_14167_ = _e4765;
                                if _e4765 {
                                    phi_14167_ = (_e4762.x >= _e4762.z);
                                }
                                let _e4769 = phi_14167_;
                                if _e4769 {
                                    phi_29091_ = select(1i, 0i, (_e4761.x > 0f));
                                    phi_29089_ = _e4762.x;
                                } else {
                                    let _e4774 = (_e4762.y >= _e4762.z);
                                    if _e4774 {
                                        phi_29092_ = select(3i, 2i, (_e4761.y > 0f));
                                    } else {
                                        phi_29092_ = select(5i, 4i, (_e4761.z > 0f));
                                    }
                                    let _e4782 = phi_29092_;
                                    phi_29091_ = _e4782;
                                    phi_29089_ = select(_e4762.z, _e4762.y, _e4774);
                                }
                                let _e4785 = phi_29091_;
                                let _e4787 = phi_29089_;
                                if (_e4787 <= 0f) {
                                    phi_29125_ = 1f;
                                    break;
                                }
                                local_18 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4790 = local_18[_e4785];
                                local_19 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4793 = local_19[_e4785];
                                let _e4798 = global.member_24[2u];
                                let _e4801 = (vec2<f32>(dot(_e4761, _e4790), dot(_e4761, _e4793)) / vec2((_e4787 * _e4798)));
                                let _e4805 = (_e4743.z + (_e4743.w / _e4787));
                                if (_e4805 > 1f) {
                                    phi_29125_ = 1f;
                                    break;
                                }
                                let _e4820 = global.member_24;
                                let _e4821 = _e4820.xy;
                                let _e4823 = (_e4743.xy + (vec2<f32>(f32((_e4785 - (i32(floor((f32(_e4785) / f32(3i)))) * 3i))), f32((_e4785 / 3i))) * _e4821));
                                let _e4833 = global.member_25[3u];
                                let _e4835 = (_e4823 + (vec2<f32>((0.5f + (0.5f * _e4801.x)), (0.5f - (0.5f * _e4801.y))) * _e4821));
                                let _e4837 = global.member_22;
                                let _e4838 = _e4837.xy;
                                let _e4839 = (_e4838 * 0.5f);
                                let _e4840 = (_e4823 + _e4839);
                                let _e4842 = ((_e4823 + _e4821) - _e4839);
                                let _e4847 = vec4<f32>(_e4840.x, _e4840.y, _e4842.x, _e4842.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4851 = global.member_25[2u];
                                        let _e4852 = i32(_e4851);
                                        if (_e4852 > 0i) {
                                            let _e4857 = global.member_10[3u];
                                            let _e4865 = (fract((52.982918f * fract(dot((_e4372 + vec2((5.588238f * _e4857))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_29108_ = vec2<f32>(cos(_e4865), sin(_e4865));
                                            phi_29106_ = 0f;
                                            phi_29105_ = 0f;
                                            phi_29104_ = 0i;
                                            loop {
                                                let _e4872 = phi_29108_;
                                                let _e4874 = phi_29106_;
                                                let _e4876 = phi_29105_;
                                                let _e4878 = phi_29104_;
                                                local_63 = _e4876;
                                                local_64 = _e4874;
                                                if (_e4878 < _e4852) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4882 = ((f32(_e4878) + 0.5f) * (1f / f32(_e4852)));
                                                    let _e4886 = (1f - (0.5f * _e4882));
                                                    let _e4891 = clamp((_e4835 + ((_e4872 * sqrt(_e4882)) * (_e4838 * _e4833))), _e4847.xy, _e4847.zw);
                                                    let _e4896 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4891.x, _e4891.y, _e4805).xy, _e4805);
                                                    phi_29108_ = vec2<f32>(((_e4872.x * -0.7373688f) - (_e4872.y * 0.6754903f)), ((_e4872.x * 0.6754903f) + (_e4872.y * -0.7373688f)));
                                                    phi_29106_ = (_e4874 + _e4886);
                                                    phi_29105_ = (_e4876 + (_e4886 * _e4896));
                                                    phi_29104_ = (_e4878 + 1i);
                                                }
                                            }
                                            let _e4911 = local_63;
                                            let _e4913 = local_64;
                                            phi_29107_ = (_e4911 / _e4913);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4918 = global.member_22[2u];
                                                let _e4919 = i32(_e4918);
                                                if (_e4919 <= 0i) {
                                                    let _e4923 = clamp(_e4835, _e4847.xy, _e4847.zw);
                                                    let _e4928 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4923.x, _e4923.y, _e4805).xy, _e4805);
                                                    phi_29103_ = _e4928;
                                                    break;
                                                }
                                                let _e4930 = ((_e4835 / _e4838) + vec2<f32>(0.5f, 0.5f));
                                                let _e4931 = floor(_e4930);
                                                let _e4932 = (_e4930 - _e4931);
                                                let _e4934 = (_e4919 == 1i);
                                                if _e4934 {
                                                    let _e4935 = (_e4932 * 2f);
                                                    local_14[0i] = (vec2<f32>(3f, 3f) - _e4935);
                                                    local_14[1i] = (vec2<f32>(1f, 1f) + _e4935);
                                                    let _e4941 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(2f, 2f) - _e4932) / _e4941) - vec2<f32>(1f, 1f));
                                                    let _e4945 = local_14[1i];
                                                    local_15[1i] = ((_e4932 / _e4945) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4949 = (_e4932 * 3f);
                                                    local_14[0i] = (vec2<f32>(4f, 4f) - _e4949);
                                                    local_14[1i] = vec2<f32>(7f, 7f);
                                                    local_14[2i] = (vec2<f32>(1f, 1f) + _e4949);
                                                    let _e4957 = local_14[0i];
                                                    local_15[0i] = (((vec2<f32>(3f, 3f) - (_e4932 * 2f)) / _e4957) - vec2<f32>(2f, 2f));
                                                    let _e4962 = local_14[1i];
                                                    local_15[1i] = ((vec2<f32>(3f, 3f) + _e4932) / _e4962);
                                                    let _e4965 = local_14[2i];
                                                    local_15[2i] = ((_e4932 / _e4965) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4970 = select(3i, 2i, _e4934);
                                                phi_29096_ = 0f;
                                                phi_29093_ = 0i;
                                                loop {
                                                    let _e4972 = phi_29096_;
                                                    let _e4974 = phi_29093_;
                                                    local_65 = _e4972;
                                                    if (_e4974 < _e4970) {
                                                        phi_29102_ = _e4972;
                                                        phi_29099_ = 0i;
                                                        loop {
                                                            let _e4977 = phi_29102_;
                                                            let _e4979 = phi_29099_;
                                                            local_89 = _e4977;
                                                            if (_e4979 < _e4970) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4983 = local_15[_e4979][0u];
                                                                let _e4986 = local_15[_e4974][1u];
                                                                let _e4992 = clamp((_e4838 * ((_e4931 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4983, _e4986))), _e4847.xy, _e4847.zw);
                                                                let _e4995 = local_14[_e4979][0u];
                                                                let _e4998 = local_14[_e4974][1u];
                                                                let _e5004 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4992.x, _e4992.y, _e4805).xy, _e4805);
                                                                phi_29102_ = (_e4977 + ((_e4995 * _e4998) * _e5004));
                                                                phi_29099_ = (_e4979 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9964 = local_89;
                                                        phi_29096_ = _e9964;
                                                        phi_29093_ = (_e4974 + 1i);
                                                    }
                                                }
                                                let _e5010 = local_65;
                                                phi_29103_ = (_e5010 * select(0.0069444445f, 0.0625f, _e4934));
                                                break;
                                            }
                                        }
                                        let _e5013 = phi_29103_;
                                        phi_29107_ = _e5013;
                                        break;
                                    }
                                }
                                let _e5015 = phi_29107_;
                                phi_29125_ = _e5015;
                                break;
                            }
                        }
                        let _e5017 = phi_29125_;
                        phi_29188_ = (_e4476 * _e5017);
                    }
                    let _e5020 = phi_29188_;
                    let _e5021 = dot(_e2015, _e4455);
                    local_87 = (_e4423 + (((_e2907 * max(_e5021, 0f)) * _e5020) + (_e5020 * ((pow(max(dot(_e2015, normalize((_e4455 + _e2025))), 0f), _e2915) * _e2919) * step(0f, _e5021)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9931 = local_87;
                    phi_28760_ = _e9931;
                    phi_28756_ = (_e4425 + bitcast<u32>(1i));
                }
            }
            let _e9975 = local_90;
            phi_28758_ = _e9975;
        }
        let _e5039 = phi_28758_;
        phi_28762_ = _e2907;
        phi_28757_ = _e5039;
    } else {
        if _e357 {
            phi_27520_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e507.x > 0f) {
                let _e5044 = textureSampleGrad(global_32, global_11, _e505, _e503.xy, _e503.zw);
                phi_27520_ = (_e5044 * _e507.x);
            }
            let _e5047 = phi_27520_;
            phi_27534_ = _e5047;
            if (_e507.y > 0f) {
                let _e5052 = textureSampleGrad(global_32, global_11, _e501, _e499.xy, _e499.zw);
                phi_27534_ = (_e5047 + (_e5052 * _e507.y));
            }
            let _e5056 = phi_27534_;
            phi_27535_ = _e5056;
            if (_e507.z > 0f) {
                let _e5061 = textureSampleGrad(global_32, global_11, _e497, _e495.xy, _e495.zw);
                phi_27535_ = (_e5056 + (_e5061 * _e507.z));
            }
            let _e5065 = phi_27535_;
            phi_27536_ = _e5065;
        } else {
            let _e5066 = textureSample(global_32, global_11, _e353);
            phi_27536_ = _e5066;
        }
        let _e5068 = phi_27536_;
        let _e5071 = global_14.member_4[0u];
        let _e5075 = global_33[1u];
        let _e5077 = clamp(((_e5071 * _e5068.z) * _e5075), 0f, 1f);
        let _e5080 = global_14.member_4[1u];
        let _e5084 = global_33[0u];
        let _e5086 = clamp(((_e5080 * _e5068.y) * _e5084), 0.045f, 1f);
        phi_27725_ = _e5086;
        phi_27724_ = _e5077;
        if (_e957 > 0f) {
            phi_27725_ = mix(_e5086, max(_e955.x, 0.045f), _e957);
            phi_27724_ = mix(_e5077, _e955.y, _e957);
        }
        let _e5094 = phi_27725_;
        let _e5096 = phi_27724_;
        switch bitcast<i32>(0u) {
            default: {
                if ((_e1992 + _e1990) <= 0f) {
                    phi_28025_ = _e5094;
                    phi_28024_ = _e5096;
                    phi_28023_ = _e2810;
                    break;
                }
                let _e5105 = mix(1f, 0.2f, ((1f - _e5096) * clamp(((_e5094 - 0.5f) * 2.5f), 0f, 1f)));
                let _e5110 = (_e5094 * mix(1f, _e5105, (0.5f * _e1992)));
                phi_28025_ = clamp(mix(mix(mix(_e5110, min(_e5110, 0.3f), (_e1992 * 0.6f)), 0.03f, _e1988), 0.75f, _e1990), 0.045f, 1f);
                phi_28024_ = mix(mix(_e5096, 0f, _e1988), 0f, _e1990);
                phi_28023_ = ((_e2810 * mix(1f, _e5105, _e1992)) * mix(1f, 0.7f, _e1988));
                break;
            }
        }
        let _e5122 = phi_28025_;
        let _e5124 = phi_28024_;
        let _e5126 = phi_28023_;
        let _e5127 = (_e5122 * _e5122);
        let _e5129 = (_e5126 * (1f - _e5124));
        let _e5131 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e5126, vec3(_e5124));
        let _e5132 = (_e2006 > 0f);
        phi_28053_ = _e2015;
        if _e5132 {
            let _e5133 = dpdx(_e2023);
            let _e5134 = dpdy(_e2023);
            let _e5135 = cross(_e5133, _e5134);
            phi_28054_ = _e2015;
            if (dot(_e5135, _e5135) > 0.00000000000000000001f) {
                phi_28054_ = normalize(((normalize(_e5135) * select(1f, -1f, (dot(_e5135, _e2025) < 0f))) + (_e2015 - _e961)));
            }
            let _e5147 = phi_28054_;
            phi_28053_ = _e5147;
        }
        let _e5149 = phi_28053_;
        let _e5151 = max(dot(_e5149, _e2025), 0.0001f);
        let _e5154 = dot(_e5149, _e2019);
        let _e5155 = clamp(_e5154, 0f, 1f);
        let _e5157 = clamp(dot(_e5149, _e2027), 0f, 1f);
        let _e5159 = clamp(dot(_e2025, _e2027), 0f, 1f);
        phi_28058_ = _e5151;
        phi_28057_ = _e5159;
        if _e5132 {
            phi_28058_ = max(_e5151, 0.5f);
            phi_28057_ = max(_e5159, 0.5f);
        }
        let _e5163 = phi_28058_;
        let _e5165 = phi_28057_;
        let _e5168 = (vec3<f32>(1f, 1f, 1f) - _e5131);
        let _e5170 = (_e5131 + (_e5168 * pow((1f - _e5165), 5f)));
        let _e5171 = (_e5127 * _e5127);
        let _e5173 = (_e5171 - 1f);
        let _e5175 = (((_e5157 * _e5157) * _e5173) + 1f);
        let _e5180 = (1f - _e5171);
        let _e5183 = sqrt((((_e5163 * _e5163) * _e5180) + _e5171));
        let _e5202 = ((((((vec3<f32>(1f, 1f, 1f) - _e5170) * _e5129) * clamp(dot(_e2015, _e2019), 0f, 1f)) + (((_e5170 * ((_e5171 / ((3.1415927f * _e5175) * _e5175)) * (0.5f / max(((_e5155 * _e5183) + (_e5163 * sqrt((((_e5155 * _e5155) * _e5180) + _e5171)))), 0.00001f)))) * 3.1415927f) * _e5155)) * _e2817) * _e2808);
        phi_28188_ = _e5202;
        if _e5132 {
            phi_28188_ = (_e5202 + (((((_e5129 * _e2817) * _e2808) * _e2006) * clamp(-(_e5154), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e2025), _e2019), 0f, 1f), 3f)))));
        }
        let _e5218 = phi_28188_;
        let _e5221 = global.member_29[0u];
        let _e5222 = (_e5221 > 0.5f);
        if _e5222 {
            let _e5227 = textureSample(global_12, global_13, (((vec2<f32>(_e5163, _e5122) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e5230 = global.member_29;
            let _e5237 = ((_e5230.z * _e2015.x) - (_e5230.w * _e2015.z));
            let _e5241 = ((_e5230.w * _e2015.x) + (_e5230.z * _e2015.z));
            let _e5245 = (1.092548f * _e5237);
            local_13 = array<f32, 9>(0.282095f, (0.488603f * _e2015.y), (0.488603f * _e5241), (0.488603f * _e5237), (_e5245 * _e2015.y), ((1.092548f * _e2015.y) * _e5241), (0.315392f * (((3f * _e5241) * _e5241) - 1f)), (_e5245 * _e5241), (0.546274f * ((_e5237 * _e5237) - (_e2015.y * _e2015.y))));
            phi_28091_ = vec3<f32>(0f, 0f, 0f);
            phi_28090_ = 0i;
            loop {
                let _e5260 = phi_28091_;
                let _e5262 = phi_28090_;
                local_66 = _e5260;
                if (_e5262 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e5266 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e5262, 0i)), 0i);
                    let _e5269 = local_13[_e5262];
                    phi_28091_ = (_e5260 + (_e5266.xyz * _e5269));
                    phi_28090_ = (_e5262 + 1i);
                }
            }
            let _e5274 = local_66;
            let _e5278 = global.member_29[1u];
            let _e5281 = reflect(-(_e2025), _e5149);
            let _e5298 = vec2<f32>(((atan2(((_e5230.z * _e5281.x) - (_e5230.w * _e5281.z)), -(((_e5230.w * _e5281.x) + (_e5230.z * _e5281.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e5281.y, -1f, 1f)) * 0.31830987f));
            let _e5299 = (_e5122 * 5f);
            let _e5301 = min(i32(_e5299), 4i);
            local_11 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5303 = local_11[_e5301];
            let _e5307 = ((_e5298 * vec2<f32>(_e5303.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5308 = floor(_e5307);
            let _e5309 = (_e5307 - _e5308);
            let _e5311 = i32(_e5308.x);
            let _e5313 = i32(_e5308.y);
            phi_28094_ = _e5311;
            if (_e5311 < 0i) {
                phi_28094_ = (_e5311 + _e5303.z);
            }
            let _e5318 = phi_28094_;
            phi_28095_ = _e5318;
            if (_e5318 >= _e5303.z) {
                phi_28095_ = (_e5318 - _e5303.z);
            }
            let _e5323 = phi_28095_;
            let _e5324 = (_e5323 + 1i);
            let _e5326 = select(_e5324, 0i, (_e5324 == _e5303.z));
            let _e5330 = min((_e5313 + 1i), (_e5303.w - 1i));
            let _e5331 = max(_e5313, 0i);
            let _e5332 = _e5303.xy;
            let _e5335 = textureLoad(global_10, (_e5332 + vec2<i32>(_e5323, _e5331)), 0i);
            let _e5339 = textureLoad(global_10, (_e5332 + vec2<i32>(_e5326, _e5331)), 0i);
            let _e5343 = textureLoad(global_10, (_e5332 + vec2<i32>(_e5323, _e5330)), 0i);
            let _e5347 = textureLoad(global_10, (_e5332 + vec2<i32>(_e5326, _e5330)), 0i);
            let _e5350 = vec3(_e5309.x);
            local_12 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e5358 = local_12[(_e5301 + 1i)];
            let _e5362 = ((_e5298 * vec2<f32>(_e5358.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e5363 = floor(_e5362);
            let _e5364 = (_e5362 - _e5363);
            let _e5366 = i32(_e5363.x);
            let _e5368 = i32(_e5363.y);
            phi_28101_ = _e5366;
            if (_e5366 < 0i) {
                phi_28101_ = (_e5366 + _e5358.z);
            }
            let _e5373 = phi_28101_;
            phi_28102_ = _e5373;
            if (_e5373 >= _e5358.z) {
                phi_28102_ = (_e5373 - _e5358.z);
            }
            let _e5378 = phi_28102_;
            let _e5379 = (_e5378 + 1i);
            let _e5381 = select(_e5379, 0i, (_e5379 == _e5358.z));
            let _e5385 = min((_e5368 + 1i), (_e5358.w - 1i));
            let _e5386 = max(_e5368, 0i);
            let _e5387 = _e5358.xy;
            let _e5390 = textureLoad(global_10, (_e5387 + vec2<i32>(_e5378, _e5386)), 0i);
            let _e5394 = textureLoad(global_10, (_e5387 + vec2<i32>(_e5381, _e5386)), 0i);
            let _e5398 = textureLoad(global_10, (_e5387 + vec2<i32>(_e5378, _e5385)), 0i);
            let _e5402 = textureLoad(global_10, (_e5387 + vec2<i32>(_e5381, _e5385)), 0i);
            let _e5405 = vec3(_e5364.x);
            phi_28145_ = (max(_e5274, vec3<f32>(0f, 0f, 0f)) * _e5278);
            phi_28133_ = _e5227.xy;
            phi_28109_ = (mix(mix(mix(_e5335.xyz, _e5339.xyz, _e5350), mix(_e5343.xyz, _e5347.xyz, _e5350), vec3(_e5309.y)), mix(mix(_e5390.xyz, _e5394.xyz, _e5405), mix(_e5398.xyz, _e5402.xyz, _e5405), vec3(_e5364.y)), vec3((_e5299 - f32(_e5301)))) * _e5278);
        } else {
            let _e5417 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e5122) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e5430 = global.member_9;
            let _e5431 = _e5430.xyz;
            let _e5433 = global.member_8;
            let _e5434 = _e5433.xyz;
            let _e5442 = global.member_8[3u];
            let _e5443 = (mix(_e5431, _e5434, vec3(((_e2015.y * 0.5f) + 0.5f))) * _e5442);
            phi_28145_ = _e5443;
            phi_28133_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e5417.x * _e5417.x), exp2((-9.28f * _e5163))) * _e5417.x) + _e5417.y)) + _e5417.zw);
            phi_28109_ = mix((mix(_e5431, _e5434, vec3(((reflect(-(_e2025), _e5149).y * 0.5f) + 0.5f))) * _e5442), _e5443, vec3(_e5122));
        }
        let _e5455 = phi_28145_;
        let _e5457 = phi_28133_;
        let _e5459 = phi_28109_;
        phi_6006_ = _e2818;
        if _e2818 {
            let _e5462 = global.member_33[2u];
            phi_6006_ = (_e5462 > 0.5f);
        }
        let _e5465 = phi_6006_;
        phi_28154_ = _e5459;
        if _e5465 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e5468 = global.member_31;
                    let _e5469 = _e5468.xyz;
                    let _e5472 = global.member_33[0u];
                    let _e5477 = global.member_31[3u];
                    let _e5486 = global.member_32[1u];
                    let _e5492 = global.member_32[0u];
                    let _e5495 = (((_e5492 * (1f - smoothstep((_e5472 * 0.5f), _e5472, abs((dot(_e5469, _e2023) - _e5477))))) * smoothstep(0.5f, 0.9f, dot(_e2030, _e5469))) * (1f - smoothstep((_e5486 * 0.5f), _e5486, _e5122)));
                    if (_e5495 <= 0f) {
                        phi_28130_ = _e5459;
                        break;
                    }
                    let _e5502 = global.member_32[3u];
                    let _e5504 = (_e2023 + ((_e2015 - (_e5469 * dot(_e2015, _e5469))) * _e5502));
                    let _e5506 = global.member_30;
                    let _e5511 = (_e5506 * vec4<f32>(_e5504.x, _e5504.y, _e5504.z, 1f));
                    let _e5523 = global.member_32[2u];
                    phi_28129_ = 0f;
                    phi_28128_ = vec3<f32>(0f, 0f, 0f);
                    phi_28127_ = 0i;
                    loop {
                        let _e5526 = phi_28129_;
                        let _e5528 = phi_28128_;
                        let _e5530 = phi_28127_;
                        local_67 = _e5528;
                        local_68 = _e5526;
                        if (_e5530 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e5532 = f32(_e5530);
                            let _e5537 = (_e5532 * 2.3999631f);
                            let _e5541 = global.member_33[1u];
                            let _e5546 = ((((vec2<f32>(_e5511.x, -(_e5511.y)) / vec2(_e5511.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e5537) * _e5541), sin(_e5537)) * (sqrt(((_e5532 + 0.5f) * 0.083333336f)) * (_e5523 * _e5122))));
                            let _e5548 = min(_e5546, (vec2<f32>(1f, 1f) - _e5546));
                            let _e5552 = smoothstep(0f, 0.04f, min(_e5548.x, _e5548.y));
                            let _e5554 = textureSampleLevel(global_26, global_11, clamp(_e5546, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e5555 = _e5554.xyz;
                            phi_28129_ = (_e5526 + (_e5554.w * _e5552));
                            phi_28128_ = (_e5528 + ((_e5555 / (vec3<f32>(1f, 1f, 1f) - min(_e5555, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e5552));
                            phi_28127_ = (_e5530 + 1i);
                        }
                    }
                    let _e5566 = local_67;
                    let _e5569 = local_68;
                    phi_28130_ = mix(_e5459, ((_e5566 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e5459 * (1f - (_e5569 * 0.083333336f)))), vec3(_e5495));
                    break;
                }
            }
            let _e5577 = phi_28130_;
            phi_28154_ = _e5577;
        }
        let _e5579 = phi_28154_;
        let _e5584 = ((_e5131 * _e5457.x) + vec3(_e5457.y));
        let _e5586 = ((vec3<f32>(1f, 1f, 1f) - _e5584) * _e5129);
        let _e5591 = (_e5218 + (((_e5586 * _e5455) + (_e5584 * _e5579)) * _e2904));
        let _e5594 = global.member_34[0u];
        let _e5597 = global.member_34[1u];
        phi_28683_ = _e5591;
        if ((_e5594 + _e5597) > 0.5f) {
            if (_e5597 > 0.5f) {
                phi_28195_ = _e5455;
                phi_28194_ = 0i;
                loop {
                    let _e5604 = phi_28195_;
                    let _e5606 = phi_28194_;
                    local_91 = _e5604;
                    if (_e5606 < i32(_e5597)) {
                        let _e5609 = (8i * (i32(_e5594) + _e5606));
                        let _e5613 = global_5.member[(_e5609 + 3i)];
                        let _e5614 = bitcast<vec4<f32>>(_e5613);
                        let _e5617 = global_5.member[_e5609];
                        let _e5618 = bitcast<vec4<f32>>(_e5617);
                        let _e5622 = global_5.member[(_e5609 + 1i)];
                        let _e5623 = bitcast<vec4<f32>>(_e5622);
                        let _e5627 = global_5.member[(_e5609 + 2i)];
                        let _e5628 = bitcast<vec4<f32>>(_e5627);
                        let _e5629 = _e5618.xyz;
                        let _e5633 = _e5623.xyz;
                        let _e5637 = _e5628.xyz;
                        let _e5641 = vec3<f32>((dot(_e5629, _e2023) + _e5618.w), (dot(_e5633, _e2023) + _e5623.w), (dot(_e5637, _e2023) + _e5628.w));
                        let _e5642 = _e5614.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e5646 = (_e5642 - abs(_e5641));
                                let _e5651 = min(_e5646.x, min(_e5646.y, _e5646.z));
                                if (_e5651 <= 0f) {
                                    phi_28725_ = 0f;
                                    break;
                                }
                                if (_e5614.w <= 0f) {
                                    phi_28725_ = 1f;
                                    break;
                                }
                                let _e5655 = min((_e5651 / _e5614.w), 1f);
                                phi_28725_ = ((_e5655 * _e5655) * (3f - (2f * _e5655)));
                                break;
                            }
                        }
                        let _e5661 = phi_28725_;
                        if (_e5661 <= 0f) {
                            phi_29251_ = _e5604;
                            continue;
                        }
                        let _e5666 = global_5.member[(_e5609 + 4i)];
                        let _e5668 = bitcast<vec4<f32>>(_e5666).xyz;
                        let _e5672 = global_5.member[(_e5609 + 5i)];
                        let _e5673 = bitcast<vec4<f32>>(_e5672);
                        let _e5678 = global_5.member[(_e5609 + 6i)][0u];
                        let _e5679 = bitcast<i32>(_e5678);
                        let _e5680 = dot(_e5629, _e2015);
                        let _e5681 = dot(_e5633, _e2015);
                        let _e5682 = dot(_e5637, _e2015);
                        let _e5683 = vec3<f32>(_e5680, _e5681, _e5682);
                        let _e5689 = ((_e2023 + (_e2015 * _e5673.x)) + (_e2025 * _e5673.y));
                        let _e5704 = clamp(((((vec3<f32>((dot(_e5629, _e5689) + _e5618.w), (dot(_e5633, _e5689) + _e5623.w), (dot(_e5637, _e5689) + _e5628.w)) + _e5642) / max((_e5642 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e5668) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e5668 - vec3<f32>(1f, 1f, 1f)));
                        let _e5705 = vec3<i32>(_e5668);
                        let _e5709 = min(vec3<i32>(_e5704), max((_e5705 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e5711 = (_e5704 - vec3<f32>(_e5709));
                        let _e5712 = (0.488603f * _e5681);
                        let _e5713 = (0.488603f * _e5682);
                        let _e5714 = (0.488603f * _e5680);
                        let _e5715 = (1.092548f * _e5680);
                        let _e5716 = (_e5715 * _e5681);
                        let _e5718 = ((1.092548f * _e5681) * _e5682);
                        let _e5722 = (0.315392f * (((3f * _e5682) * _e5682) - 1f));
                        let _e5723 = (_e5715 * _e5682);
                        let _e5727 = (0.546274f * ((_e5680 * _e5680) - (_e5681 * _e5681)));
                        let _e5728 = (_e5705 - vec3<i32>(1i, 1i, 1i));
                        let _e5729 = min(_e5709, _e5728);
                        let _e5740 = (_e5679 + ((_e5729.x + (_e5705.x * (_e5729.y + (_e5705.y * _e5729.z)))) * 4i));
                        let _e5741 = (vec3<f32>(1f, 1f, 1f) - _e5711);
                        let _e5748 = ((((((vec3<f32>(_e5729) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5668) * _e5642) * 2f) - _e5642) - _e5641);
                        let _e5754 = (dot((_e5748 * inverseSqrt(max(dot(_e5748, _e5748), 0.0000000001f))), _e5683) + 1f);
                        let _e5757 = (_e5741.x * _e5741.y);
                        let _e5764 = (_e5740 + 3i);
                        let _e5768 = global_5.member[_e5764][1u];
                        let _e5773 = (((_e5757 * _e5741.z) * ((0.25f * (_e5754 * _e5754)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5768).y > 0.5f)));
                        let _e5776 = global_5.member[_e5740];
                        let _e5780 = global_5.member[(_e5740 + 1i)];
                        let _e5784 = global_5.member[(_e5740 + 2i)];
                        let _e5787 = global_5.member[_e5764];
                        let _e5789 = unpack2x16float(_e5776.x);
                        let _e5791 = unpack2x16float(_e5776.y);
                        let _e5793 = unpack2x16float(_e5776.z);
                        let _e5795 = unpack2x16float(_e5776.w);
                        let _e5797 = unpack2x16float(_e5780.x);
                        let _e5799 = unpack2x16float(_e5780.y);
                        let _e5801 = unpack2x16float(_e5780.z);
                        let _e5803 = unpack2x16float(_e5780.w);
                        let _e5805 = unpack2x16float(_e5784.x);
                        let _e5807 = unpack2x16float(_e5784.y);
                        let _e5809 = unpack2x16float(_e5784.z);
                        let _e5811 = unpack2x16float(_e5784.w);
                        let _e5813 = unpack2x16float(_e5787.x);
                        let _e5869 = ((((((((((vec3<f32>(_e5789.x, _e5789.y, _e5791.x) * 0.282095f) + (vec3<f32>(_e5791.y, _e5793.x, _e5793.y) * _e5712)) + (vec3<f32>(_e5795.x, _e5795.y, _e5797.x) * _e5713)) + (vec3<f32>(_e5797.y, _e5799.x, _e5799.y) * _e5714)) + (vec3<f32>(_e5801.x, _e5801.y, _e5803.x) * _e5716)) + (vec3<f32>(_e5803.y, _e5805.x, _e5805.y) * _e5718)) + (vec3<f32>(_e5807.x, _e5807.y, _e5809.x) * _e5722)) + (vec3<f32>(_e5809.y, _e5811.x, _e5811.y) * _e5723)) + (vec3<f32>(_e5813.x, _e5813.y, unpack2x16float(_e5787.y).x) * _e5727)) * _e5773);
                        let _e5875 = min((_e5709 + vec3<i32>(1i, 0i, 0i)), _e5728);
                        let _e5884 = (_e5679 + ((_e5875.x + (_e5705.x * (_e5875.y + (_e5705.y * _e5875.z)))) * 4i));
                        let _e5891 = ((((((vec3<f32>(_e5875) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5668) * _e5642) * 2f) - _e5642) - _e5641);
                        let _e5897 = (dot((_e5891 * inverseSqrt(max(dot(_e5891, _e5891), 0.0000000001f))), _e5683) + 1f);
                        let _e5899 = (_e5711.x * _e5741.y);
                        let _e5905 = (_e5884 + 3i);
                        let _e5909 = global_5.member[_e5905][1u];
                        let _e5914 = (((_e5899 * _e5741.z) * ((0.25f * (_e5897 * _e5897)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e5909).y > 0.5f)));
                        let _e5917 = global_5.member[_e5884];
                        let _e5921 = global_5.member[(_e5884 + 1i)];
                        let _e5925 = global_5.member[(_e5884 + 2i)];
                        let _e5928 = global_5.member[_e5905];
                        let _e5930 = unpack2x16float(_e5917.x);
                        let _e5932 = unpack2x16float(_e5917.y);
                        let _e5934 = unpack2x16float(_e5917.z);
                        let _e5936 = unpack2x16float(_e5917.w);
                        let _e5938 = unpack2x16float(_e5921.x);
                        let _e5940 = unpack2x16float(_e5921.y);
                        let _e5942 = unpack2x16float(_e5921.z);
                        let _e5944 = unpack2x16float(_e5921.w);
                        let _e5946 = unpack2x16float(_e5925.x);
                        let _e5948 = unpack2x16float(_e5925.y);
                        let _e5950 = unpack2x16float(_e5925.z);
                        let _e5952 = unpack2x16float(_e5925.w);
                        let _e5954 = unpack2x16float(_e5928.x);
                        let _e6010 = ((((((((((vec3<f32>(_e5930.x, _e5930.y, _e5932.x) * 0.282095f) + (vec3<f32>(_e5932.y, _e5934.x, _e5934.y) * _e5712)) + (vec3<f32>(_e5936.x, _e5936.y, _e5938.x) * _e5713)) + (vec3<f32>(_e5938.y, _e5940.x, _e5940.y) * _e5714)) + (vec3<f32>(_e5942.x, _e5942.y, _e5944.x) * _e5716)) + (vec3<f32>(_e5944.y, _e5946.x, _e5946.y) * _e5718)) + (vec3<f32>(_e5948.x, _e5948.y, _e5950.x) * _e5722)) + (vec3<f32>(_e5950.y, _e5952.x, _e5952.y) * _e5723)) + (vec3<f32>(_e5954.x, _e5954.y, unpack2x16float(_e5928.y).x) * _e5727)) * _e5914);
                        let _e6017 = min((_e5709 + vec3<i32>(0i, 1i, 0i)), _e5728);
                        let _e6026 = (_e5679 + ((_e6017.x + (_e5705.x * (_e6017.y + (_e5705.y * _e6017.z)))) * 4i));
                        let _e6033 = ((((((vec3<f32>(_e6017) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5668) * _e5642) * 2f) - _e5642) - _e5641);
                        let _e6039 = (dot((_e6033 * inverseSqrt(max(dot(_e6033, _e6033), 0.0000000001f))), _e5683) + 1f);
                        let _e6041 = (_e5741.x * _e5711.y);
                        let _e6047 = (_e6026 + 3i);
                        let _e6051 = global_5.member[_e6047][1u];
                        let _e6056 = (((_e6041 * _e5741.z) * ((0.25f * (_e6039 * _e6039)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6051).y > 0.5f)));
                        let _e6059 = global_5.member[_e6026];
                        let _e6063 = global_5.member[(_e6026 + 1i)];
                        let _e6067 = global_5.member[(_e6026 + 2i)];
                        let _e6070 = global_5.member[_e6047];
                        let _e6072 = unpack2x16float(_e6059.x);
                        let _e6074 = unpack2x16float(_e6059.y);
                        let _e6076 = unpack2x16float(_e6059.z);
                        let _e6078 = unpack2x16float(_e6059.w);
                        let _e6080 = unpack2x16float(_e6063.x);
                        let _e6082 = unpack2x16float(_e6063.y);
                        let _e6084 = unpack2x16float(_e6063.z);
                        let _e6086 = unpack2x16float(_e6063.w);
                        let _e6088 = unpack2x16float(_e6067.x);
                        let _e6090 = unpack2x16float(_e6067.y);
                        let _e6092 = unpack2x16float(_e6067.z);
                        let _e6094 = unpack2x16float(_e6067.w);
                        let _e6096 = unpack2x16float(_e6070.x);
                        let _e6152 = ((((((((((vec3<f32>(_e6072.x, _e6072.y, _e6074.x) * 0.282095f) + (vec3<f32>(_e6074.y, _e6076.x, _e6076.y) * _e5712)) + (vec3<f32>(_e6078.x, _e6078.y, _e6080.x) * _e5713)) + (vec3<f32>(_e6080.y, _e6082.x, _e6082.y) * _e5714)) + (vec3<f32>(_e6084.x, _e6084.y, _e6086.x) * _e5716)) + (vec3<f32>(_e6086.y, _e6088.x, _e6088.y) * _e5718)) + (vec3<f32>(_e6090.x, _e6090.y, _e6092.x) * _e5722)) + (vec3<f32>(_e6092.y, _e6094.x, _e6094.y) * _e5723)) + (vec3<f32>(_e6096.x, _e6096.y, unpack2x16float(_e6070.y).x) * _e5727)) * _e6056);
                        let _e6159 = min((_e5709 + vec3<i32>(1i, 1i, 0i)), _e5728);
                        let _e6168 = (_e5679 + ((_e6159.x + (_e5705.x * (_e6159.y + (_e5705.y * _e6159.z)))) * 4i));
                        let _e6175 = ((((((vec3<f32>(_e6159) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5668) * _e5642) * 2f) - _e5642) - _e5641);
                        let _e6181 = (dot((_e6175 * inverseSqrt(max(dot(_e6175, _e6175), 0.0000000001f))), _e5683) + 1f);
                        let _e6182 = (_e5711.x * _e5711.y);
                        let _e6188 = (_e6168 + 3i);
                        let _e6192 = global_5.member[_e6188][1u];
                        let _e6197 = (((_e6182 * _e5741.z) * ((0.25f * (_e6181 * _e6181)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6192).y > 0.5f)));
                        let _e6200 = global_5.member[_e6168];
                        let _e6204 = global_5.member[(_e6168 + 1i)];
                        let _e6208 = global_5.member[(_e6168 + 2i)];
                        let _e6211 = global_5.member[_e6188];
                        let _e6213 = unpack2x16float(_e6200.x);
                        let _e6215 = unpack2x16float(_e6200.y);
                        let _e6217 = unpack2x16float(_e6200.z);
                        let _e6219 = unpack2x16float(_e6200.w);
                        let _e6221 = unpack2x16float(_e6204.x);
                        let _e6223 = unpack2x16float(_e6204.y);
                        let _e6225 = unpack2x16float(_e6204.z);
                        let _e6227 = unpack2x16float(_e6204.w);
                        let _e6229 = unpack2x16float(_e6208.x);
                        let _e6231 = unpack2x16float(_e6208.y);
                        let _e6233 = unpack2x16float(_e6208.z);
                        let _e6235 = unpack2x16float(_e6208.w);
                        let _e6237 = unpack2x16float(_e6211.x);
                        let _e6293 = ((((((((((vec3<f32>(_e6213.x, _e6213.y, _e6215.x) * 0.282095f) + (vec3<f32>(_e6215.y, _e6217.x, _e6217.y) * _e5712)) + (vec3<f32>(_e6219.x, _e6219.y, _e6221.x) * _e5713)) + (vec3<f32>(_e6221.y, _e6223.x, _e6223.y) * _e5714)) + (vec3<f32>(_e6225.x, _e6225.y, _e6227.x) * _e5716)) + (vec3<f32>(_e6227.y, _e6229.x, _e6229.y) * _e5718)) + (vec3<f32>(_e6231.x, _e6231.y, _e6233.x) * _e5722)) + (vec3<f32>(_e6233.y, _e6235.x, _e6235.y) * _e5723)) + (vec3<f32>(_e6237.x, _e6237.y, unpack2x16float(_e6211.y).x) * _e5727)) * _e6197);
                        let _e6300 = min((_e5709 + vec3<i32>(0i, 0i, 1i)), _e5728);
                        let _e6309 = (_e5679 + ((_e6300.x + (_e5705.x * (_e6300.y + (_e5705.y * _e6300.z)))) * 4i));
                        let _e6316 = ((((((vec3<f32>(_e6300) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5668) * _e5642) * 2f) - _e5642) - _e5641);
                        let _e6322 = (dot((_e6316 * inverseSqrt(max(dot(_e6316, _e6316), 0.0000000001f))), _e5683) + 1f);
                        let _e6329 = (_e6309 + 3i);
                        let _e6333 = global_5.member[_e6329][1u];
                        let _e6338 = (((_e5757 * _e5711.z) * ((0.25f * (_e6322 * _e6322)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6333).y > 0.5f)));
                        let _e6341 = global_5.member[_e6309];
                        let _e6345 = global_5.member[(_e6309 + 1i)];
                        let _e6349 = global_5.member[(_e6309 + 2i)];
                        let _e6352 = global_5.member[_e6329];
                        let _e6354 = unpack2x16float(_e6341.x);
                        let _e6356 = unpack2x16float(_e6341.y);
                        let _e6358 = unpack2x16float(_e6341.z);
                        let _e6360 = unpack2x16float(_e6341.w);
                        let _e6362 = unpack2x16float(_e6345.x);
                        let _e6364 = unpack2x16float(_e6345.y);
                        let _e6366 = unpack2x16float(_e6345.z);
                        let _e6368 = unpack2x16float(_e6345.w);
                        let _e6370 = unpack2x16float(_e6349.x);
                        let _e6372 = unpack2x16float(_e6349.y);
                        let _e6374 = unpack2x16float(_e6349.z);
                        let _e6376 = unpack2x16float(_e6349.w);
                        let _e6378 = unpack2x16float(_e6352.x);
                        let _e6434 = ((((((((((vec3<f32>(_e6354.x, _e6354.y, _e6356.x) * 0.282095f) + (vec3<f32>(_e6356.y, _e6358.x, _e6358.y) * _e5712)) + (vec3<f32>(_e6360.x, _e6360.y, _e6362.x) * _e5713)) + (vec3<f32>(_e6362.y, _e6364.x, _e6364.y) * _e5714)) + (vec3<f32>(_e6366.x, _e6366.y, _e6368.x) * _e5716)) + (vec3<f32>(_e6368.y, _e6370.x, _e6370.y) * _e5718)) + (vec3<f32>(_e6372.x, _e6372.y, _e6374.x) * _e5722)) + (vec3<f32>(_e6374.y, _e6376.x, _e6376.y) * _e5723)) + (vec3<f32>(_e6378.x, _e6378.y, unpack2x16float(_e6352.y).x) * _e5727)) * _e6338);
                        let _e6441 = min((_e5709 + vec3<i32>(1i, 0i, 1i)), _e5728);
                        let _e6450 = (_e5679 + ((_e6441.x + (_e5705.x * (_e6441.y + (_e5705.y * _e6441.z)))) * 4i));
                        let _e6457 = ((((((vec3<f32>(_e6441) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5668) * _e5642) * 2f) - _e5642) - _e5641);
                        let _e6463 = (dot((_e6457 * inverseSqrt(max(dot(_e6457, _e6457), 0.0000000001f))), _e5683) + 1f);
                        let _e6469 = (_e6450 + 3i);
                        let _e6473 = global_5.member[_e6469][1u];
                        let _e6478 = (((_e5899 * _e5711.z) * ((0.25f * (_e6463 * _e6463)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6473).y > 0.5f)));
                        let _e6481 = global_5.member[_e6450];
                        let _e6485 = global_5.member[(_e6450 + 1i)];
                        let _e6489 = global_5.member[(_e6450 + 2i)];
                        let _e6492 = global_5.member[_e6469];
                        let _e6494 = unpack2x16float(_e6481.x);
                        let _e6496 = unpack2x16float(_e6481.y);
                        let _e6498 = unpack2x16float(_e6481.z);
                        let _e6500 = unpack2x16float(_e6481.w);
                        let _e6502 = unpack2x16float(_e6485.x);
                        let _e6504 = unpack2x16float(_e6485.y);
                        let _e6506 = unpack2x16float(_e6485.z);
                        let _e6508 = unpack2x16float(_e6485.w);
                        let _e6510 = unpack2x16float(_e6489.x);
                        let _e6512 = unpack2x16float(_e6489.y);
                        let _e6514 = unpack2x16float(_e6489.z);
                        let _e6516 = unpack2x16float(_e6489.w);
                        let _e6518 = unpack2x16float(_e6492.x);
                        let _e6574 = ((((((((((vec3<f32>(_e6494.x, _e6494.y, _e6496.x) * 0.282095f) + (vec3<f32>(_e6496.y, _e6498.x, _e6498.y) * _e5712)) + (vec3<f32>(_e6500.x, _e6500.y, _e6502.x) * _e5713)) + (vec3<f32>(_e6502.y, _e6504.x, _e6504.y) * _e5714)) + (vec3<f32>(_e6506.x, _e6506.y, _e6508.x) * _e5716)) + (vec3<f32>(_e6508.y, _e6510.x, _e6510.y) * _e5718)) + (vec3<f32>(_e6512.x, _e6512.y, _e6514.x) * _e5722)) + (vec3<f32>(_e6514.y, _e6516.x, _e6516.y) * _e5723)) + (vec3<f32>(_e6518.x, _e6518.y, unpack2x16float(_e6492.y).x) * _e5727)) * _e6478);
                        let _e6581 = min((_e5709 + vec3<i32>(0i, 1i, 1i)), _e5728);
                        let _e6590 = (_e5679 + ((_e6581.x + (_e5705.x * (_e6581.y + (_e5705.y * _e6581.z)))) * 4i));
                        let _e6597 = ((((((vec3<f32>(_e6581) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5668) * _e5642) * 2f) - _e5642) - _e5641);
                        let _e6603 = (dot((_e6597 * inverseSqrt(max(dot(_e6597, _e6597), 0.0000000001f))), _e5683) + 1f);
                        let _e6609 = (_e6590 + 3i);
                        let _e6613 = global_5.member[_e6609][1u];
                        let _e6618 = (((_e6041 * _e5711.z) * ((0.25f * (_e6603 * _e6603)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6613).y > 0.5f)));
                        let _e6621 = global_5.member[_e6590];
                        let _e6625 = global_5.member[(_e6590 + 1i)];
                        let _e6629 = global_5.member[(_e6590 + 2i)];
                        let _e6632 = global_5.member[_e6609];
                        let _e6634 = unpack2x16float(_e6621.x);
                        let _e6636 = unpack2x16float(_e6621.y);
                        let _e6638 = unpack2x16float(_e6621.z);
                        let _e6640 = unpack2x16float(_e6621.w);
                        let _e6642 = unpack2x16float(_e6625.x);
                        let _e6644 = unpack2x16float(_e6625.y);
                        let _e6646 = unpack2x16float(_e6625.z);
                        let _e6648 = unpack2x16float(_e6625.w);
                        let _e6650 = unpack2x16float(_e6629.x);
                        let _e6652 = unpack2x16float(_e6629.y);
                        let _e6654 = unpack2x16float(_e6629.z);
                        let _e6656 = unpack2x16float(_e6629.w);
                        let _e6658 = unpack2x16float(_e6632.x);
                        let _e6714 = ((((((((((vec3<f32>(_e6634.x, _e6634.y, _e6636.x) * 0.282095f) + (vec3<f32>(_e6636.y, _e6638.x, _e6638.y) * _e5712)) + (vec3<f32>(_e6640.x, _e6640.y, _e6642.x) * _e5713)) + (vec3<f32>(_e6642.y, _e6644.x, _e6644.y) * _e5714)) + (vec3<f32>(_e6646.x, _e6646.y, _e6648.x) * _e5716)) + (vec3<f32>(_e6648.y, _e6650.x, _e6650.y) * _e5718)) + (vec3<f32>(_e6652.x, _e6652.y, _e6654.x) * _e5722)) + (vec3<f32>(_e6654.y, _e6656.x, _e6656.y) * _e5723)) + (vec3<f32>(_e6658.x, _e6658.y, unpack2x16float(_e6632.y).x) * _e5727)) * _e6618);
                        let _e6721 = min((_e5709 + vec3<i32>(1i, 1i, 1i)), _e5728);
                        let _e6730 = (_e5679 + ((_e6721.x + (_e5705.x * (_e6721.y + (_e5705.y * _e6721.z)))) * 4i));
                        let _e6737 = ((((((vec3<f32>(_e6721) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e5668) * _e5642) * 2f) - _e5642) - _e5641);
                        let _e6743 = (dot((_e6737 * inverseSqrt(max(dot(_e6737, _e6737), 0.0000000001f))), _e5683) + 1f);
                        let _e6749 = (_e6730 + 3i);
                        let _e6753 = global_5.member[_e6749][1u];
                        let _e6758 = (((_e6182 * _e5711.z) * ((0.25f * (_e6743 * _e6743)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6753).y > 0.5f)));
                        let _e6761 = global_5.member[_e6730];
                        let _e6765 = global_5.member[(_e6730 + 1i)];
                        let _e6769 = global_5.member[(_e6730 + 2i)];
                        let _e6772 = global_5.member[_e6749];
                        let _e6774 = unpack2x16float(_e6761.x);
                        let _e6776 = unpack2x16float(_e6761.y);
                        let _e6778 = unpack2x16float(_e6761.z);
                        let _e6780 = unpack2x16float(_e6761.w);
                        let _e6782 = unpack2x16float(_e6765.x);
                        let _e6784 = unpack2x16float(_e6765.y);
                        let _e6786 = unpack2x16float(_e6765.z);
                        let _e6788 = unpack2x16float(_e6765.w);
                        let _e6790 = unpack2x16float(_e6769.x);
                        let _e6792 = unpack2x16float(_e6769.y);
                        let _e6794 = unpack2x16float(_e6769.z);
                        let _e6796 = unpack2x16float(_e6769.w);
                        let _e6798 = unpack2x16float(_e6772.x);
                        let _e6854 = ((((((((((vec3<f32>(_e6774.x, _e6774.y, _e6776.x) * 0.282095f) + (vec3<f32>(_e6776.y, _e6778.x, _e6778.y) * _e5712)) + (vec3<f32>(_e6780.x, _e6780.y, _e6782.x) * _e5713)) + (vec3<f32>(_e6782.y, _e6784.x, _e6784.y) * _e5714)) + (vec3<f32>(_e6786.x, _e6786.y, _e6788.x) * _e5716)) + (vec3<f32>(_e6788.y, _e6790.x, _e6790.y) * _e5718)) + (vec3<f32>(_e6792.x, _e6792.y, _e6794.x) * _e5722)) + (vec3<f32>(_e6794.y, _e6796.x, _e6796.y) * _e5723)) + (vec3<f32>(_e6798.x, _e6798.y, unpack2x16float(_e6772.y).x) * _e5727)) * _e6758);
                        let _e6859 = (((((((vec4<f32>(_e5869.x, _e5869.y, _e5869.z, _e5773) + vec4<f32>(_e6010.x, _e6010.y, _e6010.z, _e5914)) + vec4<f32>(_e6152.x, _e6152.y, _e6152.z, _e6056)) + vec4<f32>(_e6293.x, _e6293.y, _e6293.z, _e6197)) + vec4<f32>(_e6434.x, _e6434.y, _e6434.z, _e6338)) + vec4<f32>(_e6574.x, _e6574.y, _e6574.z, _e6478)) + vec4<f32>(_e6714.x, _e6714.y, _e6714.z, _e6618)) + vec4<f32>(_e6854.x, _e6854.y, _e6854.z, _e6758));
                        phi_29252_ = _e5604;
                        if (_e6859.w > 0.00001f) {
                            phi_29252_ = mix(_e5604, ((max(_e6859.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e6859.w)) * _e5673.z), vec3(_e5661));
                        }
                        let _e6871 = phi_29252_;
                        phi_29251_ = _e6871;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6873 = phi_29251_;
                        phi_28195_ = _e6873;
                        phi_28194_ = (_e5606 + 1i);
                    }
                }
                let _e10015 = local_91;
                phi_28196_ = _e10015;
            } else {
                phi_28196_ = _e5455;
            }
            let _e6876 = phi_28196_;
            phi_28424_ = _e5579;
            if (_e5594 > 0.5f) {
                if _e5222 {
                    let _e6879 = reflect(-(_e2025), _e5149);
                    let _e6881 = global.member_29;
                    let _e6900 = vec2<f32>(((atan2(((_e6881.z * _e6879.x) - (_e6881.w * _e6879.z)), -(((_e6881.w * _e6879.x) + (_e6881.z * _e6879.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6879.y, -1f, 1f)) * 0.31830987f));
                    let _e6901 = (_e5122 * 5f);
                    let _e6903 = min(i32(_e6901), 4i);
                    local_9 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6905 = local_9[_e6903];
                    let _e6909 = ((_e6900 * vec2<f32>(_e6905.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6910 = floor(_e6909);
                    let _e6911 = (_e6909 - _e6910);
                    let _e6913 = i32(_e6910.x);
                    let _e6915 = i32(_e6910.y);
                    phi_28219_ = _e6913;
                    if (_e6913 < 0i) {
                        phi_28219_ = (_e6913 + _e6905.z);
                    }
                    let _e6920 = phi_28219_;
                    phi_28220_ = _e6920;
                    if (_e6920 >= _e6905.z) {
                        phi_28220_ = (_e6920 - _e6905.z);
                    }
                    let _e6925 = phi_28220_;
                    let _e6926 = (_e6925 + 1i);
                    let _e6928 = select(_e6926, 0i, (_e6926 == _e6905.z));
                    let _e6932 = min((_e6915 + 1i), (_e6905.w - 1i));
                    let _e6933 = max(_e6915, 0i);
                    let _e6934 = _e6905.xy;
                    let _e6937 = textureLoad(global_10, (_e6934 + vec2<i32>(_e6925, _e6933)), 0i);
                    let _e6941 = textureLoad(global_10, (_e6934 + vec2<i32>(_e6928, _e6933)), 0i);
                    let _e6945 = textureLoad(global_10, (_e6934 + vec2<i32>(_e6925, _e6932)), 0i);
                    let _e6949 = textureLoad(global_10, (_e6934 + vec2<i32>(_e6928, _e6932)), 0i);
                    let _e6952 = vec3(_e6911.x);
                    local_10 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                    let _e6960 = local_10[(_e6903 + 1i)];
                    let _e6964 = ((_e6900 * vec2<f32>(_e6960.zw)) - vec2<f32>(0.5f, 0.5f));
                    let _e6965 = floor(_e6964);
                    let _e6966 = (_e6964 - _e6965);
                    let _e6968 = i32(_e6965.x);
                    let _e6970 = i32(_e6965.y);
                    phi_28226_ = _e6968;
                    if (_e6968 < 0i) {
                        phi_28226_ = (_e6968 + _e6960.z);
                    }
                    let _e6975 = phi_28226_;
                    phi_28227_ = _e6975;
                    if (_e6975 >= _e6960.z) {
                        phi_28227_ = (_e6975 - _e6960.z);
                    }
                    let _e6980 = phi_28227_;
                    let _e6981 = (_e6980 + 1i);
                    let _e6983 = select(_e6981, 0i, (_e6981 == _e6960.z));
                    let _e6987 = min((_e6970 + 1i), (_e6960.w - 1i));
                    let _e6988 = max(_e6970, 0i);
                    let _e6989 = _e6960.xy;
                    let _e6992 = textureLoad(global_10, (_e6989 + vec2<i32>(_e6980, _e6988)), 0i);
                    let _e6996 = textureLoad(global_10, (_e6989 + vec2<i32>(_e6983, _e6988)), 0i);
                    let _e7000 = textureLoad(global_10, (_e6989 + vec2<i32>(_e6980, _e6987)), 0i);
                    let _e7004 = textureLoad(global_10, (_e6989 + vec2<i32>(_e6983, _e6987)), 0i);
                    let _e7007 = vec3(_e6966.x);
                    let _e7019 = global.member_29[1u];
                    phi_28233_ = (mix(mix(mix(_e6937.xyz, _e6941.xyz, _e6952), mix(_e6945.xyz, _e6949.xyz, _e6952), vec3(_e6911.y)), mix(mix(_e6992.xyz, _e6996.xyz, _e7007), mix(_e7000.xyz, _e7004.xyz, _e7007), vec3(_e6966.y)), vec3((_e6901 - f32(_e6903)))) * _e7019);
                } else {
                    let _e7024 = global.member_9;
                    let _e7027 = global.member_8;
                    let _e7036 = global.member_8[3u];
                    phi_28233_ = mix((mix(_e7024.xyz, _e7027.xyz, vec3(((reflect(-(_e2025), _e5149).y * 0.5f) + 0.5f))) * _e7036), _e5455, vec3(_e5122));
                }
                let _e7041 = phi_28233_;
                let _e7043 = reflect(-(_e2025), _e5149);
                phi_28315_ = vec3<f32>(0f, 0f, 0f);
                phi_28249_ = 0f;
                phi_28248_ = 0i;
                loop {
                    let _e7046 = phi_28315_;
                    let _e7048 = phi_28249_;
                    let _e7050 = phi_28248_;
                    local_69 = _e7048;
                    local_70 = _e7046;
                    if (_e7050 < i32(_e5594)) {
                        if (_e7048 > 0.999f) {
                            break;
                        }
                        let _e7053 = (_e7050 * 8i);
                        let _e7056 = global_5.member[_e7053];
                        let _e7057 = bitcast<vec4<f32>>(_e7056);
                        let _e7061 = global_5.member[(_e7053 + 1i)];
                        let _e7062 = bitcast<vec4<f32>>(_e7061);
                        let _e7066 = global_5.member[(_e7053 + 2i)];
                        let _e7067 = bitcast<vec4<f32>>(_e7066);
                        let _e7068 = _e7057.xyz;
                        let _e7072 = _e7062.xyz;
                        let _e7076 = _e7067.xyz;
                        let _e7080 = vec3<f32>((dot(_e7068, _e2023) + _e7057.w), (dot(_e7072, _e2023) + _e7062.w), (dot(_e7076, _e2023) + _e7067.w));
                        let _e7084 = global_5.member[(_e7053 + 3i)];
                        let _e7085 = bitcast<vec4<f32>>(_e7084);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7090 = (_e7085.xyz - abs(_e7080));
                                let _e7095 = min(_e7090.x, min(_e7090.y, _e7090.z));
                                if (_e7095 <= 0f) {
                                    phi_28250_ = 0f;
                                    break;
                                }
                                if (_e7085.w <= 0f) {
                                    phi_28250_ = 1f;
                                    break;
                                }
                                let _e7099 = min((_e7095 / _e7085.w), 1f);
                                phi_28250_ = ((_e7099 * _e7099) * (3f - (2f * _e7099)));
                                break;
                            }
                        }
                        let _e7105 = phi_28250_;
                        if (_e7105 <= 0f) {
                            phi_29266_ = _e7046;
                            phi_29265_ = _e7048;
                            continue;
                        }
                        let _e7110 = global_5.member[(_e7053 + 4i)];
                        let _e7111 = bitcast<vec4<f32>>(_e7110);
                        let _e7115 = global_5.member[(_e7053 + 5i)];
                        let _e7116 = bitcast<vec4<f32>>(_e7115);
                        let _e7120 = vec3<f32>(dot(_e7068, _e7043), dot(_e7072, _e7043), dot(_e7076, _e7043));
                        if (_e7111.w > 0.5f) {
                            let _e7123 = _e7111.xyz;
                            let _e7125 = -(_e7123);
                            let _e7126 = clamp(_e7080, _e7125, _e7123);
                            let _e7130 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7120));
                            let _e7134 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7125, _e7123, step(vec3<f32>(0f, 0f, 0f), _e7120)) - _e7126) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7120, _e7130)), _e7130);
                            let _e7143 = ((_e7126 + (_e7120 * max(min(_e7134.x, min(_e7134.y, _e7134.z)), 0f))) - _e7116.xyz);
                            if (dot(_e7143, _e7143) > 0.000000000001f) {
                                phi_28251_ = normalize(_e7143);
                            } else {
                                phi_28251_ = _e7120;
                            }
                            let _e7148 = phi_28251_;
                            phi_28252_ = _e7148;
                        } else {
                            phi_28252_ = _e7120;
                        }
                        let _e7150 = phi_28252_;
                        let _e7155 = global_5.member[(_e7053 + 6i)][0u];
                        let _e7156 = bitcast<i32>(_e7155);
                        let _e7167 = vec2<f32>(((atan2(_e7150.x, -(_e7150.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7150.y, -1f, 1f)) * 0.31830987f));
                        let _e7168 = (_e5122 * 5f);
                        let _e7170 = min(i32(_e7168), 4i);
                        local_8 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7172 = local_8[_e7170];
                        let _e7174 = (_e7156 + _e7172.x);
                        let _e7178 = ((_e7167 * vec2<f32>(_e7172.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7179 = floor(_e7178);
                        let _e7180 = (_e7178 - _e7179);
                        let _e7182 = i32(_e7179.x);
                        let _e7184 = i32(_e7179.y);
                        phi_28253_ = _e7182;
                        if (_e7182 < 0i) {
                            phi_28253_ = (_e7182 + _e7172.y);
                        }
                        let _e7189 = phi_28253_;
                        phi_28254_ = _e7189;
                        if (_e7189 >= _e7172.y) {
                            phi_28254_ = (_e7189 - _e7172.y);
                        }
                        let _e7194 = phi_28254_;
                        let _e7195 = (_e7194 + 1i);
                        let _e7197 = select(_e7195, 0i, (_e7195 == _e7172.y));
                        let _e7204 = (_e7174 + (max(_e7184, 0i) * _e7172.y));
                        let _e7205 = (_e7204 + _e7194);
                        let _e7210 = global_5.member[(_e7205 >> bitcast<u32>(1i))];
                        if ((_e7205 & 1i) == 0i) {
                            phi_28260_ = _e7210.xy;
                        } else {
                            phi_28260_ = _e7210.zw;
                        }
                        let _e7216 = phi_28260_;
                        let _e7218 = unpack2x16float(_e7216.x);
                        let _e7225 = (_e7204 + _e7197);
                        let _e7230 = global_5.member[(_e7225 >> bitcast<u32>(1i))];
                        if ((_e7225 & 1i) == 0i) {
                            phi_28262_ = _e7230.xy;
                        } else {
                            phi_28262_ = _e7230.zw;
                        }
                        let _e7236 = phi_28262_;
                        let _e7238 = unpack2x16float(_e7236.x);
                        let _e7246 = (_e7174 + (min((_e7184 + 1i), (_e7172.z - 1i)) * _e7172.y));
                        let _e7247 = (_e7246 + _e7194);
                        let _e7252 = global_5.member[(_e7247 >> bitcast<u32>(1i))];
                        if ((_e7247 & 1i) == 0i) {
                            phi_28265_ = _e7252.xy;
                        } else {
                            phi_28265_ = _e7252.zw;
                        }
                        let _e7258 = phi_28265_;
                        let _e7260 = unpack2x16float(_e7258.x);
                        let _e7267 = (_e7246 + _e7197);
                        let _e7272 = global_5.member[(_e7267 >> bitcast<u32>(1i))];
                        if ((_e7267 & 1i) == 0i) {
                            phi_28266_ = _e7272.xy;
                        } else {
                            phi_28266_ = _e7272.zw;
                        }
                        let _e7278 = phi_28266_;
                        let _e7280 = unpack2x16float(_e7278.x);
                        let _e7288 = vec3(_e7180.x);
                        local_7 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e7296 = local_7[(_e7170 + 1i)];
                        let _e7298 = (_e7156 + _e7296.x);
                        let _e7302 = ((_e7167 * vec2<f32>(_e7296.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e7303 = floor(_e7302);
                        let _e7304 = (_e7302 - _e7303);
                        let _e7306 = i32(_e7303.x);
                        let _e7308 = i32(_e7303.y);
                        phi_28267_ = _e7306;
                        if (_e7306 < 0i) {
                            phi_28267_ = (_e7306 + _e7296.y);
                        }
                        let _e7313 = phi_28267_;
                        phi_28268_ = _e7313;
                        if (_e7313 >= _e7296.y) {
                            phi_28268_ = (_e7313 - _e7296.y);
                        }
                        let _e7318 = phi_28268_;
                        let _e7319 = (_e7318 + 1i);
                        let _e7321 = select(_e7319, 0i, (_e7319 == _e7296.y));
                        let _e7328 = (_e7298 + (max(_e7308, 0i) * _e7296.y));
                        let _e7329 = (_e7328 + _e7318);
                        let _e7334 = global_5.member[(_e7329 >> bitcast<u32>(1i))];
                        if ((_e7329 & 1i) == 0i) {
                            phi_28274_ = _e7334.xy;
                        } else {
                            phi_28274_ = _e7334.zw;
                        }
                        let _e7340 = phi_28274_;
                        let _e7342 = unpack2x16float(_e7340.x);
                        let _e7349 = (_e7328 + _e7321);
                        let _e7354 = global_5.member[(_e7349 >> bitcast<u32>(1i))];
                        if ((_e7349 & 1i) == 0i) {
                            phi_28276_ = _e7354.xy;
                        } else {
                            phi_28276_ = _e7354.zw;
                        }
                        let _e7360 = phi_28276_;
                        let _e7362 = unpack2x16float(_e7360.x);
                        let _e7370 = (_e7298 + (min((_e7308 + 1i), (_e7296.z - 1i)) * _e7296.y));
                        let _e7371 = (_e7370 + _e7318);
                        let _e7376 = global_5.member[(_e7371 >> bitcast<u32>(1i))];
                        if ((_e7371 & 1i) == 0i) {
                            phi_28279_ = _e7376.xy;
                        } else {
                            phi_28279_ = _e7376.zw;
                        }
                        let _e7382 = phi_28279_;
                        let _e7384 = unpack2x16float(_e7382.x);
                        let _e7391 = (_e7370 + _e7321);
                        let _e7396 = global_5.member[(_e7391 >> bitcast<u32>(1i))];
                        if ((_e7391 & 1i) == 0i) {
                            phi_28280_ = _e7396.xy;
                        } else {
                            phi_28280_ = _e7396.zw;
                        }
                        let _e7402 = phi_28280_;
                        let _e7404 = unpack2x16float(_e7402.x);
                        let _e7412 = vec3(_e7304.x);
                        let _e7425 = (_e7105 * (1f - _e7048));
                        phi_29266_ = (_e7046 + ((mix(mix(mix(vec3<f32>(_e7218.x, _e7218.y, unpack2x16float(_e7216.y).x), vec3<f32>(_e7238.x, _e7238.y, unpack2x16float(_e7236.y).x), _e7288), mix(vec3<f32>(_e7260.x, _e7260.y, unpack2x16float(_e7258.y).x), vec3<f32>(_e7280.x, _e7280.y, unpack2x16float(_e7278.y).x), _e7288), vec3(_e7180.y)), mix(mix(vec3<f32>(_e7342.x, _e7342.y, unpack2x16float(_e7340.y).x), vec3<f32>(_e7362.x, _e7362.y, unpack2x16float(_e7360.y).x), _e7412), mix(vec3<f32>(_e7384.x, _e7384.y, unpack2x16float(_e7382.y).x), vec3<f32>(_e7404.x, _e7404.y, unpack2x16float(_e7402.y).x), _e7412), vec3(_e7304.y)), vec3((_e7168 - f32(_e7170)))) * _e7116.w) * _e7425));
                        phi_29265_ = (_e7048 + _e7425);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7430 = phi_29266_;
                        let _e7432 = phi_29265_;
                        phi_28315_ = _e7430;
                        phi_28249_ = _e7432;
                        phi_28248_ = (_e7050 + 1i);
                    }
                }
                let _e7435 = local_69;
                let _e7439 = local_70;
                let _e7440 = (_e7439 + (_e7041 * (1f - _e7435)));
                phi_6124_ = _e2818;
                if _e2818 {
                    let _e7443 = global.member_33[2u];
                    phi_6124_ = (_e7443 > 0.5f);
                }
                let _e7446 = phi_6124_;
                phi_28425_ = _e7440;
                if _e7446 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e7449 = global.member_31;
                            let _e7450 = _e7449.xyz;
                            let _e7453 = global.member_33[0u];
                            let _e7458 = global.member_31[3u];
                            let _e7467 = global.member_32[1u];
                            let _e7473 = global.member_32[0u];
                            let _e7476 = (((_e7473 * (1f - smoothstep((_e7453 * 0.5f), _e7453, abs((dot(_e7450, _e2023) - _e7458))))) * smoothstep(0.5f, 0.9f, dot(_e2030, _e7450))) * (1f - smoothstep((_e7467 * 0.5f), _e7467, _e5122)));
                            if (_e7476 <= 0f) {
                                phi_28391_ = _e7440;
                                break;
                            }
                            let _e7483 = global.member_32[3u];
                            let _e7485 = (_e2023 + ((_e2015 - (_e7450 * dot(_e2015, _e7450))) * _e7483));
                            let _e7487 = global.member_30;
                            let _e7492 = (_e7487 * vec4<f32>(_e7485.x, _e7485.y, _e7485.z, 1f));
                            let _e7504 = global.member_32[2u];
                            phi_28390_ = 0f;
                            phi_28389_ = vec3<f32>(0f, 0f, 0f);
                            phi_28388_ = 0i;
                            loop {
                                let _e7507 = phi_28390_;
                                let _e7509 = phi_28389_;
                                let _e7511 = phi_28388_;
                                local_71 = _e7509;
                                local_72 = _e7507;
                                if (_e7511 < 12i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e7513 = f32(_e7511);
                                    let _e7518 = (_e7513 * 2.3999631f);
                                    let _e7522 = global.member_33[1u];
                                    let _e7527 = ((((vec2<f32>(_e7492.x, -(_e7492.y)) / vec2(_e7492.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e7518) * _e7522), sin(_e7518)) * (sqrt(((_e7513 + 0.5f) * 0.083333336f)) * (_e7504 * _e5122))));
                                    let _e7529 = min(_e7527, (vec2<f32>(1f, 1f) - _e7527));
                                    let _e7533 = smoothstep(0f, 0.04f, min(_e7529.x, _e7529.y));
                                    let _e7535 = textureSampleLevel(global_26, global_11, clamp(_e7527, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                                    let _e7536 = _e7535.xyz;
                                    phi_28390_ = (_e7507 + (_e7535.w * _e7533));
                                    phi_28389_ = (_e7509 + ((_e7536 / (vec3<f32>(1f, 1f, 1f) - min(_e7536, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e7533));
                                    phi_28388_ = (_e7511 + 1i);
                                }
                            }
                            let _e7547 = local_71;
                            let _e7550 = local_72;
                            phi_28391_ = mix(_e7440, ((_e7547 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e7440 * (1f - (_e7550 * 0.083333336f)))), vec3(_e7476));
                            break;
                        }
                    }
                    let _e7558 = phi_28391_;
                    phi_28425_ = _e7558;
                }
                let _e7560 = phi_28425_;
                phi_28424_ = _e7560;
            }
            let _e7562 = phi_28424_;
            phi_28683_ = (_e5591 + (((_e5586 * (_e6876 - _e5455)) + (_e5584 * (_e7562 - _e5579))) * _e2904));
        }
        let _e7571 = phi_28683_;
        let _e7574 = global.member_13[3u];
        phi_28761_ = _e7571;
        if (_e7574 > 0.5f) {
            let _e7577 = global.member_11;
            let _e7582 = global.member_11[3u];
            let _e7584 = global_3;
            let _e7585 = _e7584.xy;
            let _e7587 = global.member_12;
            let _e7592 = global.member_13;
            let _e7595 = clamp(floor((_e7585 * _e7587.xy)), vec2<f32>(0f, 0f), (_e7592.xy - vec2<f32>(1f, 1f)));
            let _e7600 = global.member_12[2u];
            let _e7604 = global.member_12[3u];
            let _e7609 = global.member_13[2u];
            let _e7614 = global.member_13[1u];
            let _e7620 = global.member_13[0u];
            let _e7624 = u32(((((clamp(floor(((log2(max((dot(_e7577.xyz, _e2023) + _e7582), 0.000001f)) * _e7600) + _e7604)), 0f, (_e7609 - 1f)) * _e7614) + _e7595.y) * _e7620) + _e7595.x));
            let _e7631 = global_24.member[(_e7624 >> bitcast<u32>(2i))][(_e7624 & 3u)];
            let _e7632 = (_e7631 & 65535u);
            phi_28682_ = _e7571;
            phi_28526_ = _e7632;
            loop {
                let _e7636 = phi_28682_;
                let _e7638 = phi_28526_;
                local_95 = _e7636;
                if (_e7638 < (_e7632 + (_e7631 >> bitcast<u32>(16i)))) {
                    let _e7641 = (_e7638 / 3u);
                    let _e7648 = global_25.member[(_e7641 >> bitcast<u32>(2i))][(_e7641 & 3u)];
                    let _e7654 = ((_e7648 >> bitcast<u32>(((_e7638 - (_e7641 * 3u)) * 10u))) & 1023u);
                    let _e7657 = global_21.member[_e7654];
                    let _e7659 = (_e7657.xyz - _e2023);
                    let _e7660 = dot(_e7659, _e7659);
                    let _e7662 = (_e7660 * _e7657.w);
                    let _e7665 = clamp((1f - (_e7662 * _e7662)), 0f, 1f);
                    let _e7668 = (_e7659 * inverseSqrt(max(_e7660, 0.00000001f)));
                    let _e7671 = global_22.member[_e7654];
                    let _e7674 = global_23.member[_e7654];
                    let _e7682 = clamp(((dot(-(_e7668), _e7674.xyz) * _e7671.w) + _e7674.w), 0f, 1f);
                    let _e7689 = (_e7671.xyz * ((((_e7665 * _e7665) * _e7682) * _e7682) / max(_e7660, 0.0001f)));
                    phi_28680_ = _e7689;
                    if _e2033 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7693 = global.member_21[2u];
                                let _e7694 = u32(_e7693);
                                if (_e7654 < _e7694) {
                                    let _e7698 = global.member_26[_e7654];
                                    let _e7701 = global.member_15[_e7654];
                                    let _e7710 = (_e7698.z * max((_e7701 * vec4<f32>(_e2023.x, _e2023.y, _e2023.z, 1f)).w, 0f));
                                    let _e7713 = global.member_25[0u];
                                    let _e7719 = global.member_25[1u];
                                    let _e7722 = ((_e2023 + (_e2030 * (_e7710 * _e7713))) + (_e7668 * (_e7710 * _e7719)));
                                    let _e7727 = (_e7701 * vec4<f32>(_e7722.x, _e7722.y, _e7722.z, 1f));
                                    if (_e7727.w <= 0f) {
                                        phi_28563_ = 1f;
                                        break;
                                    }
                                    let _e7732 = (_e7727.xyz / vec3(_e7727.w));
                                    let _e7734 = (_e7732.x < 0f);
                                    phi_20474_ = _e7734;
                                    if !(_e7734) {
                                        phi_20474_ = (_e7732.x > 1f);
                                    }
                                    let _e7738 = phi_20474_;
                                    phi_20481_ = _e7738;
                                    if !(_e7738) {
                                        phi_20481_ = (_e7732.y < 0f);
                                    }
                                    let _e7743 = phi_20481_;
                                    phi_20488_ = _e7743;
                                    if !(_e7743) {
                                        phi_20488_ = (_e7732.y > 1f);
                                    }
                                    let _e7748 = phi_20488_;
                                    phi_20495_ = _e7748;
                                    if !(_e7748) {
                                        phi_20495_ = (_e7732.z > 1f);
                                    }
                                    let _e7753 = phi_20495_;
                                    if _e7753 {
                                        phi_28563_ = 1f;
                                        break;
                                    }
                                    let _e7756 = _e7698.xy;
                                    let _e7758 = global.member_23;
                                    let _e7759 = _e7758.zw;
                                    let _e7762 = global.member_25[3u];
                                    let _e7764 = (_e7756 + (_e7732.xy * _e7759));
                                    let _e7766 = global.member_22;
                                    let _e7767 = _e7766.xy;
                                    let _e7768 = (_e7767 * 0.5f);
                                    let _e7769 = (_e7756 + _e7768);
                                    let _e7771 = ((_e7756 + _e7759) - _e7768);
                                    let _e7776 = vec4<f32>(_e7769.x, _e7769.y, _e7771.x, _e7771.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e7780 = global.member_25[2u];
                                            let _e7781 = i32(_e7780);
                                            if (_e7781 > 0i) {
                                                let _e7786 = global.member_10[3u];
                                                let _e7794 = (fract((52.982918f * fract(dot((_e7585 + vec2((5.588238f * _e7786))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_28562_ = vec2<f32>(cos(_e7794), sin(_e7794));
                                                phi_28560_ = 0f;
                                                phi_28559_ = 0f;
                                                phi_28558_ = 0i;
                                                loop {
                                                    let _e7801 = phi_28562_;
                                                    let _e7803 = phi_28560_;
                                                    let _e7805 = phi_28559_;
                                                    let _e7807 = phi_28558_;
                                                    local_73 = _e7805;
                                                    local_74 = _e7803;
                                                    if (_e7807 < _e7781) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e7811 = ((f32(_e7807) + 0.5f) * (1f / f32(_e7781)));
                                                        let _e7815 = (1f - (0.5f * _e7811));
                                                        let _e7820 = clamp((_e7764 + ((_e7801 * sqrt(_e7811)) * (_e7767 * _e7762))), _e7776.xy, _e7776.zw);
                                                        let _e7825 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7820.x, _e7820.y, _e7732.z).xy, _e7732.z);
                                                        phi_28562_ = vec2<f32>(((_e7801.x * -0.7373688f) - (_e7801.y * 0.6754903f)), ((_e7801.x * 0.6754903f) + (_e7801.y * -0.7373688f)));
                                                        phi_28560_ = (_e7803 + _e7815);
                                                        phi_28559_ = (_e7805 + (_e7815 * _e7825));
                                                        phi_28558_ = (_e7807 + 1i);
                                                    }
                                                }
                                                let _e7840 = local_73;
                                                let _e7842 = local_74;
                                                phi_28561_ = (_e7840 / _e7842);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e7847 = global.member_22[2u];
                                                    let _e7848 = i32(_e7847);
                                                    if (_e7848 <= 0i) {
                                                        let _e7852 = clamp(_e7764, _e7776.xy, _e7776.zw);
                                                        let _e7857 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7852.x, _e7852.y, _e7732.z).xy, _e7732.z);
                                                        phi_28557_ = _e7857;
                                                        break;
                                                    }
                                                    let _e7859 = ((_e7764 / _e7767) + vec2<f32>(0.5f, 0.5f));
                                                    let _e7860 = floor(_e7859);
                                                    let _e7861 = (_e7859 - _e7860);
                                                    let _e7863 = (_e7848 == 1i);
                                                    if _e7863 {
                                                        let _e7864 = (_e7861 * 2f);
                                                        local_3[0i] = (vec2<f32>(3f, 3f) - _e7864);
                                                        local_3[1i] = (vec2<f32>(1f, 1f) + _e7864);
                                                        let _e7870 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(2f, 2f) - _e7861) / _e7870) - vec2<f32>(1f, 1f));
                                                        let _e7874 = local_3[1i];
                                                        local_4[1i] = ((_e7861 / _e7874) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e7878 = (_e7861 * 3f);
                                                        local_3[0i] = (vec2<f32>(4f, 4f) - _e7878);
                                                        local_3[1i] = vec2<f32>(7f, 7f);
                                                        local_3[2i] = (vec2<f32>(1f, 1f) + _e7878);
                                                        let _e7886 = local_3[0i];
                                                        local_4[0i] = (((vec2<f32>(3f, 3f) - (_e7861 * 2f)) / _e7886) - vec2<f32>(2f, 2f));
                                                        let _e7891 = local_3[1i];
                                                        local_4[1i] = ((vec2<f32>(3f, 3f) + _e7861) / _e7891);
                                                        let _e7894 = local_3[2i];
                                                        local_4[2i] = ((_e7861 / _e7894) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e7899 = select(3i, 2i, _e7863);
                                                    phi_28550_ = 0f;
                                                    phi_28547_ = 0i;
                                                    loop {
                                                        let _e7901 = phi_28550_;
                                                        let _e7903 = phi_28547_;
                                                        local_75 = _e7901;
                                                        if (_e7903 < _e7899) {
                                                            phi_28556_ = _e7901;
                                                            phi_28553_ = 0i;
                                                            loop {
                                                                let _e7906 = phi_28556_;
                                                                let _e7908 = phi_28553_;
                                                                local_93 = _e7906;
                                                                if (_e7908 < _e7899) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e7912 = local_4[_e7908][0u];
                                                                    let _e7915 = local_4[_e7903][1u];
                                                                    let _e7921 = clamp((_e7767 * ((_e7860 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e7912, _e7915))), _e7776.xy, _e7776.zw);
                                                                    let _e7924 = local_3[_e7908][0u];
                                                                    let _e7927 = local_3[_e7903][1u];
                                                                    let _e7933 = textureSampleCompare(global_2, global_1, vec3<f32>(_e7921.x, _e7921.y, _e7732.z).xy, _e7732.z);
                                                                    phi_28556_ = (_e7906 + ((_e7924 * _e7927) * _e7933));
                                                                    phi_28553_ = (_e7908 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e10069 = local_93;
                                                            phi_28550_ = _e10069;
                                                            phi_28547_ = (_e7903 + 1i);
                                                        }
                                                    }
                                                    let _e7939 = local_75;
                                                    phi_28557_ = (_e7939 * select(0.0069444445f, 0.0625f, _e7863));
                                                    break;
                                                }
                                            }
                                            let _e7942 = phi_28557_;
                                            phi_28561_ = _e7942;
                                            break;
                                        }
                                    }
                                    let _e7944 = phi_28561_;
                                    phi_28563_ = _e7944;
                                    break;
                                }
                                let _e7945 = (_e7654 - _e7694);
                                let _e7948 = global.member_21[3u];
                                if (_e7945 >= u32(_e7948)) {
                                    phi_28563_ = 1f;
                                    break;
                                }
                                let _e7953 = global.member_27[_e7945];
                                let _e7956 = global.member_28[_e7945];
                                let _e7958 = _e7953.xyz;
                                let _e7961 = (_e7953.w * length((_e2023 - _e7958)));
                                let _e7964 = global.member_25[0u];
                                let _e7970 = global.member_25[1u];
                                let _e7974 = (((_e2023 + (_e2030 * (_e7961 * _e7964))) + (_e7668 * (_e7961 * _e7970))) - _e7958);
                                let _e7975 = abs(_e7974);
                                let _e7978 = (_e7975.x >= _e7975.y);
                                phi_20567_ = _e7978;
                                if _e7978 {
                                    phi_20567_ = (_e7975.x >= _e7975.z);
                                }
                                let _e7982 = phi_20567_;
                                if _e7982 {
                                    phi_28529_ = select(1i, 0i, (_e7974.x > 0f));
                                    phi_28527_ = _e7975.x;
                                } else {
                                    let _e7987 = (_e7975.y >= _e7975.z);
                                    if _e7987 {
                                        phi_28530_ = select(3i, 2i, (_e7974.y > 0f));
                                    } else {
                                        phi_28530_ = select(5i, 4i, (_e7974.z > 0f));
                                    }
                                    let _e7995 = phi_28530_;
                                    phi_28529_ = _e7995;
                                    phi_28527_ = select(_e7975.z, _e7975.y, _e7987);
                                }
                                let _e7998 = phi_28529_;
                                let _e8000 = phi_28527_;
                                if (_e8000 <= 0f) {
                                    phi_28563_ = 1f;
                                    break;
                                }
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e8003 = local_5[_e7998];
                                local_6 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e8006 = local_6[_e7998];
                                let _e8011 = global.member_24[2u];
                                let _e8014 = (vec2<f32>(dot(_e7974, _e8003), dot(_e7974, _e8006)) / vec2((_e8000 * _e8011)));
                                let _e8018 = (_e7956.z + (_e7956.w / _e8000));
                                if (_e8018 > 1f) {
                                    phi_28563_ = 1f;
                                    break;
                                }
                                let _e8033 = global.member_24;
                                let _e8034 = _e8033.xy;
                                let _e8036 = (_e7956.xy + (vec2<f32>(f32((_e7998 - (i32(floor((f32(_e7998) / f32(3i)))) * 3i))), f32((_e7998 / 3i))) * _e8034));
                                let _e8046 = global.member_25[3u];
                                let _e8048 = (_e8036 + (vec2<f32>((0.5f + (0.5f * _e8014.x)), (0.5f - (0.5f * _e8014.y))) * _e8034));
                                let _e8050 = global.member_22;
                                let _e8051 = _e8050.xy;
                                let _e8052 = (_e8051 * 0.5f);
                                let _e8053 = (_e8036 + _e8052);
                                let _e8055 = ((_e8036 + _e8034) - _e8052);
                                let _e8060 = vec4<f32>(_e8053.x, _e8053.y, _e8055.x, _e8055.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e8064 = global.member_25[2u];
                                        let _e8065 = i32(_e8064);
                                        if (_e8065 > 0i) {
                                            let _e8070 = global.member_10[3u];
                                            let _e8078 = (fract((52.982918f * fract(dot((_e7585 + vec2((5.588238f * _e8070))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_28546_ = vec2<f32>(cos(_e8078), sin(_e8078));
                                            phi_28544_ = 0f;
                                            phi_28543_ = 0f;
                                            phi_28542_ = 0i;
                                            loop {
                                                let _e8085 = phi_28546_;
                                                let _e8087 = phi_28544_;
                                                let _e8089 = phi_28543_;
                                                let _e8091 = phi_28542_;
                                                local_76 = _e8089;
                                                local_77 = _e8087;
                                                if (_e8091 < _e8065) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e8095 = ((f32(_e8091) + 0.5f) * (1f / f32(_e8065)));
                                                    let _e8099 = (1f - (0.5f * _e8095));
                                                    let _e8104 = clamp((_e8048 + ((_e8085 * sqrt(_e8095)) * (_e8051 * _e8046))), _e8060.xy, _e8060.zw);
                                                    let _e8109 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8104.x, _e8104.y, _e8018).xy, _e8018);
                                                    phi_28546_ = vec2<f32>(((_e8085.x * -0.7373688f) - (_e8085.y * 0.6754903f)), ((_e8085.x * 0.6754903f) + (_e8085.y * -0.7373688f)));
                                                    phi_28544_ = (_e8087 + _e8099);
                                                    phi_28543_ = (_e8089 + (_e8099 * _e8109));
                                                    phi_28542_ = (_e8091 + 1i);
                                                }
                                            }
                                            let _e8124 = local_76;
                                            let _e8126 = local_77;
                                            phi_28545_ = (_e8124 / _e8126);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e8131 = global.member_22[2u];
                                                let _e8132 = i32(_e8131);
                                                if (_e8132 <= 0i) {
                                                    let _e8136 = clamp(_e8048, _e8060.xy, _e8060.zw);
                                                    let _e8141 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8136.x, _e8136.y, _e8018).xy, _e8018);
                                                    phi_28541_ = _e8141;
                                                    break;
                                                }
                                                let _e8143 = ((_e8048 / _e8051) + vec2<f32>(0.5f, 0.5f));
                                                let _e8144 = floor(_e8143);
                                                let _e8145 = (_e8143 - _e8144);
                                                let _e8147 = (_e8132 == 1i);
                                                if _e8147 {
                                                    let _e8148 = (_e8145 * 2f);
                                                    local_1[0i] = (vec2<f32>(3f, 3f) - _e8148);
                                                    local_1[1i] = (vec2<f32>(1f, 1f) + _e8148);
                                                    let _e8154 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(2f, 2f) - _e8145) / _e8154) - vec2<f32>(1f, 1f));
                                                    let _e8158 = local_1[1i];
                                                    local_2[1i] = ((_e8145 / _e8158) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e8162 = (_e8145 * 3f);
                                                    local_1[0i] = (vec2<f32>(4f, 4f) - _e8162);
                                                    local_1[1i] = vec2<f32>(7f, 7f);
                                                    local_1[2i] = (vec2<f32>(1f, 1f) + _e8162);
                                                    let _e8170 = local_1[0i];
                                                    local_2[0i] = (((vec2<f32>(3f, 3f) - (_e8145 * 2f)) / _e8170) - vec2<f32>(2f, 2f));
                                                    let _e8175 = local_1[1i];
                                                    local_2[1i] = ((vec2<f32>(3f, 3f) + _e8145) / _e8175);
                                                    let _e8178 = local_1[2i];
                                                    local_2[2i] = ((_e8145 / _e8178) + vec2<f32>(2f, 2f));
                                                }
                                                let _e8183 = select(3i, 2i, _e8147);
                                                phi_28534_ = 0f;
                                                phi_28531_ = 0i;
                                                loop {
                                                    let _e8185 = phi_28534_;
                                                    let _e8187 = phi_28531_;
                                                    local_78 = _e8185;
                                                    if (_e8187 < _e8183) {
                                                        phi_28540_ = _e8185;
                                                        phi_28537_ = 0i;
                                                        loop {
                                                            let _e8190 = phi_28540_;
                                                            let _e8192 = phi_28537_;
                                                            local_94 = _e8190;
                                                            if (_e8192 < _e8183) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e8196 = local_2[_e8192][0u];
                                                                let _e8199 = local_2[_e8187][1u];
                                                                let _e8205 = clamp((_e8051 * ((_e8144 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e8196, _e8199))), _e8060.xy, _e8060.zw);
                                                                let _e8208 = local_1[_e8192][0u];
                                                                let _e8211 = local_1[_e8187][1u];
                                                                let _e8217 = textureSampleCompare(global_2, global_1, vec3<f32>(_e8205.x, _e8205.y, _e8018).xy, _e8018);
                                                                phi_28540_ = (_e8190 + ((_e8208 * _e8211) * _e8217));
                                                                phi_28537_ = (_e8192 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10088 = local_94;
                                                        phi_28534_ = _e10088;
                                                        phi_28531_ = (_e8187 + 1i);
                                                    }
                                                }
                                                let _e8223 = local_78;
                                                phi_28541_ = (_e8223 * select(0.0069444445f, 0.0625f, _e8147));
                                                break;
                                            }
                                        }
                                        let _e8226 = phi_28541_;
                                        phi_28545_ = _e8226;
                                        break;
                                    }
                                }
                                let _e8228 = phi_28545_;
                                phi_28563_ = _e8228;
                                break;
                            }
                        }
                        let _e8230 = phi_28563_;
                        phi_28680_ = (_e7689 * _e8230);
                    }
                    let _e8233 = phi_28680_;
                    let _e8235 = normalize((_e7668 + _e2025));
                    let _e8237 = clamp(dot(_e2015, _e7668), 0f, 1f);
                    let _e8239 = clamp(dot(_e2015, _e8235), 0f, 1f);
                    let _e8245 = (_e5131 + (_e5168 * pow((1f - clamp(dot(_e2025, _e8235), 0f, 1f)), 5f)));
                    let _e8248 = (((_e8239 * _e8239) * _e5173) + 1f);
                    local_92 = (_e7636 + (((((vec3<f32>(1f, 1f, 1f) - _e8245) * _e5129) + ((_e8245 * ((_e5171 / ((3.1415927f * _e8248) * _e8248)) * (0.5f / max(((_e8237 * _e5183) + (_e5163 * sqrt((((_e8237 * _e8237) * _e5180) + _e5171)))), 0.00001f)))) * 3.1415927f)) * _e8237) * _e8233));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e10055 = local_92;
                    phi_28682_ = _e10055;
                    phi_28526_ = (_e7638 + bitcast<u32>(1i));
                }
            }
            let _e10099 = local_95;
            phi_28761_ = _e10099;
        }
        let _e8273 = phi_28761_;
        phi_28762_ = _e5126;
        phi_28757_ = _e8273;
    }
    let _e8275 = phi_28762_;
    let _e8277 = phi_28757_;
    let _e8280 = global_14.member_1[1u];
    let _e8284 = global_14.member_5;
    let _e8286 = textureSample(global_34, global_11, _e353);
    let _e8289 = global_31;
    let _e8294 = global_33[2u];
    let _e8298 = -(length(_e2024));
    let _e8301 = global.member_7[3u];
    let _e8307 = global.member_9[3u];
    phi_28847_ = (1f - exp((_e8298 * _e8301)));
    if (_e8307 != 0f) {
        let _e8311 = (_e8307 * (_e2023 - _e2022).y);
        if (abs(_e8311) < 0.0001f) {
            phi_28844_ = (1f - (0.5f * _e8311));
        } else {
            phi_28844_ = ((1f - exp(min(-(_e8311), 60f))) / _e8311);
        }
        let _e8322 = phi_28844_;
        let _e8326 = global.member_6[1u];
        let _e8329 = global.member_6[3u];
        phi_28847_ = (1f - exp(((_e8298 * (_e8301 * exp(min((-(_e8307) * (_e8326 - _e8329)), 30f)))) * _e8322)));
    }
    let _e8340 = phi_28847_;
    let _e8342 = global.member_7;
    let _e8348 = global.member_34[2u];
    phi_28898_ = mix((mix(_e8277, _e8275, vec3(_e8280)) + (((_e8284.xyz * _e8286.xyz) * (vec3<f32>(1f, 1f, 1f) + _e8289.yzw)) * _e8294)), _e8342.xyz, vec3(_e8340));
    if (_e8348 > 0.5f) {
        let _e8352 = global.member_29[0u];
        if (_e8352 > 0.5f) {
            let _e8355 = global.member_29;
            let _e8362 = ((_e8355.z * _e2015.x) - (_e8355.w * _e2015.z));
            let _e8366 = ((_e8355.w * _e2015.x) + (_e8355.z * _e2015.z));
            let _e8370 = (1.092548f * _e8362);
            local = array<f32, 9>(0.282095f, (0.488603f * _e2015.y), (0.488603f * _e8366), (0.488603f * _e8362), (_e8370 * _e2015.y), ((1.092548f * _e2015.y) * _e8366), (0.315392f * (((3f * _e8366) * _e8366) - 1f)), (_e8370 * _e8366), (0.546274f * ((_e8362 * _e8362) - (_e2015.y * _e2015.y))));
            phi_28857_ = vec3<f32>(0f, 0f, 0f);
            phi_28856_ = 0i;
            loop {
                let _e8385 = phi_28857_;
                let _e8387 = phi_28856_;
                local_79 = _e8385;
                if (_e8387 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e8391 = textureLoad(global_10, (vec2<i32>(496i, 256i) + vec2<i32>(_e8387, 0i)), 0i);
                    let _e8394 = local[_e8387];
                    phi_28857_ = (_e8385 + (_e8391.xyz * _e8394));
                    phi_28856_ = (_e8387 + 1i);
                }
            }
            let _e8399 = local_79;
            let _e8403 = global.member_29[1u];
            phi_28858_ = (max(_e8399, vec3<f32>(0f, 0f, 0f)) * _e8403);
        } else {
            let _e8406 = global.member_9;
            let _e8409 = global.member_8;
            let _e8418 = global.member_8[3u];
            phi_28858_ = (mix(_e8406.xyz, _e8409.xyz, vec3(((_e2015.y * 0.5f) + 0.5f))) * _e8418);
        }
        let _e8421 = phi_28858_;
        let _e8424 = global.member_34[1u];
        phi_28863_ = _e8421;
        if (_e8424 > 0.5f) {
            let _e8429 = global.member_34[0u];
            phi_28862_ = _e8421;
            phi_28861_ = 0i;
            loop {
                let _e8432 = phi_28862_;
                let _e8434 = phi_28861_;
                local_96 = _e8432;
                if (_e8434 < i32(_e8424)) {
                    let _e8437 = (8i * (i32(_e8429) + _e8434));
                    let _e8441 = global_5.member[(_e8437 + 3i)];
                    let _e8442 = bitcast<vec4<f32>>(_e8441);
                    let _e8445 = global_5.member[_e8437];
                    let _e8446 = bitcast<vec4<f32>>(_e8445);
                    let _e8450 = global_5.member[(_e8437 + 1i)];
                    let _e8451 = bitcast<vec4<f32>>(_e8450);
                    let _e8455 = global_5.member[(_e8437 + 2i)];
                    let _e8456 = bitcast<vec4<f32>>(_e8455);
                    let _e8457 = _e8446.xyz;
                    let _e8461 = _e8451.xyz;
                    let _e8465 = _e8456.xyz;
                    let _e8469 = vec3<f32>((dot(_e8457, _e2023) + _e8446.w), (dot(_e8461, _e2023) + _e8451.w), (dot(_e8465, _e2023) + _e8456.w));
                    let _e8470 = _e8442.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8474 = (_e8470 - abs(_e8469));
                            let _e8479 = min(_e8474.x, min(_e8474.y, _e8474.z));
                            if (_e8479 <= 0f) {
                                phi_29084_ = 0f;
                                break;
                            }
                            if (_e8442.w <= 0f) {
                                phi_29084_ = 1f;
                                break;
                            }
                            let _e8483 = min((_e8479 / _e8442.w), 1f);
                            phi_29084_ = ((_e8483 * _e8483) * (3f - (2f * _e8483)));
                            break;
                        }
                    }
                    let _e8489 = phi_29084_;
                    if (_e8489 <= 0f) {
                        phi_29295_ = _e8432;
                        continue;
                    }
                    let _e8494 = global_5.member[(_e8437 + 4i)];
                    let _e8496 = bitcast<vec4<f32>>(_e8494).xyz;
                    let _e8500 = global_5.member[(_e8437 + 5i)];
                    let _e8501 = bitcast<vec4<f32>>(_e8500);
                    let _e8506 = global_5.member[(_e8437 + 6i)][0u];
                    let _e8507 = bitcast<i32>(_e8506);
                    let _e8508 = dot(_e8457, _e2015);
                    let _e8509 = dot(_e8461, _e2015);
                    let _e8510 = dot(_e8465, _e2015);
                    let _e8511 = vec3<f32>(_e8508, _e8509, _e8510);
                    let _e8517 = ((_e2023 + (_e2015 * _e8501.x)) + (_e2025 * _e8501.y));
                    let _e8532 = clamp(((((vec3<f32>((dot(_e8457, _e8517) + _e8446.w), (dot(_e8461, _e8517) + _e8451.w), (dot(_e8465, _e8517) + _e8456.w)) + _e8470) / max((_e8470 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e8496) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e8496 - vec3<f32>(1f, 1f, 1f)));
                    let _e8533 = vec3<i32>(_e8496);
                    let _e8537 = min(vec3<i32>(_e8532), max((_e8533 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e8539 = (_e8532 - vec3<f32>(_e8537));
                    let _e8540 = (0.488603f * _e8509);
                    let _e8541 = (0.488603f * _e8510);
                    let _e8542 = (0.488603f * _e8508);
                    let _e8543 = (1.092548f * _e8508);
                    let _e8544 = (_e8543 * _e8509);
                    let _e8546 = ((1.092548f * _e8509) * _e8510);
                    let _e8550 = (0.315392f * (((3f * _e8510) * _e8510) - 1f));
                    let _e8551 = (_e8543 * _e8510);
                    let _e8555 = (0.546274f * ((_e8508 * _e8508) - (_e8509 * _e8509)));
                    let _e8556 = (_e8533 - vec3<i32>(1i, 1i, 1i));
                    let _e8557 = min(_e8537, _e8556);
                    let _e8568 = (_e8507 + ((_e8557.x + (_e8533.x * (_e8557.y + (_e8533.y * _e8557.z)))) * 4i));
                    let _e8569 = (vec3<f32>(1f, 1f, 1f) - _e8539);
                    let _e8576 = ((((((vec3<f32>(_e8557) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8496) * _e8470) * 2f) - _e8470) - _e8469);
                    let _e8582 = (dot((_e8576 * inverseSqrt(max(dot(_e8576, _e8576), 0.0000000001f))), _e8511) + 1f);
                    let _e8585 = (_e8569.x * _e8569.y);
                    let _e8592 = (_e8568 + 3i);
                    let _e8596 = global_5.member[_e8592][1u];
                    let _e8601 = (((_e8585 * _e8569.z) * ((0.25f * (_e8582 * _e8582)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8596).y > 0.5f)));
                    let _e8604 = global_5.member[_e8568];
                    let _e8608 = global_5.member[(_e8568 + 1i)];
                    let _e8612 = global_5.member[(_e8568 + 2i)];
                    let _e8615 = global_5.member[_e8592];
                    let _e8617 = unpack2x16float(_e8604.x);
                    let _e8619 = unpack2x16float(_e8604.y);
                    let _e8621 = unpack2x16float(_e8604.z);
                    let _e8623 = unpack2x16float(_e8604.w);
                    let _e8625 = unpack2x16float(_e8608.x);
                    let _e8627 = unpack2x16float(_e8608.y);
                    let _e8629 = unpack2x16float(_e8608.z);
                    let _e8631 = unpack2x16float(_e8608.w);
                    let _e8633 = unpack2x16float(_e8612.x);
                    let _e8635 = unpack2x16float(_e8612.y);
                    let _e8637 = unpack2x16float(_e8612.z);
                    let _e8639 = unpack2x16float(_e8612.w);
                    let _e8641 = unpack2x16float(_e8615.x);
                    let _e8697 = ((((((((((vec3<f32>(_e8617.x, _e8617.y, _e8619.x) * 0.282095f) + (vec3<f32>(_e8619.y, _e8621.x, _e8621.y) * _e8540)) + (vec3<f32>(_e8623.x, _e8623.y, _e8625.x) * _e8541)) + (vec3<f32>(_e8625.y, _e8627.x, _e8627.y) * _e8542)) + (vec3<f32>(_e8629.x, _e8629.y, _e8631.x) * _e8544)) + (vec3<f32>(_e8631.y, _e8633.x, _e8633.y) * _e8546)) + (vec3<f32>(_e8635.x, _e8635.y, _e8637.x) * _e8550)) + (vec3<f32>(_e8637.y, _e8639.x, _e8639.y) * _e8551)) + (vec3<f32>(_e8641.x, _e8641.y, unpack2x16float(_e8615.y).x) * _e8555)) * _e8601);
                    let _e8703 = min((_e8537 + vec3<i32>(1i, 0i, 0i)), _e8556);
                    let _e8712 = (_e8507 + ((_e8703.x + (_e8533.x * (_e8703.y + (_e8533.y * _e8703.z)))) * 4i));
                    let _e8719 = ((((((vec3<f32>(_e8703) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8496) * _e8470) * 2f) - _e8470) - _e8469);
                    let _e8725 = (dot((_e8719 * inverseSqrt(max(dot(_e8719, _e8719), 0.0000000001f))), _e8511) + 1f);
                    let _e8727 = (_e8539.x * _e8569.y);
                    let _e8733 = (_e8712 + 3i);
                    let _e8737 = global_5.member[_e8733][1u];
                    let _e8742 = (((_e8727 * _e8569.z) * ((0.25f * (_e8725 * _e8725)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8737).y > 0.5f)));
                    let _e8745 = global_5.member[_e8712];
                    let _e8749 = global_5.member[(_e8712 + 1i)];
                    let _e8753 = global_5.member[(_e8712 + 2i)];
                    let _e8756 = global_5.member[_e8733];
                    let _e8758 = unpack2x16float(_e8745.x);
                    let _e8760 = unpack2x16float(_e8745.y);
                    let _e8762 = unpack2x16float(_e8745.z);
                    let _e8764 = unpack2x16float(_e8745.w);
                    let _e8766 = unpack2x16float(_e8749.x);
                    let _e8768 = unpack2x16float(_e8749.y);
                    let _e8770 = unpack2x16float(_e8749.z);
                    let _e8772 = unpack2x16float(_e8749.w);
                    let _e8774 = unpack2x16float(_e8753.x);
                    let _e8776 = unpack2x16float(_e8753.y);
                    let _e8778 = unpack2x16float(_e8753.z);
                    let _e8780 = unpack2x16float(_e8753.w);
                    let _e8782 = unpack2x16float(_e8756.x);
                    let _e8838 = ((((((((((vec3<f32>(_e8758.x, _e8758.y, _e8760.x) * 0.282095f) + (vec3<f32>(_e8760.y, _e8762.x, _e8762.y) * _e8540)) + (vec3<f32>(_e8764.x, _e8764.y, _e8766.x) * _e8541)) + (vec3<f32>(_e8766.y, _e8768.x, _e8768.y) * _e8542)) + (vec3<f32>(_e8770.x, _e8770.y, _e8772.x) * _e8544)) + (vec3<f32>(_e8772.y, _e8774.x, _e8774.y) * _e8546)) + (vec3<f32>(_e8776.x, _e8776.y, _e8778.x) * _e8550)) + (vec3<f32>(_e8778.y, _e8780.x, _e8780.y) * _e8551)) + (vec3<f32>(_e8782.x, _e8782.y, unpack2x16float(_e8756.y).x) * _e8555)) * _e8742);
                    let _e8845 = min((_e8537 + vec3<i32>(0i, 1i, 0i)), _e8556);
                    let _e8854 = (_e8507 + ((_e8845.x + (_e8533.x * (_e8845.y + (_e8533.y * _e8845.z)))) * 4i));
                    let _e8861 = ((((((vec3<f32>(_e8845) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8496) * _e8470) * 2f) - _e8470) - _e8469);
                    let _e8867 = (dot((_e8861 * inverseSqrt(max(dot(_e8861, _e8861), 0.0000000001f))), _e8511) + 1f);
                    let _e8869 = (_e8569.x * _e8539.y);
                    let _e8875 = (_e8854 + 3i);
                    let _e8879 = global_5.member[_e8875][1u];
                    let _e8884 = (((_e8869 * _e8569.z) * ((0.25f * (_e8867 * _e8867)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e8879).y > 0.5f)));
                    let _e8887 = global_5.member[_e8854];
                    let _e8891 = global_5.member[(_e8854 + 1i)];
                    let _e8895 = global_5.member[(_e8854 + 2i)];
                    let _e8898 = global_5.member[_e8875];
                    let _e8900 = unpack2x16float(_e8887.x);
                    let _e8902 = unpack2x16float(_e8887.y);
                    let _e8904 = unpack2x16float(_e8887.z);
                    let _e8906 = unpack2x16float(_e8887.w);
                    let _e8908 = unpack2x16float(_e8891.x);
                    let _e8910 = unpack2x16float(_e8891.y);
                    let _e8912 = unpack2x16float(_e8891.z);
                    let _e8914 = unpack2x16float(_e8891.w);
                    let _e8916 = unpack2x16float(_e8895.x);
                    let _e8918 = unpack2x16float(_e8895.y);
                    let _e8920 = unpack2x16float(_e8895.z);
                    let _e8922 = unpack2x16float(_e8895.w);
                    let _e8924 = unpack2x16float(_e8898.x);
                    let _e8980 = ((((((((((vec3<f32>(_e8900.x, _e8900.y, _e8902.x) * 0.282095f) + (vec3<f32>(_e8902.y, _e8904.x, _e8904.y) * _e8540)) + (vec3<f32>(_e8906.x, _e8906.y, _e8908.x) * _e8541)) + (vec3<f32>(_e8908.y, _e8910.x, _e8910.y) * _e8542)) + (vec3<f32>(_e8912.x, _e8912.y, _e8914.x) * _e8544)) + (vec3<f32>(_e8914.y, _e8916.x, _e8916.y) * _e8546)) + (vec3<f32>(_e8918.x, _e8918.y, _e8920.x) * _e8550)) + (vec3<f32>(_e8920.y, _e8922.x, _e8922.y) * _e8551)) + (vec3<f32>(_e8924.x, _e8924.y, unpack2x16float(_e8898.y).x) * _e8555)) * _e8884);
                    let _e8987 = min((_e8537 + vec3<i32>(1i, 1i, 0i)), _e8556);
                    let _e8996 = (_e8507 + ((_e8987.x + (_e8533.x * (_e8987.y + (_e8533.y * _e8987.z)))) * 4i));
                    let _e9003 = ((((((vec3<f32>(_e8987) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8496) * _e8470) * 2f) - _e8470) - _e8469);
                    let _e9009 = (dot((_e9003 * inverseSqrt(max(dot(_e9003, _e9003), 0.0000000001f))), _e8511) + 1f);
                    let _e9010 = (_e8539.x * _e8539.y);
                    let _e9016 = (_e8996 + 3i);
                    let _e9020 = global_5.member[_e9016][1u];
                    let _e9025 = (((_e9010 * _e8569.z) * ((0.25f * (_e9009 * _e9009)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9020).y > 0.5f)));
                    let _e9028 = global_5.member[_e8996];
                    let _e9032 = global_5.member[(_e8996 + 1i)];
                    let _e9036 = global_5.member[(_e8996 + 2i)];
                    let _e9039 = global_5.member[_e9016];
                    let _e9041 = unpack2x16float(_e9028.x);
                    let _e9043 = unpack2x16float(_e9028.y);
                    let _e9045 = unpack2x16float(_e9028.z);
                    let _e9047 = unpack2x16float(_e9028.w);
                    let _e9049 = unpack2x16float(_e9032.x);
                    let _e9051 = unpack2x16float(_e9032.y);
                    let _e9053 = unpack2x16float(_e9032.z);
                    let _e9055 = unpack2x16float(_e9032.w);
                    let _e9057 = unpack2x16float(_e9036.x);
                    let _e9059 = unpack2x16float(_e9036.y);
                    let _e9061 = unpack2x16float(_e9036.z);
                    let _e9063 = unpack2x16float(_e9036.w);
                    let _e9065 = unpack2x16float(_e9039.x);
                    let _e9121 = ((((((((((vec3<f32>(_e9041.x, _e9041.y, _e9043.x) * 0.282095f) + (vec3<f32>(_e9043.y, _e9045.x, _e9045.y) * _e8540)) + (vec3<f32>(_e9047.x, _e9047.y, _e9049.x) * _e8541)) + (vec3<f32>(_e9049.y, _e9051.x, _e9051.y) * _e8542)) + (vec3<f32>(_e9053.x, _e9053.y, _e9055.x) * _e8544)) + (vec3<f32>(_e9055.y, _e9057.x, _e9057.y) * _e8546)) + (vec3<f32>(_e9059.x, _e9059.y, _e9061.x) * _e8550)) + (vec3<f32>(_e9061.y, _e9063.x, _e9063.y) * _e8551)) + (vec3<f32>(_e9065.x, _e9065.y, unpack2x16float(_e9039.y).x) * _e8555)) * _e9025);
                    let _e9128 = min((_e8537 + vec3<i32>(0i, 0i, 1i)), _e8556);
                    let _e9137 = (_e8507 + ((_e9128.x + (_e8533.x * (_e9128.y + (_e8533.y * _e9128.z)))) * 4i));
                    let _e9144 = ((((((vec3<f32>(_e9128) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8496) * _e8470) * 2f) - _e8470) - _e8469);
                    let _e9150 = (dot((_e9144 * inverseSqrt(max(dot(_e9144, _e9144), 0.0000000001f))), _e8511) + 1f);
                    let _e9157 = (_e9137 + 3i);
                    let _e9161 = global_5.member[_e9157][1u];
                    let _e9166 = (((_e8585 * _e8539.z) * ((0.25f * (_e9150 * _e9150)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9161).y > 0.5f)));
                    let _e9169 = global_5.member[_e9137];
                    let _e9173 = global_5.member[(_e9137 + 1i)];
                    let _e9177 = global_5.member[(_e9137 + 2i)];
                    let _e9180 = global_5.member[_e9157];
                    let _e9182 = unpack2x16float(_e9169.x);
                    let _e9184 = unpack2x16float(_e9169.y);
                    let _e9186 = unpack2x16float(_e9169.z);
                    let _e9188 = unpack2x16float(_e9169.w);
                    let _e9190 = unpack2x16float(_e9173.x);
                    let _e9192 = unpack2x16float(_e9173.y);
                    let _e9194 = unpack2x16float(_e9173.z);
                    let _e9196 = unpack2x16float(_e9173.w);
                    let _e9198 = unpack2x16float(_e9177.x);
                    let _e9200 = unpack2x16float(_e9177.y);
                    let _e9202 = unpack2x16float(_e9177.z);
                    let _e9204 = unpack2x16float(_e9177.w);
                    let _e9206 = unpack2x16float(_e9180.x);
                    let _e9262 = ((((((((((vec3<f32>(_e9182.x, _e9182.y, _e9184.x) * 0.282095f) + (vec3<f32>(_e9184.y, _e9186.x, _e9186.y) * _e8540)) + (vec3<f32>(_e9188.x, _e9188.y, _e9190.x) * _e8541)) + (vec3<f32>(_e9190.y, _e9192.x, _e9192.y) * _e8542)) + (vec3<f32>(_e9194.x, _e9194.y, _e9196.x) * _e8544)) + (vec3<f32>(_e9196.y, _e9198.x, _e9198.y) * _e8546)) + (vec3<f32>(_e9200.x, _e9200.y, _e9202.x) * _e8550)) + (vec3<f32>(_e9202.y, _e9204.x, _e9204.y) * _e8551)) + (vec3<f32>(_e9206.x, _e9206.y, unpack2x16float(_e9180.y).x) * _e8555)) * _e9166);
                    let _e9269 = min((_e8537 + vec3<i32>(1i, 0i, 1i)), _e8556);
                    let _e9278 = (_e8507 + ((_e9269.x + (_e8533.x * (_e9269.y + (_e8533.y * _e9269.z)))) * 4i));
                    let _e9285 = ((((((vec3<f32>(_e9269) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8496) * _e8470) * 2f) - _e8470) - _e8469);
                    let _e9291 = (dot((_e9285 * inverseSqrt(max(dot(_e9285, _e9285), 0.0000000001f))), _e8511) + 1f);
                    let _e9297 = (_e9278 + 3i);
                    let _e9301 = global_5.member[_e9297][1u];
                    let _e9306 = (((_e8727 * _e8539.z) * ((0.25f * (_e9291 * _e9291)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9301).y > 0.5f)));
                    let _e9309 = global_5.member[_e9278];
                    let _e9313 = global_5.member[(_e9278 + 1i)];
                    let _e9317 = global_5.member[(_e9278 + 2i)];
                    let _e9320 = global_5.member[_e9297];
                    let _e9322 = unpack2x16float(_e9309.x);
                    let _e9324 = unpack2x16float(_e9309.y);
                    let _e9326 = unpack2x16float(_e9309.z);
                    let _e9328 = unpack2x16float(_e9309.w);
                    let _e9330 = unpack2x16float(_e9313.x);
                    let _e9332 = unpack2x16float(_e9313.y);
                    let _e9334 = unpack2x16float(_e9313.z);
                    let _e9336 = unpack2x16float(_e9313.w);
                    let _e9338 = unpack2x16float(_e9317.x);
                    let _e9340 = unpack2x16float(_e9317.y);
                    let _e9342 = unpack2x16float(_e9317.z);
                    let _e9344 = unpack2x16float(_e9317.w);
                    let _e9346 = unpack2x16float(_e9320.x);
                    let _e9402 = ((((((((((vec3<f32>(_e9322.x, _e9322.y, _e9324.x) * 0.282095f) + (vec3<f32>(_e9324.y, _e9326.x, _e9326.y) * _e8540)) + (vec3<f32>(_e9328.x, _e9328.y, _e9330.x) * _e8541)) + (vec3<f32>(_e9330.y, _e9332.x, _e9332.y) * _e8542)) + (vec3<f32>(_e9334.x, _e9334.y, _e9336.x) * _e8544)) + (vec3<f32>(_e9336.y, _e9338.x, _e9338.y) * _e8546)) + (vec3<f32>(_e9340.x, _e9340.y, _e9342.x) * _e8550)) + (vec3<f32>(_e9342.y, _e9344.x, _e9344.y) * _e8551)) + (vec3<f32>(_e9346.x, _e9346.y, unpack2x16float(_e9320.y).x) * _e8555)) * _e9306);
                    let _e9409 = min((_e8537 + vec3<i32>(0i, 1i, 1i)), _e8556);
                    let _e9418 = (_e8507 + ((_e9409.x + (_e8533.x * (_e9409.y + (_e8533.y * _e9409.z)))) * 4i));
                    let _e9425 = ((((((vec3<f32>(_e9409) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8496) * _e8470) * 2f) - _e8470) - _e8469);
                    let _e9431 = (dot((_e9425 * inverseSqrt(max(dot(_e9425, _e9425), 0.0000000001f))), _e8511) + 1f);
                    let _e9437 = (_e9418 + 3i);
                    let _e9441 = global_5.member[_e9437][1u];
                    let _e9446 = (((_e8869 * _e8539.z) * ((0.25f * (_e9431 * _e9431)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9441).y > 0.5f)));
                    let _e9449 = global_5.member[_e9418];
                    let _e9453 = global_5.member[(_e9418 + 1i)];
                    let _e9457 = global_5.member[(_e9418 + 2i)];
                    let _e9460 = global_5.member[_e9437];
                    let _e9462 = unpack2x16float(_e9449.x);
                    let _e9464 = unpack2x16float(_e9449.y);
                    let _e9466 = unpack2x16float(_e9449.z);
                    let _e9468 = unpack2x16float(_e9449.w);
                    let _e9470 = unpack2x16float(_e9453.x);
                    let _e9472 = unpack2x16float(_e9453.y);
                    let _e9474 = unpack2x16float(_e9453.z);
                    let _e9476 = unpack2x16float(_e9453.w);
                    let _e9478 = unpack2x16float(_e9457.x);
                    let _e9480 = unpack2x16float(_e9457.y);
                    let _e9482 = unpack2x16float(_e9457.z);
                    let _e9484 = unpack2x16float(_e9457.w);
                    let _e9486 = unpack2x16float(_e9460.x);
                    let _e9542 = ((((((((((vec3<f32>(_e9462.x, _e9462.y, _e9464.x) * 0.282095f) + (vec3<f32>(_e9464.y, _e9466.x, _e9466.y) * _e8540)) + (vec3<f32>(_e9468.x, _e9468.y, _e9470.x) * _e8541)) + (vec3<f32>(_e9470.y, _e9472.x, _e9472.y) * _e8542)) + (vec3<f32>(_e9474.x, _e9474.y, _e9476.x) * _e8544)) + (vec3<f32>(_e9476.y, _e9478.x, _e9478.y) * _e8546)) + (vec3<f32>(_e9480.x, _e9480.y, _e9482.x) * _e8550)) + (vec3<f32>(_e9482.y, _e9484.x, _e9484.y) * _e8551)) + (vec3<f32>(_e9486.x, _e9486.y, unpack2x16float(_e9460.y).x) * _e8555)) * _e9446);
                    let _e9549 = min((_e8537 + vec3<i32>(1i, 1i, 1i)), _e8556);
                    let _e9558 = (_e8507 + ((_e9549.x + (_e8533.x * (_e9549.y + (_e8533.y * _e9549.z)))) * 4i));
                    let _e9565 = ((((((vec3<f32>(_e9549) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e8496) * _e8470) * 2f) - _e8470) - _e8469);
                    let _e9571 = (dot((_e9565 * inverseSqrt(max(dot(_e9565, _e9565), 0.0000000001f))), _e8511) + 1f);
                    let _e9577 = (_e9558 + 3i);
                    let _e9581 = global_5.member[_e9577][1u];
                    let _e9586 = (((_e9010 * _e8539.z) * ((0.25f * (_e9571 * _e9571)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e9581).y > 0.5f)));
                    let _e9589 = global_5.member[_e9558];
                    let _e9593 = global_5.member[(_e9558 + 1i)];
                    let _e9597 = global_5.member[(_e9558 + 2i)];
                    let _e9600 = global_5.member[_e9577];
                    let _e9602 = unpack2x16float(_e9589.x);
                    let _e9604 = unpack2x16float(_e9589.y);
                    let _e9606 = unpack2x16float(_e9589.z);
                    let _e9608 = unpack2x16float(_e9589.w);
                    let _e9610 = unpack2x16float(_e9593.x);
                    let _e9612 = unpack2x16float(_e9593.y);
                    let _e9614 = unpack2x16float(_e9593.z);
                    let _e9616 = unpack2x16float(_e9593.w);
                    let _e9618 = unpack2x16float(_e9597.x);
                    let _e9620 = unpack2x16float(_e9597.y);
                    let _e9622 = unpack2x16float(_e9597.z);
                    let _e9624 = unpack2x16float(_e9597.w);
                    let _e9626 = unpack2x16float(_e9600.x);
                    let _e9682 = ((((((((((vec3<f32>(_e9602.x, _e9602.y, _e9604.x) * 0.282095f) + (vec3<f32>(_e9604.y, _e9606.x, _e9606.y) * _e8540)) + (vec3<f32>(_e9608.x, _e9608.y, _e9610.x) * _e8541)) + (vec3<f32>(_e9610.y, _e9612.x, _e9612.y) * _e8542)) + (vec3<f32>(_e9614.x, _e9614.y, _e9616.x) * _e8544)) + (vec3<f32>(_e9616.y, _e9618.x, _e9618.y) * _e8546)) + (vec3<f32>(_e9620.x, _e9620.y, _e9622.x) * _e8550)) + (vec3<f32>(_e9622.y, _e9624.x, _e9624.y) * _e8551)) + (vec3<f32>(_e9626.x, _e9626.y, unpack2x16float(_e9600.y).x) * _e8555)) * _e9586);
                    let _e9687 = (((((((vec4<f32>(_e8697.x, _e8697.y, _e8697.z, _e8601) + vec4<f32>(_e8838.x, _e8838.y, _e8838.z, _e8742)) + vec4<f32>(_e8980.x, _e8980.y, _e8980.z, _e8884)) + vec4<f32>(_e9121.x, _e9121.y, _e9121.z, _e9025)) + vec4<f32>(_e9262.x, _e9262.y, _e9262.z, _e9166)) + vec4<f32>(_e9402.x, _e9402.y, _e9402.z, _e9306)) + vec4<f32>(_e9542.x, _e9542.y, _e9542.z, _e9446)) + vec4<f32>(_e9682.x, _e9682.y, _e9682.z, _e9586));
                    phi_29296_ = _e8432;
                    if (_e9687.w > 0.00001f) {
                        phi_29296_ = mix(_e8432, ((max(_e9687.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e9687.w)) * _e8501.z), vec3(_e8489));
                    }
                    let _e9699 = phi_29296_;
                    phi_29295_ = _e9699;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e9701 = phi_29295_;
                    phi_28862_ = _e9701;
                    phi_28861_ = (_e8434 + 1i);
                }
            }
            let _e10115 = local_96;
            phi_28863_ = _e10115;
        }
        let _e9704 = phi_28863_;
        phi_28898_ = (_e9704 * _e2904);
    }
    let _e9707 = phi_28898_;
    let _e9710 = global.member_33[3u];
    phi_28899_ = _e9707;
    if (_e9710 > 0.5f) {
        phi_28899_ = (_e9707 / (vec3<f32>(1f, 1f, 1f) + _e9707));
    }
    let _e9715 = phi_28899_;
    global_35 = vec4<f32>(_e9715.x, _e9715.y, _e9715.z, (_e530 * _e535));
    let _e9720 = global_37;
    let _e9721 = global_38;
    switch bitcast<i32>(0u) {
        default: {
            if (_e9721.w <= 0f) {
                phi_29083_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_29083_ = (((_e9721.xy / vec2(_e9721.w)) - (_e9720.xy / vec2(_e9720.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e9735 = phi_29083_;
    global_36 = _e9735;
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
