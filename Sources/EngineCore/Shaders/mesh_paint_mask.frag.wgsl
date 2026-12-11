// Generated from mesh_paint_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: b3878f276edb613b
// glsl-fnv1a64: 10e7c9d13b14d0cb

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
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
@group(2) @binding(11) 
var global_16: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_17: type_49;
var<private> global_18: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_19: type_49;
@group(2) @binding(5) 
var<uniform> global_20: type_49;
@group(2) @binding(6) 
var<uniform> global_21: type_53;
@group(2) @binding(7) 
var<uniform> global_22: type_53;
@group(2) @binding(12) 
var global_23: texture_2d<f32>;
var<private> global_24: vec2<f32>;
@group(2) @binding(9) 
var global_25: texture_2d<f32>;
var<private> global_26: vec4<f32>;
var<private> global_27: vec4<f32>;
var<private> global_28: bool;
var<private> global_29: vec4<f32>;
@group(2) @binding(10) 
var global_30: texture_2d<f32>;
var<private> global_31: vec4<f32>;
@group(2) @binding(13) 
var global_32: texture_2d<f32>;
var<private> global_33: vec4<f32>;
var<private> global_34: vec2<f32>;
var<private> global_35: vec4<f32>;
var<private> global_36: vec4<f32>;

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
    var phi_11273_: vec2<f32>;
    var phi_11274_: vec2<f32>;
    var phi_11275_: vec2<f32>;
    var phi_11276_: vec2<f32>;
    var phi_11277_: vec2<f32>;
    var phi_11278_: vec2<f32>;
    var phi_11279_: vec2<f32>;
    var phi_11280_: vec2<f32>;
    var phi_11281_: vec2<f32>;
    var phi_11282_: vec4<f32>;
    var phi_11283_: vec4<f32>;
    var phi_11284_: vec4<f32>;
    var phi_11455_: vec4<f32>;
    var phi_11433_: vec2<f32>;
    var phi_11406_: vec4<f32>;
    var phi_11386_: vec2<f32>;
    var phi_11361_: vec4<f32>;
    var phi_11342_: vec2<f32>;
    var phi_11323_: vec3<f32>;
    var phi_11303_: vec3<f32>;
    var phi_11285_: vec4<f32>;
    var phi_11288_: vec3<f32>;
    var phi_11286_: f32;
    var local_22: vec3<f32>;
    var phi_12323_: vec2<f32>;
    var phi_12249_: f32;
    var phi_11660_: vec3<f32>;
    var phi_11291_: vec3<f32>;
    var phi_11318_: vec3<f32>;
    var phi_12132_: vec4<f32>;
    var phi_11300_: vec3<f32>;
    var phi_11292_: vec3<f32>;
    var phi_11373_: vec2<f32>;
    var phi_11374_: vec3<f32>;
    var phi_11424_: vec3<f32>;
    var phi_11417_: vec2<f32>;
    var phi_11418_: vec3<f32>;
    var phi_11473_: vec3<f32>;
    var phi_11466_: vec2<f32>;
    var phi_11467_: vec3<f32>;
    var phi_11474_: vec3<f32>;
    var phi_11294_: vec2<f32>;
    var phi_11295_: vec3<f32>;
    var phi_11480_: vec3<f32>;
    var phi_11479_: vec3<f32>;
    var phi_11478_: vec3<f32>;
    var phi_11475_: f32;
    var phi_3494_: bool;
    var phi_11590_: vec3<f32>;
    var phi_11481_: i32;
    var phi_6005_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11483_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6195_: bool;
    var phi_6202_: bool;
    var phi_6209_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11500_: vec2<f32>;
    var phi_11498_: f32;
    var phi_11497_: f32;
    var phi_11496_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11488_: f32;
    var phi_11485_: i32;
    var phi_11494_: f32;
    var phi_11491_: i32;
    var local_33: f32;
    var phi_11495_: f32;
    var phi_11499_: f32;
    var phi_11501_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11512_: f32;
    var phi_6681_: bool;
    var phi_6688_: bool;
    var phi_6695_: bool;
    var local_38: f32;
    var phi_11530_: vec2<f32>;
    var phi_11528_: f32;
    var phi_11527_: f32;
    var phi_11526_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11518_: f32;
    var phi_11515_: i32;
    var phi_11524_: f32;
    var phi_11521_: i32;
    var local_41: f32;
    var phi_11525_: f32;
    var phi_11529_: f32;
    var phi_11531_: f32;
    var phi_11557_: f32;
    var phi_11554_: vec3<f32>;
    var phi_11556_: f32;
    var phi_11553_: vec3<f32>;
    var phi_11559_: vec3<f32>;
    var phi_11558_: f32;
    var local_42: f32;
    var local_43: f32;
    var phi_11619_: f32;
    var phi_11618_: f32;
    var phi_11617_: f32;
    var phi_11616_: i32;
    var phi_11626_: f32;
    var phi_11634_: f32;
    var phi_11630_: f32;
    var phi_11625_: f32;
    var phi_11621_: i32;
    var phi_13056_: f32;
    var phi_7184_: bool;
    var phi_7192_: bool;
    var local_44: f32;
    var phi_13060_: f32;
    var phi_13068_: f32;
    var phi_13067_: f32;
    var phi_13065_: f32;
    var phi_13057_: f32;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_11620_: f32;
    var phi_11639_: f32;
    var phi_12443_: f32;
    var phi_12442_: f32;
    var phi_12390_: vec3<f32>;
    var phi_11972_: vec4<f32>;
    var phi_12076_: vec4<f32>;
    var phi_12077_: vec4<f32>;
    var phi_12078_: vec4<f32>;
    var phi_12079_: f32;
    var phi_12104_: vec4<f32>;
    var phi_12116_: vec4<f32>;
    var phi_12117_: vec4<f32>;
    var phi_12118_: vec4<f32>;
    var phi_12186_: f32;
    var phi_12545_: f32;
    var phi_12724_: vec3<f32>;
    var phi_12723_: i32;
    var local_49: vec3<f32>;
    var phi_12725_: vec3<f32>;
    var phi_12735_: vec3<f32>;
    var phi_12732_: u32;
    var phi_7796_: bool;
    var phi_7803_: bool;
    var phi_7810_: bool;
    var phi_7817_: bool;
    var phi_12944_: vec2<f32>;
    var phi_12942_: f32;
    var phi_12941_: f32;
    var phi_12940_: i32;
    var local_50: f32;
    var local_51: f32;
    var phi_12932_: f32;
    var phi_12929_: i32;
    var phi_12938_: f32;
    var phi_12935_: i32;
    var local_52: f32;
    var phi_12939_: f32;
    var phi_12943_: f32;
    var phi_7889_: bool;
    var phi_12912_: i32;
    var phi_12911_: i32;
    var phi_12909_: f32;
    var phi_12928_: vec2<f32>;
    var phi_12926_: f32;
    var phi_12925_: f32;
    var phi_12924_: i32;
    var local_53: f32;
    var local_54: f32;
    var phi_12916_: f32;
    var phi_12913_: i32;
    var phi_12922_: f32;
    var phi_12919_: i32;
    var local_55: f32;
    var phi_12923_: f32;
    var phi_12927_: f32;
    var phi_12945_: f32;
    var phi_13011_: vec3<f32>;
    var phi_12734_: vec3<f32>;
    var phi_12216_: vec4<f32>;
    var phi_12230_: vec4<f32>;
    var phi_12231_: vec4<f32>;
    var phi_12232_: vec4<f32>;
    var phi_12399_: f32;
    var phi_12381_: f32;
    var phi_12427_: vec3<f32>;
    var phi_12426_: vec3<f32>;
    var phi_12431_: f32;
    var phi_12430_: f32;
    var phi_12559_: vec3<f32>;
    var phi_12463_: vec3<f32>;
    var phi_12462_: i32;
    var local_56: vec3<f32>;
    var phi_12466_: i32;
    var phi_12467_: i32;
    var phi_12473_: i32;
    var phi_12474_: i32;
    var phi_12517_: vec3<f32>;
    var phi_12505_: vec2<f32>;
    var phi_12481_: vec3<f32>;
    var phi_4027_: bool;
    var phi_12501_: f32;
    var phi_12500_: vec3<f32>;
    var phi_12499_: i32;
    var local_57: vec3<f32>;
    var local_58: f32;
    var phi_12502_: vec3<f32>;
    var phi_12526_: vec3<f32>;
    var phi_12681_: vec3<f32>;
    var phi_12562_: u32;
    var phi_9845_: bool;
    var phi_9852_: bool;
    var phi_9859_: bool;
    var phi_9866_: bool;
    var phi_12598_: vec2<f32>;
    var phi_12596_: f32;
    var phi_12595_: f32;
    var phi_12594_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_12586_: f32;
    var phi_12583_: i32;
    var phi_12592_: f32;
    var phi_12589_: i32;
    var local_61: f32;
    var phi_12593_: f32;
    var phi_12597_: f32;
    var phi_9938_: bool;
    var phi_12566_: i32;
    var phi_12565_: i32;
    var phi_12563_: f32;
    var phi_12582_: vec2<f32>;
    var phi_12580_: f32;
    var phi_12579_: f32;
    var phi_12578_: i32;
    var local_62: f32;
    var local_63: f32;
    var phi_12570_: f32;
    var phi_12567_: i32;
    var phi_12576_: f32;
    var phi_12573_: i32;
    var local_64: f32;
    var phi_12577_: f32;
    var phi_12581_: f32;
    var phi_12599_: f32;
    var phi_12679_: vec3<f32>;
    var phi_12736_: vec3<f32>;
    var phi_12733_: vec3<f32>;
    var phi_12779_: f32;
    var phi_12782_: f32;
    var phi_12783_: vec3<f32>;
    var phi_12908_: vec2<f32>;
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

    let _e259 = global_9.member_2;
    let _e261 = global_24;
    let _e265 = global_9.member_2[2u];
    let _e268 = global_9.member_3;
    let _e273 = global_9.member_3[2u];
    let _e275 = vec2<f32>((dot(_e259.xy, _e261) + _e265), (dot(_e268.xy, _e261) + _e273));
    let _e278 = global_9.member_7[0u];
    let _e279 = (_e278 > 0f);
    if _e279 {
        let _e282 = global_9.member_7[1u];
        let _e283 = global_13;
        let _e284 = global_14;
        let _e285 = global_15;
        let _e288 = global_10;
        let _e291 = normalize((transpose(mat3x3<f32>(_e283, _e284, _e285)) * normalize(_e288)));
        let _e294 = max((abs(_e291) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e295 = (_e294 * _e294);
        let _e303 = (_e295 / vec3(max(((_e295.x + _e295.y) + _e295.z), 0.00000001f)));
        let _e304 = global_12;
        let _e305 = (_e304 * _e278);
        let _e306 = dpdx(_e304);
        let _e307 = (_e306 * _e278);
        let _e308 = dpdy(_e304);
        let _e309 = (_e308 * _e278);
        let _e311 = global_9.member_7;
        let _e312 = _e311.zw;
        let _e315 = ((_e282 > 0.5f) && (_e282 < 1.5f));
        if _e315 {
            phi_11273_ = _e305.yz;
        } else {
            phi_11273_ = vec2<f32>(_e305.z, -(_e305.y));
        }
        let _e322 = phi_11273_;
        let _e323 = (_e322 + _e312);
        let _e324 = (_e282 > 1.5f);
        if _e324 {
            phi_11274_ = _e305.zx;
        } else {
            phi_11274_ = _e305.xz;
        }
        let _e328 = phi_11274_;
        let _e329 = (_e328 + _e312);
        if _e315 {
            phi_11275_ = _e305.yx;
        } else {
            phi_11275_ = vec2<f32>(_e305.x, -(_e305.y));
        }
        let _e336 = phi_11275_;
        let _e337 = (_e336 + _e312);
        if _e315 {
            phi_11276_ = _e307.yz;
        } else {
            phi_11276_ = vec2<f32>(_e307.z, -(_e307.y));
        }
        let _e344 = phi_11276_;
        if _e315 {
            phi_11277_ = _e309.yz;
        } else {
            phi_11277_ = vec2<f32>(_e309.z, -(_e309.y));
        }
        let _e351 = phi_11277_;
        let _e356 = vec4<f32>(_e344.x, _e344.y, _e351.x, _e351.y);
        if _e324 {
            phi_11278_ = _e307.zx;
        } else {
            phi_11278_ = _e307.xz;
        }
        let _e360 = phi_11278_;
        if _e324 {
            phi_11279_ = _e309.zx;
        } else {
            phi_11279_ = _e309.xz;
        }
        let _e364 = phi_11279_;
        let _e369 = vec4<f32>(_e360.x, _e360.y, _e364.x, _e364.y);
        if _e315 {
            phi_11280_ = _e307.yx;
        } else {
            phi_11280_ = vec2<f32>(_e307.x, -(_e307.y));
        }
        let _e376 = phi_11280_;
        if _e315 {
            phi_11281_ = _e309.yx;
        } else {
            phi_11281_ = vec2<f32>(_e309.x, -(_e309.y));
        }
        let _e383 = phi_11281_;
        let _e388 = vec4<f32>(_e376.x, _e376.y, _e383.x, _e383.y);
        phi_11282_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e303.x > 0f) {
            let _e393 = textureSampleGrad(global_25, global_6, _e323, _e356.xy, _e356.zw);
            phi_11282_ = (_e393 * _e303.x);
        }
        let _e396 = phi_11282_;
        phi_11283_ = _e396;
        if (_e303.y > 0f) {
            let _e401 = textureSampleGrad(global_25, global_6, _e329, _e369.xy, _e369.zw);
            phi_11283_ = (_e396 + (_e401 * _e303.y));
        }
        let _e405 = phi_11283_;
        phi_11284_ = _e405;
        if (_e303.z > 0f) {
            let _e410 = textureSampleGrad(global_25, global_6, _e337, _e388.xy, _e388.zw);
            phi_11284_ = (_e405 + (_e410 * _e303.z));
        }
        let _e414 = phi_11284_;
        phi_11455_ = _e388;
        phi_11433_ = _e337;
        phi_11406_ = _e369;
        phi_11386_ = _e329;
        phi_11361_ = _e356;
        phi_11342_ = _e323;
        phi_11323_ = _e303;
        phi_11303_ = _e291;
        phi_11285_ = _e414;
    } else {
        let _e415 = textureSample(global_25, global_6, _e275);
        phi_11455_ = vec4<f32>();
        phi_11433_ = vec2<f32>();
        phi_11406_ = vec4<f32>();
        phi_11386_ = vec2<f32>();
        phi_11361_ = vec4<f32>();
        phi_11342_ = vec2<f32>();
        phi_11323_ = vec3<f32>();
        phi_11303_ = vec3<f32>();
        phi_11285_ = _e415;
    }
    let _e417 = phi_11455_;
    let _e419 = phi_11433_;
    let _e421 = phi_11406_;
    let _e423 = phi_11386_;
    let _e425 = phi_11361_;
    let _e427 = phi_11342_;
    let _e429 = phi_11323_;
    let _e431 = phi_11303_;
    let _e433 = phi_11285_;
    let _e434 = global_26;
    let _e435 = _e434.xyz;
    let _e437 = global_9.member;
    let _e440 = _e433.xyz;
    let _e444 = global_9.member[3u];
    let _e449 = global_9.member_6[0u];
    if ((_e444 * _e433.w) < _e449) {
        discard;
    }
    let _e452 = global_26[3u];
    let _e453 = global_27;
    let _e455 = (((_e435 * _e437.xyz) * _e440) * _e453.xyz);
    let _e457 = global_27[3u];
    let _e461 = global_9.member_1[0u];
    phi_11288_ = _e455;
    if (_e461 > 0.5f) {
        let _e463 = global_18;
        let _e466 = floor((_e463.xz * vec2<f32>(0.5f, 0.5f)));
        let _e470 = abs((_e466.x + _e466.y));
        phi_11288_ = (_e455 * select(0.75f, 1f, ((_e470 - (floor((_e470 / 2f)) * 2f)) < 0.5f)));
    }
    let _e479 = phi_11288_;
    let _e482 = global_9.member_3[3u];
    phi_12323_ = vec2<f32>(0f, 0f);
    phi_12249_ = 0f;
    phi_11660_ = _e479;
    if (_e482 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e487 = global_9.member_2[3u];
                let _e489 = vec4<f32>(_e487, _e482, 0f, 0f).xyy;
                let _e491 = floor((_e489 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e493 = (_e489 - (_e491 * 65536f));
                let _e495 = floor((_e493 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e497 = (_e493 - (_e495 * 256f));
                let _e509 = (_e491.y - 128f);
                let _e516 = (floor((_e509 * 0.03125f)) * 0.33333334f);
                let _e520 = global_10;
                let _e521 = normalize(_e520);
                let _e522 = global_11;
                let _e523 = _e522.xyz;
                let _e524 = dot(_e521, _e523);
                let _e530 = ((_e524 / max(length((_e523 - (_e521 * _e524))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e497.x, _e495.x, _e491.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_65 = (vec2<f32>(_e497.y, _e495.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e530) < -2f) {
                    phi_11286_ = 0f;
                    break;
                }
                let _e533 = global_12;
                let _e534 = (_e533 * (4f * exp2(((_e509 - (floor((_e509 / 32f)) * 32f)) * 0.33333334f))));
                let _e535 = floor(_e534);
                let _e536 = (_e534 - _e535);
                let _e540 = ((_e536 * _e536) * (vec3<f32>(3f, 3f, 3f) - (_e536 * 2f)));
                let _e542 = bitcast<vec3<u32>>(vec3<i32>(_e535));
                let _e551 = ((((_e542.x * 1597334677u) ^ (_e542.y * 3812015801u)) ^ (_e542.z * 2798796415u)) * 1597334677u);
                let _e560 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(1f, 0f, 0f))));
                let _e569 = ((((_e560.x * 1597334677u) ^ (_e560.y * 3812015801u)) ^ (_e560.z * 2798796415u)) * 1597334677u);
                let _e580 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(0f, 1f, 0f))));
                let _e589 = ((((_e580.x * 1597334677u) ^ (_e580.y * 3812015801u)) ^ (_e580.z * 2798796415u)) * 1597334677u);
                let _e598 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(1f, 1f, 0f))));
                let _e607 = ((((_e598.x * 1597334677u) ^ (_e598.y * 3812015801u)) ^ (_e598.z * 2798796415u)) * 1597334677u);
                let _e619 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(0f, 0f, 1f))));
                let _e628 = ((((_e619.x * 1597334677u) ^ (_e619.y * 3812015801u)) ^ (_e619.z * 2798796415u)) * 1597334677u);
                let _e637 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(1f, 0f, 1f))));
                let _e646 = ((((_e637.x * 1597334677u) ^ (_e637.y * 3812015801u)) ^ (_e637.z * 2798796415u)) * 1597334677u);
                let _e656 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(0f, 1f, 1f))));
                let _e665 = ((((_e656.x * 1597334677u) ^ (_e656.y * 3812015801u)) ^ (_e656.z * 2798796415u)) * 1597334677u);
                let _e674 = bitcast<vec3<u32>>(vec3<i32>((_e535 + vec3<f32>(1f, 1f, 1f))));
                let _e683 = ((((_e674.x * 1597334677u) ^ (_e674.y * 3812015801u)) ^ (_e674.z * 2798796415u)) * 1597334677u);
                let _e696 = ((_e534 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e697 = floor(_e696);
                let _e698 = (_e696 - _e697);
                let _e702 = ((_e698 * _e698) * (vec3<f32>(3f, 3f, 3f) - (_e698 * 2f)));
                let _e704 = bitcast<vec3<u32>>(vec3<i32>(_e697));
                let _e713 = ((((_e704.x * 1597334677u) ^ (_e704.y * 3812015801u)) ^ (_e704.z * 2798796415u)) * 1597334677u);
                let _e722 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(1f, 0f, 0f))));
                let _e731 = ((((_e722.x * 1597334677u) ^ (_e722.y * 3812015801u)) ^ (_e722.z * 2798796415u)) * 1597334677u);
                let _e742 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(0f, 1f, 0f))));
                let _e751 = ((((_e742.x * 1597334677u) ^ (_e742.y * 3812015801u)) ^ (_e742.z * 2798796415u)) * 1597334677u);
                let _e760 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(1f, 1f, 0f))));
                let _e769 = ((((_e760.x * 1597334677u) ^ (_e760.y * 3812015801u)) ^ (_e760.z * 2798796415u)) * 1597334677u);
                let _e781 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(0f, 0f, 1f))));
                let _e790 = ((((_e781.x * 1597334677u) ^ (_e781.y * 3812015801u)) ^ (_e781.z * 2798796415u)) * 1597334677u);
                let _e799 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(1f, 0f, 1f))));
                let _e808 = ((((_e799.x * 1597334677u) ^ (_e799.y * 3812015801u)) ^ (_e799.z * 2798796415u)) * 1597334677u);
                let _e818 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(0f, 1f, 1f))));
                let _e827 = ((((_e818.x * 1597334677u) ^ (_e818.y * 3812015801u)) ^ (_e818.z * 2798796415u)) * 1597334677u);
                let _e836 = bitcast<vec3<u32>>(vec3<i32>((_e697 + vec3<f32>(1f, 1f, 1f))));
                let _e845 = ((((_e836.x * 1597334677u) ^ (_e836.y * 3812015801u)) ^ (_e836.z * 2798796415u)) * 1597334677u);
                let _e858 = mix(0.45f, 0.05f, _e516);
                phi_11286_ = smoothstep(-(_e858), _e858, ((_e530 + -24.45f) + ((((mix(mix(mix((f32(((_e551 ^ (_e551 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e569 ^ (_e569 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e540.x), mix((f32(((_e589 ^ (_e589 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e607 ^ (_e607 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e540.x), _e540.y), mix(mix((f32(((_e628 ^ (_e628 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e646 ^ (_e646 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e540.x), mix((f32(((_e665 ^ (_e665 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e683 ^ (_e683 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e540.x), _e540.y), _e540.z) * 0.65f) + (mix(mix(mix((f32(((_e713 ^ (_e713 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e731 ^ (_e731 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e702.x), mix((f32(((_e751 ^ (_e751 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e769 ^ (_e769 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e702.x), _e702.y), mix(mix((f32(((_e790 ^ (_e790 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e808 ^ (_e808 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e702.x), mix((f32(((_e827 ^ (_e827 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e845 ^ (_e845 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e702.x), _e702.y), _e702.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e516))));
                break;
            }
        }
        let _e867 = phi_11286_;
        let _e869 = local_22;
        let _e4267 = local_65;
        phi_12323_ = _e4267;
        phi_12249_ = _e867;
        phi_11660_ = mix(_e479, ((_e435 * _e869) * mix(vec3<f32>(1f, 1f, 1f), (_e440 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e867));
    }
    let _e877 = phi_12323_;
    let _e879 = phi_12249_;
    let _e881 = phi_11660_;
    let _e882 = global_10;
    let _e883 = normalize(_e882);
    let _e886 = global_9.member_6[3u];
    let _e887 = (_e886 < -0.5f);
    phi_12132_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_11300_ = _e431;
    phi_11292_ = _e883;
    if _e887 {
        let _e888 = textureSample(global_23, global_6, _e261);
        let _e889 = global_11;
        let _e890 = _e889.xyz;
        let _e893 = (_e890 - (_e883 * dot(_e883, _e890)));
        phi_11291_ = _e883;
        if (dot(_e893, _e893) > 0.000000000001f) {
            let _e896 = normalize(_e893);
            let _e899 = global_11[3u];
            phi_11291_ = normalize((((_e896 * ((_e888.x * 2f) - 1f)) + ((cross(_e883, _e896) * select(1f, -1f, (_e899 < 0f))) * ((_e888.y * 2f) - 1f))) + (_e883 * ((_e888.z * 2f) - 1f))));
        }
        let _e919 = phi_11291_;
        phi_11318_ = _e431;
        if _e279 {
            let _e920 = global_13;
            let _e921 = global_14;
            let _e922 = global_15;
            phi_11318_ = normalize((transpose(mat3x3<f32>(_e920, _e921, _e922)) * _e919));
        }
        let _e928 = phi_11318_;
        phi_12132_ = _e888;
        phi_11300_ = _e928;
        phi_11292_ = _e919;
    }
    let _e930 = phi_12132_;
    let _e932 = phi_11300_;
    let _e934 = phi_11292_;
    let _e937 = global_9.member_6[1u];
    let _e938 = (_e937 > 0.5f);
    if (_e938 && _e279) {
        let _e942 = global_9.member_7[1u];
        let _e945 = ((_e942 > 0.5f) && (_e942 < 1.5f));
        let _e947 = sign((_e932 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_11424_ = vec3<f32>(0f, 0f, 0f);
        if (_e429.x > 0f) {
            let _e950 = vec3(_e945);
            let _e951 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e950);
            let _e952 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e950);
            let _e954 = vec3<f32>(_e947.x, 0f, 0f);
            let _e957 = textureSampleGrad(global_16, global_6, _e427, _e425.xy, _e425.zw);
            let _e960 = global_9.member_6[2u];
            if (_e960 > 0.5f) {
                if (_e960 > 1.5f) {
                    phi_11373_ = _e957.xw;
                } else {
                    phi_11373_ = _e957.xy;
                }
                let _e966 = phi_11373_;
                let _e968 = ((_e966 * 2f) - vec2<f32>(1f, 1f));
                phi_11374_ = vec3<f32>(_e968.x, _e968.y, sqrt(clamp((1f - dot(_e968, _e968)), 0f, 1f)));
            } else {
                phi_11374_ = ((_e957.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e980 = phi_11374_;
            let _e983 = global_9.member_4[2u];
            let _e985 = (_e980.xy * _e983);
            let _e990 = vec3<f32>(_e985.x, _e980.y, _e980.z);
            let _e1000 = (vec3<f32>(dot(_e932, _e951), dot(_e932, _e952), dot(_e932, _e954)) + vec3<f32>(0f, 0f, 1f));
            let _e1001 = (vec3<f32>(_e990.x, _e985.y, _e990.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1007 = (((_e1000 * dot(_e1000, _e1001)) / vec3(_e1000.z)) - _e1001);
            phi_11424_ = ((((_e951 * _e1007.x) + (_e952 * _e1007.y)) + (_e954 * _e1007.z)) * _e429.x);
        }
        let _e1018 = phi_11424_;
        phi_11473_ = _e1018;
        if (_e429.y > 0f) {
            let _e1022 = vec3((_e942 > 1.5f));
            let _e1023 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1022);
            let _e1024 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1022);
            let _e1026 = vec3<f32>(0f, _e947.y, 0f);
            let _e1029 = textureSampleGrad(global_16, global_6, _e423, _e421.xy, _e421.zw);
            let _e1032 = global_9.member_6[2u];
            if (_e1032 > 0.5f) {
                if (_e1032 > 1.5f) {
                    phi_11417_ = _e1029.xw;
                } else {
                    phi_11417_ = _e1029.xy;
                }
                let _e1038 = phi_11417_;
                let _e1040 = ((_e1038 * 2f) - vec2<f32>(1f, 1f));
                phi_11418_ = vec3<f32>(_e1040.x, _e1040.y, sqrt(clamp((1f - dot(_e1040, _e1040)), 0f, 1f)));
            } else {
                phi_11418_ = ((_e1029.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1052 = phi_11418_;
            let _e1055 = global_9.member_4[2u];
            let _e1057 = (_e1052.xy * _e1055);
            let _e1062 = vec3<f32>(_e1057.x, _e1052.y, _e1052.z);
            let _e1072 = (vec3<f32>(dot(_e932, _e1023), dot(_e932, _e1024), dot(_e932, _e1026)) + vec3<f32>(0f, 0f, 1f));
            let _e1073 = (vec3<f32>(_e1062.x, _e1057.y, _e1062.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1079 = (((_e1072 * dot(_e1072, _e1073)) / vec3(_e1072.z)) - _e1073);
            phi_11473_ = (_e1018 + ((((_e1023 * _e1079.x) + (_e1024 * _e1079.y)) + (_e1026 * _e1079.z)) * _e429.y));
        }
        let _e1091 = phi_11473_;
        phi_11474_ = _e1091;
        if (_e429.z > 0f) {
            let _e1094 = vec3(_e945);
            let _e1095 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1094);
            let _e1096 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1094);
            let _e1098 = vec3<f32>(0f, 0f, _e947.z);
            let _e1101 = textureSampleGrad(global_16, global_6, _e419, _e417.xy, _e417.zw);
            let _e1104 = global_9.member_6[2u];
            if (_e1104 > 0.5f) {
                if (_e1104 > 1.5f) {
                    phi_11466_ = _e1101.xw;
                } else {
                    phi_11466_ = _e1101.xy;
                }
                let _e1110 = phi_11466_;
                let _e1112 = ((_e1110 * 2f) - vec2<f32>(1f, 1f));
                phi_11467_ = vec3<f32>(_e1112.x, _e1112.y, sqrt(clamp((1f - dot(_e1112, _e1112)), 0f, 1f)));
            } else {
                phi_11467_ = ((_e1101.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1124 = phi_11467_;
            let _e1127 = global_9.member_4[2u];
            let _e1129 = (_e1124.xy * _e1127);
            let _e1134 = vec3<f32>(_e1129.x, _e1124.y, _e1124.z);
            let _e1144 = (vec3<f32>(dot(_e932, _e1095), dot(_e932, _e1096), dot(_e932, _e1098)) + vec3<f32>(0f, 0f, 1f));
            let _e1145 = (vec3<f32>(_e1134.x, _e1129.y, _e1134.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1151 = (((_e1144 * dot(_e1144, _e1145)) / vec3(_e1144.z)) - _e1145);
            phi_11474_ = (_e1091 + ((((_e1095 * _e1151.x) + (_e1096 * _e1151.y)) + (_e1098 * _e1151.z)) * _e429.z));
        }
        let _e1163 = phi_11474_;
        let _e1164 = global_13;
        let _e1165 = global_14;
        let _e1166 = global_15;
        let _e1169 = cross(_e1164, _e1165);
        phi_11478_ = normalize(((mat3x3<f32>(cross(_e1165, _e1166), cross(_e1166, _e1164), _e1169) * _e1163) * select(1f, -1f, (dot(_e1169, _e1166) < 0f))));
    } else {
        phi_11479_ = _e934;
        if _e938 {
            let _e1177 = global_11;
            let _e1178 = _e1177.xyz;
            let _e1181 = (_e1178 - (_e934 * dot(_e934, _e1178)));
            phi_11480_ = _e934;
            if (dot(_e1181, _e1181) > 0.000000000001f) {
                let _e1184 = normalize(_e1181);
                let _e1187 = global_11[3u];
                let _e1191 = textureSample(global_16, global_6, _e275);
                let _e1194 = global_9.member_6[2u];
                if (_e1194 > 0.5f) {
                    if (_e1194 > 1.5f) {
                        phi_11294_ = _e1191.xw;
                    } else {
                        phi_11294_ = _e1191.xy;
                    }
                    let _e1200 = phi_11294_;
                    let _e1202 = ((_e1200 * 2f) - vec2<f32>(1f, 1f));
                    phi_11295_ = vec3<f32>(_e1202.x, _e1202.y, sqrt(clamp((1f - dot(_e1202, _e1202)), 0f, 1f)));
                } else {
                    phi_11295_ = ((_e1191.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1214 = phi_11295_;
                let _e1217 = global_9.member_4[2u];
                let _e1219 = (_e1214.xy * _e1217);
                phi_11480_ = normalize((((_e1184 * _e1219.x) + ((cross(_e934, _e1184) * select(1f, -1f, (_e1187 < 0f))) * _e1219.y)) + (_e934 * _e1214.z)));
            }
            let _e1230 = phi_11480_;
            phi_11479_ = _e1230;
        }
        let _e1232 = phi_11479_;
        phi_11478_ = _e1232;
    }
    let _e1234 = phi_11478_;
    let _e1237 = global_9.member_5[3u];
    let _e1238 = (_e1237 > 0.5f);
    if _e1238 {
        let _e1241 = global_9.member_1[2u];
        phi_11475_ = clamp(_e1241, 0f, 1f);
    } else {
        phi_11475_ = 0f;
    }
    let _e1244 = phi_11475_;
    phi_3494_ = _e1238;
    if _e1238 {
        let _e1245 = global_28;
        phi_3494_ = !(_e1245);
    }
    let _e1248 = phi_3494_;
    phi_11590_ = _e1234;
    if (_e1248 && (_e1244 <= 0f)) {
        phi_11590_ = -(_e1234);
    }
    let _e1253 = phi_11590_;
    let _e1255 = global.member_4;
    let _e1257 = normalize(_e1255.xyz);
    let _e1259 = global.member_6;
    let _e1260 = _e1259.xyz;
    let _e1261 = global_18;
    let _e1262 = (_e1260 - _e1261);
    let _e1263 = normalize(_e1262);
    let _e1265 = normalize((_e1257 + _e1263));
    let _e1266 = global_28;
    let _e1268 = (_e883 * select(-1f, 1f, _e1266));
    let _e1270 = global_29[0u];
    let _e1271 = (_e1270 > 0.5f);
    let _e1274 = global.member_5[3u];
    phi_12442_ = 1f;
    phi_12390_ = _e881;
    if ((_e1274 > 0.5f) && _e1271) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1280 = global.member_21[0u];
                let _e1281 = i32(_e1280);
                let _e1283 = global.member_20;
                let _e1288 = global.member_20[3u];
                let _e1289 = (dot(_e1283.xyz, _e1261) + _e1288);
                phi_11481_ = 0i;
                local_42 = _e1289;
                local_43 = _e1289;
                local_44 = _e1289;
                loop {
                    let _e1291 = phi_11481_;
                    local_23 = _e1291;
                    local_24 = _e1291;
                    local_25 = _e1291;
                    local_26 = _e1291;
                    local_27 = _e1291;
                    local_28 = _e1291;
                    local_29 = _e1291;
                    local_34 = _e1291;
                    local_35 = _e1291;
                    local_36 = _e1291;
                    let _e1293 = (_e1291 < (_e1281 - 1i));
                    phi_6005_ = _e1293;
                    if _e1293 {
                        let _e1296 = global.member_16[_e1291];
                        phi_6005_ = (_e1289 > _e1296);
                    }
                    let _e1299 = phi_6005_;
                    if _e1299 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11481_ = (_e1291 + 1i);
                    }
                }
                let _e1303 = local_23;
                let _e1305 = global.member_16[_e1303];
                if (_e1289 > _e1305) {
                    phi_11559_ = vec3<f32>(1f, 1f, 1f);
                    phi_11558_ = 1f;
                    break;
                }
                let _e1307 = dot(_e1268, _e1257);
                let _e1311 = sqrt(max((1f - (_e1307 * _e1307)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1315 = global.member_25[2u];
                        let _e1316 = (_e1315 <= 0f);
                        local_30 = _e1315;
                        local_37 = _e1316;
                        local_38 = _e1315;
                        if _e1316 {
                            let _e1319 = global.member_22[2u];
                            phi_11483_ = _e1319;
                            break;
                        }
                        let _e1322 = global.member_14[0i];
                        let _e1325 = local_24;
                        let _e1327 = global.member_14[_e1325];
                        let _e1347 = global.member_25[3u];
                        phi_11483_ = max((_e1347 * (length(vec3<f32>(_e1327[0].x, _e1327[1].x, _e1327[2].x)) / length(vec3<f32>(_e1322[0].x, _e1322[1].x, _e1322[2].x)))), min(_e1347, 1f));
                        break;
                    }
                }
                let _e1352 = phi_11483_;
                let _e1355 = local_25;
                let _e1357 = global.member_18[_e1355];
                let _e1362 = (_e1261 + (_e1268 * (_e1357 * (1f + (_e1352 * _e1311)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1366 = local_26;
                        let _e1368 = global.member_14[_e1366];
                        let _e1373 = (_e1368 * vec4<f32>(_e1362.x, _e1362.y, _e1362.z, 1f));
                        let _e1375 = (_e1373.x < 0f);
                        phi_6195_ = _e1375;
                        if !(_e1375) {
                            phi_6195_ = (_e1373.x > 1f);
                        }
                        let _e1379 = phi_6195_;
                        phi_6202_ = _e1379;
                        if !(_e1379) {
                            phi_6202_ = (_e1373.y < 0f);
                        }
                        let _e1384 = phi_6202_;
                        phi_6209_ = _e1384;
                        if !(_e1384) {
                            phi_6209_ = (_e1373.y > 1f);
                        }
                        let _e1389 = phi_6209_;
                        if _e1389 {
                            phi_11501_ = 1f;
                            break;
                        }
                        let _e1391 = local_27;
                        let _e1395 = local_28;
                        let _e1401 = global.member_23;
                        let _e1402 = _e1401.xy;
                        let _e1403 = (vec2<f32>(f32((_e1391 & 1i)), f32((_e1395 >> bitcast<u32>(1i)))) * _e1402);
                        let _e1408 = local_29;
                        let _e1410 = global.member_19[_e1408];
                        let _e1411 = (min(_e1373.z, 1f) - _e1410);
                        let _e1414 = (_e1403 + (_e1373.xy * _e1402));
                        let _e1416 = global.member_22;
                        let _e1417 = _e1416.xy;
                        let _e1418 = (_e1417 * 0.5f);
                        let _e1419 = (_e1403 + _e1418);
                        let _e1421 = ((_e1403 + _e1402) - _e1418);
                        let _e1426 = vec4<f32>(_e1419.x, _e1419.y, _e1421.x, _e1421.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1429 = local_30;
                                let _e1430 = i32(_e1429);
                                if (_e1430 > 0i) {
                                    let _e1433 = global_3;
                                    let _e1437 = global.member_10[3u];
                                    let _e1445 = (fract((52.982918f * fract(dot((_e1433.xy + vec2((5.588238f * _e1437))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11500_ = vec2<f32>(cos(_e1445), sin(_e1445));
                                    phi_11498_ = 0f;
                                    phi_11497_ = 0f;
                                    phi_11496_ = 0i;
                                    loop {
                                        let _e1452 = phi_11500_;
                                        let _e1454 = phi_11498_;
                                        let _e1456 = phi_11497_;
                                        let _e1458 = phi_11496_;
                                        local_31 = _e1456;
                                        local_32 = _e1454;
                                        if (_e1458 < _e1430) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1462 = ((f32(_e1458) + 0.5f) * (1f / f32(_e1430)));
                                            let _e1466 = (1f - (0.5f * _e1462));
                                            let _e1471 = clamp((_e1414 + ((_e1452 * sqrt(_e1462)) * (_e1417 * _e1352))), _e1426.xy, _e1426.zw);
                                            let _e1476 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1471.x, _e1471.y, _e1411).xy, _e1411);
                                            phi_11500_ = vec2<f32>(((_e1452.x * -0.7373688f) - (_e1452.y * 0.6754903f)), ((_e1452.x * 0.6754903f) + (_e1452.y * -0.7373688f)));
                                            phi_11498_ = (_e1454 + _e1466);
                                            phi_11497_ = (_e1456 + (_e1466 * _e1476));
                                            phi_11496_ = (_e1458 + 1i);
                                        }
                                    }
                                    let _e1491 = local_31;
                                    let _e1493 = local_32;
                                    phi_11499_ = (_e1491 / _e1493);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1498 = global.member_22[2u];
                                        let _e1499 = i32(_e1498);
                                        if (_e1499 <= 0i) {
                                            let _e1503 = clamp(_e1414, _e1426.xy, _e1426.zw);
                                            let _e1508 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1503.x, _e1503.y, _e1411).xy, _e1411);
                                            phi_11495_ = _e1508;
                                            break;
                                        }
                                        let _e1510 = ((_e1414 / _e1417) + vec2<f32>(0.5f, 0.5f));
                                        let _e1511 = floor(_e1510);
                                        let _e1512 = (_e1510 - _e1511);
                                        let _e1514 = (_e1499 == 1i);
                                        if _e1514 {
                                            let _e1515 = (_e1512 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1515);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1515);
                                            let _e1521 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1512) / _e1521) - vec2<f32>(1f, 1f));
                                            let _e1525 = local_18[1i];
                                            local_19[1i] = ((_e1512 / _e1525) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1529 = (_e1512 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1529);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1529);
                                            let _e1537 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1512 * 2f)) / _e1537) - vec2<f32>(2f, 2f));
                                            let _e1542 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1512) / _e1542);
                                            let _e1545 = local_18[2i];
                                            local_19[2i] = ((_e1512 / _e1545) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1550 = select(3i, 2i, _e1514);
                                        phi_11488_ = 0f;
                                        phi_11485_ = 0i;
                                        loop {
                                            let _e1552 = phi_11488_;
                                            let _e1554 = phi_11485_;
                                            local_33 = _e1552;
                                            if (_e1554 < _e1550) {
                                                phi_11494_ = _e1552;
                                                phi_11491_ = 0i;
                                                loop {
                                                    let _e1557 = phi_11494_;
                                                    let _e1559 = phi_11491_;
                                                    local_66 = _e1557;
                                                    if (_e1559 < _e1550) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1563 = local_19[_e1559][0u];
                                                        let _e1566 = local_19[_e1554][1u];
                                                        let _e1572 = clamp((_e1417 * ((_e1511 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1563, _e1566))), _e1426.xy, _e1426.zw);
                                                        let _e1575 = local_18[_e1559][0u];
                                                        let _e1578 = local_18[_e1554][1u];
                                                        let _e1584 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1572.x, _e1572.y, _e1411).xy, _e1411);
                                                        phi_11494_ = (_e1557 + ((_e1575 * _e1578) * _e1584));
                                                        phi_11491_ = (_e1559 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4314 = local_66;
                                                phi_11488_ = _e4314;
                                                phi_11485_ = (_e1554 + 1i);
                                            }
                                        }
                                        let _e1590 = local_33;
                                        phi_11495_ = (_e1590 * select(0.0069444445f, 0.0625f, _e1514));
                                        break;
                                    }
                                }
                                let _e1593 = phi_11495_;
                                phi_11499_ = _e1593;
                                break;
                            }
                        }
                        let _e1595 = phi_11499_;
                        phi_11501_ = _e1595;
                        break;
                    }
                }
                let _e1597 = phi_11501_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1599 = local_34;
                let _e1601 = local_20[_e1599];
                let _e1604 = local_35;
                let _e1606 = global.member_17[_e1604];
                phi_11556_ = _e1597;
                phi_11553_ = _e1601;
                if (_e1289 > _e1606) {
                    let _e1610 = ((_e1289 - _e1606) / (_e1305 - _e1606));
                    let _e1612 = local_36;
                    let _e1613 = (_e1612 + 1i);
                    if (_e1613 < _e1281) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1617 = local_37;
                                if _e1617 {
                                    let _e1620 = global.member_22[2u];
                                    phi_11512_ = _e1620;
                                    break;
                                }
                                let _e1623 = global.member_14[0i];
                                let _e1626 = global.member_14[_e1613];
                                let _e1646 = global.member_25[3u];
                                phi_11512_ = max((_e1646 * (length(vec3<f32>(_e1626[0].x, _e1626[1].x, _e1626[2].x)) / length(vec3<f32>(_e1623[0].x, _e1623[1].x, _e1623[2].x)))), min(_e1646, 1f));
                                break;
                            }
                        }
                        let _e1651 = phi_11512_;
                        let _e1654 = global.member_18[_e1613];
                        let _e1659 = (_e1261 + (_e1268 * (_e1654 * (1f + (_e1651 * _e1311)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1663 = global.member_14[_e1613];
                                let _e1668 = (_e1663 * vec4<f32>(_e1659.x, _e1659.y, _e1659.z, 1f));
                                let _e1670 = (_e1668.x < 0f);
                                phi_6681_ = _e1670;
                                if !(_e1670) {
                                    phi_6681_ = (_e1668.x > 1f);
                                }
                                let _e1674 = phi_6681_;
                                phi_6688_ = _e1674;
                                if !(_e1674) {
                                    phi_6688_ = (_e1668.y < 0f);
                                }
                                let _e1679 = phi_6688_;
                                phi_6695_ = _e1679;
                                if !(_e1679) {
                                    phi_6695_ = (_e1668.y > 1f);
                                }
                                let _e1684 = phi_6695_;
                                if _e1684 {
                                    phi_11531_ = 1f;
                                    break;
                                }
                                let _e1692 = global.member_23;
                                let _e1693 = _e1692.xy;
                                let _e1694 = (vec2<f32>(f32((_e1613 & 1i)), f32((_e1613 >> bitcast<u32>(1i)))) * _e1693);
                                let _e1699 = global.member_19[_e1613];
                                let _e1700 = (min(_e1668.z, 1f) - _e1699);
                                let _e1703 = (_e1694 + (_e1668.xy * _e1693));
                                let _e1705 = global.member_22;
                                let _e1706 = _e1705.xy;
                                let _e1707 = (_e1706 * 0.5f);
                                let _e1708 = (_e1694 + _e1707);
                                let _e1710 = ((_e1694 + _e1693) - _e1707);
                                let _e1715 = vec4<f32>(_e1708.x, _e1708.y, _e1710.x, _e1710.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1718 = local_38;
                                        let _e1719 = i32(_e1718);
                                        if (_e1719 > 0i) {
                                            let _e1722 = global_3;
                                            let _e1726 = global.member_10[3u];
                                            let _e1734 = (fract((52.982918f * fract(dot((_e1722.xy + vec2((5.588238f * _e1726))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11530_ = vec2<f32>(cos(_e1734), sin(_e1734));
                                            phi_11528_ = 0f;
                                            phi_11527_ = 0f;
                                            phi_11526_ = 0i;
                                            loop {
                                                let _e1741 = phi_11530_;
                                                let _e1743 = phi_11528_;
                                                let _e1745 = phi_11527_;
                                                let _e1747 = phi_11526_;
                                                local_39 = _e1745;
                                                local_40 = _e1743;
                                                if (_e1747 < _e1719) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1751 = ((f32(_e1747) + 0.5f) * (1f / f32(_e1719)));
                                                    let _e1755 = (1f - (0.5f * _e1751));
                                                    let _e1760 = clamp((_e1703 + ((_e1741 * sqrt(_e1751)) * (_e1706 * _e1651))), _e1715.xy, _e1715.zw);
                                                    let _e1765 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1760.x, _e1760.y, _e1700).xy, _e1700);
                                                    phi_11530_ = vec2<f32>(((_e1741.x * -0.7373688f) - (_e1741.y * 0.6754903f)), ((_e1741.x * 0.6754903f) + (_e1741.y * -0.7373688f)));
                                                    phi_11528_ = (_e1743 + _e1755);
                                                    phi_11527_ = (_e1745 + (_e1755 * _e1765));
                                                    phi_11526_ = (_e1747 + 1i);
                                                }
                                            }
                                            let _e1780 = local_39;
                                            let _e1782 = local_40;
                                            phi_11529_ = (_e1780 / _e1782);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1787 = global.member_22[2u];
                                                let _e1788 = i32(_e1787);
                                                if (_e1788 <= 0i) {
                                                    let _e1792 = clamp(_e1703, _e1715.xy, _e1715.zw);
                                                    let _e1797 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1792.x, _e1792.y, _e1700).xy, _e1700);
                                                    phi_11525_ = _e1797;
                                                    break;
                                                }
                                                let _e1799 = ((_e1703 / _e1706) + vec2<f32>(0.5f, 0.5f));
                                                let _e1800 = floor(_e1799);
                                                let _e1801 = (_e1799 - _e1800);
                                                let _e1803 = (_e1788 == 1i);
                                                if _e1803 {
                                                    let _e1804 = (_e1801 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1804);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1804);
                                                    let _e1810 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1801) / _e1810) - vec2<f32>(1f, 1f));
                                                    let _e1814 = local_16[1i];
                                                    local_17[1i] = ((_e1801 / _e1814) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1818 = (_e1801 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1818);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1818);
                                                    let _e1826 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1801 * 2f)) / _e1826) - vec2<f32>(2f, 2f));
                                                    let _e1831 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1801) / _e1831);
                                                    let _e1834 = local_16[2i];
                                                    local_17[2i] = ((_e1801 / _e1834) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1839 = select(3i, 2i, _e1803);
                                                phi_11518_ = 0f;
                                                phi_11515_ = 0i;
                                                loop {
                                                    let _e1841 = phi_11518_;
                                                    let _e1843 = phi_11515_;
                                                    local_41 = _e1841;
                                                    if (_e1843 < _e1839) {
                                                        phi_11524_ = _e1841;
                                                        phi_11521_ = 0i;
                                                        loop {
                                                            let _e1846 = phi_11524_;
                                                            let _e1848 = phi_11521_;
                                                            local_67 = _e1846;
                                                            if (_e1848 < _e1839) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1852 = local_17[_e1848][0u];
                                                                let _e1855 = local_17[_e1843][1u];
                                                                let _e1861 = clamp((_e1706 * ((_e1800 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1852, _e1855))), _e1715.xy, _e1715.zw);
                                                                let _e1864 = local_16[_e1848][0u];
                                                                let _e1867 = local_16[_e1843][1u];
                                                                let _e1873 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1861.x, _e1861.y, _e1700).xy, _e1700);
                                                                phi_11524_ = (_e1846 + ((_e1864 * _e1867) * _e1873));
                                                                phi_11521_ = (_e1848 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4339 = local_67;
                                                        phi_11518_ = _e4339;
                                                        phi_11515_ = (_e1843 + 1i);
                                                    }
                                                }
                                                let _e1879 = local_41;
                                                phi_11525_ = (_e1879 * select(0.0069444445f, 0.0625f, _e1803));
                                                break;
                                            }
                                        }
                                        let _e1882 = phi_11525_;
                                        phi_11529_ = _e1882;
                                        break;
                                    }
                                }
                                let _e1884 = phi_11529_;
                                phi_11531_ = _e1884;
                                break;
                            }
                        }
                        let _e1886 = phi_11531_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1889 = local_21[_e1613];
                        phi_11557_ = mix(_e1597, _e1886, _e1610);
                        phi_11554_ = mix(_e1601, _e1889, vec3(_e1610));
                    } else {
                        phi_11557_ = mix(_e1597, 1f, _e1610);
                        phi_11554_ = _e1601;
                    }
                    let _e1894 = phi_11557_;
                    let _e1896 = phi_11554_;
                    phi_11556_ = _e1894;
                    phi_11553_ = _e1896;
                }
                let _e1898 = phi_11556_;
                let _e1900 = phi_11553_;
                let _e1903 = global.member_22[3u];
                phi_11559_ = select(vec3<f32>(1f, 1f, 1f), _e1900, vec3((_e1903 > 0.5f)));
                phi_11558_ = _e1898;
                break;
            }
        }
        let _e1908 = phi_11559_;
        let _e1910 = phi_11558_;
        phi_12443_ = _e1910;
        if (_e1910 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1914 = smoothstep(0f, 0.05f, dot(_e1253, _e1257));
                    let _e1917 = global.member_21[1u];
                    if ((_e1917 < 0.5f) || (_e1914 <= 0f)) {
                        phi_11639_ = 1f;
                        break;
                    }
                    let _e1923 = global.member_24[3u];
                    let _e1924 = i32(_e1923);
                    let _e1925 = global_3;
                    let _e1927 = vec2<i32>(_e1925.xy);
                    let _e1937 = i32(_e1917);
                    let _e1939 = local_42;
                    let _e1943 = local_43;
                    phi_11619_ = 0f;
                    phi_11618_ = 255f;
                    phi_11617_ = 0f;
                    phi_11616_ = -1i;
                    phi_11626_ = (0.1f * _e1943);
                    loop {
                        let _e1946 = phi_11619_;
                        let _e1948 = phi_11618_;
                        let _e1950 = phi_11617_;
                        let _e1952 = phi_11616_;
                        let _e1954 = phi_11626_;
                        local_45 = _e1950;
                        local_46 = _e1950;
                        local_47 = _e1946;
                        local_48 = _e1948;
                        if (_e1952 <= 1i) {
                            phi_11634_ = _e1950;
                            phi_11630_ = _e1946;
                            phi_11625_ = _e1954;
                            phi_11621_ = -1i;
                            phi_13056_ = _e1948;
                            loop {
                                let _e1957 = phi_11634_;
                                let _e1959 = phi_11630_;
                                let _e1961 = phi_11625_;
                                let _e1963 = phi_11621_;
                                let _e1965 = phi_13056_;
                                local_68 = _e1959;
                                local_69 = _e1965;
                                local_70 = _e1957;
                                local_71 = _e1961;
                                if (_e1963 <= 1i) {
                                    let _e1968 = ((_e1927 >> bitcast<vec2<u32>>(vec2(_e1924))) + vec2<i32>(_e1963, _e1952));
                                    let _e1970 = (_e1968.x < 0i);
                                    phi_7184_ = _e1970;
                                    if !(_e1970) {
                                        phi_7184_ = (_e1968.y < 0i);
                                    }
                                    let _e1975 = phi_7184_;
                                    phi_7192_ = _e1975;
                                    if !(_e1975) {
                                        phi_7192_ = (_e1968.x >= _e1937);
                                    }
                                    let _e1979 = phi_7192_;
                                    if _e1979 {
                                        phi_13068_ = _e1957;
                                        phi_13067_ = _e1959;
                                        phi_13065_ = _e1961;
                                        phi_13057_ = _e1965;
                                        continue;
                                    }
                                    let _e1984 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1927) / vec2(f32((1i << bitcast<u32>(_e1924))))) - vec2<f32>(_e1968)))), vec2<f32>(0f, 0f));
                                    let _e1987 = (_e1984.x * _e1984.y);
                                    let _e1993 = global_4.member[((_e1968.y * _e1937) + _e1968.x)];
                                    let _e1997 = local_44;
                                    let _e1999 = abs((bitcast<f32>((_e1993 & 4294967040u)) - _e1997));
                                    let _e2000 = (_e1999 < _e1961);
                                    phi_13060_ = _e1965;
                                    if _e2000 {
                                        phi_13060_ = f32((_e1993 & 255u));
                                    }
                                    let _e2004 = phi_13060_;
                                    let _e2005 = select(_e1961, _e1999, _e2000);
                                    if ((_e1987 <= 0f) || (_e1999 > ((0.005f * _e1939) + 0.001f))) {
                                        phi_13068_ = _e1957;
                                        phi_13067_ = _e1959;
                                        phi_13065_ = _e2005;
                                        phi_13057_ = _e2004;
                                        continue;
                                    }
                                    phi_13068_ = (_e1957 + _e1987);
                                    phi_13067_ = (_e1959 + (_e1987 * f32((_e1993 & 255u))));
                                    phi_13065_ = _e2005;
                                    phi_13057_ = _e2004;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2015 = phi_13068_;
                                    let _e2017 = phi_13067_;
                                    let _e2019 = phi_13065_;
                                    let _e2021 = phi_13057_;
                                    phi_11634_ = _e2015;
                                    phi_11630_ = _e2017;
                                    phi_11625_ = _e2019;
                                    phi_11621_ = (_e1963 + 1i);
                                    phi_13056_ = _e2021;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4357 = local_68;
                            phi_11619_ = _e4357;
                            let _e4360 = local_69;
                            phi_11618_ = _e4360;
                            let _e4363 = local_70;
                            phi_11617_ = _e4363;
                            phi_11616_ = (_e1952 + 1i);
                            let _e4367 = local_71;
                            phi_11626_ = _e4367;
                        }
                    }
                    let _e2025 = local_45;
                    if (_e2025 > 0f) {
                        let _e2028 = local_46;
                        let _e2031 = local_47;
                        phi_11620_ = (_e2031 / (255f * _e2028));
                    } else {
                        let _e2034 = local_48;
                        phi_11620_ = (_e2034 * 0.003921569f);
                    }
                    let _e2037 = phi_11620_;
                    phi_11639_ = mix(1f, _e2037, _e1914);
                    break;
                }
            }
            let _e2040 = phi_11639_;
            phi_12443_ = (_e1910 * _e2040);
        }
        let _e2043 = phi_12443_;
        phi_12442_ = _e2043;
        phi_12390_ = (_e881 * _e1908);
    }
    let _e2046 = phi_12442_;
    let _e2048 = phi_12390_;
    let _e2050 = global.member_5;
    let _e2054 = global.member_4[3u];
    let _e2055 = (_e2050.xyz * _e2054);
    let _e2056 = (_e886 > 0.5f);
    if _e2056 {
        phi_12079_ = 1f;
    } else {
        let _e2059 = global_9.member_4[3u];
        if _e279 {
            phi_11972_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2064 = textureSampleGrad(global_23, global_6, _e427, _e425.xy, _e425.zw);
                phi_11972_ = (_e2064 * _e429.x);
            }
            let _e2067 = phi_11972_;
            phi_12076_ = _e2067;
            if (_e429.y > 0f) {
                let _e2072 = textureSampleGrad(global_23, global_6, _e423, _e421.xy, _e421.zw);
                phi_12076_ = (_e2067 + (_e2072 * _e429.y));
            }
            let _e2076 = phi_12076_;
            phi_12077_ = _e2076;
            if (_e429.z > 0f) {
                let _e2081 = textureSampleGrad(global_23, global_6, _e419, _e417.xy, _e417.zw);
                phi_12077_ = (_e2076 + (_e2081 * _e429.z));
            }
            let _e2085 = phi_12077_;
            phi_12078_ = _e2085;
        } else {
            let _e2086 = textureSample(global_23, global_6, _e275);
            phi_12078_ = _e2086;
        }
        let _e2088 = phi_12078_;
        phi_12079_ = (1f + (_e2059 * (_e2088.x - 1f)));
    }
    let _e2094 = phi_12079_;
    phi_12186_ = _e2094;
    if _e887 {
        let _e2097 = global_9.member_4[3u];
        if _e279 {
            phi_12104_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2102 = textureSampleGrad(global_30, global_6, _e427, _e425.xy, _e425.zw);
                phi_12104_ = (_e2102 * _e429.x);
            }
            let _e2105 = phi_12104_;
            phi_12116_ = _e2105;
            if (_e429.y > 0f) {
                let _e2110 = textureSampleGrad(global_30, global_6, _e423, _e421.xy, _e421.zw);
                phi_12116_ = (_e2105 + (_e2110 * _e429.y));
            }
            let _e2114 = phi_12116_;
            phi_12117_ = _e2114;
            if (_e429.z > 0f) {
                let _e2119 = textureSampleGrad(global_30, global_6, _e419, _e417.xy, _e417.zw);
                phi_12117_ = (_e2114 + (_e2119 * _e429.z));
            }
            let _e2123 = phi_12117_;
            phi_12118_ = _e2123;
        } else {
            let _e2124 = textureSample(global_30, global_6, _e275);
            phi_12118_ = _e2124;
        }
        let _e2126 = phi_12118_;
        phi_12186_ = ((1f + (_e2097 * (_e2126.x - 1f))) * _e930.w);
    }
    let _e2134 = phi_12186_;
    let _e2136 = global_11[3u];
    let _e2137 = abs(_e2136);
    phi_12545_ = _e2134;
    if (_e2137 > 0f) {
        phi_12545_ = (_e2134 * min(_e2137, 1f));
    }
    let _e2142 = phi_12545_;
    if !(_e1238) {
        let _e2144 = dot(_e1253, _e1257);
        let _e2151 = global_9.member_1[3u];
        let _e2155 = global_9.member_1[2u];
        let _e2162 = global.member_29[0u];
        if (_e2162 > 0.5f) {
            let _e2165 = global.member_29;
            let _e2172 = ((_e2165.z * _e1253.x) - (_e2165.w * _e1253.z));
            let _e2176 = ((_e2165.w * _e1253.x) + (_e2165.z * _e1253.z));
            let _e2180 = (1.092548f * _e2172);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1253.y), (0.488603f * _e2176), (0.488603f * _e2172), (_e2180 * _e1253.y), ((1.092548f * _e1253.y) * _e2176), (0.315392f * (((3f * _e2176) * _e2176) - 1f)), (_e2180 * _e2176), (0.546274f * ((_e2172 * _e2172) - (_e1253.y * _e1253.y))));
            phi_12724_ = vec3<f32>(0f, 0f, 0f);
            phi_12723_ = 0i;
            loop {
                let _e2195 = phi_12724_;
                let _e2197 = phi_12723_;
                local_49 = _e2195;
                if (_e2197 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2201 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2197, 0i)), 0i);
                    let _e2204 = local_15[_e2197];
                    phi_12724_ = (_e2195 + (_e2201.xyz * _e2204));
                    phi_12723_ = (_e2197 + 1i);
                }
            }
            let _e2209 = local_49;
            let _e2213 = global.member_29[1u];
            phi_12725_ = (max(_e2209, vec3<f32>(0f, 0f, 0f)) * _e2213);
        } else {
            let _e2216 = global.member_9;
            let _e2219 = global.member_8;
            let _e2228 = global.member_8[3u];
            phi_12725_ = (mix(_e2216.xyz, _e2219.xyz, vec3(((_e1253.y * 0.5f) + 0.5f))) * _e2228);
        }
        let _e2231 = phi_12725_;
        let _e2237 = ((_e2048 * ((_e2231 * _e2142) + ((_e2055 * max(_e2144, 0f)) * _e2046))) + ((_e2055 * ((pow(max(dot(_e1253, _e1265), 0f), _e2151) * _e2155) * step(0f, _e2144))) * _e2046));
        let _e2240 = global.member_13[3u];
        phi_12734_ = _e2237;
        if (_e2240 > 0.5f) {
            let _e2243 = global.member_11;
            let _e2248 = global.member_11[3u];
            let _e2250 = global_3;
            let _e2251 = _e2250.xy;
            let _e2253 = global.member_12;
            let _e2258 = global.member_13;
            let _e2261 = clamp(floor((_e2251 * _e2253.xy)), vec2<f32>(0f, 0f), (_e2258.xy - vec2<f32>(1f, 1f)));
            let _e2266 = global.member_12[2u];
            let _e2270 = global.member_12[3u];
            let _e2275 = global.member_13[2u];
            let _e2280 = global.member_13[1u];
            let _e2286 = global.member_13[0u];
            let _e2290 = u32(((((clamp(floor(((log2(max((dot(_e2243.xyz, _e1261) + _e2248), 0.000001f)) * _e2266) + _e2270)), 0f, (_e2275 - 1f)) * _e2280) + _e2261.y) * _e2286) + _e2261.x));
            let _e2297 = global_21.member[(_e2290 >> bitcast<u32>(2i))][(_e2290 & 3u)];
            let _e2298 = (_e2297 & 65535u);
            phi_12735_ = _e2237;
            phi_12732_ = _e2298;
            loop {
                let _e2302 = phi_12735_;
                let _e2304 = phi_12732_;
                local_75 = _e2302;
                if (_e2304 < (_e2298 + (_e2297 >> bitcast<u32>(16i)))) {
                    let _e2307 = (_e2304 / 3u);
                    let _e2314 = global_22.member[(_e2307 >> bitcast<u32>(2i))][(_e2307 & 3u)];
                    let _e2320 = ((_e2314 >> bitcast<u32>(((_e2304 - (_e2307 * 3u)) * 10u))) & 1023u);
                    let _e2323 = global_17.member[_e2320];
                    let _e2325 = (_e2323.xyz - _e1261);
                    let _e2326 = dot(_e2325, _e2325);
                    let _e2328 = (_e2326 * _e2323.w);
                    let _e2331 = clamp((1f - (_e2328 * _e2328)), 0f, 1f);
                    let _e2334 = (_e2325 * inverseSqrt(max(_e2326, 0.00000001f)));
                    let _e2337 = global_19.member[_e2320];
                    let _e2340 = global_20.member[_e2320];
                    let _e2348 = clamp(((dot(-(_e2334), _e2340.xyz) * _e2337.w) + _e2340.w), 0f, 1f);
                    let _e2355 = (_e2337.xyz * ((((_e2331 * _e2331) * _e2348) * _e2348) / max(_e2326, 0.0001f)));
                    phi_13011_ = _e2355;
                    if _e1271 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2359 = global.member_21[2u];
                                let _e2360 = u32(_e2359);
                                if (_e2320 < _e2360) {
                                    let _e2364 = global.member_26[_e2320];
                                    let _e2367 = global.member_15[_e2320];
                                    let _e2376 = (_e2364.z * max((_e2367 * vec4<f32>(_e1261.x, _e1261.y, _e1261.z, 1f)).w, 0f));
                                    let _e2379 = global.member_25[0u];
                                    let _e2385 = global.member_25[1u];
                                    let _e2388 = ((_e1261 + (_e1268 * (_e2376 * _e2379))) + (_e2334 * (_e2376 * _e2385)));
                                    let _e2393 = (_e2367 * vec4<f32>(_e2388.x, _e2388.y, _e2388.z, 1f));
                                    if (_e2393.w <= 0f) {
                                        phi_12945_ = 1f;
                                        break;
                                    }
                                    let _e2398 = (_e2393.xyz / vec3(_e2393.w));
                                    let _e2400 = (_e2398.x < 0f);
                                    phi_7796_ = _e2400;
                                    if !(_e2400) {
                                        phi_7796_ = (_e2398.x > 1f);
                                    }
                                    let _e2404 = phi_7796_;
                                    phi_7803_ = _e2404;
                                    if !(_e2404) {
                                        phi_7803_ = (_e2398.y < 0f);
                                    }
                                    let _e2409 = phi_7803_;
                                    phi_7810_ = _e2409;
                                    if !(_e2409) {
                                        phi_7810_ = (_e2398.y > 1f);
                                    }
                                    let _e2414 = phi_7810_;
                                    phi_7817_ = _e2414;
                                    if !(_e2414) {
                                        phi_7817_ = (_e2398.z > 1f);
                                    }
                                    let _e2419 = phi_7817_;
                                    if _e2419 {
                                        phi_12945_ = 1f;
                                        break;
                                    }
                                    let _e2422 = _e2364.xy;
                                    let _e2424 = global.member_23;
                                    let _e2425 = _e2424.zw;
                                    let _e2428 = global.member_25[3u];
                                    let _e2430 = (_e2422 + (_e2398.xy * _e2425));
                                    let _e2432 = global.member_22;
                                    let _e2433 = _e2432.xy;
                                    let _e2434 = (_e2433 * 0.5f);
                                    let _e2435 = (_e2422 + _e2434);
                                    let _e2437 = ((_e2422 + _e2425) - _e2434);
                                    let _e2442 = vec4<f32>(_e2435.x, _e2435.y, _e2437.x, _e2437.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2446 = global.member_25[2u];
                                            let _e2447 = i32(_e2446);
                                            if (_e2447 > 0i) {
                                                let _e2452 = global.member_10[3u];
                                                let _e2460 = (fract((52.982918f * fract(dot((_e2251 + vec2((5.588238f * _e2452))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12944_ = vec2<f32>(cos(_e2460), sin(_e2460));
                                                phi_12942_ = 0f;
                                                phi_12941_ = 0f;
                                                phi_12940_ = 0i;
                                                loop {
                                                    let _e2467 = phi_12944_;
                                                    let _e2469 = phi_12942_;
                                                    let _e2471 = phi_12941_;
                                                    let _e2473 = phi_12940_;
                                                    local_50 = _e2471;
                                                    local_51 = _e2469;
                                                    if (_e2473 < _e2447) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2477 = ((f32(_e2473) + 0.5f) * (1f / f32(_e2447)));
                                                        let _e2481 = (1f - (0.5f * _e2477));
                                                        let _e2486 = clamp((_e2430 + ((_e2467 * sqrt(_e2477)) * (_e2433 * _e2428))), _e2442.xy, _e2442.zw);
                                                        let _e2491 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2486.x, _e2486.y, _e2398.z).xy, _e2398.z);
                                                        phi_12944_ = vec2<f32>(((_e2467.x * -0.7373688f) - (_e2467.y * 0.6754903f)), ((_e2467.x * 0.6754903f) + (_e2467.y * -0.7373688f)));
                                                        phi_12942_ = (_e2469 + _e2481);
                                                        phi_12941_ = (_e2471 + (_e2481 * _e2491));
                                                        phi_12940_ = (_e2473 + 1i);
                                                    }
                                                }
                                                let _e2506 = local_50;
                                                let _e2508 = local_51;
                                                phi_12943_ = (_e2506 / _e2508);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2513 = global.member_22[2u];
                                                    let _e2514 = i32(_e2513);
                                                    if (_e2514 <= 0i) {
                                                        let _e2518 = clamp(_e2430, _e2442.xy, _e2442.zw);
                                                        let _e2523 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2518.x, _e2518.y, _e2398.z).xy, _e2398.z);
                                                        phi_12939_ = _e2523;
                                                        break;
                                                    }
                                                    let _e2525 = ((_e2430 / _e2433) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2526 = floor(_e2525);
                                                    let _e2527 = (_e2525 - _e2526);
                                                    let _e2529 = (_e2514 == 1i);
                                                    if _e2529 {
                                                        let _e2530 = (_e2527 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2530);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2530);
                                                        let _e2536 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2527) / _e2536) - vec2<f32>(1f, 1f));
                                                        let _e2540 = local_11[1i];
                                                        local_12[1i] = ((_e2527 / _e2540) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2544 = (_e2527 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2544);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2544);
                                                        let _e2552 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2527 * 2f)) / _e2552) - vec2<f32>(2f, 2f));
                                                        let _e2557 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2527) / _e2557);
                                                        let _e2560 = local_11[2i];
                                                        local_12[2i] = ((_e2527 / _e2560) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2565 = select(3i, 2i, _e2529);
                                                    phi_12932_ = 0f;
                                                    phi_12929_ = 0i;
                                                    loop {
                                                        let _e2567 = phi_12932_;
                                                        let _e2569 = phi_12929_;
                                                        local_52 = _e2567;
                                                        if (_e2569 < _e2565) {
                                                            phi_12938_ = _e2567;
                                                            phi_12935_ = 0i;
                                                            loop {
                                                                let _e2572 = phi_12938_;
                                                                let _e2574 = phi_12935_;
                                                                local_73 = _e2572;
                                                                if (_e2574 < _e2565) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2578 = local_12[_e2574][0u];
                                                                    let _e2581 = local_12[_e2569][1u];
                                                                    let _e2587 = clamp((_e2433 * ((_e2526 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2578, _e2581))), _e2442.xy, _e2442.zw);
                                                                    let _e2590 = local_11[_e2574][0u];
                                                                    let _e2593 = local_11[_e2569][1u];
                                                                    let _e2599 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2587.x, _e2587.y, _e2398.z).xy, _e2398.z);
                                                                    phi_12938_ = (_e2572 + ((_e2590 * _e2593) * _e2599));
                                                                    phi_12935_ = (_e2574 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4421 = local_73;
                                                            phi_12932_ = _e4421;
                                                            phi_12929_ = (_e2569 + 1i);
                                                        }
                                                    }
                                                    let _e2605 = local_52;
                                                    phi_12939_ = (_e2605 * select(0.0069444445f, 0.0625f, _e2529));
                                                    break;
                                                }
                                            }
                                            let _e2608 = phi_12939_;
                                            phi_12943_ = _e2608;
                                            break;
                                        }
                                    }
                                    let _e2610 = phi_12943_;
                                    phi_12945_ = _e2610;
                                    break;
                                }
                                let _e2611 = (_e2320 - _e2360);
                                let _e2614 = global.member_21[3u];
                                if (_e2611 >= u32(_e2614)) {
                                    phi_12945_ = 1f;
                                    break;
                                }
                                let _e2619 = global.member_27[_e2611];
                                let _e2622 = global.member_28[_e2611];
                                let _e2624 = _e2619.xyz;
                                let _e2627 = (_e2619.w * length((_e1261 - _e2624)));
                                let _e2630 = global.member_25[0u];
                                let _e2636 = global.member_25[1u];
                                let _e2640 = (((_e1261 + (_e1268 * (_e2627 * _e2630))) + (_e2334 * (_e2627 * _e2636))) - _e2624);
                                let _e2641 = abs(_e2640);
                                let _e2644 = (_e2641.x >= _e2641.y);
                                phi_7889_ = _e2644;
                                if _e2644 {
                                    phi_7889_ = (_e2641.x >= _e2641.z);
                                }
                                let _e2648 = phi_7889_;
                                if _e2648 {
                                    phi_12911_ = select(1i, 0i, (_e2640.x > 0f));
                                    phi_12909_ = _e2641.x;
                                } else {
                                    let _e2653 = (_e2641.y >= _e2641.z);
                                    if _e2653 {
                                        phi_12912_ = select(3i, 2i, (_e2640.y > 0f));
                                    } else {
                                        phi_12912_ = select(5i, 4i, (_e2640.z > 0f));
                                    }
                                    let _e2661 = phi_12912_;
                                    phi_12911_ = _e2661;
                                    phi_12909_ = select(_e2641.z, _e2641.y, _e2653);
                                }
                                let _e2664 = phi_12911_;
                                let _e2666 = phi_12909_;
                                if (_e2666 <= 0f) {
                                    phi_12945_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2669 = local_13[_e2664];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2672 = local_14[_e2664];
                                let _e2677 = global.member_24[2u];
                                let _e2680 = (vec2<f32>(dot(_e2640, _e2669), dot(_e2640, _e2672)) / vec2((_e2666 * _e2677)));
                                let _e2684 = (_e2622.z + (_e2622.w / _e2666));
                                if (_e2684 > 1f) {
                                    phi_12945_ = 1f;
                                    break;
                                }
                                let _e2699 = global.member_24;
                                let _e2700 = _e2699.xy;
                                let _e2702 = (_e2622.xy + (vec2<f32>(f32((_e2664 - (i32(floor((f32(_e2664) / f32(3i)))) * 3i))), f32((_e2664 / 3i))) * _e2700));
                                let _e2712 = global.member_25[3u];
                                let _e2714 = (_e2702 + (vec2<f32>((0.5f + (0.5f * _e2680.x)), (0.5f - (0.5f * _e2680.y))) * _e2700));
                                let _e2716 = global.member_22;
                                let _e2717 = _e2716.xy;
                                let _e2718 = (_e2717 * 0.5f);
                                let _e2719 = (_e2702 + _e2718);
                                let _e2721 = ((_e2702 + _e2700) - _e2718);
                                let _e2726 = vec4<f32>(_e2719.x, _e2719.y, _e2721.x, _e2721.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2730 = global.member_25[2u];
                                        let _e2731 = i32(_e2730);
                                        if (_e2731 > 0i) {
                                            let _e2736 = global.member_10[3u];
                                            let _e2744 = (fract((52.982918f * fract(dot((_e2251 + vec2((5.588238f * _e2736))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12928_ = vec2<f32>(cos(_e2744), sin(_e2744));
                                            phi_12926_ = 0f;
                                            phi_12925_ = 0f;
                                            phi_12924_ = 0i;
                                            loop {
                                                let _e2751 = phi_12928_;
                                                let _e2753 = phi_12926_;
                                                let _e2755 = phi_12925_;
                                                let _e2757 = phi_12924_;
                                                local_53 = _e2755;
                                                local_54 = _e2753;
                                                if (_e2757 < _e2731) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2761 = ((f32(_e2757) + 0.5f) * (1f / f32(_e2731)));
                                                    let _e2765 = (1f - (0.5f * _e2761));
                                                    let _e2770 = clamp((_e2714 + ((_e2751 * sqrt(_e2761)) * (_e2717 * _e2712))), _e2726.xy, _e2726.zw);
                                                    let _e2775 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2770.x, _e2770.y, _e2684).xy, _e2684);
                                                    phi_12928_ = vec2<f32>(((_e2751.x * -0.7373688f) - (_e2751.y * 0.6754903f)), ((_e2751.x * 0.6754903f) + (_e2751.y * -0.7373688f)));
                                                    phi_12926_ = (_e2753 + _e2765);
                                                    phi_12925_ = (_e2755 + (_e2765 * _e2775));
                                                    phi_12924_ = (_e2757 + 1i);
                                                }
                                            }
                                            let _e2790 = local_53;
                                            let _e2792 = local_54;
                                            phi_12927_ = (_e2790 / _e2792);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2797 = global.member_22[2u];
                                                let _e2798 = i32(_e2797);
                                                if (_e2798 <= 0i) {
                                                    let _e2802 = clamp(_e2714, _e2726.xy, _e2726.zw);
                                                    let _e2807 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2802.x, _e2802.y, _e2684).xy, _e2684);
                                                    phi_12923_ = _e2807;
                                                    break;
                                                }
                                                let _e2809 = ((_e2714 / _e2717) + vec2<f32>(0.5f, 0.5f));
                                                let _e2810 = floor(_e2809);
                                                let _e2811 = (_e2809 - _e2810);
                                                let _e2813 = (_e2798 == 1i);
                                                if _e2813 {
                                                    let _e2814 = (_e2811 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2814);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2814);
                                                    let _e2820 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2811) / _e2820) - vec2<f32>(1f, 1f));
                                                    let _e2824 = local_9[1i];
                                                    local_10[1i] = ((_e2811 / _e2824) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2828 = (_e2811 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2828);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2828);
                                                    let _e2836 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2811 * 2f)) / _e2836) - vec2<f32>(2f, 2f));
                                                    let _e2841 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2811) / _e2841);
                                                    let _e2844 = local_9[2i];
                                                    local_10[2i] = ((_e2811 / _e2844) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2849 = select(3i, 2i, _e2813);
                                                phi_12916_ = 0f;
                                                phi_12913_ = 0i;
                                                loop {
                                                    let _e2851 = phi_12916_;
                                                    let _e2853 = phi_12913_;
                                                    local_55 = _e2851;
                                                    if (_e2853 < _e2849) {
                                                        phi_12922_ = _e2851;
                                                        phi_12919_ = 0i;
                                                        loop {
                                                            let _e2856 = phi_12922_;
                                                            let _e2858 = phi_12919_;
                                                            local_74 = _e2856;
                                                            if (_e2858 < _e2849) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2862 = local_10[_e2858][0u];
                                                                let _e2865 = local_10[_e2853][1u];
                                                                let _e2871 = clamp((_e2717 * ((_e2810 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2862, _e2865))), _e2726.xy, _e2726.zw);
                                                                let _e2874 = local_9[_e2858][0u];
                                                                let _e2877 = local_9[_e2853][1u];
                                                                let _e2883 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2871.x, _e2871.y, _e2684).xy, _e2684);
                                                                phi_12922_ = (_e2856 + ((_e2874 * _e2877) * _e2883));
                                                                phi_12919_ = (_e2858 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4440 = local_74;
                                                        phi_12916_ = _e4440;
                                                        phi_12913_ = (_e2853 + 1i);
                                                    }
                                                }
                                                let _e2889 = local_55;
                                                phi_12923_ = (_e2889 * select(0.0069444445f, 0.0625f, _e2813));
                                                break;
                                            }
                                        }
                                        let _e2892 = phi_12923_;
                                        phi_12927_ = _e2892;
                                        break;
                                    }
                                }
                                let _e2894 = phi_12927_;
                                phi_12945_ = _e2894;
                                break;
                            }
                        }
                        let _e2896 = phi_12945_;
                        phi_13011_ = (_e2355 * _e2896);
                    }
                    let _e2899 = phi_13011_;
                    let _e2900 = dot(_e1253, _e2334);
                    local_72 = (_e2302 + (((_e2048 * max(_e2900, 0f)) * _e2899) + (_e2899 * ((pow(max(dot(_e1253, normalize((_e2334 + _e1263))), 0f), _e2151) * _e2155) * step(0f, _e2900)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4407 = local_72;
                    phi_12735_ = _e4407;
                    phi_12732_ = (_e2304 + bitcast<u32>(1i));
                }
            }
            let _e4451 = local_75;
            phi_12734_ = _e4451;
        }
        let _e2918 = phi_12734_;
        phi_12733_ = _e2918;
    } else {
        if _e279 {
            phi_12216_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2923 = textureSampleGrad(global_30, global_6, _e427, _e425.xy, _e425.zw);
                phi_12216_ = (_e2923 * _e429.x);
            }
            let _e2926 = phi_12216_;
            phi_12230_ = _e2926;
            if (_e429.y > 0f) {
                let _e2931 = textureSampleGrad(global_30, global_6, _e423, _e421.xy, _e421.zw);
                phi_12230_ = (_e2926 + (_e2931 * _e429.y));
            }
            let _e2935 = phi_12230_;
            phi_12231_ = _e2935;
            if (_e429.z > 0f) {
                let _e2940 = textureSampleGrad(global_30, global_6, _e419, _e417.xy, _e417.zw);
                phi_12231_ = (_e2935 + (_e2940 * _e429.z));
            }
            let _e2944 = phi_12231_;
            phi_12232_ = _e2944;
        } else {
            let _e2945 = textureSample(global_30, global_6, _e275);
            phi_12232_ = _e2945;
        }
        let _e2947 = phi_12232_;
        let _e2950 = global_9.member_4[0u];
        let _e2954 = global_31[1u];
        let _e2956 = clamp(((_e2950 * _e2947.z) * _e2954), 0f, 1f);
        let _e2959 = global_9.member_4[1u];
        let _e2963 = global_31[0u];
        let _e2965 = clamp(((_e2959 * _e2947.y) * _e2963), 0.045f, 1f);
        phi_12399_ = _e2956;
        phi_12381_ = _e2965;
        if (_e879 > 0f) {
            phi_12399_ = mix(_e2956, _e877.y, _e879);
            phi_12381_ = mix(_e2965, max(_e877.x, 0.045f), _e879);
        }
        let _e2973 = phi_12399_;
        let _e2975 = phi_12381_;
        let _e2976 = (_e2975 * _e2975);
        let _e2978 = (_e2048 * (1f - _e2973));
        let _e2980 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2048, vec3(_e2973));
        let _e2981 = (_e1244 > 0f);
        phi_12426_ = _e1253;
        if _e2981 {
            let _e2982 = dpdx(_e1261);
            let _e2983 = dpdy(_e1261);
            let _e2984 = cross(_e2982, _e2983);
            phi_12427_ = _e1253;
            if (dot(_e2984, _e2984) > 0.00000000000000000001f) {
                phi_12427_ = normalize(((normalize(_e2984) * select(1f, -1f, (dot(_e2984, _e1263) < 0f))) + (_e1253 - _e883)));
            }
            let _e2996 = phi_12427_;
            phi_12426_ = _e2996;
        }
        let _e2998 = phi_12426_;
        let _e3000 = max(dot(_e2998, _e1263), 0.0001f);
        let _e3003 = dot(_e2998, _e1257);
        let _e3004 = clamp(_e3003, 0f, 1f);
        let _e3006 = clamp(dot(_e2998, _e1265), 0f, 1f);
        let _e3008 = clamp(dot(_e1263, _e1265), 0f, 1f);
        phi_12431_ = _e3000;
        phi_12430_ = _e3008;
        if _e2981 {
            phi_12431_ = max(_e3000, 0.5f);
            phi_12430_ = max(_e3008, 0.5f);
        }
        let _e3012 = phi_12431_;
        let _e3014 = phi_12430_;
        let _e3017 = (vec3<f32>(1f, 1f, 1f) - _e2980);
        let _e3019 = (_e2980 + (_e3017 * pow((1f - _e3014), 5f)));
        let _e3020 = (_e2976 * _e2976);
        let _e3022 = (_e3020 - 1f);
        let _e3024 = (((_e3006 * _e3006) * _e3022) + 1f);
        let _e3029 = (1f - _e3020);
        let _e3032 = sqrt((((_e3012 * _e3012) * _e3029) + _e3020));
        let _e3051 = ((((((vec3<f32>(1f, 1f, 1f) - _e3019) * _e2978) * clamp(dot(_e1253, _e1257), 0f, 1f)) + (((_e3019 * ((_e3020 / ((3.1415927f * _e3024) * _e3024)) * (0.5f / max(((_e3004 * _e3032) + (_e3012 * sqrt((((_e3004 * _e3004) * _e3029) + _e3020)))), 0.00001f)))) * 3.1415927f) * _e3004)) * _e2055) * _e2046);
        phi_12559_ = _e3051;
        if _e2981 {
            phi_12559_ = (_e3051 + (((((_e2978 * _e2055) * _e2046) * _e1244) * clamp(-(_e3003), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1263), _e1257), 0f, 1f), 3f)))));
        }
        let _e3067 = phi_12559_;
        let _e3070 = global.member_29[0u];
        if (_e3070 > 0.5f) {
            let _e3076 = textureSample(global_7, global_8, (((vec2<f32>(_e3012, _e2975) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3079 = global.member_29;
            let _e3086 = ((_e3079.z * _e1253.x) - (_e3079.w * _e1253.z));
            let _e3090 = ((_e3079.w * _e1253.x) + (_e3079.z * _e1253.z));
            let _e3094 = (1.092548f * _e3086);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1253.y), (0.488603f * _e3090), (0.488603f * _e3086), (_e3094 * _e1253.y), ((1.092548f * _e1253.y) * _e3090), (0.315392f * (((3f * _e3090) * _e3090) - 1f)), (_e3094 * _e3090), (0.546274f * ((_e3086 * _e3086) - (_e1253.y * _e1253.y))));
            phi_12463_ = vec3<f32>(0f, 0f, 0f);
            phi_12462_ = 0i;
            loop {
                let _e3109 = phi_12463_;
                let _e3111 = phi_12462_;
                local_56 = _e3109;
                if (_e3111 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3115 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e3111, 0i)), 0i);
                    let _e3118 = local_8[_e3111];
                    phi_12463_ = (_e3109 + (_e3115.xyz * _e3118));
                    phi_12462_ = (_e3111 + 1i);
                }
            }
            let _e3123 = local_56;
            let _e3127 = global.member_29[1u];
            let _e3130 = reflect(-(_e1263), _e2998);
            let _e3147 = vec2<f32>(((atan2(((_e3079.z * _e3130.x) - (_e3079.w * _e3130.z)), -(((_e3079.w * _e3130.x) + (_e3079.z * _e3130.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3130.y, -1f, 1f)) * 0.31830987f));
            let _e3148 = (_e2975 * 5f);
            let _e3150 = min(i32(_e3148), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3152 = local_6[_e3150];
            let _e3156 = ((_e3147 * vec2<f32>(_e3152.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3157 = floor(_e3156);
            let _e3158 = (_e3156 - _e3157);
            let _e3160 = i32(_e3157.x);
            let _e3162 = i32(_e3157.y);
            phi_12466_ = _e3160;
            if (_e3160 < 0i) {
                phi_12466_ = (_e3160 + _e3152.z);
            }
            let _e3167 = phi_12466_;
            phi_12467_ = _e3167;
            if (_e3167 >= _e3152.z) {
                phi_12467_ = (_e3167 - _e3152.z);
            }
            let _e3172 = phi_12467_;
            let _e3173 = (_e3172 + 1i);
            let _e3175 = select(_e3173, 0i, (_e3173 == _e3152.z));
            let _e3179 = min((_e3162 + 1i), (_e3152.w - 1i));
            let _e3180 = max(_e3162, 0i);
            let _e3181 = _e3152.xy;
            let _e3184 = textureLoad(global_5, (_e3181 + vec2<i32>(_e3172, _e3180)), 0i);
            let _e3188 = textureLoad(global_5, (_e3181 + vec2<i32>(_e3175, _e3180)), 0i);
            let _e3192 = textureLoad(global_5, (_e3181 + vec2<i32>(_e3172, _e3179)), 0i);
            let _e3196 = textureLoad(global_5, (_e3181 + vec2<i32>(_e3175, _e3179)), 0i);
            let _e3199 = vec3(_e3158.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3207 = local_7[(_e3150 + 1i)];
            let _e3211 = ((_e3147 * vec2<f32>(_e3207.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3212 = floor(_e3211);
            let _e3213 = (_e3211 - _e3212);
            let _e3215 = i32(_e3212.x);
            let _e3217 = i32(_e3212.y);
            phi_12473_ = _e3215;
            if (_e3215 < 0i) {
                phi_12473_ = (_e3215 + _e3207.z);
            }
            let _e3222 = phi_12473_;
            phi_12474_ = _e3222;
            if (_e3222 >= _e3207.z) {
                phi_12474_ = (_e3222 - _e3207.z);
            }
            let _e3227 = phi_12474_;
            let _e3228 = (_e3227 + 1i);
            let _e3230 = select(_e3228, 0i, (_e3228 == _e3207.z));
            let _e3234 = min((_e3217 + 1i), (_e3207.w - 1i));
            let _e3235 = max(_e3217, 0i);
            let _e3236 = _e3207.xy;
            let _e3239 = textureLoad(global_5, (_e3236 + vec2<i32>(_e3227, _e3235)), 0i);
            let _e3243 = textureLoad(global_5, (_e3236 + vec2<i32>(_e3230, _e3235)), 0i);
            let _e3247 = textureLoad(global_5, (_e3236 + vec2<i32>(_e3227, _e3234)), 0i);
            let _e3251 = textureLoad(global_5, (_e3236 + vec2<i32>(_e3230, _e3234)), 0i);
            let _e3254 = vec3(_e3213.x);
            phi_12517_ = (max(_e3123, vec3<f32>(0f, 0f, 0f)) * _e3127);
            phi_12505_ = _e3076.xy;
            phi_12481_ = (mix(mix(mix(_e3184.xyz, _e3188.xyz, _e3199), mix(_e3192.xyz, _e3196.xyz, _e3199), vec3(_e3158.y)), mix(mix(_e3239.xyz, _e3243.xyz, _e3254), mix(_e3247.xyz, _e3251.xyz, _e3254), vec3(_e3213.y)), vec3((_e3148 - f32(_e3150)))) * _e3127);
        } else {
            let _e3266 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2975) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3279 = global.member_9;
            let _e3280 = _e3279.xyz;
            let _e3282 = global.member_8;
            let _e3283 = _e3282.xyz;
            let _e3291 = global.member_8[3u];
            let _e3292 = (mix(_e3280, _e3283, vec3(((_e1253.y * 0.5f) + 0.5f))) * _e3291);
            phi_12517_ = _e3292;
            phi_12505_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3266.x * _e3266.x), exp2((-9.28f * _e3012))) * _e3266.x) + _e3266.y)) + _e3266.zw);
            phi_12481_ = mix((mix(_e3280, _e3283, vec3(((reflect(-(_e1263), _e2998).y * 0.5f) + 0.5f))) * _e3291), _e3292, vec3(_e2975));
        }
        let _e3304 = phi_12517_;
        let _e3306 = phi_12505_;
        let _e3308 = phi_12481_;
        phi_4027_ = _e2056;
        if _e2056 {
            let _e3311 = global.member_33[2u];
            phi_4027_ = (_e3311 > 0.5f);
        }
        let _e3314 = phi_4027_;
        phi_12526_ = _e3308;
        if _e3314 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3317 = global.member_31;
                    let _e3318 = _e3317.xyz;
                    let _e3321 = global.member_33[0u];
                    let _e3326 = global.member_31[3u];
                    let _e3335 = global.member_32[1u];
                    let _e3341 = global.member_32[0u];
                    let _e3344 = (((_e3341 * (1f - smoothstep((_e3321 * 0.5f), _e3321, abs((dot(_e3318, _e1261) - _e3326))))) * smoothstep(0.5f, 0.9f, dot(_e1268, _e3318))) * (1f - smoothstep((_e3335 * 0.5f), _e3335, _e2975)));
                    if (_e3344 <= 0f) {
                        phi_12502_ = _e3308;
                        break;
                    }
                    let _e3351 = global.member_32[3u];
                    let _e3353 = (_e1261 + ((_e1253 - (_e3318 * dot(_e1253, _e3318))) * _e3351));
                    let _e3355 = global.member_30;
                    let _e3360 = (_e3355 * vec4<f32>(_e3353.x, _e3353.y, _e3353.z, 1f));
                    let _e3372 = global.member_32[2u];
                    phi_12501_ = 0f;
                    phi_12500_ = vec3<f32>(0f, 0f, 0f);
                    phi_12499_ = 0i;
                    loop {
                        let _e3375 = phi_12501_;
                        let _e3377 = phi_12500_;
                        let _e3379 = phi_12499_;
                        local_57 = _e3377;
                        local_58 = _e3375;
                        if (_e3379 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3381 = f32(_e3379);
                            let _e3386 = (_e3381 * 2.3999631f);
                            let _e3390 = global.member_33[1u];
                            let _e3395 = ((((vec2<f32>(_e3360.x, -(_e3360.y)) / vec2(_e3360.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3386) * _e3390), sin(_e3386)) * (sqrt(((_e3381 + 0.5f) * 0.083333336f)) * (_e3372 * _e2975))));
                            let _e3397 = min(_e3395, (vec2<f32>(1f, 1f) - _e3395));
                            let _e3401 = smoothstep(0f, 0.04f, min(_e3397.x, _e3397.y));
                            let _e3403 = textureSampleLevel(global_23, global_6, clamp(_e3395, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3404 = _e3403.xyz;
                            phi_12501_ = (_e3375 + (_e3403.w * _e3401));
                            phi_12500_ = (_e3377 + ((_e3404 / (vec3<f32>(1f, 1f, 1f) - min(_e3404, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3401));
                            phi_12499_ = (_e3379 + 1i);
                        }
                    }
                    let _e3415 = local_57;
                    let _e3418 = local_58;
                    phi_12502_ = mix(_e3308, ((_e3415 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3308 * (1f - (_e3418 * 0.083333336f)))), vec3(_e3344));
                    break;
                }
            }
            let _e3426 = phi_12502_;
            phi_12526_ = _e3426;
        }
        let _e3428 = phi_12526_;
        let _e3433 = ((_e2980 * _e3306.x) + vec3(_e3306.y));
        let _e3440 = (_e3067 + (((((vec3<f32>(1f, 1f, 1f) - _e3433) * _e2978) * _e3304) + (_e3433 * _e3428)) * _e2142));
        let _e3443 = global.member_13[3u];
        phi_12736_ = _e3440;
        if (_e3443 > 0.5f) {
            let _e3446 = global.member_11;
            let _e3451 = global.member_11[3u];
            let _e3453 = global_3;
            let _e3454 = _e3453.xy;
            let _e3456 = global.member_12;
            let _e3461 = global.member_13;
            let _e3464 = clamp(floor((_e3454 * _e3456.xy)), vec2<f32>(0f, 0f), (_e3461.xy - vec2<f32>(1f, 1f)));
            let _e3469 = global.member_12[2u];
            let _e3473 = global.member_12[3u];
            let _e3478 = global.member_13[2u];
            let _e3483 = global.member_13[1u];
            let _e3489 = global.member_13[0u];
            let _e3493 = u32(((((clamp(floor(((log2(max((dot(_e3446.xyz, _e1261) + _e3451), 0.000001f)) * _e3469) + _e3473)), 0f, (_e3478 - 1f)) * _e3483) + _e3464.y) * _e3489) + _e3464.x));
            let _e3500 = global_21.member[(_e3493 >> bitcast<u32>(2i))][(_e3493 & 3u)];
            let _e3501 = (_e3500 & 65535u);
            phi_12681_ = _e3440;
            phi_12562_ = _e3501;
            loop {
                let _e3505 = phi_12681_;
                let _e3507 = phi_12562_;
                local_79 = _e3505;
                if (_e3507 < (_e3501 + (_e3500 >> bitcast<u32>(16i)))) {
                    let _e3510 = (_e3507 / 3u);
                    let _e3517 = global_22.member[(_e3510 >> bitcast<u32>(2i))][(_e3510 & 3u)];
                    let _e3523 = ((_e3517 >> bitcast<u32>(((_e3507 - (_e3510 * 3u)) * 10u))) & 1023u);
                    let _e3526 = global_17.member[_e3523];
                    let _e3528 = (_e3526.xyz - _e1261);
                    let _e3529 = dot(_e3528, _e3528);
                    let _e3531 = (_e3529 * _e3526.w);
                    let _e3534 = clamp((1f - (_e3531 * _e3531)), 0f, 1f);
                    let _e3537 = (_e3528 * inverseSqrt(max(_e3529, 0.00000001f)));
                    let _e3540 = global_19.member[_e3523];
                    let _e3543 = global_20.member[_e3523];
                    let _e3551 = clamp(((dot(-(_e3537), _e3543.xyz) * _e3540.w) + _e3543.w), 0f, 1f);
                    let _e3558 = (_e3540.xyz * ((((_e3534 * _e3534) * _e3551) * _e3551) / max(_e3529, 0.0001f)));
                    phi_12679_ = _e3558;
                    if _e1271 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3562 = global.member_21[2u];
                                let _e3563 = u32(_e3562);
                                if (_e3523 < _e3563) {
                                    let _e3567 = global.member_26[_e3523];
                                    let _e3570 = global.member_15[_e3523];
                                    let _e3579 = (_e3567.z * max((_e3570 * vec4<f32>(_e1261.x, _e1261.y, _e1261.z, 1f)).w, 0f));
                                    let _e3582 = global.member_25[0u];
                                    let _e3588 = global.member_25[1u];
                                    let _e3591 = ((_e1261 + (_e1268 * (_e3579 * _e3582))) + (_e3537 * (_e3579 * _e3588)));
                                    let _e3596 = (_e3570 * vec4<f32>(_e3591.x, _e3591.y, _e3591.z, 1f));
                                    if (_e3596.w <= 0f) {
                                        phi_12599_ = 1f;
                                        break;
                                    }
                                    let _e3601 = (_e3596.xyz / vec3(_e3596.w));
                                    let _e3603 = (_e3601.x < 0f);
                                    phi_9845_ = _e3603;
                                    if !(_e3603) {
                                        phi_9845_ = (_e3601.x > 1f);
                                    }
                                    let _e3607 = phi_9845_;
                                    phi_9852_ = _e3607;
                                    if !(_e3607) {
                                        phi_9852_ = (_e3601.y < 0f);
                                    }
                                    let _e3612 = phi_9852_;
                                    phi_9859_ = _e3612;
                                    if !(_e3612) {
                                        phi_9859_ = (_e3601.y > 1f);
                                    }
                                    let _e3617 = phi_9859_;
                                    phi_9866_ = _e3617;
                                    if !(_e3617) {
                                        phi_9866_ = (_e3601.z > 1f);
                                    }
                                    let _e3622 = phi_9866_;
                                    if _e3622 {
                                        phi_12599_ = 1f;
                                        break;
                                    }
                                    let _e3625 = _e3567.xy;
                                    let _e3627 = global.member_23;
                                    let _e3628 = _e3627.zw;
                                    let _e3631 = global.member_25[3u];
                                    let _e3633 = (_e3625 + (_e3601.xy * _e3628));
                                    let _e3635 = global.member_22;
                                    let _e3636 = _e3635.xy;
                                    let _e3637 = (_e3636 * 0.5f);
                                    let _e3638 = (_e3625 + _e3637);
                                    let _e3640 = ((_e3625 + _e3628) - _e3637);
                                    let _e3645 = vec4<f32>(_e3638.x, _e3638.y, _e3640.x, _e3640.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3649 = global.member_25[2u];
                                            let _e3650 = i32(_e3649);
                                            if (_e3650 > 0i) {
                                                let _e3655 = global.member_10[3u];
                                                let _e3663 = (fract((52.982918f * fract(dot((_e3454 + vec2((5.588238f * _e3655))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12598_ = vec2<f32>(cos(_e3663), sin(_e3663));
                                                phi_12596_ = 0f;
                                                phi_12595_ = 0f;
                                                phi_12594_ = 0i;
                                                loop {
                                                    let _e3670 = phi_12598_;
                                                    let _e3672 = phi_12596_;
                                                    let _e3674 = phi_12595_;
                                                    let _e3676 = phi_12594_;
                                                    local_59 = _e3674;
                                                    local_60 = _e3672;
                                                    if (_e3676 < _e3650) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3680 = ((f32(_e3676) + 0.5f) * (1f / f32(_e3650)));
                                                        let _e3684 = (1f - (0.5f * _e3680));
                                                        let _e3689 = clamp((_e3633 + ((_e3670 * sqrt(_e3680)) * (_e3636 * _e3631))), _e3645.xy, _e3645.zw);
                                                        let _e3694 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3689.x, _e3689.y, _e3601.z).xy, _e3601.z);
                                                        phi_12598_ = vec2<f32>(((_e3670.x * -0.7373688f) - (_e3670.y * 0.6754903f)), ((_e3670.x * 0.6754903f) + (_e3670.y * -0.7373688f)));
                                                        phi_12596_ = (_e3672 + _e3684);
                                                        phi_12595_ = (_e3674 + (_e3684 * _e3694));
                                                        phi_12594_ = (_e3676 + 1i);
                                                    }
                                                }
                                                let _e3709 = local_59;
                                                let _e3711 = local_60;
                                                phi_12597_ = (_e3709 / _e3711);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3716 = global.member_22[2u];
                                                    let _e3717 = i32(_e3716);
                                                    if (_e3717 <= 0i) {
                                                        let _e3721 = clamp(_e3633, _e3645.xy, _e3645.zw);
                                                        let _e3726 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3721.x, _e3721.y, _e3601.z).xy, _e3601.z);
                                                        phi_12593_ = _e3726;
                                                        break;
                                                    }
                                                    let _e3728 = ((_e3633 / _e3636) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3729 = floor(_e3728);
                                                    let _e3730 = (_e3728 - _e3729);
                                                    let _e3732 = (_e3717 == 1i);
                                                    if _e3732 {
                                                        let _e3733 = (_e3730 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3733);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3733);
                                                        let _e3739 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3730) / _e3739) - vec2<f32>(1f, 1f));
                                                        let _e3743 = local_2[1i];
                                                        local_3[1i] = ((_e3730 / _e3743) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3747 = (_e3730 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3747);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3747);
                                                        let _e3755 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3730 * 2f)) / _e3755) - vec2<f32>(2f, 2f));
                                                        let _e3760 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3730) / _e3760);
                                                        let _e3763 = local_2[2i];
                                                        local_3[2i] = ((_e3730 / _e3763) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3768 = select(3i, 2i, _e3732);
                                                    phi_12586_ = 0f;
                                                    phi_12583_ = 0i;
                                                    loop {
                                                        let _e3770 = phi_12586_;
                                                        let _e3772 = phi_12583_;
                                                        local_61 = _e3770;
                                                        if (_e3772 < _e3768) {
                                                            phi_12592_ = _e3770;
                                                            phi_12589_ = 0i;
                                                            loop {
                                                                let _e3775 = phi_12592_;
                                                                let _e3777 = phi_12589_;
                                                                local_77 = _e3775;
                                                                if (_e3777 < _e3768) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3781 = local_3[_e3777][0u];
                                                                    let _e3784 = local_3[_e3772][1u];
                                                                    let _e3790 = clamp((_e3636 * ((_e3729 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3781, _e3784))), _e3645.xy, _e3645.zw);
                                                                    let _e3793 = local_2[_e3777][0u];
                                                                    let _e3796 = local_2[_e3772][1u];
                                                                    let _e3802 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3790.x, _e3790.y, _e3601.z).xy, _e3601.z);
                                                                    phi_12592_ = (_e3775 + ((_e3793 * _e3796) * _e3802));
                                                                    phi_12589_ = (_e3777 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4497 = local_77;
                                                            phi_12586_ = _e4497;
                                                            phi_12583_ = (_e3772 + 1i);
                                                        }
                                                    }
                                                    let _e3808 = local_61;
                                                    phi_12593_ = (_e3808 * select(0.0069444445f, 0.0625f, _e3732));
                                                    break;
                                                }
                                            }
                                            let _e3811 = phi_12593_;
                                            phi_12597_ = _e3811;
                                            break;
                                        }
                                    }
                                    let _e3813 = phi_12597_;
                                    phi_12599_ = _e3813;
                                    break;
                                }
                                let _e3814 = (_e3523 - _e3563);
                                let _e3817 = global.member_21[3u];
                                if (_e3814 >= u32(_e3817)) {
                                    phi_12599_ = 1f;
                                    break;
                                }
                                let _e3822 = global.member_27[_e3814];
                                let _e3825 = global.member_28[_e3814];
                                let _e3827 = _e3822.xyz;
                                let _e3830 = (_e3822.w * length((_e1261 - _e3827)));
                                let _e3833 = global.member_25[0u];
                                let _e3839 = global.member_25[1u];
                                let _e3843 = (((_e1261 + (_e1268 * (_e3830 * _e3833))) + (_e3537 * (_e3830 * _e3839))) - _e3827);
                                let _e3844 = abs(_e3843);
                                let _e3847 = (_e3844.x >= _e3844.y);
                                phi_9938_ = _e3847;
                                if _e3847 {
                                    phi_9938_ = (_e3844.x >= _e3844.z);
                                }
                                let _e3851 = phi_9938_;
                                if _e3851 {
                                    phi_12565_ = select(1i, 0i, (_e3843.x > 0f));
                                    phi_12563_ = _e3844.x;
                                } else {
                                    let _e3856 = (_e3844.y >= _e3844.z);
                                    if _e3856 {
                                        phi_12566_ = select(3i, 2i, (_e3843.y > 0f));
                                    } else {
                                        phi_12566_ = select(5i, 4i, (_e3843.z > 0f));
                                    }
                                    let _e3864 = phi_12566_;
                                    phi_12565_ = _e3864;
                                    phi_12563_ = select(_e3844.z, _e3844.y, _e3856);
                                }
                                let _e3867 = phi_12565_;
                                let _e3869 = phi_12563_;
                                if (_e3869 <= 0f) {
                                    phi_12599_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3872 = local_4[_e3867];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3875 = local_5[_e3867];
                                let _e3880 = global.member_24[2u];
                                let _e3883 = (vec2<f32>(dot(_e3843, _e3872), dot(_e3843, _e3875)) / vec2((_e3869 * _e3880)));
                                let _e3887 = (_e3825.z + (_e3825.w / _e3869));
                                if (_e3887 > 1f) {
                                    phi_12599_ = 1f;
                                    break;
                                }
                                let _e3902 = global.member_24;
                                let _e3903 = _e3902.xy;
                                let _e3905 = (_e3825.xy + (vec2<f32>(f32((_e3867 - (i32(floor((f32(_e3867) / f32(3i)))) * 3i))), f32((_e3867 / 3i))) * _e3903));
                                let _e3915 = global.member_25[3u];
                                let _e3917 = (_e3905 + (vec2<f32>((0.5f + (0.5f * _e3883.x)), (0.5f - (0.5f * _e3883.y))) * _e3903));
                                let _e3919 = global.member_22;
                                let _e3920 = _e3919.xy;
                                let _e3921 = (_e3920 * 0.5f);
                                let _e3922 = (_e3905 + _e3921);
                                let _e3924 = ((_e3905 + _e3903) - _e3921);
                                let _e3929 = vec4<f32>(_e3922.x, _e3922.y, _e3924.x, _e3924.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3933 = global.member_25[2u];
                                        let _e3934 = i32(_e3933);
                                        if (_e3934 > 0i) {
                                            let _e3939 = global.member_10[3u];
                                            let _e3947 = (fract((52.982918f * fract(dot((_e3454 + vec2((5.588238f * _e3939))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12582_ = vec2<f32>(cos(_e3947), sin(_e3947));
                                            phi_12580_ = 0f;
                                            phi_12579_ = 0f;
                                            phi_12578_ = 0i;
                                            loop {
                                                let _e3954 = phi_12582_;
                                                let _e3956 = phi_12580_;
                                                let _e3958 = phi_12579_;
                                                let _e3960 = phi_12578_;
                                                local_62 = _e3958;
                                                local_63 = _e3956;
                                                if (_e3960 < _e3934) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3964 = ((f32(_e3960) + 0.5f) * (1f / f32(_e3934)));
                                                    let _e3968 = (1f - (0.5f * _e3964));
                                                    let _e3973 = clamp((_e3917 + ((_e3954 * sqrt(_e3964)) * (_e3920 * _e3915))), _e3929.xy, _e3929.zw);
                                                    let _e3978 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3973.x, _e3973.y, _e3887).xy, _e3887);
                                                    phi_12582_ = vec2<f32>(((_e3954.x * -0.7373688f) - (_e3954.y * 0.6754903f)), ((_e3954.x * 0.6754903f) + (_e3954.y * -0.7373688f)));
                                                    phi_12580_ = (_e3956 + _e3968);
                                                    phi_12579_ = (_e3958 + (_e3968 * _e3978));
                                                    phi_12578_ = (_e3960 + 1i);
                                                }
                                            }
                                            let _e3993 = local_62;
                                            let _e3995 = local_63;
                                            phi_12581_ = (_e3993 / _e3995);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4000 = global.member_22[2u];
                                                let _e4001 = i32(_e4000);
                                                if (_e4001 <= 0i) {
                                                    let _e4005 = clamp(_e3917, _e3929.xy, _e3929.zw);
                                                    let _e4010 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4005.x, _e4005.y, _e3887).xy, _e3887);
                                                    phi_12577_ = _e4010;
                                                    break;
                                                }
                                                let _e4012 = ((_e3917 / _e3920) + vec2<f32>(0.5f, 0.5f));
                                                let _e4013 = floor(_e4012);
                                                let _e4014 = (_e4012 - _e4013);
                                                let _e4016 = (_e4001 == 1i);
                                                if _e4016 {
                                                    let _e4017 = (_e4014 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e4017);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e4017);
                                                    let _e4023 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e4014) / _e4023) - vec2<f32>(1f, 1f));
                                                    let _e4027 = local[1i];
                                                    local_1[1i] = ((_e4014 / _e4027) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4031 = (_e4014 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4031);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4031);
                                                    let _e4039 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e4014 * 2f)) / _e4039) - vec2<f32>(2f, 2f));
                                                    let _e4044 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e4014) / _e4044);
                                                    let _e4047 = local[2i];
                                                    local_1[2i] = ((_e4014 / _e4047) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4052 = select(3i, 2i, _e4016);
                                                phi_12570_ = 0f;
                                                phi_12567_ = 0i;
                                                loop {
                                                    let _e4054 = phi_12570_;
                                                    let _e4056 = phi_12567_;
                                                    local_64 = _e4054;
                                                    if (_e4056 < _e4052) {
                                                        phi_12576_ = _e4054;
                                                        phi_12573_ = 0i;
                                                        loop {
                                                            let _e4059 = phi_12576_;
                                                            let _e4061 = phi_12573_;
                                                            local_78 = _e4059;
                                                            if (_e4061 < _e4052) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4065 = local_1[_e4061][0u];
                                                                let _e4068 = local_1[_e4056][1u];
                                                                let _e4074 = clamp((_e3920 * ((_e4013 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4065, _e4068))), _e3929.xy, _e3929.zw);
                                                                let _e4077 = local[_e4061][0u];
                                                                let _e4080 = local[_e4056][1u];
                                                                let _e4086 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4074.x, _e4074.y, _e3887).xy, _e3887);
                                                                phi_12576_ = (_e4059 + ((_e4077 * _e4080) * _e4086));
                                                                phi_12573_ = (_e4061 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4516 = local_78;
                                                        phi_12570_ = _e4516;
                                                        phi_12567_ = (_e4056 + 1i);
                                                    }
                                                }
                                                let _e4092 = local_64;
                                                phi_12577_ = (_e4092 * select(0.0069444445f, 0.0625f, _e4016));
                                                break;
                                            }
                                        }
                                        let _e4095 = phi_12577_;
                                        phi_12581_ = _e4095;
                                        break;
                                    }
                                }
                                let _e4097 = phi_12581_;
                                phi_12599_ = _e4097;
                                break;
                            }
                        }
                        let _e4099 = phi_12599_;
                        phi_12679_ = (_e3558 * _e4099);
                    }
                    let _e4102 = phi_12679_;
                    let _e4104 = normalize((_e3537 + _e1263));
                    let _e4106 = clamp(dot(_e1253, _e3537), 0f, 1f);
                    let _e4108 = clamp(dot(_e1253, _e4104), 0f, 1f);
                    let _e4114 = (_e2980 + (_e3017 * pow((1f - clamp(dot(_e1263, _e4104), 0f, 1f)), 5f)));
                    let _e4117 = (((_e4108 * _e4108) * _e3022) + 1f);
                    local_76 = (_e3505 + (((((vec3<f32>(1f, 1f, 1f) - _e4114) * _e2978) + ((_e4114 * ((_e3020 / ((3.1415927f * _e4117) * _e4117)) * (0.5f / max(((_e4106 * _e3032) + (_e3012 * sqrt((((_e4106 * _e4106) * _e3029) + _e3020)))), 0.00001f)))) * 3.1415927f)) * _e4106) * _e4102));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4483 = local_76;
                    phi_12681_ = _e4483;
                    phi_12562_ = (_e3507 + bitcast<u32>(1i));
                }
            }
            let _e4527 = local_79;
            phi_12736_ = _e4527;
        }
        let _e4142 = phi_12736_;
        phi_12733_ = _e4142;
    }
    let _e4144 = phi_12733_;
    let _e4147 = global_9.member_1[1u];
    let _e4151 = global_9.member_5;
    let _e4153 = textureSample(global_32, global_6, _e275);
    let _e4156 = global_29;
    let _e4161 = global_31[2u];
    let _e4165 = -(length(_e1262));
    let _e4168 = global.member_7[3u];
    let _e4174 = global.member_9[3u];
    phi_12782_ = (1f - exp((_e4165 * _e4168)));
    if (_e4174 != 0f) {
        let _e4178 = (_e4174 * (_e1261 - _e1260).y);
        if (abs(_e4178) < 0.0001f) {
            phi_12779_ = (1f - (0.5f * _e4178));
        } else {
            phi_12779_ = ((1f - exp(min(-(_e4178), 60f))) / _e4178);
        }
        let _e4189 = phi_12779_;
        let _e4193 = global.member_6[1u];
        let _e4196 = global.member_6[3u];
        phi_12782_ = (1f - exp(((_e4165 * (_e4168 * exp(min((-(_e4174) * (_e4193 - _e4196)), 30f)))) * _e4189)));
    }
    let _e4207 = phi_12782_;
    let _e4209 = global.member_7;
    let _e4212 = mix((mix(_e4144, _e2048, vec3(_e4147)) + (((_e4151.xyz * _e4153.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4156.yzw)) * _e4161)), _e4209.xyz, vec3(_e4207));
    let _e4215 = global.member_33[3u];
    phi_12783_ = _e4212;
    if (_e4215 > 0.5f) {
        phi_12783_ = (_e4212 / (vec3<f32>(1f, 1f, 1f) + _e4212));
    }
    let _e4220 = phi_12783_;
    global_33 = vec4<f32>(_e4220.x, _e4220.y, _e4220.z, (_e452 * _e457));
    let _e4225 = global_35;
    let _e4226 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4226.w <= 0f) {
                phi_12908_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12908_ = (((_e4226.xy / vec2(_e4226.w)) - (_e4225.xy / vec2(_e4225.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4240 = phi_12908_;
    global_34 = _e4240;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @location(9) param_10: vec4<f32>, @builtin(front_facing) param_11: bool, @location(5) param_12: vec4<f32>, @location(10) param_13: vec4<f32>, @location(6) param_14: vec4<f32>, @location(7) param_15: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_10 = param_1;
    global_11 = param_2;
    global_12 = param_3;
    global_13 = param_4;
    global_14 = param_5;
    global_15 = param_6;
    global_18 = param_7;
    global_24 = param_8;
    global_26 = param_9;
    global_27 = param_10;
    global_28 = param_11;
    global_29 = param_12;
    global_31 = param_13;
    global_35 = param_14;
    global_36 = param_15;
    function_();
    let _e34 = global_33;
    let _e35 = global_34;
    return FragmentOutput(_e34, _e35);
}
