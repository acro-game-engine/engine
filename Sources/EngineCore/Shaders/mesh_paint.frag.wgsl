// Generated from mesh_paint.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 1865643d175e2d1b
// glsl-fnv1a64: 1435de29f742ccf0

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
    var phi_11259_: vec2<f32>;
    var phi_11260_: vec2<f32>;
    var phi_11261_: vec2<f32>;
    var phi_11262_: vec2<f32>;
    var phi_11263_: vec2<f32>;
    var phi_11264_: vec2<f32>;
    var phi_11265_: vec2<f32>;
    var phi_11266_: vec2<f32>;
    var phi_11267_: vec2<f32>;
    var phi_11268_: vec4<f32>;
    var phi_11269_: vec4<f32>;
    var phi_11270_: vec4<f32>;
    var phi_11441_: vec4<f32>;
    var phi_11419_: vec2<f32>;
    var phi_11392_: vec4<f32>;
    var phi_11372_: vec2<f32>;
    var phi_11347_: vec4<f32>;
    var phi_11328_: vec2<f32>;
    var phi_11309_: vec3<f32>;
    var phi_11289_: vec3<f32>;
    var phi_11271_: vec4<f32>;
    var phi_11274_: vec3<f32>;
    var phi_11272_: f32;
    var local_22: vec3<f32>;
    var phi_12309_: vec2<f32>;
    var phi_12235_: f32;
    var phi_11646_: vec3<f32>;
    var phi_11277_: vec3<f32>;
    var phi_11304_: vec3<f32>;
    var phi_12118_: vec4<f32>;
    var phi_11286_: vec3<f32>;
    var phi_11278_: vec3<f32>;
    var phi_11359_: vec2<f32>;
    var phi_11360_: vec3<f32>;
    var phi_11410_: vec3<f32>;
    var phi_11403_: vec2<f32>;
    var phi_11404_: vec3<f32>;
    var phi_11459_: vec3<f32>;
    var phi_11452_: vec2<f32>;
    var phi_11453_: vec3<f32>;
    var phi_11460_: vec3<f32>;
    var phi_11280_: vec2<f32>;
    var phi_11281_: vec3<f32>;
    var phi_11466_: vec3<f32>;
    var phi_11465_: vec3<f32>;
    var phi_11464_: vec3<f32>;
    var phi_11461_: f32;
    var phi_3481_: bool;
    var phi_11576_: vec3<f32>;
    var phi_11467_: i32;
    var phi_5992_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11469_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6182_: bool;
    var phi_6189_: bool;
    var phi_6196_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11486_: vec2<f32>;
    var phi_11484_: f32;
    var phi_11483_: f32;
    var phi_11482_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11474_: f32;
    var phi_11471_: i32;
    var phi_11480_: f32;
    var phi_11477_: i32;
    var local_33: f32;
    var phi_11481_: f32;
    var phi_11485_: f32;
    var phi_11487_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11498_: f32;
    var phi_6668_: bool;
    var phi_6675_: bool;
    var phi_6682_: bool;
    var local_38: f32;
    var phi_11516_: vec2<f32>;
    var phi_11514_: f32;
    var phi_11513_: f32;
    var phi_11512_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11504_: f32;
    var phi_11501_: i32;
    var phi_11510_: f32;
    var phi_11507_: i32;
    var local_41: f32;
    var phi_11511_: f32;
    var phi_11515_: f32;
    var phi_11517_: f32;
    var phi_11543_: f32;
    var phi_11540_: vec3<f32>;
    var phi_11542_: f32;
    var phi_11539_: vec3<f32>;
    var phi_11545_: vec3<f32>;
    var phi_11544_: f32;
    var local_42: f32;
    var local_43: f32;
    var phi_11605_: f32;
    var phi_11604_: f32;
    var phi_11603_: f32;
    var phi_11602_: i32;
    var phi_11612_: f32;
    var phi_11620_: f32;
    var phi_11616_: f32;
    var phi_11611_: f32;
    var phi_11607_: i32;
    var phi_12918_: f32;
    var phi_7171_: bool;
    var phi_7179_: bool;
    var local_44: f32;
    var phi_12922_: f32;
    var phi_12930_: f32;
    var phi_12929_: f32;
    var phi_12927_: f32;
    var phi_12919_: f32;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_11606_: f32;
    var phi_11625_: f32;
    var phi_12429_: f32;
    var phi_12428_: f32;
    var phi_12376_: vec3<f32>;
    var phi_11958_: vec4<f32>;
    var phi_12062_: vec4<f32>;
    var phi_12063_: vec4<f32>;
    var phi_12064_: vec4<f32>;
    var phi_12065_: f32;
    var phi_12090_: vec4<f32>;
    var phi_12102_: vec4<f32>;
    var phi_12103_: vec4<f32>;
    var phi_12104_: vec4<f32>;
    var phi_12172_: f32;
    var phi_12531_: f32;
    var phi_12710_: vec3<f32>;
    var phi_12709_: i32;
    var local_49: vec3<f32>;
    var phi_12711_: vec3<f32>;
    var phi_12721_: vec3<f32>;
    var phi_12718_: u32;
    var phi_7783_: bool;
    var phi_7790_: bool;
    var phi_7797_: bool;
    var phi_7804_: bool;
    var phi_12806_: vec2<f32>;
    var phi_12804_: f32;
    var phi_12803_: f32;
    var phi_12802_: i32;
    var local_50: f32;
    var local_51: f32;
    var phi_12794_: f32;
    var phi_12791_: i32;
    var phi_12800_: f32;
    var phi_12797_: i32;
    var local_52: f32;
    var phi_12801_: f32;
    var phi_12805_: f32;
    var phi_7876_: bool;
    var phi_12774_: i32;
    var phi_12773_: i32;
    var phi_12771_: f32;
    var phi_12790_: vec2<f32>;
    var phi_12788_: f32;
    var phi_12787_: f32;
    var phi_12786_: i32;
    var local_53: f32;
    var local_54: f32;
    var phi_12778_: f32;
    var phi_12775_: i32;
    var phi_12784_: f32;
    var phi_12781_: i32;
    var local_55: f32;
    var phi_12785_: f32;
    var phi_12789_: f32;
    var phi_12807_: f32;
    var phi_12873_: vec3<f32>;
    var phi_12720_: vec3<f32>;
    var phi_12202_: vec4<f32>;
    var phi_12216_: vec4<f32>;
    var phi_12217_: vec4<f32>;
    var phi_12218_: vec4<f32>;
    var phi_12385_: f32;
    var phi_12367_: f32;
    var phi_12413_: vec3<f32>;
    var phi_12412_: vec3<f32>;
    var phi_12417_: f32;
    var phi_12416_: f32;
    var phi_12545_: vec3<f32>;
    var phi_12449_: vec3<f32>;
    var phi_12448_: i32;
    var local_56: vec3<f32>;
    var phi_12452_: i32;
    var phi_12453_: i32;
    var phi_12459_: i32;
    var phi_12460_: i32;
    var phi_12503_: vec3<f32>;
    var phi_12491_: vec2<f32>;
    var phi_12467_: vec3<f32>;
    var phi_4014_: bool;
    var phi_12487_: f32;
    var phi_12486_: vec3<f32>;
    var phi_12485_: i32;
    var local_57: vec3<f32>;
    var local_58: f32;
    var phi_12488_: vec3<f32>;
    var phi_12512_: vec3<f32>;
    var phi_12667_: vec3<f32>;
    var phi_12548_: u32;
    var phi_9832_: bool;
    var phi_9839_: bool;
    var phi_9846_: bool;
    var phi_9853_: bool;
    var phi_12584_: vec2<f32>;
    var phi_12582_: f32;
    var phi_12581_: f32;
    var phi_12580_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_12572_: f32;
    var phi_12569_: i32;
    var phi_12578_: f32;
    var phi_12575_: i32;
    var local_61: f32;
    var phi_12579_: f32;
    var phi_12583_: f32;
    var phi_9925_: bool;
    var phi_12552_: i32;
    var phi_12551_: i32;
    var phi_12549_: f32;
    var phi_12568_: vec2<f32>;
    var phi_12566_: f32;
    var phi_12565_: f32;
    var phi_12564_: i32;
    var local_62: f32;
    var local_63: f32;
    var phi_12556_: f32;
    var phi_12553_: i32;
    var phi_12562_: f32;
    var phi_12559_: i32;
    var local_64: f32;
    var phi_12563_: f32;
    var phi_12567_: f32;
    var phi_12585_: f32;
    var phi_12665_: vec3<f32>;
    var phi_12722_: vec3<f32>;
    var phi_12719_: vec3<f32>;
    var phi_12765_: f32;
    var phi_12768_: f32;
    var phi_12769_: vec3<f32>;
    var phi_12770_: vec2<f32>;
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
            phi_11259_ = _e305.yz;
        } else {
            phi_11259_ = vec2<f32>(_e305.z, -(_e305.y));
        }
        let _e322 = phi_11259_;
        let _e323 = (_e322 + _e312);
        let _e324 = (_e282 > 1.5f);
        if _e324 {
            phi_11260_ = _e305.zx;
        } else {
            phi_11260_ = _e305.xz;
        }
        let _e328 = phi_11260_;
        let _e329 = (_e328 + _e312);
        if _e315 {
            phi_11261_ = _e305.yx;
        } else {
            phi_11261_ = vec2<f32>(_e305.x, -(_e305.y));
        }
        let _e336 = phi_11261_;
        let _e337 = (_e336 + _e312);
        if _e315 {
            phi_11262_ = _e307.yz;
        } else {
            phi_11262_ = vec2<f32>(_e307.z, -(_e307.y));
        }
        let _e344 = phi_11262_;
        if _e315 {
            phi_11263_ = _e309.yz;
        } else {
            phi_11263_ = vec2<f32>(_e309.z, -(_e309.y));
        }
        let _e351 = phi_11263_;
        let _e356 = vec4<f32>(_e344.x, _e344.y, _e351.x, _e351.y);
        if _e324 {
            phi_11264_ = _e307.zx;
        } else {
            phi_11264_ = _e307.xz;
        }
        let _e360 = phi_11264_;
        if _e324 {
            phi_11265_ = _e309.zx;
        } else {
            phi_11265_ = _e309.xz;
        }
        let _e364 = phi_11265_;
        let _e369 = vec4<f32>(_e360.x, _e360.y, _e364.x, _e364.y);
        if _e315 {
            phi_11266_ = _e307.yx;
        } else {
            phi_11266_ = vec2<f32>(_e307.x, -(_e307.y));
        }
        let _e376 = phi_11266_;
        if _e315 {
            phi_11267_ = _e309.yx;
        } else {
            phi_11267_ = vec2<f32>(_e309.x, -(_e309.y));
        }
        let _e383 = phi_11267_;
        let _e388 = vec4<f32>(_e376.x, _e376.y, _e383.x, _e383.y);
        phi_11268_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e303.x > 0f) {
            let _e393 = textureSampleGrad(global_25, global_6, _e323, _e356.xy, _e356.zw);
            phi_11268_ = (_e393 * _e303.x);
        }
        let _e396 = phi_11268_;
        phi_11269_ = _e396;
        if (_e303.y > 0f) {
            let _e401 = textureSampleGrad(global_25, global_6, _e329, _e369.xy, _e369.zw);
            phi_11269_ = (_e396 + (_e401 * _e303.y));
        }
        let _e405 = phi_11269_;
        phi_11270_ = _e405;
        if (_e303.z > 0f) {
            let _e410 = textureSampleGrad(global_25, global_6, _e337, _e388.xy, _e388.zw);
            phi_11270_ = (_e405 + (_e410 * _e303.z));
        }
        let _e414 = phi_11270_;
        phi_11441_ = _e388;
        phi_11419_ = _e337;
        phi_11392_ = _e369;
        phi_11372_ = _e329;
        phi_11347_ = _e356;
        phi_11328_ = _e323;
        phi_11309_ = _e303;
        phi_11289_ = _e291;
        phi_11271_ = _e414;
    } else {
        let _e415 = textureSample(global_25, global_6, _e275);
        phi_11441_ = vec4<f32>();
        phi_11419_ = vec2<f32>();
        phi_11392_ = vec4<f32>();
        phi_11372_ = vec2<f32>();
        phi_11347_ = vec4<f32>();
        phi_11328_ = vec2<f32>();
        phi_11309_ = vec3<f32>();
        phi_11289_ = vec3<f32>();
        phi_11271_ = _e415;
    }
    let _e417 = phi_11441_;
    let _e419 = phi_11419_;
    let _e421 = phi_11392_;
    let _e423 = phi_11372_;
    let _e425 = phi_11347_;
    let _e427 = phi_11328_;
    let _e429 = phi_11309_;
    let _e431 = phi_11289_;
    let _e433 = phi_11271_;
    let _e434 = global_26;
    let _e435 = _e434.xyz;
    let _e437 = global_9.member;
    let _e440 = _e433.xyz;
    let _e443 = global_26[3u];
    let _e446 = global_9.member[3u];
    let _e450 = global_27;
    let _e452 = (((_e435 * _e437.xyz) * _e440) * _e450.xyz);
    let _e454 = global_27[3u];
    let _e458 = global_9.member_1[0u];
    phi_11274_ = _e452;
    if (_e458 > 0.5f) {
        let _e460 = global_18;
        let _e463 = floor((_e460.xz * vec2<f32>(0.5f, 0.5f)));
        let _e467 = abs((_e463.x + _e463.y));
        phi_11274_ = (_e452 * select(0.75f, 1f, ((_e467 - (floor((_e467 / 2f)) * 2f)) < 0.5f)));
    }
    let _e476 = phi_11274_;
    let _e479 = global_9.member_3[3u];
    phi_12309_ = vec2<f32>(0f, 0f);
    phi_12235_ = 0f;
    phi_11646_ = _e476;
    if (_e479 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e484 = global_9.member_2[3u];
                let _e486 = vec4<f32>(_e484, _e479, 0f, 0f).xyy;
                let _e488 = floor((_e486 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e490 = (_e486 - (_e488 * 65536f));
                let _e492 = floor((_e490 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e494 = (_e490 - (_e492 * 256f));
                let _e506 = (_e488.y - 128f);
                let _e513 = (floor((_e506 * 0.03125f)) * 0.33333334f);
                let _e517 = global_10;
                let _e518 = normalize(_e517);
                let _e519 = global_11;
                let _e520 = _e519.xyz;
                let _e521 = dot(_e518, _e520);
                let _e527 = ((_e521 / max(length((_e520 - (_e518 * _e521))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e494.x, _e492.x, _e488.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_65 = (vec2<f32>(_e494.y, _e492.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e527) < -2f) {
                    phi_11272_ = 0f;
                    break;
                }
                let _e530 = global_12;
                let _e531 = (_e530 * (4f * exp2(((_e506 - (floor((_e506 / 32f)) * 32f)) * 0.33333334f))));
                let _e532 = floor(_e531);
                let _e533 = (_e531 - _e532);
                let _e537 = ((_e533 * _e533) * (vec3<f32>(3f, 3f, 3f) - (_e533 * 2f)));
                let _e539 = bitcast<vec3<u32>>(vec3<i32>(_e532));
                let _e548 = ((((_e539.x * 1597334677u) ^ (_e539.y * 3812015801u)) ^ (_e539.z * 2798796415u)) * 1597334677u);
                let _e557 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(1f, 0f, 0f))));
                let _e566 = ((((_e557.x * 1597334677u) ^ (_e557.y * 3812015801u)) ^ (_e557.z * 2798796415u)) * 1597334677u);
                let _e577 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(0f, 1f, 0f))));
                let _e586 = ((((_e577.x * 1597334677u) ^ (_e577.y * 3812015801u)) ^ (_e577.z * 2798796415u)) * 1597334677u);
                let _e595 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(1f, 1f, 0f))));
                let _e604 = ((((_e595.x * 1597334677u) ^ (_e595.y * 3812015801u)) ^ (_e595.z * 2798796415u)) * 1597334677u);
                let _e616 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(0f, 0f, 1f))));
                let _e625 = ((((_e616.x * 1597334677u) ^ (_e616.y * 3812015801u)) ^ (_e616.z * 2798796415u)) * 1597334677u);
                let _e634 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(1f, 0f, 1f))));
                let _e643 = ((((_e634.x * 1597334677u) ^ (_e634.y * 3812015801u)) ^ (_e634.z * 2798796415u)) * 1597334677u);
                let _e653 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(0f, 1f, 1f))));
                let _e662 = ((((_e653.x * 1597334677u) ^ (_e653.y * 3812015801u)) ^ (_e653.z * 2798796415u)) * 1597334677u);
                let _e671 = bitcast<vec3<u32>>(vec3<i32>((_e532 + vec3<f32>(1f, 1f, 1f))));
                let _e680 = ((((_e671.x * 1597334677u) ^ (_e671.y * 3812015801u)) ^ (_e671.z * 2798796415u)) * 1597334677u);
                let _e693 = ((_e531 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e694 = floor(_e693);
                let _e695 = (_e693 - _e694);
                let _e699 = ((_e695 * _e695) * (vec3<f32>(3f, 3f, 3f) - (_e695 * 2f)));
                let _e701 = bitcast<vec3<u32>>(vec3<i32>(_e694));
                let _e710 = ((((_e701.x * 1597334677u) ^ (_e701.y * 3812015801u)) ^ (_e701.z * 2798796415u)) * 1597334677u);
                let _e719 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(1f, 0f, 0f))));
                let _e728 = ((((_e719.x * 1597334677u) ^ (_e719.y * 3812015801u)) ^ (_e719.z * 2798796415u)) * 1597334677u);
                let _e739 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(0f, 1f, 0f))));
                let _e748 = ((((_e739.x * 1597334677u) ^ (_e739.y * 3812015801u)) ^ (_e739.z * 2798796415u)) * 1597334677u);
                let _e757 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(1f, 1f, 0f))));
                let _e766 = ((((_e757.x * 1597334677u) ^ (_e757.y * 3812015801u)) ^ (_e757.z * 2798796415u)) * 1597334677u);
                let _e778 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(0f, 0f, 1f))));
                let _e787 = ((((_e778.x * 1597334677u) ^ (_e778.y * 3812015801u)) ^ (_e778.z * 2798796415u)) * 1597334677u);
                let _e796 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(1f, 0f, 1f))));
                let _e805 = ((((_e796.x * 1597334677u) ^ (_e796.y * 3812015801u)) ^ (_e796.z * 2798796415u)) * 1597334677u);
                let _e815 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(0f, 1f, 1f))));
                let _e824 = ((((_e815.x * 1597334677u) ^ (_e815.y * 3812015801u)) ^ (_e815.z * 2798796415u)) * 1597334677u);
                let _e833 = bitcast<vec3<u32>>(vec3<i32>((_e694 + vec3<f32>(1f, 1f, 1f))));
                let _e842 = ((((_e833.x * 1597334677u) ^ (_e833.y * 3812015801u)) ^ (_e833.z * 2798796415u)) * 1597334677u);
                let _e855 = mix(0.45f, 0.05f, _e513);
                phi_11272_ = smoothstep(-(_e855), _e855, ((_e527 + -24.45f) + ((((mix(mix(mix((f32(((_e548 ^ (_e548 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e566 ^ (_e566 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e537.x), mix((f32(((_e586 ^ (_e586 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e604 ^ (_e604 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e537.x), _e537.y), mix(mix((f32(((_e625 ^ (_e625 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e643 ^ (_e643 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e537.x), mix((f32(((_e662 ^ (_e662 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e680 ^ (_e680 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e537.x), _e537.y), _e537.z) * 0.65f) + (mix(mix(mix((f32(((_e710 ^ (_e710 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e728 ^ (_e728 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e699.x), mix((f32(((_e748 ^ (_e748 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e766 ^ (_e766 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e699.x), _e699.y), mix(mix((f32(((_e787 ^ (_e787 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e805 ^ (_e805 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e699.x), mix((f32(((_e824 ^ (_e824 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e842 ^ (_e842 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e699.x), _e699.y), _e699.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e513))));
                break;
            }
        }
        let _e864 = phi_11272_;
        let _e866 = local_22;
        let _e4264 = local_65;
        phi_12309_ = _e4264;
        phi_12235_ = _e864;
        phi_11646_ = mix(_e476, ((_e435 * _e866) * mix(vec3<f32>(1f, 1f, 1f), (_e440 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e864));
    }
    let _e874 = phi_12309_;
    let _e876 = phi_12235_;
    let _e878 = phi_11646_;
    let _e879 = global_10;
    let _e880 = normalize(_e879);
    let _e883 = global_9.member_6[3u];
    let _e884 = (_e883 < -0.5f);
    phi_12118_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_11286_ = _e431;
    phi_11278_ = _e880;
    if _e884 {
        let _e885 = textureSample(global_23, global_6, _e261);
        let _e886 = global_11;
        let _e887 = _e886.xyz;
        let _e890 = (_e887 - (_e880 * dot(_e880, _e887)));
        phi_11277_ = _e880;
        if (dot(_e890, _e890) > 0.000000000001f) {
            let _e893 = normalize(_e890);
            let _e896 = global_11[3u];
            phi_11277_ = normalize((((_e893 * ((_e885.x * 2f) - 1f)) + ((cross(_e880, _e893) * select(1f, -1f, (_e896 < 0f))) * ((_e885.y * 2f) - 1f))) + (_e880 * ((_e885.z * 2f) - 1f))));
        }
        let _e916 = phi_11277_;
        phi_11304_ = _e431;
        if _e279 {
            let _e917 = global_13;
            let _e918 = global_14;
            let _e919 = global_15;
            phi_11304_ = normalize((transpose(mat3x3<f32>(_e917, _e918, _e919)) * _e916));
        }
        let _e925 = phi_11304_;
        phi_12118_ = _e885;
        phi_11286_ = _e925;
        phi_11278_ = _e916;
    }
    let _e927 = phi_12118_;
    let _e929 = phi_11286_;
    let _e931 = phi_11278_;
    let _e934 = global_9.member_6[1u];
    let _e935 = (_e934 > 0.5f);
    if (_e935 && _e279) {
        let _e939 = global_9.member_7[1u];
        let _e942 = ((_e939 > 0.5f) && (_e939 < 1.5f));
        let _e944 = sign((_e929 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_11410_ = vec3<f32>(0f, 0f, 0f);
        if (_e429.x > 0f) {
            let _e947 = vec3(_e942);
            let _e948 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e947);
            let _e949 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e947);
            let _e951 = vec3<f32>(_e944.x, 0f, 0f);
            let _e954 = textureSampleGrad(global_16, global_6, _e427, _e425.xy, _e425.zw);
            let _e957 = global_9.member_6[2u];
            if (_e957 > 0.5f) {
                if (_e957 > 1.5f) {
                    phi_11359_ = _e954.xw;
                } else {
                    phi_11359_ = _e954.xy;
                }
                let _e963 = phi_11359_;
                let _e965 = ((_e963 * 2f) - vec2<f32>(1f, 1f));
                phi_11360_ = vec3<f32>(_e965.x, _e965.y, sqrt(clamp((1f - dot(_e965, _e965)), 0f, 1f)));
            } else {
                phi_11360_ = ((_e954.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e977 = phi_11360_;
            let _e980 = global_9.member_4[2u];
            let _e982 = (_e977.xy * _e980);
            let _e987 = vec3<f32>(_e982.x, _e977.y, _e977.z);
            let _e997 = (vec3<f32>(dot(_e929, _e948), dot(_e929, _e949), dot(_e929, _e951)) + vec3<f32>(0f, 0f, 1f));
            let _e998 = (vec3<f32>(_e987.x, _e982.y, _e987.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1004 = (((_e997 * dot(_e997, _e998)) / vec3(_e997.z)) - _e998);
            phi_11410_ = ((((_e948 * _e1004.x) + (_e949 * _e1004.y)) + (_e951 * _e1004.z)) * _e429.x);
        }
        let _e1015 = phi_11410_;
        phi_11459_ = _e1015;
        if (_e429.y > 0f) {
            let _e1019 = vec3((_e939 > 1.5f));
            let _e1020 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1019);
            let _e1021 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1019);
            let _e1023 = vec3<f32>(0f, _e944.y, 0f);
            let _e1026 = textureSampleGrad(global_16, global_6, _e423, _e421.xy, _e421.zw);
            let _e1029 = global_9.member_6[2u];
            if (_e1029 > 0.5f) {
                if (_e1029 > 1.5f) {
                    phi_11403_ = _e1026.xw;
                } else {
                    phi_11403_ = _e1026.xy;
                }
                let _e1035 = phi_11403_;
                let _e1037 = ((_e1035 * 2f) - vec2<f32>(1f, 1f));
                phi_11404_ = vec3<f32>(_e1037.x, _e1037.y, sqrt(clamp((1f - dot(_e1037, _e1037)), 0f, 1f)));
            } else {
                phi_11404_ = ((_e1026.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1049 = phi_11404_;
            let _e1052 = global_9.member_4[2u];
            let _e1054 = (_e1049.xy * _e1052);
            let _e1059 = vec3<f32>(_e1054.x, _e1049.y, _e1049.z);
            let _e1069 = (vec3<f32>(dot(_e929, _e1020), dot(_e929, _e1021), dot(_e929, _e1023)) + vec3<f32>(0f, 0f, 1f));
            let _e1070 = (vec3<f32>(_e1059.x, _e1054.y, _e1059.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1076 = (((_e1069 * dot(_e1069, _e1070)) / vec3(_e1069.z)) - _e1070);
            phi_11459_ = (_e1015 + ((((_e1020 * _e1076.x) + (_e1021 * _e1076.y)) + (_e1023 * _e1076.z)) * _e429.y));
        }
        let _e1088 = phi_11459_;
        phi_11460_ = _e1088;
        if (_e429.z > 0f) {
            let _e1091 = vec3(_e942);
            let _e1092 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1091);
            let _e1093 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1091);
            let _e1095 = vec3<f32>(0f, 0f, _e944.z);
            let _e1098 = textureSampleGrad(global_16, global_6, _e419, _e417.xy, _e417.zw);
            let _e1101 = global_9.member_6[2u];
            if (_e1101 > 0.5f) {
                if (_e1101 > 1.5f) {
                    phi_11452_ = _e1098.xw;
                } else {
                    phi_11452_ = _e1098.xy;
                }
                let _e1107 = phi_11452_;
                let _e1109 = ((_e1107 * 2f) - vec2<f32>(1f, 1f));
                phi_11453_ = vec3<f32>(_e1109.x, _e1109.y, sqrt(clamp((1f - dot(_e1109, _e1109)), 0f, 1f)));
            } else {
                phi_11453_ = ((_e1098.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1121 = phi_11453_;
            let _e1124 = global_9.member_4[2u];
            let _e1126 = (_e1121.xy * _e1124);
            let _e1131 = vec3<f32>(_e1126.x, _e1121.y, _e1121.z);
            let _e1141 = (vec3<f32>(dot(_e929, _e1092), dot(_e929, _e1093), dot(_e929, _e1095)) + vec3<f32>(0f, 0f, 1f));
            let _e1142 = (vec3<f32>(_e1131.x, _e1126.y, _e1131.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1148 = (((_e1141 * dot(_e1141, _e1142)) / vec3(_e1141.z)) - _e1142);
            phi_11460_ = (_e1088 + ((((_e1092 * _e1148.x) + (_e1093 * _e1148.y)) + (_e1095 * _e1148.z)) * _e429.z));
        }
        let _e1160 = phi_11460_;
        let _e1161 = global_13;
        let _e1162 = global_14;
        let _e1163 = global_15;
        let _e1166 = cross(_e1161, _e1162);
        phi_11464_ = normalize(((mat3x3<f32>(cross(_e1162, _e1163), cross(_e1163, _e1161), _e1166) * _e1160) * select(1f, -1f, (dot(_e1166, _e1163) < 0f))));
    } else {
        phi_11465_ = _e931;
        if _e935 {
            let _e1174 = global_11;
            let _e1175 = _e1174.xyz;
            let _e1178 = (_e1175 - (_e931 * dot(_e931, _e1175)));
            phi_11466_ = _e931;
            if (dot(_e1178, _e1178) > 0.000000000001f) {
                let _e1181 = normalize(_e1178);
                let _e1184 = global_11[3u];
                let _e1188 = textureSample(global_16, global_6, _e275);
                let _e1191 = global_9.member_6[2u];
                if (_e1191 > 0.5f) {
                    if (_e1191 > 1.5f) {
                        phi_11280_ = _e1188.xw;
                    } else {
                        phi_11280_ = _e1188.xy;
                    }
                    let _e1197 = phi_11280_;
                    let _e1199 = ((_e1197 * 2f) - vec2<f32>(1f, 1f));
                    phi_11281_ = vec3<f32>(_e1199.x, _e1199.y, sqrt(clamp((1f - dot(_e1199, _e1199)), 0f, 1f)));
                } else {
                    phi_11281_ = ((_e1188.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1211 = phi_11281_;
                let _e1214 = global_9.member_4[2u];
                let _e1216 = (_e1211.xy * _e1214);
                phi_11466_ = normalize((((_e1181 * _e1216.x) + ((cross(_e931, _e1181) * select(1f, -1f, (_e1184 < 0f))) * _e1216.y)) + (_e931 * _e1211.z)));
            }
            let _e1227 = phi_11466_;
            phi_11465_ = _e1227;
        }
        let _e1229 = phi_11465_;
        phi_11464_ = _e1229;
    }
    let _e1231 = phi_11464_;
    let _e1234 = global_9.member_5[3u];
    let _e1235 = (_e1234 > 0.5f);
    if _e1235 {
        let _e1238 = global_9.member_1[2u];
        phi_11461_ = clamp(_e1238, 0f, 1f);
    } else {
        phi_11461_ = 0f;
    }
    let _e1241 = phi_11461_;
    phi_3481_ = _e1235;
    if _e1235 {
        let _e1242 = global_28;
        phi_3481_ = !(_e1242);
    }
    let _e1245 = phi_3481_;
    phi_11576_ = _e1231;
    if (_e1245 && (_e1241 <= 0f)) {
        phi_11576_ = -(_e1231);
    }
    let _e1250 = phi_11576_;
    let _e1252 = global.member_4;
    let _e1254 = normalize(_e1252.xyz);
    let _e1256 = global.member_6;
    let _e1257 = _e1256.xyz;
    let _e1258 = global_18;
    let _e1259 = (_e1257 - _e1258);
    let _e1260 = normalize(_e1259);
    let _e1262 = normalize((_e1254 + _e1260));
    let _e1263 = global_28;
    let _e1265 = (_e880 * select(-1f, 1f, _e1263));
    let _e1267 = global_29[0u];
    let _e1268 = (_e1267 > 0.5f);
    let _e1271 = global.member_5[3u];
    phi_12428_ = 1f;
    phi_12376_ = _e878;
    if ((_e1271 > 0.5f) && _e1268) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1277 = global.member_21[0u];
                let _e1278 = i32(_e1277);
                let _e1280 = global.member_20;
                let _e1285 = global.member_20[3u];
                let _e1286 = (dot(_e1280.xyz, _e1258) + _e1285);
                phi_11467_ = 0i;
                local_42 = _e1286;
                local_43 = _e1286;
                local_44 = _e1286;
                loop {
                    let _e1288 = phi_11467_;
                    local_23 = _e1288;
                    local_24 = _e1288;
                    local_25 = _e1288;
                    local_26 = _e1288;
                    local_27 = _e1288;
                    local_28 = _e1288;
                    local_29 = _e1288;
                    local_34 = _e1288;
                    local_35 = _e1288;
                    local_36 = _e1288;
                    let _e1290 = (_e1288 < (_e1278 - 1i));
                    phi_5992_ = _e1290;
                    if _e1290 {
                        let _e1293 = global.member_16[_e1288];
                        phi_5992_ = (_e1286 > _e1293);
                    }
                    let _e1296 = phi_5992_;
                    if _e1296 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11467_ = (_e1288 + 1i);
                    }
                }
                let _e1300 = local_23;
                let _e1302 = global.member_16[_e1300];
                if (_e1286 > _e1302) {
                    phi_11545_ = vec3<f32>(1f, 1f, 1f);
                    phi_11544_ = 1f;
                    break;
                }
                let _e1304 = dot(_e1265, _e1254);
                let _e1308 = sqrt(max((1f - (_e1304 * _e1304)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1312 = global.member_25[2u];
                        let _e1313 = (_e1312 <= 0f);
                        local_30 = _e1312;
                        local_37 = _e1313;
                        local_38 = _e1312;
                        if _e1313 {
                            let _e1316 = global.member_22[2u];
                            phi_11469_ = _e1316;
                            break;
                        }
                        let _e1319 = global.member_14[0i];
                        let _e1322 = local_24;
                        let _e1324 = global.member_14[_e1322];
                        let _e1344 = global.member_25[3u];
                        phi_11469_ = max((_e1344 * (length(vec3<f32>(_e1324[0].x, _e1324[1].x, _e1324[2].x)) / length(vec3<f32>(_e1319[0].x, _e1319[1].x, _e1319[2].x)))), min(_e1344, 1f));
                        break;
                    }
                }
                let _e1349 = phi_11469_;
                let _e1352 = local_25;
                let _e1354 = global.member_18[_e1352];
                let _e1359 = (_e1258 + (_e1265 * (_e1354 * (1f + (_e1349 * _e1308)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1363 = local_26;
                        let _e1365 = global.member_14[_e1363];
                        let _e1370 = (_e1365 * vec4<f32>(_e1359.x, _e1359.y, _e1359.z, 1f));
                        let _e1372 = (_e1370.x < 0f);
                        phi_6182_ = _e1372;
                        if !(_e1372) {
                            phi_6182_ = (_e1370.x > 1f);
                        }
                        let _e1376 = phi_6182_;
                        phi_6189_ = _e1376;
                        if !(_e1376) {
                            phi_6189_ = (_e1370.y < 0f);
                        }
                        let _e1381 = phi_6189_;
                        phi_6196_ = _e1381;
                        if !(_e1381) {
                            phi_6196_ = (_e1370.y > 1f);
                        }
                        let _e1386 = phi_6196_;
                        if _e1386 {
                            phi_11487_ = 1f;
                            break;
                        }
                        let _e1388 = local_27;
                        let _e1392 = local_28;
                        let _e1398 = global.member_23;
                        let _e1399 = _e1398.xy;
                        let _e1400 = (vec2<f32>(f32((_e1388 & 1i)), f32((_e1392 >> bitcast<u32>(1i)))) * _e1399);
                        let _e1405 = local_29;
                        let _e1407 = global.member_19[_e1405];
                        let _e1408 = (min(_e1370.z, 1f) - _e1407);
                        let _e1411 = (_e1400 + (_e1370.xy * _e1399));
                        let _e1413 = global.member_22;
                        let _e1414 = _e1413.xy;
                        let _e1415 = (_e1414 * 0.5f);
                        let _e1416 = (_e1400 + _e1415);
                        let _e1418 = ((_e1400 + _e1399) - _e1415);
                        let _e1423 = vec4<f32>(_e1416.x, _e1416.y, _e1418.x, _e1418.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1426 = local_30;
                                let _e1427 = i32(_e1426);
                                if (_e1427 > 0i) {
                                    let _e1430 = global_3;
                                    let _e1434 = global.member_10[3u];
                                    let _e1442 = (fract((52.982918f * fract(dot((_e1430.xy + vec2((5.588238f * _e1434))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11486_ = vec2<f32>(cos(_e1442), sin(_e1442));
                                    phi_11484_ = 0f;
                                    phi_11483_ = 0f;
                                    phi_11482_ = 0i;
                                    loop {
                                        let _e1449 = phi_11486_;
                                        let _e1451 = phi_11484_;
                                        let _e1453 = phi_11483_;
                                        let _e1455 = phi_11482_;
                                        local_31 = _e1453;
                                        local_32 = _e1451;
                                        if (_e1455 < _e1427) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1459 = ((f32(_e1455) + 0.5f) * (1f / f32(_e1427)));
                                            let _e1463 = (1f - (0.5f * _e1459));
                                            let _e1468 = clamp((_e1411 + ((_e1449 * sqrt(_e1459)) * (_e1414 * _e1349))), _e1423.xy, _e1423.zw);
                                            let _e1473 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1468.x, _e1468.y, _e1408).xy, _e1408);
                                            phi_11486_ = vec2<f32>(((_e1449.x * -0.7373688f) - (_e1449.y * 0.6754903f)), ((_e1449.x * 0.6754903f) + (_e1449.y * -0.7373688f)));
                                            phi_11484_ = (_e1451 + _e1463);
                                            phi_11483_ = (_e1453 + (_e1463 * _e1473));
                                            phi_11482_ = (_e1455 + 1i);
                                        }
                                    }
                                    let _e1488 = local_31;
                                    let _e1490 = local_32;
                                    phi_11485_ = (_e1488 / _e1490);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1495 = global.member_22[2u];
                                        let _e1496 = i32(_e1495);
                                        if (_e1496 <= 0i) {
                                            let _e1500 = clamp(_e1411, _e1423.xy, _e1423.zw);
                                            let _e1505 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1500.x, _e1500.y, _e1408).xy, _e1408);
                                            phi_11481_ = _e1505;
                                            break;
                                        }
                                        let _e1507 = ((_e1411 / _e1414) + vec2<f32>(0.5f, 0.5f));
                                        let _e1508 = floor(_e1507);
                                        let _e1509 = (_e1507 - _e1508);
                                        let _e1511 = (_e1496 == 1i);
                                        if _e1511 {
                                            let _e1512 = (_e1509 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1512);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1512);
                                            let _e1518 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1509) / _e1518) - vec2<f32>(1f, 1f));
                                            let _e1522 = local_18[1i];
                                            local_19[1i] = ((_e1509 / _e1522) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1526 = (_e1509 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1526);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1526);
                                            let _e1534 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1509 * 2f)) / _e1534) - vec2<f32>(2f, 2f));
                                            let _e1539 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1509) / _e1539);
                                            let _e1542 = local_18[2i];
                                            local_19[2i] = ((_e1509 / _e1542) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1547 = select(3i, 2i, _e1511);
                                        phi_11474_ = 0f;
                                        phi_11471_ = 0i;
                                        loop {
                                            let _e1549 = phi_11474_;
                                            let _e1551 = phi_11471_;
                                            local_33 = _e1549;
                                            if (_e1551 < _e1547) {
                                                phi_11480_ = _e1549;
                                                phi_11477_ = 0i;
                                                loop {
                                                    let _e1554 = phi_11480_;
                                                    let _e1556 = phi_11477_;
                                                    local_66 = _e1554;
                                                    if (_e1556 < _e1547) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1560 = local_19[_e1556][0u];
                                                        let _e1563 = local_19[_e1551][1u];
                                                        let _e1569 = clamp((_e1414 * ((_e1508 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1560, _e1563))), _e1423.xy, _e1423.zw);
                                                        let _e1572 = local_18[_e1556][0u];
                                                        let _e1575 = local_18[_e1551][1u];
                                                        let _e1581 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1569.x, _e1569.y, _e1408).xy, _e1408);
                                                        phi_11480_ = (_e1554 + ((_e1572 * _e1575) * _e1581));
                                                        phi_11477_ = (_e1556 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4311 = local_66;
                                                phi_11474_ = _e4311;
                                                phi_11471_ = (_e1551 + 1i);
                                            }
                                        }
                                        let _e1587 = local_33;
                                        phi_11481_ = (_e1587 * select(0.0069444445f, 0.0625f, _e1511));
                                        break;
                                    }
                                }
                                let _e1590 = phi_11481_;
                                phi_11485_ = _e1590;
                                break;
                            }
                        }
                        let _e1592 = phi_11485_;
                        phi_11487_ = _e1592;
                        break;
                    }
                }
                let _e1594 = phi_11487_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1596 = local_34;
                let _e1598 = local_20[_e1596];
                let _e1601 = local_35;
                let _e1603 = global.member_17[_e1601];
                phi_11542_ = _e1594;
                phi_11539_ = _e1598;
                if (_e1286 > _e1603) {
                    let _e1607 = ((_e1286 - _e1603) / (_e1302 - _e1603));
                    let _e1609 = local_36;
                    let _e1610 = (_e1609 + 1i);
                    if (_e1610 < _e1278) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1614 = local_37;
                                if _e1614 {
                                    let _e1617 = global.member_22[2u];
                                    phi_11498_ = _e1617;
                                    break;
                                }
                                let _e1620 = global.member_14[0i];
                                let _e1623 = global.member_14[_e1610];
                                let _e1643 = global.member_25[3u];
                                phi_11498_ = max((_e1643 * (length(vec3<f32>(_e1623[0].x, _e1623[1].x, _e1623[2].x)) / length(vec3<f32>(_e1620[0].x, _e1620[1].x, _e1620[2].x)))), min(_e1643, 1f));
                                break;
                            }
                        }
                        let _e1648 = phi_11498_;
                        let _e1651 = global.member_18[_e1610];
                        let _e1656 = (_e1258 + (_e1265 * (_e1651 * (1f + (_e1648 * _e1308)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1660 = global.member_14[_e1610];
                                let _e1665 = (_e1660 * vec4<f32>(_e1656.x, _e1656.y, _e1656.z, 1f));
                                let _e1667 = (_e1665.x < 0f);
                                phi_6668_ = _e1667;
                                if !(_e1667) {
                                    phi_6668_ = (_e1665.x > 1f);
                                }
                                let _e1671 = phi_6668_;
                                phi_6675_ = _e1671;
                                if !(_e1671) {
                                    phi_6675_ = (_e1665.y < 0f);
                                }
                                let _e1676 = phi_6675_;
                                phi_6682_ = _e1676;
                                if !(_e1676) {
                                    phi_6682_ = (_e1665.y > 1f);
                                }
                                let _e1681 = phi_6682_;
                                if _e1681 {
                                    phi_11517_ = 1f;
                                    break;
                                }
                                let _e1689 = global.member_23;
                                let _e1690 = _e1689.xy;
                                let _e1691 = (vec2<f32>(f32((_e1610 & 1i)), f32((_e1610 >> bitcast<u32>(1i)))) * _e1690);
                                let _e1696 = global.member_19[_e1610];
                                let _e1697 = (min(_e1665.z, 1f) - _e1696);
                                let _e1700 = (_e1691 + (_e1665.xy * _e1690));
                                let _e1702 = global.member_22;
                                let _e1703 = _e1702.xy;
                                let _e1704 = (_e1703 * 0.5f);
                                let _e1705 = (_e1691 + _e1704);
                                let _e1707 = ((_e1691 + _e1690) - _e1704);
                                let _e1712 = vec4<f32>(_e1705.x, _e1705.y, _e1707.x, _e1707.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1715 = local_38;
                                        let _e1716 = i32(_e1715);
                                        if (_e1716 > 0i) {
                                            let _e1719 = global_3;
                                            let _e1723 = global.member_10[3u];
                                            let _e1731 = (fract((52.982918f * fract(dot((_e1719.xy + vec2((5.588238f * _e1723))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11516_ = vec2<f32>(cos(_e1731), sin(_e1731));
                                            phi_11514_ = 0f;
                                            phi_11513_ = 0f;
                                            phi_11512_ = 0i;
                                            loop {
                                                let _e1738 = phi_11516_;
                                                let _e1740 = phi_11514_;
                                                let _e1742 = phi_11513_;
                                                let _e1744 = phi_11512_;
                                                local_39 = _e1742;
                                                local_40 = _e1740;
                                                if (_e1744 < _e1716) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1748 = ((f32(_e1744) + 0.5f) * (1f / f32(_e1716)));
                                                    let _e1752 = (1f - (0.5f * _e1748));
                                                    let _e1757 = clamp((_e1700 + ((_e1738 * sqrt(_e1748)) * (_e1703 * _e1648))), _e1712.xy, _e1712.zw);
                                                    let _e1762 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1757.x, _e1757.y, _e1697).xy, _e1697);
                                                    phi_11516_ = vec2<f32>(((_e1738.x * -0.7373688f) - (_e1738.y * 0.6754903f)), ((_e1738.x * 0.6754903f) + (_e1738.y * -0.7373688f)));
                                                    phi_11514_ = (_e1740 + _e1752);
                                                    phi_11513_ = (_e1742 + (_e1752 * _e1762));
                                                    phi_11512_ = (_e1744 + 1i);
                                                }
                                            }
                                            let _e1777 = local_39;
                                            let _e1779 = local_40;
                                            phi_11515_ = (_e1777 / _e1779);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1784 = global.member_22[2u];
                                                let _e1785 = i32(_e1784);
                                                if (_e1785 <= 0i) {
                                                    let _e1789 = clamp(_e1700, _e1712.xy, _e1712.zw);
                                                    let _e1794 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1789.x, _e1789.y, _e1697).xy, _e1697);
                                                    phi_11511_ = _e1794;
                                                    break;
                                                }
                                                let _e1796 = ((_e1700 / _e1703) + vec2<f32>(0.5f, 0.5f));
                                                let _e1797 = floor(_e1796);
                                                let _e1798 = (_e1796 - _e1797);
                                                let _e1800 = (_e1785 == 1i);
                                                if _e1800 {
                                                    let _e1801 = (_e1798 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1801);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1801);
                                                    let _e1807 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1798) / _e1807) - vec2<f32>(1f, 1f));
                                                    let _e1811 = local_16[1i];
                                                    local_17[1i] = ((_e1798 / _e1811) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1815 = (_e1798 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1815);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1815);
                                                    let _e1823 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1798 * 2f)) / _e1823) - vec2<f32>(2f, 2f));
                                                    let _e1828 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1798) / _e1828);
                                                    let _e1831 = local_16[2i];
                                                    local_17[2i] = ((_e1798 / _e1831) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1836 = select(3i, 2i, _e1800);
                                                phi_11504_ = 0f;
                                                phi_11501_ = 0i;
                                                loop {
                                                    let _e1838 = phi_11504_;
                                                    let _e1840 = phi_11501_;
                                                    local_41 = _e1838;
                                                    if (_e1840 < _e1836) {
                                                        phi_11510_ = _e1838;
                                                        phi_11507_ = 0i;
                                                        loop {
                                                            let _e1843 = phi_11510_;
                                                            let _e1845 = phi_11507_;
                                                            local_67 = _e1843;
                                                            if (_e1845 < _e1836) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1849 = local_17[_e1845][0u];
                                                                let _e1852 = local_17[_e1840][1u];
                                                                let _e1858 = clamp((_e1703 * ((_e1797 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1849, _e1852))), _e1712.xy, _e1712.zw);
                                                                let _e1861 = local_16[_e1845][0u];
                                                                let _e1864 = local_16[_e1840][1u];
                                                                let _e1870 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1858.x, _e1858.y, _e1697).xy, _e1697);
                                                                phi_11510_ = (_e1843 + ((_e1861 * _e1864) * _e1870));
                                                                phi_11507_ = (_e1845 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4336 = local_67;
                                                        phi_11504_ = _e4336;
                                                        phi_11501_ = (_e1840 + 1i);
                                                    }
                                                }
                                                let _e1876 = local_41;
                                                phi_11511_ = (_e1876 * select(0.0069444445f, 0.0625f, _e1800));
                                                break;
                                            }
                                        }
                                        let _e1879 = phi_11511_;
                                        phi_11515_ = _e1879;
                                        break;
                                    }
                                }
                                let _e1881 = phi_11515_;
                                phi_11517_ = _e1881;
                                break;
                            }
                        }
                        let _e1883 = phi_11517_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1886 = local_21[_e1610];
                        phi_11543_ = mix(_e1594, _e1883, _e1607);
                        phi_11540_ = mix(_e1598, _e1886, vec3(_e1607));
                    } else {
                        phi_11543_ = mix(_e1594, 1f, _e1607);
                        phi_11540_ = _e1598;
                    }
                    let _e1891 = phi_11543_;
                    let _e1893 = phi_11540_;
                    phi_11542_ = _e1891;
                    phi_11539_ = _e1893;
                }
                let _e1895 = phi_11542_;
                let _e1897 = phi_11539_;
                let _e1900 = global.member_22[3u];
                phi_11545_ = select(vec3<f32>(1f, 1f, 1f), _e1897, vec3((_e1900 > 0.5f)));
                phi_11544_ = _e1895;
                break;
            }
        }
        let _e1905 = phi_11545_;
        let _e1907 = phi_11544_;
        phi_12429_ = _e1907;
        if (_e1907 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1911 = smoothstep(0f, 0.05f, dot(_e1250, _e1254));
                    let _e1914 = global.member_21[1u];
                    if ((_e1914 < 0.5f) || (_e1911 <= 0f)) {
                        phi_11625_ = 1f;
                        break;
                    }
                    let _e1920 = global.member_24[3u];
                    let _e1921 = i32(_e1920);
                    let _e1922 = global_3;
                    let _e1924 = vec2<i32>(_e1922.xy);
                    let _e1934 = i32(_e1914);
                    let _e1936 = local_42;
                    let _e1940 = local_43;
                    phi_11605_ = 0f;
                    phi_11604_ = 255f;
                    phi_11603_ = 0f;
                    phi_11602_ = -1i;
                    phi_11612_ = (0.1f * _e1940);
                    loop {
                        let _e1943 = phi_11605_;
                        let _e1945 = phi_11604_;
                        let _e1947 = phi_11603_;
                        let _e1949 = phi_11602_;
                        let _e1951 = phi_11612_;
                        local_45 = _e1947;
                        local_46 = _e1947;
                        local_47 = _e1943;
                        local_48 = _e1945;
                        if (_e1949 <= 1i) {
                            phi_11620_ = _e1947;
                            phi_11616_ = _e1943;
                            phi_11611_ = _e1951;
                            phi_11607_ = -1i;
                            phi_12918_ = _e1945;
                            loop {
                                let _e1954 = phi_11620_;
                                let _e1956 = phi_11616_;
                                let _e1958 = phi_11611_;
                                let _e1960 = phi_11607_;
                                let _e1962 = phi_12918_;
                                local_68 = _e1956;
                                local_69 = _e1962;
                                local_70 = _e1954;
                                local_71 = _e1958;
                                if (_e1960 <= 1i) {
                                    let _e1965 = ((_e1924 >> bitcast<vec2<u32>>(vec2(_e1921))) + vec2<i32>(_e1960, _e1949));
                                    let _e1967 = (_e1965.x < 0i);
                                    phi_7171_ = _e1967;
                                    if !(_e1967) {
                                        phi_7171_ = (_e1965.y < 0i);
                                    }
                                    let _e1972 = phi_7171_;
                                    phi_7179_ = _e1972;
                                    if !(_e1972) {
                                        phi_7179_ = (_e1965.x >= _e1934);
                                    }
                                    let _e1976 = phi_7179_;
                                    if _e1976 {
                                        phi_12930_ = _e1954;
                                        phi_12929_ = _e1956;
                                        phi_12927_ = _e1958;
                                        phi_12919_ = _e1962;
                                        continue;
                                    }
                                    let _e1981 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1924) / vec2(f32((1i << bitcast<u32>(_e1921))))) - vec2<f32>(_e1965)))), vec2<f32>(0f, 0f));
                                    let _e1984 = (_e1981.x * _e1981.y);
                                    let _e1990 = global_4.member[((_e1965.y * _e1934) + _e1965.x)];
                                    let _e1994 = local_44;
                                    let _e1996 = abs((bitcast<f32>((_e1990 & 4294967040u)) - _e1994));
                                    let _e1997 = (_e1996 < _e1958);
                                    phi_12922_ = _e1962;
                                    if _e1997 {
                                        phi_12922_ = f32((_e1990 & 255u));
                                    }
                                    let _e2001 = phi_12922_;
                                    let _e2002 = select(_e1958, _e1996, _e1997);
                                    if ((_e1984 <= 0f) || (_e1996 > ((0.005f * _e1936) + 0.001f))) {
                                        phi_12930_ = _e1954;
                                        phi_12929_ = _e1956;
                                        phi_12927_ = _e2002;
                                        phi_12919_ = _e2001;
                                        continue;
                                    }
                                    phi_12930_ = (_e1954 + _e1984);
                                    phi_12929_ = (_e1956 + (_e1984 * f32((_e1990 & 255u))));
                                    phi_12927_ = _e2002;
                                    phi_12919_ = _e2001;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2012 = phi_12930_;
                                    let _e2014 = phi_12929_;
                                    let _e2016 = phi_12927_;
                                    let _e2018 = phi_12919_;
                                    phi_11620_ = _e2012;
                                    phi_11616_ = _e2014;
                                    phi_11611_ = _e2016;
                                    phi_11607_ = (_e1960 + 1i);
                                    phi_12918_ = _e2018;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4354 = local_68;
                            phi_11605_ = _e4354;
                            let _e4357 = local_69;
                            phi_11604_ = _e4357;
                            let _e4360 = local_70;
                            phi_11603_ = _e4360;
                            phi_11602_ = (_e1949 + 1i);
                            let _e4364 = local_71;
                            phi_11612_ = _e4364;
                        }
                    }
                    let _e2022 = local_45;
                    if (_e2022 > 0f) {
                        let _e2025 = local_46;
                        let _e2028 = local_47;
                        phi_11606_ = (_e2028 / (255f * _e2025));
                    } else {
                        let _e2031 = local_48;
                        phi_11606_ = (_e2031 * 0.003921569f);
                    }
                    let _e2034 = phi_11606_;
                    phi_11625_ = mix(1f, _e2034, _e1911);
                    break;
                }
            }
            let _e2037 = phi_11625_;
            phi_12429_ = (_e1907 * _e2037);
        }
        let _e2040 = phi_12429_;
        phi_12428_ = _e2040;
        phi_12376_ = (_e878 * _e1905);
    }
    let _e2043 = phi_12428_;
    let _e2045 = phi_12376_;
    let _e2047 = global.member_5;
    let _e2051 = global.member_4[3u];
    let _e2052 = (_e2047.xyz * _e2051);
    let _e2053 = (_e883 > 0.5f);
    if _e2053 {
        phi_12065_ = 1f;
    } else {
        let _e2056 = global_9.member_4[3u];
        if _e279 {
            phi_11958_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2061 = textureSampleGrad(global_23, global_6, _e427, _e425.xy, _e425.zw);
                phi_11958_ = (_e2061 * _e429.x);
            }
            let _e2064 = phi_11958_;
            phi_12062_ = _e2064;
            if (_e429.y > 0f) {
                let _e2069 = textureSampleGrad(global_23, global_6, _e423, _e421.xy, _e421.zw);
                phi_12062_ = (_e2064 + (_e2069 * _e429.y));
            }
            let _e2073 = phi_12062_;
            phi_12063_ = _e2073;
            if (_e429.z > 0f) {
                let _e2078 = textureSampleGrad(global_23, global_6, _e419, _e417.xy, _e417.zw);
                phi_12063_ = (_e2073 + (_e2078 * _e429.z));
            }
            let _e2082 = phi_12063_;
            phi_12064_ = _e2082;
        } else {
            let _e2083 = textureSample(global_23, global_6, _e275);
            phi_12064_ = _e2083;
        }
        let _e2085 = phi_12064_;
        phi_12065_ = (1f + (_e2056 * (_e2085.x - 1f)));
    }
    let _e2091 = phi_12065_;
    phi_12172_ = _e2091;
    if _e884 {
        let _e2094 = global_9.member_4[3u];
        if _e279 {
            phi_12090_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2099 = textureSampleGrad(global_30, global_6, _e427, _e425.xy, _e425.zw);
                phi_12090_ = (_e2099 * _e429.x);
            }
            let _e2102 = phi_12090_;
            phi_12102_ = _e2102;
            if (_e429.y > 0f) {
                let _e2107 = textureSampleGrad(global_30, global_6, _e423, _e421.xy, _e421.zw);
                phi_12102_ = (_e2102 + (_e2107 * _e429.y));
            }
            let _e2111 = phi_12102_;
            phi_12103_ = _e2111;
            if (_e429.z > 0f) {
                let _e2116 = textureSampleGrad(global_30, global_6, _e419, _e417.xy, _e417.zw);
                phi_12103_ = (_e2111 + (_e2116 * _e429.z));
            }
            let _e2120 = phi_12103_;
            phi_12104_ = _e2120;
        } else {
            let _e2121 = textureSample(global_30, global_6, _e275);
            phi_12104_ = _e2121;
        }
        let _e2123 = phi_12104_;
        phi_12172_ = ((1f + (_e2094 * (_e2123.x - 1f))) * _e927.w);
    }
    let _e2131 = phi_12172_;
    let _e2133 = global_11[3u];
    let _e2134 = abs(_e2133);
    phi_12531_ = _e2131;
    if (_e2134 > 0f) {
        phi_12531_ = (_e2131 * min(_e2134, 1f));
    }
    let _e2139 = phi_12531_;
    if !(_e1235) {
        let _e2141 = dot(_e1250, _e1254);
        let _e2148 = global_9.member_1[3u];
        let _e2152 = global_9.member_1[2u];
        let _e2159 = global.member_29[0u];
        if (_e2159 > 0.5f) {
            let _e2162 = global.member_29;
            let _e2169 = ((_e2162.z * _e1250.x) - (_e2162.w * _e1250.z));
            let _e2173 = ((_e2162.w * _e1250.x) + (_e2162.z * _e1250.z));
            let _e2177 = (1.092548f * _e2169);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1250.y), (0.488603f * _e2173), (0.488603f * _e2169), (_e2177 * _e1250.y), ((1.092548f * _e1250.y) * _e2173), (0.315392f * (((3f * _e2173) * _e2173) - 1f)), (_e2177 * _e2173), (0.546274f * ((_e2169 * _e2169) - (_e1250.y * _e1250.y))));
            phi_12710_ = vec3<f32>(0f, 0f, 0f);
            phi_12709_ = 0i;
            loop {
                let _e2192 = phi_12710_;
                let _e2194 = phi_12709_;
                local_49 = _e2192;
                if (_e2194 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2198 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2194, 0i)), 0i);
                    let _e2201 = local_15[_e2194];
                    phi_12710_ = (_e2192 + (_e2198.xyz * _e2201));
                    phi_12709_ = (_e2194 + 1i);
                }
            }
            let _e2206 = local_49;
            let _e2210 = global.member_29[1u];
            phi_12711_ = (max(_e2206, vec3<f32>(0f, 0f, 0f)) * _e2210);
        } else {
            let _e2213 = global.member_9;
            let _e2216 = global.member_8;
            let _e2225 = global.member_8[3u];
            phi_12711_ = (mix(_e2213.xyz, _e2216.xyz, vec3(((_e1250.y * 0.5f) + 0.5f))) * _e2225);
        }
        let _e2228 = phi_12711_;
        let _e2234 = ((_e2045 * ((_e2228 * _e2139) + ((_e2052 * max(_e2141, 0f)) * _e2043))) + ((_e2052 * ((pow(max(dot(_e1250, _e1262), 0f), _e2148) * _e2152) * step(0f, _e2141))) * _e2043));
        let _e2237 = global.member_13[3u];
        phi_12720_ = _e2234;
        if (_e2237 > 0.5f) {
            let _e2240 = global.member_11;
            let _e2245 = global.member_11[3u];
            let _e2247 = global_3;
            let _e2248 = _e2247.xy;
            let _e2250 = global.member_12;
            let _e2255 = global.member_13;
            let _e2258 = clamp(floor((_e2248 * _e2250.xy)), vec2<f32>(0f, 0f), (_e2255.xy - vec2<f32>(1f, 1f)));
            let _e2263 = global.member_12[2u];
            let _e2267 = global.member_12[3u];
            let _e2272 = global.member_13[2u];
            let _e2277 = global.member_13[1u];
            let _e2283 = global.member_13[0u];
            let _e2287 = u32(((((clamp(floor(((log2(max((dot(_e2240.xyz, _e1258) + _e2245), 0.000001f)) * _e2263) + _e2267)), 0f, (_e2272 - 1f)) * _e2277) + _e2258.y) * _e2283) + _e2258.x));
            let _e2294 = global_21.member[(_e2287 >> bitcast<u32>(2i))][(_e2287 & 3u)];
            let _e2295 = (_e2294 & 65535u);
            phi_12721_ = _e2234;
            phi_12718_ = _e2295;
            loop {
                let _e2299 = phi_12721_;
                let _e2301 = phi_12718_;
                local_75 = _e2299;
                if (_e2301 < (_e2295 + (_e2294 >> bitcast<u32>(16i)))) {
                    let _e2304 = (_e2301 / 3u);
                    let _e2311 = global_22.member[(_e2304 >> bitcast<u32>(2i))][(_e2304 & 3u)];
                    let _e2317 = ((_e2311 >> bitcast<u32>(((_e2301 - (_e2304 * 3u)) * 10u))) & 1023u);
                    let _e2320 = global_17.member[_e2317];
                    let _e2322 = (_e2320.xyz - _e1258);
                    let _e2323 = dot(_e2322, _e2322);
                    let _e2325 = (_e2323 * _e2320.w);
                    let _e2328 = clamp((1f - (_e2325 * _e2325)), 0f, 1f);
                    let _e2331 = (_e2322 * inverseSqrt(max(_e2323, 0.00000001f)));
                    let _e2334 = global_19.member[_e2317];
                    let _e2337 = global_20.member[_e2317];
                    let _e2345 = clamp(((dot(-(_e2331), _e2337.xyz) * _e2334.w) + _e2337.w), 0f, 1f);
                    let _e2352 = (_e2334.xyz * ((((_e2328 * _e2328) * _e2345) * _e2345) / max(_e2323, 0.0001f)));
                    phi_12873_ = _e2352;
                    if _e1268 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2356 = global.member_21[2u];
                                let _e2357 = u32(_e2356);
                                if (_e2317 < _e2357) {
                                    let _e2361 = global.member_26[_e2317];
                                    let _e2364 = global.member_15[_e2317];
                                    let _e2373 = (_e2361.z * max((_e2364 * vec4<f32>(_e1258.x, _e1258.y, _e1258.z, 1f)).w, 0f));
                                    let _e2376 = global.member_25[0u];
                                    let _e2382 = global.member_25[1u];
                                    let _e2385 = ((_e1258 + (_e1265 * (_e2373 * _e2376))) + (_e2331 * (_e2373 * _e2382)));
                                    let _e2390 = (_e2364 * vec4<f32>(_e2385.x, _e2385.y, _e2385.z, 1f));
                                    if (_e2390.w <= 0f) {
                                        phi_12807_ = 1f;
                                        break;
                                    }
                                    let _e2395 = (_e2390.xyz / vec3(_e2390.w));
                                    let _e2397 = (_e2395.x < 0f);
                                    phi_7783_ = _e2397;
                                    if !(_e2397) {
                                        phi_7783_ = (_e2395.x > 1f);
                                    }
                                    let _e2401 = phi_7783_;
                                    phi_7790_ = _e2401;
                                    if !(_e2401) {
                                        phi_7790_ = (_e2395.y < 0f);
                                    }
                                    let _e2406 = phi_7790_;
                                    phi_7797_ = _e2406;
                                    if !(_e2406) {
                                        phi_7797_ = (_e2395.y > 1f);
                                    }
                                    let _e2411 = phi_7797_;
                                    phi_7804_ = _e2411;
                                    if !(_e2411) {
                                        phi_7804_ = (_e2395.z > 1f);
                                    }
                                    let _e2416 = phi_7804_;
                                    if _e2416 {
                                        phi_12807_ = 1f;
                                        break;
                                    }
                                    let _e2419 = _e2361.xy;
                                    let _e2421 = global.member_23;
                                    let _e2422 = _e2421.zw;
                                    let _e2425 = global.member_25[3u];
                                    let _e2427 = (_e2419 + (_e2395.xy * _e2422));
                                    let _e2429 = global.member_22;
                                    let _e2430 = _e2429.xy;
                                    let _e2431 = (_e2430 * 0.5f);
                                    let _e2432 = (_e2419 + _e2431);
                                    let _e2434 = ((_e2419 + _e2422) - _e2431);
                                    let _e2439 = vec4<f32>(_e2432.x, _e2432.y, _e2434.x, _e2434.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2443 = global.member_25[2u];
                                            let _e2444 = i32(_e2443);
                                            if (_e2444 > 0i) {
                                                let _e2449 = global.member_10[3u];
                                                let _e2457 = (fract((52.982918f * fract(dot((_e2248 + vec2((5.588238f * _e2449))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12806_ = vec2<f32>(cos(_e2457), sin(_e2457));
                                                phi_12804_ = 0f;
                                                phi_12803_ = 0f;
                                                phi_12802_ = 0i;
                                                loop {
                                                    let _e2464 = phi_12806_;
                                                    let _e2466 = phi_12804_;
                                                    let _e2468 = phi_12803_;
                                                    let _e2470 = phi_12802_;
                                                    local_50 = _e2468;
                                                    local_51 = _e2466;
                                                    if (_e2470 < _e2444) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2474 = ((f32(_e2470) + 0.5f) * (1f / f32(_e2444)));
                                                        let _e2478 = (1f - (0.5f * _e2474));
                                                        let _e2483 = clamp((_e2427 + ((_e2464 * sqrt(_e2474)) * (_e2430 * _e2425))), _e2439.xy, _e2439.zw);
                                                        let _e2488 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2483.x, _e2483.y, _e2395.z).xy, _e2395.z);
                                                        phi_12806_ = vec2<f32>(((_e2464.x * -0.7373688f) - (_e2464.y * 0.6754903f)), ((_e2464.x * 0.6754903f) + (_e2464.y * -0.7373688f)));
                                                        phi_12804_ = (_e2466 + _e2478);
                                                        phi_12803_ = (_e2468 + (_e2478 * _e2488));
                                                        phi_12802_ = (_e2470 + 1i);
                                                    }
                                                }
                                                let _e2503 = local_50;
                                                let _e2505 = local_51;
                                                phi_12805_ = (_e2503 / _e2505);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2510 = global.member_22[2u];
                                                    let _e2511 = i32(_e2510);
                                                    if (_e2511 <= 0i) {
                                                        let _e2515 = clamp(_e2427, _e2439.xy, _e2439.zw);
                                                        let _e2520 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2515.x, _e2515.y, _e2395.z).xy, _e2395.z);
                                                        phi_12801_ = _e2520;
                                                        break;
                                                    }
                                                    let _e2522 = ((_e2427 / _e2430) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2523 = floor(_e2522);
                                                    let _e2524 = (_e2522 - _e2523);
                                                    let _e2526 = (_e2511 == 1i);
                                                    if _e2526 {
                                                        let _e2527 = (_e2524 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2527);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2527);
                                                        let _e2533 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2524) / _e2533) - vec2<f32>(1f, 1f));
                                                        let _e2537 = local_11[1i];
                                                        local_12[1i] = ((_e2524 / _e2537) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2541 = (_e2524 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2541);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2541);
                                                        let _e2549 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2524 * 2f)) / _e2549) - vec2<f32>(2f, 2f));
                                                        let _e2554 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2524) / _e2554);
                                                        let _e2557 = local_11[2i];
                                                        local_12[2i] = ((_e2524 / _e2557) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2562 = select(3i, 2i, _e2526);
                                                    phi_12794_ = 0f;
                                                    phi_12791_ = 0i;
                                                    loop {
                                                        let _e2564 = phi_12794_;
                                                        let _e2566 = phi_12791_;
                                                        local_52 = _e2564;
                                                        if (_e2566 < _e2562) {
                                                            phi_12800_ = _e2564;
                                                            phi_12797_ = 0i;
                                                            loop {
                                                                let _e2569 = phi_12800_;
                                                                let _e2571 = phi_12797_;
                                                                local_73 = _e2569;
                                                                if (_e2571 < _e2562) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2575 = local_12[_e2571][0u];
                                                                    let _e2578 = local_12[_e2566][1u];
                                                                    let _e2584 = clamp((_e2430 * ((_e2523 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2575, _e2578))), _e2439.xy, _e2439.zw);
                                                                    let _e2587 = local_11[_e2571][0u];
                                                                    let _e2590 = local_11[_e2566][1u];
                                                                    let _e2596 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2584.x, _e2584.y, _e2395.z).xy, _e2395.z);
                                                                    phi_12800_ = (_e2569 + ((_e2587 * _e2590) * _e2596));
                                                                    phi_12797_ = (_e2571 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4418 = local_73;
                                                            phi_12794_ = _e4418;
                                                            phi_12791_ = (_e2566 + 1i);
                                                        }
                                                    }
                                                    let _e2602 = local_52;
                                                    phi_12801_ = (_e2602 * select(0.0069444445f, 0.0625f, _e2526));
                                                    break;
                                                }
                                            }
                                            let _e2605 = phi_12801_;
                                            phi_12805_ = _e2605;
                                            break;
                                        }
                                    }
                                    let _e2607 = phi_12805_;
                                    phi_12807_ = _e2607;
                                    break;
                                }
                                let _e2608 = (_e2317 - _e2357);
                                let _e2611 = global.member_21[3u];
                                if (_e2608 >= u32(_e2611)) {
                                    phi_12807_ = 1f;
                                    break;
                                }
                                let _e2616 = global.member_27[_e2608];
                                let _e2619 = global.member_28[_e2608];
                                let _e2621 = _e2616.xyz;
                                let _e2624 = (_e2616.w * length((_e1258 - _e2621)));
                                let _e2627 = global.member_25[0u];
                                let _e2633 = global.member_25[1u];
                                let _e2637 = (((_e1258 + (_e1265 * (_e2624 * _e2627))) + (_e2331 * (_e2624 * _e2633))) - _e2621);
                                let _e2638 = abs(_e2637);
                                let _e2641 = (_e2638.x >= _e2638.y);
                                phi_7876_ = _e2641;
                                if _e2641 {
                                    phi_7876_ = (_e2638.x >= _e2638.z);
                                }
                                let _e2645 = phi_7876_;
                                if _e2645 {
                                    phi_12773_ = select(1i, 0i, (_e2637.x > 0f));
                                    phi_12771_ = _e2638.x;
                                } else {
                                    let _e2650 = (_e2638.y >= _e2638.z);
                                    if _e2650 {
                                        phi_12774_ = select(3i, 2i, (_e2637.y > 0f));
                                    } else {
                                        phi_12774_ = select(5i, 4i, (_e2637.z > 0f));
                                    }
                                    let _e2658 = phi_12774_;
                                    phi_12773_ = _e2658;
                                    phi_12771_ = select(_e2638.z, _e2638.y, _e2650);
                                }
                                let _e2661 = phi_12773_;
                                let _e2663 = phi_12771_;
                                if (_e2663 <= 0f) {
                                    phi_12807_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2666 = local_13[_e2661];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2669 = local_14[_e2661];
                                let _e2674 = global.member_24[2u];
                                let _e2677 = (vec2<f32>(dot(_e2637, _e2666), dot(_e2637, _e2669)) / vec2((_e2663 * _e2674)));
                                let _e2681 = (_e2619.z + (_e2619.w / _e2663));
                                if (_e2681 > 1f) {
                                    phi_12807_ = 1f;
                                    break;
                                }
                                let _e2696 = global.member_24;
                                let _e2697 = _e2696.xy;
                                let _e2699 = (_e2619.xy + (vec2<f32>(f32((_e2661 - (i32(floor((f32(_e2661) / f32(3i)))) * 3i))), f32((_e2661 / 3i))) * _e2697));
                                let _e2709 = global.member_25[3u];
                                let _e2711 = (_e2699 + (vec2<f32>((0.5f + (0.5f * _e2677.x)), (0.5f - (0.5f * _e2677.y))) * _e2697));
                                let _e2713 = global.member_22;
                                let _e2714 = _e2713.xy;
                                let _e2715 = (_e2714 * 0.5f);
                                let _e2716 = (_e2699 + _e2715);
                                let _e2718 = ((_e2699 + _e2697) - _e2715);
                                let _e2723 = vec4<f32>(_e2716.x, _e2716.y, _e2718.x, _e2718.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2727 = global.member_25[2u];
                                        let _e2728 = i32(_e2727);
                                        if (_e2728 > 0i) {
                                            let _e2733 = global.member_10[3u];
                                            let _e2741 = (fract((52.982918f * fract(dot((_e2248 + vec2((5.588238f * _e2733))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12790_ = vec2<f32>(cos(_e2741), sin(_e2741));
                                            phi_12788_ = 0f;
                                            phi_12787_ = 0f;
                                            phi_12786_ = 0i;
                                            loop {
                                                let _e2748 = phi_12790_;
                                                let _e2750 = phi_12788_;
                                                let _e2752 = phi_12787_;
                                                let _e2754 = phi_12786_;
                                                local_53 = _e2752;
                                                local_54 = _e2750;
                                                if (_e2754 < _e2728) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2758 = ((f32(_e2754) + 0.5f) * (1f / f32(_e2728)));
                                                    let _e2762 = (1f - (0.5f * _e2758));
                                                    let _e2767 = clamp((_e2711 + ((_e2748 * sqrt(_e2758)) * (_e2714 * _e2709))), _e2723.xy, _e2723.zw);
                                                    let _e2772 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2767.x, _e2767.y, _e2681).xy, _e2681);
                                                    phi_12790_ = vec2<f32>(((_e2748.x * -0.7373688f) - (_e2748.y * 0.6754903f)), ((_e2748.x * 0.6754903f) + (_e2748.y * -0.7373688f)));
                                                    phi_12788_ = (_e2750 + _e2762);
                                                    phi_12787_ = (_e2752 + (_e2762 * _e2772));
                                                    phi_12786_ = (_e2754 + 1i);
                                                }
                                            }
                                            let _e2787 = local_53;
                                            let _e2789 = local_54;
                                            phi_12789_ = (_e2787 / _e2789);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2794 = global.member_22[2u];
                                                let _e2795 = i32(_e2794);
                                                if (_e2795 <= 0i) {
                                                    let _e2799 = clamp(_e2711, _e2723.xy, _e2723.zw);
                                                    let _e2804 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2799.x, _e2799.y, _e2681).xy, _e2681);
                                                    phi_12785_ = _e2804;
                                                    break;
                                                }
                                                let _e2806 = ((_e2711 / _e2714) + vec2<f32>(0.5f, 0.5f));
                                                let _e2807 = floor(_e2806);
                                                let _e2808 = (_e2806 - _e2807);
                                                let _e2810 = (_e2795 == 1i);
                                                if _e2810 {
                                                    let _e2811 = (_e2808 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2811);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2811);
                                                    let _e2817 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2808) / _e2817) - vec2<f32>(1f, 1f));
                                                    let _e2821 = local_9[1i];
                                                    local_10[1i] = ((_e2808 / _e2821) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2825 = (_e2808 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2825);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2825);
                                                    let _e2833 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2808 * 2f)) / _e2833) - vec2<f32>(2f, 2f));
                                                    let _e2838 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2808) / _e2838);
                                                    let _e2841 = local_9[2i];
                                                    local_10[2i] = ((_e2808 / _e2841) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2846 = select(3i, 2i, _e2810);
                                                phi_12778_ = 0f;
                                                phi_12775_ = 0i;
                                                loop {
                                                    let _e2848 = phi_12778_;
                                                    let _e2850 = phi_12775_;
                                                    local_55 = _e2848;
                                                    if (_e2850 < _e2846) {
                                                        phi_12784_ = _e2848;
                                                        phi_12781_ = 0i;
                                                        loop {
                                                            let _e2853 = phi_12784_;
                                                            let _e2855 = phi_12781_;
                                                            local_74 = _e2853;
                                                            if (_e2855 < _e2846) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2859 = local_10[_e2855][0u];
                                                                let _e2862 = local_10[_e2850][1u];
                                                                let _e2868 = clamp((_e2714 * ((_e2807 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2859, _e2862))), _e2723.xy, _e2723.zw);
                                                                let _e2871 = local_9[_e2855][0u];
                                                                let _e2874 = local_9[_e2850][1u];
                                                                let _e2880 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2868.x, _e2868.y, _e2681).xy, _e2681);
                                                                phi_12784_ = (_e2853 + ((_e2871 * _e2874) * _e2880));
                                                                phi_12781_ = (_e2855 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4437 = local_74;
                                                        phi_12778_ = _e4437;
                                                        phi_12775_ = (_e2850 + 1i);
                                                    }
                                                }
                                                let _e2886 = local_55;
                                                phi_12785_ = (_e2886 * select(0.0069444445f, 0.0625f, _e2810));
                                                break;
                                            }
                                        }
                                        let _e2889 = phi_12785_;
                                        phi_12789_ = _e2889;
                                        break;
                                    }
                                }
                                let _e2891 = phi_12789_;
                                phi_12807_ = _e2891;
                                break;
                            }
                        }
                        let _e2893 = phi_12807_;
                        phi_12873_ = (_e2352 * _e2893);
                    }
                    let _e2896 = phi_12873_;
                    let _e2897 = dot(_e1250, _e2331);
                    local_72 = (_e2299 + (((_e2045 * max(_e2897, 0f)) * _e2896) + (_e2896 * ((pow(max(dot(_e1250, normalize((_e2331 + _e1260))), 0f), _e2148) * _e2152) * step(0f, _e2897)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4404 = local_72;
                    phi_12721_ = _e4404;
                    phi_12718_ = (_e2301 + bitcast<u32>(1i));
                }
            }
            let _e4448 = local_75;
            phi_12720_ = _e4448;
        }
        let _e2915 = phi_12720_;
        phi_12719_ = _e2915;
    } else {
        if _e279 {
            phi_12202_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e429.x > 0f) {
                let _e2920 = textureSampleGrad(global_30, global_6, _e427, _e425.xy, _e425.zw);
                phi_12202_ = (_e2920 * _e429.x);
            }
            let _e2923 = phi_12202_;
            phi_12216_ = _e2923;
            if (_e429.y > 0f) {
                let _e2928 = textureSampleGrad(global_30, global_6, _e423, _e421.xy, _e421.zw);
                phi_12216_ = (_e2923 + (_e2928 * _e429.y));
            }
            let _e2932 = phi_12216_;
            phi_12217_ = _e2932;
            if (_e429.z > 0f) {
                let _e2937 = textureSampleGrad(global_30, global_6, _e419, _e417.xy, _e417.zw);
                phi_12217_ = (_e2932 + (_e2937 * _e429.z));
            }
            let _e2941 = phi_12217_;
            phi_12218_ = _e2941;
        } else {
            let _e2942 = textureSample(global_30, global_6, _e275);
            phi_12218_ = _e2942;
        }
        let _e2944 = phi_12218_;
        let _e2947 = global_9.member_4[0u];
        let _e2951 = global_31[1u];
        let _e2953 = clamp(((_e2947 * _e2944.z) * _e2951), 0f, 1f);
        let _e2956 = global_9.member_4[1u];
        let _e2960 = global_31[0u];
        let _e2962 = clamp(((_e2956 * _e2944.y) * _e2960), 0.045f, 1f);
        phi_12385_ = _e2953;
        phi_12367_ = _e2962;
        if (_e876 > 0f) {
            phi_12385_ = mix(_e2953, _e874.y, _e876);
            phi_12367_ = mix(_e2962, max(_e874.x, 0.045f), _e876);
        }
        let _e2970 = phi_12385_;
        let _e2972 = phi_12367_;
        let _e2973 = (_e2972 * _e2972);
        let _e2975 = (_e2045 * (1f - _e2970));
        let _e2977 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2045, vec3(_e2970));
        let _e2978 = (_e1241 > 0f);
        phi_12412_ = _e1250;
        if _e2978 {
            let _e2979 = dpdx(_e1258);
            let _e2980 = dpdy(_e1258);
            let _e2981 = cross(_e2979, _e2980);
            phi_12413_ = _e1250;
            if (dot(_e2981, _e2981) > 0.00000000000000000001f) {
                phi_12413_ = normalize(((normalize(_e2981) * select(1f, -1f, (dot(_e2981, _e1260) < 0f))) + (_e1250 - _e880)));
            }
            let _e2993 = phi_12413_;
            phi_12412_ = _e2993;
        }
        let _e2995 = phi_12412_;
        let _e2997 = max(dot(_e2995, _e1260), 0.0001f);
        let _e3000 = dot(_e2995, _e1254);
        let _e3001 = clamp(_e3000, 0f, 1f);
        let _e3003 = clamp(dot(_e2995, _e1262), 0f, 1f);
        let _e3005 = clamp(dot(_e1260, _e1262), 0f, 1f);
        phi_12417_ = _e2997;
        phi_12416_ = _e3005;
        if _e2978 {
            phi_12417_ = max(_e2997, 0.5f);
            phi_12416_ = max(_e3005, 0.5f);
        }
        let _e3009 = phi_12417_;
        let _e3011 = phi_12416_;
        let _e3014 = (vec3<f32>(1f, 1f, 1f) - _e2977);
        let _e3016 = (_e2977 + (_e3014 * pow((1f - _e3011), 5f)));
        let _e3017 = (_e2973 * _e2973);
        let _e3019 = (_e3017 - 1f);
        let _e3021 = (((_e3003 * _e3003) * _e3019) + 1f);
        let _e3026 = (1f - _e3017);
        let _e3029 = sqrt((((_e3009 * _e3009) * _e3026) + _e3017));
        let _e3048 = ((((((vec3<f32>(1f, 1f, 1f) - _e3016) * _e2975) * clamp(dot(_e1250, _e1254), 0f, 1f)) + (((_e3016 * ((_e3017 / ((3.1415927f * _e3021) * _e3021)) * (0.5f / max(((_e3001 * _e3029) + (_e3009 * sqrt((((_e3001 * _e3001) * _e3026) + _e3017)))), 0.00001f)))) * 3.1415927f) * _e3001)) * _e2052) * _e2043);
        phi_12545_ = _e3048;
        if _e2978 {
            phi_12545_ = (_e3048 + (((((_e2975 * _e2052) * _e2043) * _e1241) * clamp(-(_e3000), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1260), _e1254), 0f, 1f), 3f)))));
        }
        let _e3064 = phi_12545_;
        let _e3067 = global.member_29[0u];
        if (_e3067 > 0.5f) {
            let _e3073 = textureSample(global_7, global_8, (((vec2<f32>(_e3009, _e2972) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3076 = global.member_29;
            let _e3083 = ((_e3076.z * _e1250.x) - (_e3076.w * _e1250.z));
            let _e3087 = ((_e3076.w * _e1250.x) + (_e3076.z * _e1250.z));
            let _e3091 = (1.092548f * _e3083);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1250.y), (0.488603f * _e3087), (0.488603f * _e3083), (_e3091 * _e1250.y), ((1.092548f * _e1250.y) * _e3087), (0.315392f * (((3f * _e3087) * _e3087) - 1f)), (_e3091 * _e3087), (0.546274f * ((_e3083 * _e3083) - (_e1250.y * _e1250.y))));
            phi_12449_ = vec3<f32>(0f, 0f, 0f);
            phi_12448_ = 0i;
            loop {
                let _e3106 = phi_12449_;
                let _e3108 = phi_12448_;
                local_56 = _e3106;
                if (_e3108 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3112 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e3108, 0i)), 0i);
                    let _e3115 = local_8[_e3108];
                    phi_12449_ = (_e3106 + (_e3112.xyz * _e3115));
                    phi_12448_ = (_e3108 + 1i);
                }
            }
            let _e3120 = local_56;
            let _e3124 = global.member_29[1u];
            let _e3127 = reflect(-(_e1260), _e2995);
            let _e3144 = vec2<f32>(((atan2(((_e3076.z * _e3127.x) - (_e3076.w * _e3127.z)), -(((_e3076.w * _e3127.x) + (_e3076.z * _e3127.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3127.y, -1f, 1f)) * 0.31830987f));
            let _e3145 = (_e2972 * 5f);
            let _e3147 = min(i32(_e3145), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3149 = local_6[_e3147];
            let _e3153 = ((_e3144 * vec2<f32>(_e3149.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3154 = floor(_e3153);
            let _e3155 = (_e3153 - _e3154);
            let _e3157 = i32(_e3154.x);
            let _e3159 = i32(_e3154.y);
            phi_12452_ = _e3157;
            if (_e3157 < 0i) {
                phi_12452_ = (_e3157 + _e3149.z);
            }
            let _e3164 = phi_12452_;
            phi_12453_ = _e3164;
            if (_e3164 >= _e3149.z) {
                phi_12453_ = (_e3164 - _e3149.z);
            }
            let _e3169 = phi_12453_;
            let _e3170 = (_e3169 + 1i);
            let _e3172 = select(_e3170, 0i, (_e3170 == _e3149.z));
            let _e3176 = min((_e3159 + 1i), (_e3149.w - 1i));
            let _e3177 = max(_e3159, 0i);
            let _e3178 = _e3149.xy;
            let _e3181 = textureLoad(global_5, (_e3178 + vec2<i32>(_e3169, _e3177)), 0i);
            let _e3185 = textureLoad(global_5, (_e3178 + vec2<i32>(_e3172, _e3177)), 0i);
            let _e3189 = textureLoad(global_5, (_e3178 + vec2<i32>(_e3169, _e3176)), 0i);
            let _e3193 = textureLoad(global_5, (_e3178 + vec2<i32>(_e3172, _e3176)), 0i);
            let _e3196 = vec3(_e3155.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3204 = local_7[(_e3147 + 1i)];
            let _e3208 = ((_e3144 * vec2<f32>(_e3204.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3209 = floor(_e3208);
            let _e3210 = (_e3208 - _e3209);
            let _e3212 = i32(_e3209.x);
            let _e3214 = i32(_e3209.y);
            phi_12459_ = _e3212;
            if (_e3212 < 0i) {
                phi_12459_ = (_e3212 + _e3204.z);
            }
            let _e3219 = phi_12459_;
            phi_12460_ = _e3219;
            if (_e3219 >= _e3204.z) {
                phi_12460_ = (_e3219 - _e3204.z);
            }
            let _e3224 = phi_12460_;
            let _e3225 = (_e3224 + 1i);
            let _e3227 = select(_e3225, 0i, (_e3225 == _e3204.z));
            let _e3231 = min((_e3214 + 1i), (_e3204.w - 1i));
            let _e3232 = max(_e3214, 0i);
            let _e3233 = _e3204.xy;
            let _e3236 = textureLoad(global_5, (_e3233 + vec2<i32>(_e3224, _e3232)), 0i);
            let _e3240 = textureLoad(global_5, (_e3233 + vec2<i32>(_e3227, _e3232)), 0i);
            let _e3244 = textureLoad(global_5, (_e3233 + vec2<i32>(_e3224, _e3231)), 0i);
            let _e3248 = textureLoad(global_5, (_e3233 + vec2<i32>(_e3227, _e3231)), 0i);
            let _e3251 = vec3(_e3210.x);
            phi_12503_ = (max(_e3120, vec3<f32>(0f, 0f, 0f)) * _e3124);
            phi_12491_ = _e3073.xy;
            phi_12467_ = (mix(mix(mix(_e3181.xyz, _e3185.xyz, _e3196), mix(_e3189.xyz, _e3193.xyz, _e3196), vec3(_e3155.y)), mix(mix(_e3236.xyz, _e3240.xyz, _e3251), mix(_e3244.xyz, _e3248.xyz, _e3251), vec3(_e3210.y)), vec3((_e3145 - f32(_e3147)))) * _e3124);
        } else {
            let _e3263 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2972) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3276 = global.member_9;
            let _e3277 = _e3276.xyz;
            let _e3279 = global.member_8;
            let _e3280 = _e3279.xyz;
            let _e3288 = global.member_8[3u];
            let _e3289 = (mix(_e3277, _e3280, vec3(((_e1250.y * 0.5f) + 0.5f))) * _e3288);
            phi_12503_ = _e3289;
            phi_12491_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3263.x * _e3263.x), exp2((-9.28f * _e3009))) * _e3263.x) + _e3263.y)) + _e3263.zw);
            phi_12467_ = mix((mix(_e3277, _e3280, vec3(((reflect(-(_e1260), _e2995).y * 0.5f) + 0.5f))) * _e3288), _e3289, vec3(_e2972));
        }
        let _e3301 = phi_12503_;
        let _e3303 = phi_12491_;
        let _e3305 = phi_12467_;
        phi_4014_ = _e2053;
        if _e2053 {
            let _e3308 = global.member_33[2u];
            phi_4014_ = (_e3308 > 0.5f);
        }
        let _e3311 = phi_4014_;
        phi_12512_ = _e3305;
        if _e3311 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3314 = global.member_31;
                    let _e3315 = _e3314.xyz;
                    let _e3318 = global.member_33[0u];
                    let _e3323 = global.member_31[3u];
                    let _e3332 = global.member_32[1u];
                    let _e3338 = global.member_32[0u];
                    let _e3341 = (((_e3338 * (1f - smoothstep((_e3318 * 0.5f), _e3318, abs((dot(_e3315, _e1258) - _e3323))))) * smoothstep(0.5f, 0.9f, dot(_e1265, _e3315))) * (1f - smoothstep((_e3332 * 0.5f), _e3332, _e2972)));
                    if (_e3341 <= 0f) {
                        phi_12488_ = _e3305;
                        break;
                    }
                    let _e3348 = global.member_32[3u];
                    let _e3350 = (_e1258 + ((_e1250 - (_e3315 * dot(_e1250, _e3315))) * _e3348));
                    let _e3352 = global.member_30;
                    let _e3357 = (_e3352 * vec4<f32>(_e3350.x, _e3350.y, _e3350.z, 1f));
                    let _e3369 = global.member_32[2u];
                    phi_12487_ = 0f;
                    phi_12486_ = vec3<f32>(0f, 0f, 0f);
                    phi_12485_ = 0i;
                    loop {
                        let _e3372 = phi_12487_;
                        let _e3374 = phi_12486_;
                        let _e3376 = phi_12485_;
                        local_57 = _e3374;
                        local_58 = _e3372;
                        if (_e3376 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3378 = f32(_e3376);
                            let _e3383 = (_e3378 * 2.3999631f);
                            let _e3387 = global.member_33[1u];
                            let _e3392 = ((((vec2<f32>(_e3357.x, -(_e3357.y)) / vec2(_e3357.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3383) * _e3387), sin(_e3383)) * (sqrt(((_e3378 + 0.5f) * 0.083333336f)) * (_e3369 * _e2972))));
                            let _e3394 = min(_e3392, (vec2<f32>(1f, 1f) - _e3392));
                            let _e3398 = smoothstep(0f, 0.04f, min(_e3394.x, _e3394.y));
                            let _e3400 = textureSampleLevel(global_23, global_6, clamp(_e3392, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3401 = _e3400.xyz;
                            phi_12487_ = (_e3372 + (_e3400.w * _e3398));
                            phi_12486_ = (_e3374 + ((_e3401 / (vec3<f32>(1f, 1f, 1f) - min(_e3401, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3398));
                            phi_12485_ = (_e3376 + 1i);
                        }
                    }
                    let _e3412 = local_57;
                    let _e3415 = local_58;
                    phi_12488_ = mix(_e3305, ((_e3412 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3305 * (1f - (_e3415 * 0.083333336f)))), vec3(_e3341));
                    break;
                }
            }
            let _e3423 = phi_12488_;
            phi_12512_ = _e3423;
        }
        let _e3425 = phi_12512_;
        let _e3430 = ((_e2977 * _e3303.x) + vec3(_e3303.y));
        let _e3437 = (_e3064 + (((((vec3<f32>(1f, 1f, 1f) - _e3430) * _e2975) * _e3301) + (_e3430 * _e3425)) * _e2139));
        let _e3440 = global.member_13[3u];
        phi_12722_ = _e3437;
        if (_e3440 > 0.5f) {
            let _e3443 = global.member_11;
            let _e3448 = global.member_11[3u];
            let _e3450 = global_3;
            let _e3451 = _e3450.xy;
            let _e3453 = global.member_12;
            let _e3458 = global.member_13;
            let _e3461 = clamp(floor((_e3451 * _e3453.xy)), vec2<f32>(0f, 0f), (_e3458.xy - vec2<f32>(1f, 1f)));
            let _e3466 = global.member_12[2u];
            let _e3470 = global.member_12[3u];
            let _e3475 = global.member_13[2u];
            let _e3480 = global.member_13[1u];
            let _e3486 = global.member_13[0u];
            let _e3490 = u32(((((clamp(floor(((log2(max((dot(_e3443.xyz, _e1258) + _e3448), 0.000001f)) * _e3466) + _e3470)), 0f, (_e3475 - 1f)) * _e3480) + _e3461.y) * _e3486) + _e3461.x));
            let _e3497 = global_21.member[(_e3490 >> bitcast<u32>(2i))][(_e3490 & 3u)];
            let _e3498 = (_e3497 & 65535u);
            phi_12667_ = _e3437;
            phi_12548_ = _e3498;
            loop {
                let _e3502 = phi_12667_;
                let _e3504 = phi_12548_;
                local_79 = _e3502;
                if (_e3504 < (_e3498 + (_e3497 >> bitcast<u32>(16i)))) {
                    let _e3507 = (_e3504 / 3u);
                    let _e3514 = global_22.member[(_e3507 >> bitcast<u32>(2i))][(_e3507 & 3u)];
                    let _e3520 = ((_e3514 >> bitcast<u32>(((_e3504 - (_e3507 * 3u)) * 10u))) & 1023u);
                    let _e3523 = global_17.member[_e3520];
                    let _e3525 = (_e3523.xyz - _e1258);
                    let _e3526 = dot(_e3525, _e3525);
                    let _e3528 = (_e3526 * _e3523.w);
                    let _e3531 = clamp((1f - (_e3528 * _e3528)), 0f, 1f);
                    let _e3534 = (_e3525 * inverseSqrt(max(_e3526, 0.00000001f)));
                    let _e3537 = global_19.member[_e3520];
                    let _e3540 = global_20.member[_e3520];
                    let _e3548 = clamp(((dot(-(_e3534), _e3540.xyz) * _e3537.w) + _e3540.w), 0f, 1f);
                    let _e3555 = (_e3537.xyz * ((((_e3531 * _e3531) * _e3548) * _e3548) / max(_e3526, 0.0001f)));
                    phi_12665_ = _e3555;
                    if _e1268 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3559 = global.member_21[2u];
                                let _e3560 = u32(_e3559);
                                if (_e3520 < _e3560) {
                                    let _e3564 = global.member_26[_e3520];
                                    let _e3567 = global.member_15[_e3520];
                                    let _e3576 = (_e3564.z * max((_e3567 * vec4<f32>(_e1258.x, _e1258.y, _e1258.z, 1f)).w, 0f));
                                    let _e3579 = global.member_25[0u];
                                    let _e3585 = global.member_25[1u];
                                    let _e3588 = ((_e1258 + (_e1265 * (_e3576 * _e3579))) + (_e3534 * (_e3576 * _e3585)));
                                    let _e3593 = (_e3567 * vec4<f32>(_e3588.x, _e3588.y, _e3588.z, 1f));
                                    if (_e3593.w <= 0f) {
                                        phi_12585_ = 1f;
                                        break;
                                    }
                                    let _e3598 = (_e3593.xyz / vec3(_e3593.w));
                                    let _e3600 = (_e3598.x < 0f);
                                    phi_9832_ = _e3600;
                                    if !(_e3600) {
                                        phi_9832_ = (_e3598.x > 1f);
                                    }
                                    let _e3604 = phi_9832_;
                                    phi_9839_ = _e3604;
                                    if !(_e3604) {
                                        phi_9839_ = (_e3598.y < 0f);
                                    }
                                    let _e3609 = phi_9839_;
                                    phi_9846_ = _e3609;
                                    if !(_e3609) {
                                        phi_9846_ = (_e3598.y > 1f);
                                    }
                                    let _e3614 = phi_9846_;
                                    phi_9853_ = _e3614;
                                    if !(_e3614) {
                                        phi_9853_ = (_e3598.z > 1f);
                                    }
                                    let _e3619 = phi_9853_;
                                    if _e3619 {
                                        phi_12585_ = 1f;
                                        break;
                                    }
                                    let _e3622 = _e3564.xy;
                                    let _e3624 = global.member_23;
                                    let _e3625 = _e3624.zw;
                                    let _e3628 = global.member_25[3u];
                                    let _e3630 = (_e3622 + (_e3598.xy * _e3625));
                                    let _e3632 = global.member_22;
                                    let _e3633 = _e3632.xy;
                                    let _e3634 = (_e3633 * 0.5f);
                                    let _e3635 = (_e3622 + _e3634);
                                    let _e3637 = ((_e3622 + _e3625) - _e3634);
                                    let _e3642 = vec4<f32>(_e3635.x, _e3635.y, _e3637.x, _e3637.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3646 = global.member_25[2u];
                                            let _e3647 = i32(_e3646);
                                            if (_e3647 > 0i) {
                                                let _e3652 = global.member_10[3u];
                                                let _e3660 = (fract((52.982918f * fract(dot((_e3451 + vec2((5.588238f * _e3652))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12584_ = vec2<f32>(cos(_e3660), sin(_e3660));
                                                phi_12582_ = 0f;
                                                phi_12581_ = 0f;
                                                phi_12580_ = 0i;
                                                loop {
                                                    let _e3667 = phi_12584_;
                                                    let _e3669 = phi_12582_;
                                                    let _e3671 = phi_12581_;
                                                    let _e3673 = phi_12580_;
                                                    local_59 = _e3671;
                                                    local_60 = _e3669;
                                                    if (_e3673 < _e3647) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3677 = ((f32(_e3673) + 0.5f) * (1f / f32(_e3647)));
                                                        let _e3681 = (1f - (0.5f * _e3677));
                                                        let _e3686 = clamp((_e3630 + ((_e3667 * sqrt(_e3677)) * (_e3633 * _e3628))), _e3642.xy, _e3642.zw);
                                                        let _e3691 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3686.x, _e3686.y, _e3598.z).xy, _e3598.z);
                                                        phi_12584_ = vec2<f32>(((_e3667.x * -0.7373688f) - (_e3667.y * 0.6754903f)), ((_e3667.x * 0.6754903f) + (_e3667.y * -0.7373688f)));
                                                        phi_12582_ = (_e3669 + _e3681);
                                                        phi_12581_ = (_e3671 + (_e3681 * _e3691));
                                                        phi_12580_ = (_e3673 + 1i);
                                                    }
                                                }
                                                let _e3706 = local_59;
                                                let _e3708 = local_60;
                                                phi_12583_ = (_e3706 / _e3708);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3713 = global.member_22[2u];
                                                    let _e3714 = i32(_e3713);
                                                    if (_e3714 <= 0i) {
                                                        let _e3718 = clamp(_e3630, _e3642.xy, _e3642.zw);
                                                        let _e3723 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3718.x, _e3718.y, _e3598.z).xy, _e3598.z);
                                                        phi_12579_ = _e3723;
                                                        break;
                                                    }
                                                    let _e3725 = ((_e3630 / _e3633) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3726 = floor(_e3725);
                                                    let _e3727 = (_e3725 - _e3726);
                                                    let _e3729 = (_e3714 == 1i);
                                                    if _e3729 {
                                                        let _e3730 = (_e3727 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3730);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3730);
                                                        let _e3736 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3727) / _e3736) - vec2<f32>(1f, 1f));
                                                        let _e3740 = local_2[1i];
                                                        local_3[1i] = ((_e3727 / _e3740) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3744 = (_e3727 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3744);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3744);
                                                        let _e3752 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3727 * 2f)) / _e3752) - vec2<f32>(2f, 2f));
                                                        let _e3757 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3727) / _e3757);
                                                        let _e3760 = local_2[2i];
                                                        local_3[2i] = ((_e3727 / _e3760) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3765 = select(3i, 2i, _e3729);
                                                    phi_12572_ = 0f;
                                                    phi_12569_ = 0i;
                                                    loop {
                                                        let _e3767 = phi_12572_;
                                                        let _e3769 = phi_12569_;
                                                        local_61 = _e3767;
                                                        if (_e3769 < _e3765) {
                                                            phi_12578_ = _e3767;
                                                            phi_12575_ = 0i;
                                                            loop {
                                                                let _e3772 = phi_12578_;
                                                                let _e3774 = phi_12575_;
                                                                local_77 = _e3772;
                                                                if (_e3774 < _e3765) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3778 = local_3[_e3774][0u];
                                                                    let _e3781 = local_3[_e3769][1u];
                                                                    let _e3787 = clamp((_e3633 * ((_e3726 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3778, _e3781))), _e3642.xy, _e3642.zw);
                                                                    let _e3790 = local_2[_e3774][0u];
                                                                    let _e3793 = local_2[_e3769][1u];
                                                                    let _e3799 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3787.x, _e3787.y, _e3598.z).xy, _e3598.z);
                                                                    phi_12578_ = (_e3772 + ((_e3790 * _e3793) * _e3799));
                                                                    phi_12575_ = (_e3774 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4494 = local_77;
                                                            phi_12572_ = _e4494;
                                                            phi_12569_ = (_e3769 + 1i);
                                                        }
                                                    }
                                                    let _e3805 = local_61;
                                                    phi_12579_ = (_e3805 * select(0.0069444445f, 0.0625f, _e3729));
                                                    break;
                                                }
                                            }
                                            let _e3808 = phi_12579_;
                                            phi_12583_ = _e3808;
                                            break;
                                        }
                                    }
                                    let _e3810 = phi_12583_;
                                    phi_12585_ = _e3810;
                                    break;
                                }
                                let _e3811 = (_e3520 - _e3560);
                                let _e3814 = global.member_21[3u];
                                if (_e3811 >= u32(_e3814)) {
                                    phi_12585_ = 1f;
                                    break;
                                }
                                let _e3819 = global.member_27[_e3811];
                                let _e3822 = global.member_28[_e3811];
                                let _e3824 = _e3819.xyz;
                                let _e3827 = (_e3819.w * length((_e1258 - _e3824)));
                                let _e3830 = global.member_25[0u];
                                let _e3836 = global.member_25[1u];
                                let _e3840 = (((_e1258 + (_e1265 * (_e3827 * _e3830))) + (_e3534 * (_e3827 * _e3836))) - _e3824);
                                let _e3841 = abs(_e3840);
                                let _e3844 = (_e3841.x >= _e3841.y);
                                phi_9925_ = _e3844;
                                if _e3844 {
                                    phi_9925_ = (_e3841.x >= _e3841.z);
                                }
                                let _e3848 = phi_9925_;
                                if _e3848 {
                                    phi_12551_ = select(1i, 0i, (_e3840.x > 0f));
                                    phi_12549_ = _e3841.x;
                                } else {
                                    let _e3853 = (_e3841.y >= _e3841.z);
                                    if _e3853 {
                                        phi_12552_ = select(3i, 2i, (_e3840.y > 0f));
                                    } else {
                                        phi_12552_ = select(5i, 4i, (_e3840.z > 0f));
                                    }
                                    let _e3861 = phi_12552_;
                                    phi_12551_ = _e3861;
                                    phi_12549_ = select(_e3841.z, _e3841.y, _e3853);
                                }
                                let _e3864 = phi_12551_;
                                let _e3866 = phi_12549_;
                                if (_e3866 <= 0f) {
                                    phi_12585_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3869 = local_4[_e3864];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3872 = local_5[_e3864];
                                let _e3877 = global.member_24[2u];
                                let _e3880 = (vec2<f32>(dot(_e3840, _e3869), dot(_e3840, _e3872)) / vec2((_e3866 * _e3877)));
                                let _e3884 = (_e3822.z + (_e3822.w / _e3866));
                                if (_e3884 > 1f) {
                                    phi_12585_ = 1f;
                                    break;
                                }
                                let _e3899 = global.member_24;
                                let _e3900 = _e3899.xy;
                                let _e3902 = (_e3822.xy + (vec2<f32>(f32((_e3864 - (i32(floor((f32(_e3864) / f32(3i)))) * 3i))), f32((_e3864 / 3i))) * _e3900));
                                let _e3912 = global.member_25[3u];
                                let _e3914 = (_e3902 + (vec2<f32>((0.5f + (0.5f * _e3880.x)), (0.5f - (0.5f * _e3880.y))) * _e3900));
                                let _e3916 = global.member_22;
                                let _e3917 = _e3916.xy;
                                let _e3918 = (_e3917 * 0.5f);
                                let _e3919 = (_e3902 + _e3918);
                                let _e3921 = ((_e3902 + _e3900) - _e3918);
                                let _e3926 = vec4<f32>(_e3919.x, _e3919.y, _e3921.x, _e3921.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3930 = global.member_25[2u];
                                        let _e3931 = i32(_e3930);
                                        if (_e3931 > 0i) {
                                            let _e3936 = global.member_10[3u];
                                            let _e3944 = (fract((52.982918f * fract(dot((_e3451 + vec2((5.588238f * _e3936))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12568_ = vec2<f32>(cos(_e3944), sin(_e3944));
                                            phi_12566_ = 0f;
                                            phi_12565_ = 0f;
                                            phi_12564_ = 0i;
                                            loop {
                                                let _e3951 = phi_12568_;
                                                let _e3953 = phi_12566_;
                                                let _e3955 = phi_12565_;
                                                let _e3957 = phi_12564_;
                                                local_62 = _e3955;
                                                local_63 = _e3953;
                                                if (_e3957 < _e3931) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3961 = ((f32(_e3957) + 0.5f) * (1f / f32(_e3931)));
                                                    let _e3965 = (1f - (0.5f * _e3961));
                                                    let _e3970 = clamp((_e3914 + ((_e3951 * sqrt(_e3961)) * (_e3917 * _e3912))), _e3926.xy, _e3926.zw);
                                                    let _e3975 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3970.x, _e3970.y, _e3884).xy, _e3884);
                                                    phi_12568_ = vec2<f32>(((_e3951.x * -0.7373688f) - (_e3951.y * 0.6754903f)), ((_e3951.x * 0.6754903f) + (_e3951.y * -0.7373688f)));
                                                    phi_12566_ = (_e3953 + _e3965);
                                                    phi_12565_ = (_e3955 + (_e3965 * _e3975));
                                                    phi_12564_ = (_e3957 + 1i);
                                                }
                                            }
                                            let _e3990 = local_62;
                                            let _e3992 = local_63;
                                            phi_12567_ = (_e3990 / _e3992);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3997 = global.member_22[2u];
                                                let _e3998 = i32(_e3997);
                                                if (_e3998 <= 0i) {
                                                    let _e4002 = clamp(_e3914, _e3926.xy, _e3926.zw);
                                                    let _e4007 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4002.x, _e4002.y, _e3884).xy, _e3884);
                                                    phi_12563_ = _e4007;
                                                    break;
                                                }
                                                let _e4009 = ((_e3914 / _e3917) + vec2<f32>(0.5f, 0.5f));
                                                let _e4010 = floor(_e4009);
                                                let _e4011 = (_e4009 - _e4010);
                                                let _e4013 = (_e3998 == 1i);
                                                if _e4013 {
                                                    let _e4014 = (_e4011 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e4014);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e4014);
                                                    let _e4020 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e4011) / _e4020) - vec2<f32>(1f, 1f));
                                                    let _e4024 = local[1i];
                                                    local_1[1i] = ((_e4011 / _e4024) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4028 = (_e4011 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4028);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4028);
                                                    let _e4036 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e4011 * 2f)) / _e4036) - vec2<f32>(2f, 2f));
                                                    let _e4041 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e4011) / _e4041);
                                                    let _e4044 = local[2i];
                                                    local_1[2i] = ((_e4011 / _e4044) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4049 = select(3i, 2i, _e4013);
                                                phi_12556_ = 0f;
                                                phi_12553_ = 0i;
                                                loop {
                                                    let _e4051 = phi_12556_;
                                                    let _e4053 = phi_12553_;
                                                    local_64 = _e4051;
                                                    if (_e4053 < _e4049) {
                                                        phi_12562_ = _e4051;
                                                        phi_12559_ = 0i;
                                                        loop {
                                                            let _e4056 = phi_12562_;
                                                            let _e4058 = phi_12559_;
                                                            local_78 = _e4056;
                                                            if (_e4058 < _e4049) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4062 = local_1[_e4058][0u];
                                                                let _e4065 = local_1[_e4053][1u];
                                                                let _e4071 = clamp((_e3917 * ((_e4010 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4062, _e4065))), _e3926.xy, _e3926.zw);
                                                                let _e4074 = local[_e4058][0u];
                                                                let _e4077 = local[_e4053][1u];
                                                                let _e4083 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4071.x, _e4071.y, _e3884).xy, _e3884);
                                                                phi_12562_ = (_e4056 + ((_e4074 * _e4077) * _e4083));
                                                                phi_12559_ = (_e4058 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4513 = local_78;
                                                        phi_12556_ = _e4513;
                                                        phi_12553_ = (_e4053 + 1i);
                                                    }
                                                }
                                                let _e4089 = local_64;
                                                phi_12563_ = (_e4089 * select(0.0069444445f, 0.0625f, _e4013));
                                                break;
                                            }
                                        }
                                        let _e4092 = phi_12563_;
                                        phi_12567_ = _e4092;
                                        break;
                                    }
                                }
                                let _e4094 = phi_12567_;
                                phi_12585_ = _e4094;
                                break;
                            }
                        }
                        let _e4096 = phi_12585_;
                        phi_12665_ = (_e3555 * _e4096);
                    }
                    let _e4099 = phi_12665_;
                    let _e4101 = normalize((_e3534 + _e1260));
                    let _e4103 = clamp(dot(_e1250, _e3534), 0f, 1f);
                    let _e4105 = clamp(dot(_e1250, _e4101), 0f, 1f);
                    let _e4111 = (_e2977 + (_e3014 * pow((1f - clamp(dot(_e1260, _e4101), 0f, 1f)), 5f)));
                    let _e4114 = (((_e4105 * _e4105) * _e3019) + 1f);
                    local_76 = (_e3502 + (((((vec3<f32>(1f, 1f, 1f) - _e4111) * _e2975) + ((_e4111 * ((_e3017 / ((3.1415927f * _e4114) * _e4114)) * (0.5f / max(((_e4103 * _e3029) + (_e3009 * sqrt((((_e4103 * _e4103) * _e3026) + _e3017)))), 0.00001f)))) * 3.1415927f)) * _e4103) * _e4099));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4480 = local_76;
                    phi_12667_ = _e4480;
                    phi_12548_ = (_e3504 + bitcast<u32>(1i));
                }
            }
            let _e4524 = local_79;
            phi_12722_ = _e4524;
        }
        let _e4139 = phi_12722_;
        phi_12719_ = _e4139;
    }
    let _e4141 = phi_12719_;
    let _e4144 = global_9.member_1[1u];
    let _e4148 = global_9.member_5;
    let _e4150 = textureSample(global_32, global_6, _e275);
    let _e4153 = global_29;
    let _e4158 = global_31[2u];
    let _e4162 = -(length(_e1259));
    let _e4165 = global.member_7[3u];
    let _e4171 = global.member_9[3u];
    phi_12768_ = (1f - exp((_e4162 * _e4165)));
    if (_e4171 != 0f) {
        let _e4175 = (_e4171 * (_e1258 - _e1257).y);
        if (abs(_e4175) < 0.0001f) {
            phi_12765_ = (1f - (0.5f * _e4175));
        } else {
            phi_12765_ = ((1f - exp(min(-(_e4175), 60f))) / _e4175);
        }
        let _e4186 = phi_12765_;
        let _e4190 = global.member_6[1u];
        let _e4193 = global.member_6[3u];
        phi_12768_ = (1f - exp(((_e4162 * (_e4165 * exp(min((-(_e4171) * (_e4190 - _e4193)), 30f)))) * _e4186)));
    }
    let _e4204 = phi_12768_;
    let _e4206 = global.member_7;
    let _e4209 = mix((mix(_e4141, _e2045, vec3(_e4144)) + (((_e4148.xyz * _e4150.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4153.yzw)) * _e4158)), _e4206.xyz, vec3(_e4204));
    let _e4212 = global.member_33[3u];
    phi_12769_ = _e4209;
    if (_e4212 > 0.5f) {
        phi_12769_ = (_e4209 / (vec3<f32>(1f, 1f, 1f) + _e4209));
    }
    let _e4217 = phi_12769_;
    global_33 = vec4<f32>(_e4217.x, _e4217.y, _e4217.z, (((_e443 * _e446) * _e433.w) * _e454));
    let _e4222 = global_35;
    let _e4223 = global_36;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4223.w <= 0f) {
                phi_12770_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12770_ = (((_e4223.xy / vec2(_e4223.w)) - (_e4222.xy / vec2(_e4222.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4237 = phi_12770_;
    global_34 = _e4237;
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
