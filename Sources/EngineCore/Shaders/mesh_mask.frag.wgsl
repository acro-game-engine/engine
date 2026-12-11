// Generated from mesh_mask.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: a994c70b1e2c0e6a
// glsl-fnv1a64: 627f5b11fb0fb02b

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
var<private> global_27: bool;
var<private> global_28: vec4<f32>;
@group(2) @binding(10) 
var global_29: texture_2d<f32>;
@group(2) @binding(13) 
var global_30: texture_2d<f32>;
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
    var phi_11254_: vec2<f32>;
    var phi_11255_: vec2<f32>;
    var phi_11256_: vec2<f32>;
    var phi_11257_: vec2<f32>;
    var phi_11258_: vec2<f32>;
    var phi_11259_: vec2<f32>;
    var phi_11260_: vec2<f32>;
    var phi_11261_: vec2<f32>;
    var phi_11262_: vec2<f32>;
    var phi_11263_: vec4<f32>;
    var phi_11264_: vec4<f32>;
    var phi_11265_: vec4<f32>;
    var phi_11436_: vec4<f32>;
    var phi_11414_: vec2<f32>;
    var phi_11387_: vec4<f32>;
    var phi_11367_: vec2<f32>;
    var phi_11342_: vec4<f32>;
    var phi_11323_: vec2<f32>;
    var phi_11304_: vec3<f32>;
    var phi_11284_: vec3<f32>;
    var phi_11266_: vec4<f32>;
    var phi_11269_: vec3<f32>;
    var phi_11267_: f32;
    var local_22: vec3<f32>;
    var phi_12304_: vec2<f32>;
    var phi_12230_: f32;
    var phi_11641_: vec3<f32>;
    var phi_11272_: vec3<f32>;
    var phi_11299_: vec3<f32>;
    var phi_12113_: vec4<f32>;
    var phi_11281_: vec3<f32>;
    var phi_11273_: vec3<f32>;
    var phi_11354_: vec2<f32>;
    var phi_11355_: vec3<f32>;
    var phi_11405_: vec3<f32>;
    var phi_11398_: vec2<f32>;
    var phi_11399_: vec3<f32>;
    var phi_11454_: vec3<f32>;
    var phi_11447_: vec2<f32>;
    var phi_11448_: vec3<f32>;
    var phi_11455_: vec3<f32>;
    var phi_11275_: vec2<f32>;
    var phi_11276_: vec3<f32>;
    var phi_11461_: vec3<f32>;
    var phi_11460_: vec3<f32>;
    var phi_11459_: vec3<f32>;
    var phi_11456_: f32;
    var phi_3485_: bool;
    var phi_11571_: vec3<f32>;
    var phi_11462_: i32;
    var phi_5986_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11464_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6176_: bool;
    var phi_6183_: bool;
    var phi_6190_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11481_: vec2<f32>;
    var phi_11479_: f32;
    var phi_11478_: f32;
    var phi_11477_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11469_: f32;
    var phi_11466_: i32;
    var phi_11475_: f32;
    var phi_11472_: i32;
    var local_33: f32;
    var phi_11476_: f32;
    var phi_11480_: f32;
    var phi_11482_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11493_: f32;
    var phi_6662_: bool;
    var phi_6669_: bool;
    var phi_6676_: bool;
    var local_38: f32;
    var phi_11511_: vec2<f32>;
    var phi_11509_: f32;
    var phi_11508_: f32;
    var phi_11507_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11499_: f32;
    var phi_11496_: i32;
    var phi_11505_: f32;
    var phi_11502_: i32;
    var local_41: f32;
    var phi_11506_: f32;
    var phi_11510_: f32;
    var phi_11512_: f32;
    var phi_11538_: f32;
    var phi_11535_: vec3<f32>;
    var phi_11537_: f32;
    var phi_11534_: vec3<f32>;
    var phi_11540_: vec3<f32>;
    var phi_11539_: f32;
    var local_42: f32;
    var local_43: f32;
    var phi_11600_: f32;
    var phi_11599_: f32;
    var phi_11598_: f32;
    var phi_11597_: i32;
    var phi_11607_: f32;
    var phi_11615_: f32;
    var phi_11611_: f32;
    var phi_11606_: f32;
    var phi_11602_: i32;
    var phi_13037_: f32;
    var phi_7165_: bool;
    var phi_7173_: bool;
    var local_44: f32;
    var phi_13041_: f32;
    var phi_13049_: f32;
    var phi_13048_: f32;
    var phi_13046_: f32;
    var phi_13038_: f32;
    var local_45: f32;
    var local_46: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_11601_: f32;
    var phi_11620_: f32;
    var phi_12424_: f32;
    var phi_12423_: f32;
    var phi_12371_: vec3<f32>;
    var phi_11953_: vec4<f32>;
    var phi_12057_: vec4<f32>;
    var phi_12058_: vec4<f32>;
    var phi_12059_: vec4<f32>;
    var phi_12060_: f32;
    var phi_12085_: vec4<f32>;
    var phi_12097_: vec4<f32>;
    var phi_12098_: vec4<f32>;
    var phi_12099_: vec4<f32>;
    var phi_12167_: f32;
    var phi_12526_: f32;
    var phi_12705_: vec3<f32>;
    var phi_12704_: i32;
    var local_49: vec3<f32>;
    var phi_12706_: vec3<f32>;
    var phi_12716_: vec3<f32>;
    var phi_12713_: u32;
    var phi_7777_: bool;
    var phi_7784_: bool;
    var phi_7791_: bool;
    var phi_7798_: bool;
    var phi_12925_: vec2<f32>;
    var phi_12923_: f32;
    var phi_12922_: f32;
    var phi_12921_: i32;
    var local_50: f32;
    var local_51: f32;
    var phi_12913_: f32;
    var phi_12910_: i32;
    var phi_12919_: f32;
    var phi_12916_: i32;
    var local_52: f32;
    var phi_12920_: f32;
    var phi_12924_: f32;
    var phi_7870_: bool;
    var phi_12893_: i32;
    var phi_12892_: i32;
    var phi_12890_: f32;
    var phi_12909_: vec2<f32>;
    var phi_12907_: f32;
    var phi_12906_: f32;
    var phi_12905_: i32;
    var local_53: f32;
    var local_54: f32;
    var phi_12897_: f32;
    var phi_12894_: i32;
    var phi_12903_: f32;
    var phi_12900_: i32;
    var local_55: f32;
    var phi_12904_: f32;
    var phi_12908_: f32;
    var phi_12926_: f32;
    var phi_12992_: vec3<f32>;
    var phi_12715_: vec3<f32>;
    var phi_12197_: vec4<f32>;
    var phi_12211_: vec4<f32>;
    var phi_12212_: vec4<f32>;
    var phi_12213_: vec4<f32>;
    var phi_12380_: f32;
    var phi_12362_: f32;
    var phi_12408_: vec3<f32>;
    var phi_12407_: vec3<f32>;
    var phi_12412_: f32;
    var phi_12411_: f32;
    var phi_12540_: vec3<f32>;
    var phi_12444_: vec3<f32>;
    var phi_12443_: i32;
    var local_56: vec3<f32>;
    var phi_12447_: i32;
    var phi_12448_: i32;
    var phi_12454_: i32;
    var phi_12455_: i32;
    var phi_12498_: vec3<f32>;
    var phi_12486_: vec2<f32>;
    var phi_12462_: vec3<f32>;
    var phi_4011_: bool;
    var phi_12482_: f32;
    var phi_12481_: vec3<f32>;
    var phi_12480_: i32;
    var local_57: vec3<f32>;
    var local_58: f32;
    var phi_12483_: vec3<f32>;
    var phi_12507_: vec3<f32>;
    var phi_12662_: vec3<f32>;
    var phi_12543_: u32;
    var phi_9826_: bool;
    var phi_9833_: bool;
    var phi_9840_: bool;
    var phi_9847_: bool;
    var phi_12579_: vec2<f32>;
    var phi_12577_: f32;
    var phi_12576_: f32;
    var phi_12575_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_12567_: f32;
    var phi_12564_: i32;
    var phi_12573_: f32;
    var phi_12570_: i32;
    var local_61: f32;
    var phi_12574_: f32;
    var phi_12578_: f32;
    var phi_9919_: bool;
    var phi_12547_: i32;
    var phi_12546_: i32;
    var phi_12544_: f32;
    var phi_12563_: vec2<f32>;
    var phi_12561_: f32;
    var phi_12560_: f32;
    var phi_12559_: i32;
    var local_62: f32;
    var local_63: f32;
    var phi_12551_: f32;
    var phi_12548_: i32;
    var phi_12557_: f32;
    var phi_12554_: i32;
    var local_64: f32;
    var phi_12558_: f32;
    var phi_12562_: f32;
    var phi_12580_: f32;
    var phi_12660_: vec3<f32>;
    var phi_12717_: vec3<f32>;
    var phi_12714_: vec3<f32>;
    var phi_12760_: f32;
    var phi_12763_: f32;
    var phi_12764_: vec3<f32>;
    var phi_12889_: vec2<f32>;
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

    let _e257 = global_9.member_2;
    let _e259 = global_24;
    let _e263 = global_9.member_2[2u];
    let _e266 = global_9.member_3;
    let _e271 = global_9.member_3[2u];
    let _e273 = vec2<f32>((dot(_e257.xy, _e259) + _e263), (dot(_e266.xy, _e259) + _e271));
    let _e276 = global_9.member_7[0u];
    let _e277 = (_e276 > 0f);
    if _e277 {
        let _e280 = global_9.member_7[1u];
        let _e281 = global_13;
        let _e282 = global_14;
        let _e283 = global_15;
        let _e286 = global_10;
        let _e289 = normalize((transpose(mat3x3<f32>(_e281, _e282, _e283)) * normalize(_e286)));
        let _e292 = max((abs(_e289) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e293 = (_e292 * _e292);
        let _e301 = (_e293 / vec3(max(((_e293.x + _e293.y) + _e293.z), 0.00000001f)));
        let _e302 = global_12;
        let _e303 = (_e302 * _e276);
        let _e304 = dpdx(_e302);
        let _e305 = (_e304 * _e276);
        let _e306 = dpdy(_e302);
        let _e307 = (_e306 * _e276);
        let _e309 = global_9.member_7;
        let _e310 = _e309.zw;
        let _e313 = ((_e280 > 0.5f) && (_e280 < 1.5f));
        if _e313 {
            phi_11254_ = _e303.yz;
        } else {
            phi_11254_ = vec2<f32>(_e303.z, -(_e303.y));
        }
        let _e320 = phi_11254_;
        let _e321 = (_e320 + _e310);
        let _e322 = (_e280 > 1.5f);
        if _e322 {
            phi_11255_ = _e303.zx;
        } else {
            phi_11255_ = _e303.xz;
        }
        let _e326 = phi_11255_;
        let _e327 = (_e326 + _e310);
        if _e313 {
            phi_11256_ = _e303.yx;
        } else {
            phi_11256_ = vec2<f32>(_e303.x, -(_e303.y));
        }
        let _e334 = phi_11256_;
        let _e335 = (_e334 + _e310);
        if _e313 {
            phi_11257_ = _e305.yz;
        } else {
            phi_11257_ = vec2<f32>(_e305.z, -(_e305.y));
        }
        let _e342 = phi_11257_;
        if _e313 {
            phi_11258_ = _e307.yz;
        } else {
            phi_11258_ = vec2<f32>(_e307.z, -(_e307.y));
        }
        let _e349 = phi_11258_;
        let _e354 = vec4<f32>(_e342.x, _e342.y, _e349.x, _e349.y);
        if _e322 {
            phi_11259_ = _e305.zx;
        } else {
            phi_11259_ = _e305.xz;
        }
        let _e358 = phi_11259_;
        if _e322 {
            phi_11260_ = _e307.zx;
        } else {
            phi_11260_ = _e307.xz;
        }
        let _e362 = phi_11260_;
        let _e367 = vec4<f32>(_e358.x, _e358.y, _e362.x, _e362.y);
        if _e313 {
            phi_11261_ = _e305.yx;
        } else {
            phi_11261_ = vec2<f32>(_e305.x, -(_e305.y));
        }
        let _e374 = phi_11261_;
        if _e313 {
            phi_11262_ = _e307.yx;
        } else {
            phi_11262_ = vec2<f32>(_e307.x, -(_e307.y));
        }
        let _e381 = phi_11262_;
        let _e386 = vec4<f32>(_e374.x, _e374.y, _e381.x, _e381.y);
        phi_11263_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e301.x > 0f) {
            let _e391 = textureSampleGrad(global_25, global_6, _e321, _e354.xy, _e354.zw);
            phi_11263_ = (_e391 * _e301.x);
        }
        let _e394 = phi_11263_;
        phi_11264_ = _e394;
        if (_e301.y > 0f) {
            let _e399 = textureSampleGrad(global_25, global_6, _e327, _e367.xy, _e367.zw);
            phi_11264_ = (_e394 + (_e399 * _e301.y));
        }
        let _e403 = phi_11264_;
        phi_11265_ = _e403;
        if (_e301.z > 0f) {
            let _e408 = textureSampleGrad(global_25, global_6, _e335, _e386.xy, _e386.zw);
            phi_11265_ = (_e403 + (_e408 * _e301.z));
        }
        let _e412 = phi_11265_;
        phi_11436_ = _e386;
        phi_11414_ = _e335;
        phi_11387_ = _e367;
        phi_11367_ = _e327;
        phi_11342_ = _e354;
        phi_11323_ = _e321;
        phi_11304_ = _e301;
        phi_11284_ = _e289;
        phi_11266_ = _e412;
    } else {
        let _e413 = textureSample(global_25, global_6, _e273);
        phi_11436_ = vec4<f32>();
        phi_11414_ = vec2<f32>();
        phi_11387_ = vec4<f32>();
        phi_11367_ = vec2<f32>();
        phi_11342_ = vec4<f32>();
        phi_11323_ = vec2<f32>();
        phi_11304_ = vec3<f32>();
        phi_11284_ = vec3<f32>();
        phi_11266_ = _e413;
    }
    let _e415 = phi_11436_;
    let _e417 = phi_11414_;
    let _e419 = phi_11387_;
    let _e421 = phi_11367_;
    let _e423 = phi_11342_;
    let _e425 = phi_11323_;
    let _e427 = phi_11304_;
    let _e429 = phi_11284_;
    let _e431 = phi_11266_;
    let _e432 = global_26;
    let _e433 = _e432.xyz;
    let _e435 = global_9.member;
    let _e438 = _e431.xyz;
    let _e439 = ((_e433 * _e435.xyz) * _e438);
    let _e442 = global_9.member[3u];
    let _e447 = global_9.member_6[0u];
    if ((_e442 * _e431.w) < _e447) {
        discard;
    }
    let _e450 = global_26[3u];
    let _e453 = global_9.member_1[0u];
    phi_11269_ = _e439;
    if (_e453 > 0.5f) {
        let _e455 = global_18;
        let _e458 = floor((_e455.xz * vec2<f32>(0.5f, 0.5f)));
        let _e462 = abs((_e458.x + _e458.y));
        phi_11269_ = (_e439 * select(0.75f, 1f, ((_e462 - (floor((_e462 / 2f)) * 2f)) < 0.5f)));
    }
    let _e471 = phi_11269_;
    let _e474 = global_9.member_3[3u];
    phi_12304_ = vec2<f32>(0f, 0f);
    phi_12230_ = 0f;
    phi_11641_ = _e471;
    if (_e474 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e479 = global_9.member_2[3u];
                let _e481 = vec4<f32>(_e479, _e474, 0f, 0f).xyy;
                let _e483 = floor((_e481 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e485 = (_e481 - (_e483 * 65536f));
                let _e487 = floor((_e485 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e489 = (_e485 - (_e487 * 256f));
                let _e501 = (_e483.y - 128f);
                let _e508 = (floor((_e501 * 0.03125f)) * 0.33333334f);
                let _e512 = global_10;
                let _e513 = normalize(_e512);
                let _e514 = global_11;
                let _e515 = _e514.xyz;
                let _e516 = dot(_e513, _e515);
                let _e522 = ((_e516 / max(length((_e515 - (_e513 * _e516))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e489.x, _e487.x, _e483.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_65 = (vec2<f32>(_e489.y, _e487.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e522) < -2f) {
                    phi_11267_ = 0f;
                    break;
                }
                let _e525 = global_12;
                let _e526 = (_e525 * (4f * exp2(((_e501 - (floor((_e501 / 32f)) * 32f)) * 0.33333334f))));
                let _e527 = floor(_e526);
                let _e528 = (_e526 - _e527);
                let _e532 = ((_e528 * _e528) * (vec3<f32>(3f, 3f, 3f) - (_e528 * 2f)));
                let _e534 = bitcast<vec3<u32>>(vec3<i32>(_e527));
                let _e543 = ((((_e534.x * 1597334677u) ^ (_e534.y * 3812015801u)) ^ (_e534.z * 2798796415u)) * 1597334677u);
                let _e552 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(1f, 0f, 0f))));
                let _e561 = ((((_e552.x * 1597334677u) ^ (_e552.y * 3812015801u)) ^ (_e552.z * 2798796415u)) * 1597334677u);
                let _e572 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(0f, 1f, 0f))));
                let _e581 = ((((_e572.x * 1597334677u) ^ (_e572.y * 3812015801u)) ^ (_e572.z * 2798796415u)) * 1597334677u);
                let _e590 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(1f, 1f, 0f))));
                let _e599 = ((((_e590.x * 1597334677u) ^ (_e590.y * 3812015801u)) ^ (_e590.z * 2798796415u)) * 1597334677u);
                let _e611 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(0f, 0f, 1f))));
                let _e620 = ((((_e611.x * 1597334677u) ^ (_e611.y * 3812015801u)) ^ (_e611.z * 2798796415u)) * 1597334677u);
                let _e629 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(1f, 0f, 1f))));
                let _e638 = ((((_e629.x * 1597334677u) ^ (_e629.y * 3812015801u)) ^ (_e629.z * 2798796415u)) * 1597334677u);
                let _e648 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(0f, 1f, 1f))));
                let _e657 = ((((_e648.x * 1597334677u) ^ (_e648.y * 3812015801u)) ^ (_e648.z * 2798796415u)) * 1597334677u);
                let _e666 = bitcast<vec3<u32>>(vec3<i32>((_e527 + vec3<f32>(1f, 1f, 1f))));
                let _e675 = ((((_e666.x * 1597334677u) ^ (_e666.y * 3812015801u)) ^ (_e666.z * 2798796415u)) * 1597334677u);
                let _e688 = ((_e526 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e689 = floor(_e688);
                let _e690 = (_e688 - _e689);
                let _e694 = ((_e690 * _e690) * (vec3<f32>(3f, 3f, 3f) - (_e690 * 2f)));
                let _e696 = bitcast<vec3<u32>>(vec3<i32>(_e689));
                let _e705 = ((((_e696.x * 1597334677u) ^ (_e696.y * 3812015801u)) ^ (_e696.z * 2798796415u)) * 1597334677u);
                let _e714 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(1f, 0f, 0f))));
                let _e723 = ((((_e714.x * 1597334677u) ^ (_e714.y * 3812015801u)) ^ (_e714.z * 2798796415u)) * 1597334677u);
                let _e734 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(0f, 1f, 0f))));
                let _e743 = ((((_e734.x * 1597334677u) ^ (_e734.y * 3812015801u)) ^ (_e734.z * 2798796415u)) * 1597334677u);
                let _e752 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(1f, 1f, 0f))));
                let _e761 = ((((_e752.x * 1597334677u) ^ (_e752.y * 3812015801u)) ^ (_e752.z * 2798796415u)) * 1597334677u);
                let _e773 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(0f, 0f, 1f))));
                let _e782 = ((((_e773.x * 1597334677u) ^ (_e773.y * 3812015801u)) ^ (_e773.z * 2798796415u)) * 1597334677u);
                let _e791 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(1f, 0f, 1f))));
                let _e800 = ((((_e791.x * 1597334677u) ^ (_e791.y * 3812015801u)) ^ (_e791.z * 2798796415u)) * 1597334677u);
                let _e810 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(0f, 1f, 1f))));
                let _e819 = ((((_e810.x * 1597334677u) ^ (_e810.y * 3812015801u)) ^ (_e810.z * 2798796415u)) * 1597334677u);
                let _e828 = bitcast<vec3<u32>>(vec3<i32>((_e689 + vec3<f32>(1f, 1f, 1f))));
                let _e837 = ((((_e828.x * 1597334677u) ^ (_e828.y * 3812015801u)) ^ (_e828.z * 2798796415u)) * 1597334677u);
                let _e850 = mix(0.45f, 0.05f, _e508);
                phi_11267_ = smoothstep(-(_e850), _e850, ((_e522 + -24.45f) + ((((mix(mix(mix((f32(((_e543 ^ (_e543 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e561 ^ (_e561 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e532.x), mix((f32(((_e581 ^ (_e581 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e599 ^ (_e599 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e532.x), _e532.y), mix(mix((f32(((_e620 ^ (_e620 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e638 ^ (_e638 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e532.x), mix((f32(((_e657 ^ (_e657 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e675 ^ (_e675 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e532.x), _e532.y), _e532.z) * 0.65f) + (mix(mix(mix((f32(((_e705 ^ (_e705 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e723 ^ (_e723 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e694.x), mix((f32(((_e743 ^ (_e743 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e761 ^ (_e761 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e694.x), _e694.y), mix(mix((f32(((_e782 ^ (_e782 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e800 ^ (_e800 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e694.x), mix((f32(((_e819 ^ (_e819 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e837 ^ (_e837 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e694.x), _e694.y), _e694.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e508))));
                break;
            }
        }
        let _e859 = phi_11267_;
        let _e861 = local_22;
        let _e4250 = local_65;
        phi_12304_ = _e4250;
        phi_12230_ = _e859;
        phi_11641_ = mix(_e471, ((_e433 * _e861) * mix(vec3<f32>(1f, 1f, 1f), (_e438 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e859));
    }
    let _e869 = phi_12304_;
    let _e871 = phi_12230_;
    let _e873 = phi_11641_;
    let _e874 = global_10;
    let _e875 = normalize(_e874);
    let _e878 = global_9.member_6[3u];
    let _e879 = (_e878 < -0.5f);
    phi_12113_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_11281_ = _e429;
    phi_11273_ = _e875;
    if _e879 {
        let _e880 = textureSample(global_23, global_6, _e259);
        let _e881 = global_11;
        let _e882 = _e881.xyz;
        let _e885 = (_e882 - (_e875 * dot(_e875, _e882)));
        phi_11272_ = _e875;
        if (dot(_e885, _e885) > 0.000000000001f) {
            let _e888 = normalize(_e885);
            let _e891 = global_11[3u];
            phi_11272_ = normalize((((_e888 * ((_e880.x * 2f) - 1f)) + ((cross(_e875, _e888) * select(1f, -1f, (_e891 < 0f))) * ((_e880.y * 2f) - 1f))) + (_e875 * ((_e880.z * 2f) - 1f))));
        }
        let _e911 = phi_11272_;
        phi_11299_ = _e429;
        if _e277 {
            let _e912 = global_13;
            let _e913 = global_14;
            let _e914 = global_15;
            phi_11299_ = normalize((transpose(mat3x3<f32>(_e912, _e913, _e914)) * _e911));
        }
        let _e920 = phi_11299_;
        phi_12113_ = _e880;
        phi_11281_ = _e920;
        phi_11273_ = _e911;
    }
    let _e922 = phi_12113_;
    let _e924 = phi_11281_;
    let _e926 = phi_11273_;
    let _e929 = global_9.member_6[1u];
    let _e930 = (_e929 > 0.5f);
    if (_e930 && _e277) {
        let _e934 = global_9.member_7[1u];
        let _e937 = ((_e934 > 0.5f) && (_e934 < 1.5f));
        let _e939 = sign((_e924 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_11405_ = vec3<f32>(0f, 0f, 0f);
        if (_e427.x > 0f) {
            let _e942 = vec3(_e937);
            let _e943 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e942);
            let _e944 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e942);
            let _e946 = vec3<f32>(_e939.x, 0f, 0f);
            let _e949 = textureSampleGrad(global_16, global_6, _e425, _e423.xy, _e423.zw);
            let _e952 = global_9.member_6[2u];
            if (_e952 > 0.5f) {
                if (_e952 > 1.5f) {
                    phi_11354_ = _e949.xw;
                } else {
                    phi_11354_ = _e949.xy;
                }
                let _e958 = phi_11354_;
                let _e960 = ((_e958 * 2f) - vec2<f32>(1f, 1f));
                phi_11355_ = vec3<f32>(_e960.x, _e960.y, sqrt(clamp((1f - dot(_e960, _e960)), 0f, 1f)));
            } else {
                phi_11355_ = ((_e949.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e972 = phi_11355_;
            let _e975 = global_9.member_4[2u];
            let _e977 = (_e972.xy * _e975);
            let _e982 = vec3<f32>(_e977.x, _e972.y, _e972.z);
            let _e992 = (vec3<f32>(dot(_e924, _e943), dot(_e924, _e944), dot(_e924, _e946)) + vec3<f32>(0f, 0f, 1f));
            let _e993 = (vec3<f32>(_e982.x, _e977.y, _e982.z) * vec3<f32>(-1f, -1f, 1f));
            let _e999 = (((_e992 * dot(_e992, _e993)) / vec3(_e992.z)) - _e993);
            phi_11405_ = ((((_e943 * _e999.x) + (_e944 * _e999.y)) + (_e946 * _e999.z)) * _e427.x);
        }
        let _e1010 = phi_11405_;
        phi_11454_ = _e1010;
        if (_e427.y > 0f) {
            let _e1014 = vec3((_e934 > 1.5f));
            let _e1015 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1014);
            let _e1016 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1014);
            let _e1018 = vec3<f32>(0f, _e939.y, 0f);
            let _e1021 = textureSampleGrad(global_16, global_6, _e421, _e419.xy, _e419.zw);
            let _e1024 = global_9.member_6[2u];
            if (_e1024 > 0.5f) {
                if (_e1024 > 1.5f) {
                    phi_11398_ = _e1021.xw;
                } else {
                    phi_11398_ = _e1021.xy;
                }
                let _e1030 = phi_11398_;
                let _e1032 = ((_e1030 * 2f) - vec2<f32>(1f, 1f));
                phi_11399_ = vec3<f32>(_e1032.x, _e1032.y, sqrt(clamp((1f - dot(_e1032, _e1032)), 0f, 1f)));
            } else {
                phi_11399_ = ((_e1021.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1044 = phi_11399_;
            let _e1047 = global_9.member_4[2u];
            let _e1049 = (_e1044.xy * _e1047);
            let _e1054 = vec3<f32>(_e1049.x, _e1044.y, _e1044.z);
            let _e1064 = (vec3<f32>(dot(_e924, _e1015), dot(_e924, _e1016), dot(_e924, _e1018)) + vec3<f32>(0f, 0f, 1f));
            let _e1065 = (vec3<f32>(_e1054.x, _e1049.y, _e1054.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1071 = (((_e1064 * dot(_e1064, _e1065)) / vec3(_e1064.z)) - _e1065);
            phi_11454_ = (_e1010 + ((((_e1015 * _e1071.x) + (_e1016 * _e1071.y)) + (_e1018 * _e1071.z)) * _e427.y));
        }
        let _e1083 = phi_11454_;
        phi_11455_ = _e1083;
        if (_e427.z > 0f) {
            let _e1086 = vec3(_e937);
            let _e1087 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1086);
            let _e1088 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1086);
            let _e1090 = vec3<f32>(0f, 0f, _e939.z);
            let _e1093 = textureSampleGrad(global_16, global_6, _e417, _e415.xy, _e415.zw);
            let _e1096 = global_9.member_6[2u];
            if (_e1096 > 0.5f) {
                if (_e1096 > 1.5f) {
                    phi_11447_ = _e1093.xw;
                } else {
                    phi_11447_ = _e1093.xy;
                }
                let _e1102 = phi_11447_;
                let _e1104 = ((_e1102 * 2f) - vec2<f32>(1f, 1f));
                phi_11448_ = vec3<f32>(_e1104.x, _e1104.y, sqrt(clamp((1f - dot(_e1104, _e1104)), 0f, 1f)));
            } else {
                phi_11448_ = ((_e1093.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1116 = phi_11448_;
            let _e1119 = global_9.member_4[2u];
            let _e1121 = (_e1116.xy * _e1119);
            let _e1126 = vec3<f32>(_e1121.x, _e1116.y, _e1116.z);
            let _e1136 = (vec3<f32>(dot(_e924, _e1087), dot(_e924, _e1088), dot(_e924, _e1090)) + vec3<f32>(0f, 0f, 1f));
            let _e1137 = (vec3<f32>(_e1126.x, _e1121.y, _e1126.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1143 = (((_e1136 * dot(_e1136, _e1137)) / vec3(_e1136.z)) - _e1137);
            phi_11455_ = (_e1083 + ((((_e1087 * _e1143.x) + (_e1088 * _e1143.y)) + (_e1090 * _e1143.z)) * _e427.z));
        }
        let _e1155 = phi_11455_;
        let _e1156 = global_13;
        let _e1157 = global_14;
        let _e1158 = global_15;
        let _e1161 = cross(_e1156, _e1157);
        phi_11459_ = normalize(((mat3x3<f32>(cross(_e1157, _e1158), cross(_e1158, _e1156), _e1161) * _e1155) * select(1f, -1f, (dot(_e1161, _e1158) < 0f))));
    } else {
        phi_11460_ = _e926;
        if _e930 {
            let _e1169 = global_11;
            let _e1170 = _e1169.xyz;
            let _e1173 = (_e1170 - (_e926 * dot(_e926, _e1170)));
            phi_11461_ = _e926;
            if (dot(_e1173, _e1173) > 0.000000000001f) {
                let _e1176 = normalize(_e1173);
                let _e1179 = global_11[3u];
                let _e1183 = textureSample(global_16, global_6, _e273);
                let _e1186 = global_9.member_6[2u];
                if (_e1186 > 0.5f) {
                    if (_e1186 > 1.5f) {
                        phi_11275_ = _e1183.xw;
                    } else {
                        phi_11275_ = _e1183.xy;
                    }
                    let _e1192 = phi_11275_;
                    let _e1194 = ((_e1192 * 2f) - vec2<f32>(1f, 1f));
                    phi_11276_ = vec3<f32>(_e1194.x, _e1194.y, sqrt(clamp((1f - dot(_e1194, _e1194)), 0f, 1f)));
                } else {
                    phi_11276_ = ((_e1183.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1206 = phi_11276_;
                let _e1209 = global_9.member_4[2u];
                let _e1211 = (_e1206.xy * _e1209);
                phi_11461_ = normalize((((_e1176 * _e1211.x) + ((cross(_e926, _e1176) * select(1f, -1f, (_e1179 < 0f))) * _e1211.y)) + (_e926 * _e1206.z)));
            }
            let _e1222 = phi_11461_;
            phi_11460_ = _e1222;
        }
        let _e1224 = phi_11460_;
        phi_11459_ = _e1224;
    }
    let _e1226 = phi_11459_;
    let _e1229 = global_9.member_5[3u];
    let _e1230 = (_e1229 > 0.5f);
    if _e1230 {
        let _e1233 = global_9.member_1[2u];
        phi_11456_ = clamp(_e1233, 0f, 1f);
    } else {
        phi_11456_ = 0f;
    }
    let _e1236 = phi_11456_;
    phi_3485_ = _e1230;
    if _e1230 {
        let _e1237 = global_27;
        phi_3485_ = !(_e1237);
    }
    let _e1240 = phi_3485_;
    phi_11571_ = _e1226;
    if (_e1240 && (_e1236 <= 0f)) {
        phi_11571_ = -(_e1226);
    }
    let _e1245 = phi_11571_;
    let _e1247 = global.member_4;
    let _e1249 = normalize(_e1247.xyz);
    let _e1251 = global.member_6;
    let _e1252 = _e1251.xyz;
    let _e1253 = global_18;
    let _e1254 = (_e1252 - _e1253);
    let _e1255 = normalize(_e1254);
    let _e1257 = normalize((_e1249 + _e1255));
    let _e1258 = global_27;
    let _e1260 = (_e875 * select(-1f, 1f, _e1258));
    let _e1262 = global_28[0u];
    let _e1263 = (_e1262 > 0.5f);
    let _e1266 = global.member_5[3u];
    phi_12423_ = 1f;
    phi_12371_ = _e873;
    if ((_e1266 > 0.5f) && _e1263) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1272 = global.member_21[0u];
                let _e1273 = i32(_e1272);
                let _e1275 = global.member_20;
                let _e1280 = global.member_20[3u];
                let _e1281 = (dot(_e1275.xyz, _e1253) + _e1280);
                phi_11462_ = 0i;
                local_42 = _e1281;
                local_43 = _e1281;
                local_44 = _e1281;
                loop {
                    let _e1283 = phi_11462_;
                    local_23 = _e1283;
                    local_24 = _e1283;
                    local_25 = _e1283;
                    local_26 = _e1283;
                    local_27 = _e1283;
                    local_28 = _e1283;
                    local_29 = _e1283;
                    local_34 = _e1283;
                    local_35 = _e1283;
                    local_36 = _e1283;
                    let _e1285 = (_e1283 < (_e1273 - 1i));
                    phi_5986_ = _e1285;
                    if _e1285 {
                        let _e1288 = global.member_16[_e1283];
                        phi_5986_ = (_e1281 > _e1288);
                    }
                    let _e1291 = phi_5986_;
                    if _e1291 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11462_ = (_e1283 + 1i);
                    }
                }
                let _e1295 = local_23;
                let _e1297 = global.member_16[_e1295];
                if (_e1281 > _e1297) {
                    phi_11540_ = vec3<f32>(1f, 1f, 1f);
                    phi_11539_ = 1f;
                    break;
                }
                let _e1299 = dot(_e1260, _e1249);
                let _e1303 = sqrt(max((1f - (_e1299 * _e1299)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1307 = global.member_25[2u];
                        let _e1308 = (_e1307 <= 0f);
                        local_30 = _e1307;
                        local_37 = _e1308;
                        local_38 = _e1307;
                        if _e1308 {
                            let _e1311 = global.member_22[2u];
                            phi_11464_ = _e1311;
                            break;
                        }
                        let _e1314 = global.member_14[0i];
                        let _e1317 = local_24;
                        let _e1319 = global.member_14[_e1317];
                        let _e1339 = global.member_25[3u];
                        phi_11464_ = max((_e1339 * (length(vec3<f32>(_e1319[0].x, _e1319[1].x, _e1319[2].x)) / length(vec3<f32>(_e1314[0].x, _e1314[1].x, _e1314[2].x)))), min(_e1339, 1f));
                        break;
                    }
                }
                let _e1344 = phi_11464_;
                let _e1347 = local_25;
                let _e1349 = global.member_18[_e1347];
                let _e1354 = (_e1253 + (_e1260 * (_e1349 * (1f + (_e1344 * _e1303)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1358 = local_26;
                        let _e1360 = global.member_14[_e1358];
                        let _e1365 = (_e1360 * vec4<f32>(_e1354.x, _e1354.y, _e1354.z, 1f));
                        let _e1367 = (_e1365.x < 0f);
                        phi_6176_ = _e1367;
                        if !(_e1367) {
                            phi_6176_ = (_e1365.x > 1f);
                        }
                        let _e1371 = phi_6176_;
                        phi_6183_ = _e1371;
                        if !(_e1371) {
                            phi_6183_ = (_e1365.y < 0f);
                        }
                        let _e1376 = phi_6183_;
                        phi_6190_ = _e1376;
                        if !(_e1376) {
                            phi_6190_ = (_e1365.y > 1f);
                        }
                        let _e1381 = phi_6190_;
                        if _e1381 {
                            phi_11482_ = 1f;
                            break;
                        }
                        let _e1383 = local_27;
                        let _e1387 = local_28;
                        let _e1393 = global.member_23;
                        let _e1394 = _e1393.xy;
                        let _e1395 = (vec2<f32>(f32((_e1383 & 1i)), f32((_e1387 >> bitcast<u32>(1i)))) * _e1394);
                        let _e1400 = local_29;
                        let _e1402 = global.member_19[_e1400];
                        let _e1403 = (min(_e1365.z, 1f) - _e1402);
                        let _e1406 = (_e1395 + (_e1365.xy * _e1394));
                        let _e1408 = global.member_22;
                        let _e1409 = _e1408.xy;
                        let _e1410 = (_e1409 * 0.5f);
                        let _e1411 = (_e1395 + _e1410);
                        let _e1413 = ((_e1395 + _e1394) - _e1410);
                        let _e1418 = vec4<f32>(_e1411.x, _e1411.y, _e1413.x, _e1413.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1421 = local_30;
                                let _e1422 = i32(_e1421);
                                if (_e1422 > 0i) {
                                    let _e1425 = global_3;
                                    let _e1429 = global.member_10[3u];
                                    let _e1437 = (fract((52.982918f * fract(dot((_e1425.xy + vec2((5.588238f * _e1429))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11481_ = vec2<f32>(cos(_e1437), sin(_e1437));
                                    phi_11479_ = 0f;
                                    phi_11478_ = 0f;
                                    phi_11477_ = 0i;
                                    loop {
                                        let _e1444 = phi_11481_;
                                        let _e1446 = phi_11479_;
                                        let _e1448 = phi_11478_;
                                        let _e1450 = phi_11477_;
                                        local_31 = _e1448;
                                        local_32 = _e1446;
                                        if (_e1450 < _e1422) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1454 = ((f32(_e1450) + 0.5f) * (1f / f32(_e1422)));
                                            let _e1458 = (1f - (0.5f * _e1454));
                                            let _e1463 = clamp((_e1406 + ((_e1444 * sqrt(_e1454)) * (_e1409 * _e1344))), _e1418.xy, _e1418.zw);
                                            let _e1468 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1463.x, _e1463.y, _e1403).xy, _e1403);
                                            phi_11481_ = vec2<f32>(((_e1444.x * -0.7373688f) - (_e1444.y * 0.6754903f)), ((_e1444.x * 0.6754903f) + (_e1444.y * -0.7373688f)));
                                            phi_11479_ = (_e1446 + _e1458);
                                            phi_11478_ = (_e1448 + (_e1458 * _e1468));
                                            phi_11477_ = (_e1450 + 1i);
                                        }
                                    }
                                    let _e1483 = local_31;
                                    let _e1485 = local_32;
                                    phi_11480_ = (_e1483 / _e1485);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1490 = global.member_22[2u];
                                        let _e1491 = i32(_e1490);
                                        if (_e1491 <= 0i) {
                                            let _e1495 = clamp(_e1406, _e1418.xy, _e1418.zw);
                                            let _e1500 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1495.x, _e1495.y, _e1403).xy, _e1403);
                                            phi_11476_ = _e1500;
                                            break;
                                        }
                                        let _e1502 = ((_e1406 / _e1409) + vec2<f32>(0.5f, 0.5f));
                                        let _e1503 = floor(_e1502);
                                        let _e1504 = (_e1502 - _e1503);
                                        let _e1506 = (_e1491 == 1i);
                                        if _e1506 {
                                            let _e1507 = (_e1504 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1507);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1507);
                                            let _e1513 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1504) / _e1513) - vec2<f32>(1f, 1f));
                                            let _e1517 = local_18[1i];
                                            local_19[1i] = ((_e1504 / _e1517) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1521 = (_e1504 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1521);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1521);
                                            let _e1529 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1504 * 2f)) / _e1529) - vec2<f32>(2f, 2f));
                                            let _e1534 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1504) / _e1534);
                                            let _e1537 = local_18[2i];
                                            local_19[2i] = ((_e1504 / _e1537) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1542 = select(3i, 2i, _e1506);
                                        phi_11469_ = 0f;
                                        phi_11466_ = 0i;
                                        loop {
                                            let _e1544 = phi_11469_;
                                            let _e1546 = phi_11466_;
                                            local_33 = _e1544;
                                            if (_e1546 < _e1542) {
                                                phi_11475_ = _e1544;
                                                phi_11472_ = 0i;
                                                loop {
                                                    let _e1549 = phi_11475_;
                                                    let _e1551 = phi_11472_;
                                                    local_66 = _e1549;
                                                    if (_e1551 < _e1542) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1555 = local_19[_e1551][0u];
                                                        let _e1558 = local_19[_e1546][1u];
                                                        let _e1564 = clamp((_e1409 * ((_e1503 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1555, _e1558))), _e1418.xy, _e1418.zw);
                                                        let _e1567 = local_18[_e1551][0u];
                                                        let _e1570 = local_18[_e1546][1u];
                                                        let _e1576 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1564.x, _e1564.y, _e1403).xy, _e1403);
                                                        phi_11475_ = (_e1549 + ((_e1567 * _e1570) * _e1576));
                                                        phi_11472_ = (_e1551 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4297 = local_66;
                                                phi_11469_ = _e4297;
                                                phi_11466_ = (_e1546 + 1i);
                                            }
                                        }
                                        let _e1582 = local_33;
                                        phi_11476_ = (_e1582 * select(0.0069444445f, 0.0625f, _e1506));
                                        break;
                                    }
                                }
                                let _e1585 = phi_11476_;
                                phi_11480_ = _e1585;
                                break;
                            }
                        }
                        let _e1587 = phi_11480_;
                        phi_11482_ = _e1587;
                        break;
                    }
                }
                let _e1589 = phi_11482_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1591 = local_34;
                let _e1593 = local_20[_e1591];
                let _e1596 = local_35;
                let _e1598 = global.member_17[_e1596];
                phi_11537_ = _e1589;
                phi_11534_ = _e1593;
                if (_e1281 > _e1598) {
                    let _e1602 = ((_e1281 - _e1598) / (_e1297 - _e1598));
                    let _e1604 = local_36;
                    let _e1605 = (_e1604 + 1i);
                    if (_e1605 < _e1273) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1609 = local_37;
                                if _e1609 {
                                    let _e1612 = global.member_22[2u];
                                    phi_11493_ = _e1612;
                                    break;
                                }
                                let _e1615 = global.member_14[0i];
                                let _e1618 = global.member_14[_e1605];
                                let _e1638 = global.member_25[3u];
                                phi_11493_ = max((_e1638 * (length(vec3<f32>(_e1618[0].x, _e1618[1].x, _e1618[2].x)) / length(vec3<f32>(_e1615[0].x, _e1615[1].x, _e1615[2].x)))), min(_e1638, 1f));
                                break;
                            }
                        }
                        let _e1643 = phi_11493_;
                        let _e1646 = global.member_18[_e1605];
                        let _e1651 = (_e1253 + (_e1260 * (_e1646 * (1f + (_e1643 * _e1303)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1655 = global.member_14[_e1605];
                                let _e1660 = (_e1655 * vec4<f32>(_e1651.x, _e1651.y, _e1651.z, 1f));
                                let _e1662 = (_e1660.x < 0f);
                                phi_6662_ = _e1662;
                                if !(_e1662) {
                                    phi_6662_ = (_e1660.x > 1f);
                                }
                                let _e1666 = phi_6662_;
                                phi_6669_ = _e1666;
                                if !(_e1666) {
                                    phi_6669_ = (_e1660.y < 0f);
                                }
                                let _e1671 = phi_6669_;
                                phi_6676_ = _e1671;
                                if !(_e1671) {
                                    phi_6676_ = (_e1660.y > 1f);
                                }
                                let _e1676 = phi_6676_;
                                if _e1676 {
                                    phi_11512_ = 1f;
                                    break;
                                }
                                let _e1684 = global.member_23;
                                let _e1685 = _e1684.xy;
                                let _e1686 = (vec2<f32>(f32((_e1605 & 1i)), f32((_e1605 >> bitcast<u32>(1i)))) * _e1685);
                                let _e1691 = global.member_19[_e1605];
                                let _e1692 = (min(_e1660.z, 1f) - _e1691);
                                let _e1695 = (_e1686 + (_e1660.xy * _e1685));
                                let _e1697 = global.member_22;
                                let _e1698 = _e1697.xy;
                                let _e1699 = (_e1698 * 0.5f);
                                let _e1700 = (_e1686 + _e1699);
                                let _e1702 = ((_e1686 + _e1685) - _e1699);
                                let _e1707 = vec4<f32>(_e1700.x, _e1700.y, _e1702.x, _e1702.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1710 = local_38;
                                        let _e1711 = i32(_e1710);
                                        if (_e1711 > 0i) {
                                            let _e1714 = global_3;
                                            let _e1718 = global.member_10[3u];
                                            let _e1726 = (fract((52.982918f * fract(dot((_e1714.xy + vec2((5.588238f * _e1718))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11511_ = vec2<f32>(cos(_e1726), sin(_e1726));
                                            phi_11509_ = 0f;
                                            phi_11508_ = 0f;
                                            phi_11507_ = 0i;
                                            loop {
                                                let _e1733 = phi_11511_;
                                                let _e1735 = phi_11509_;
                                                let _e1737 = phi_11508_;
                                                let _e1739 = phi_11507_;
                                                local_39 = _e1737;
                                                local_40 = _e1735;
                                                if (_e1739 < _e1711) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1743 = ((f32(_e1739) + 0.5f) * (1f / f32(_e1711)));
                                                    let _e1747 = (1f - (0.5f * _e1743));
                                                    let _e1752 = clamp((_e1695 + ((_e1733 * sqrt(_e1743)) * (_e1698 * _e1643))), _e1707.xy, _e1707.zw);
                                                    let _e1757 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1752.x, _e1752.y, _e1692).xy, _e1692);
                                                    phi_11511_ = vec2<f32>(((_e1733.x * -0.7373688f) - (_e1733.y * 0.6754903f)), ((_e1733.x * 0.6754903f) + (_e1733.y * -0.7373688f)));
                                                    phi_11509_ = (_e1735 + _e1747);
                                                    phi_11508_ = (_e1737 + (_e1747 * _e1757));
                                                    phi_11507_ = (_e1739 + 1i);
                                                }
                                            }
                                            let _e1772 = local_39;
                                            let _e1774 = local_40;
                                            phi_11510_ = (_e1772 / _e1774);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1779 = global.member_22[2u];
                                                let _e1780 = i32(_e1779);
                                                if (_e1780 <= 0i) {
                                                    let _e1784 = clamp(_e1695, _e1707.xy, _e1707.zw);
                                                    let _e1789 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1784.x, _e1784.y, _e1692).xy, _e1692);
                                                    phi_11506_ = _e1789;
                                                    break;
                                                }
                                                let _e1791 = ((_e1695 / _e1698) + vec2<f32>(0.5f, 0.5f));
                                                let _e1792 = floor(_e1791);
                                                let _e1793 = (_e1791 - _e1792);
                                                let _e1795 = (_e1780 == 1i);
                                                if _e1795 {
                                                    let _e1796 = (_e1793 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1796);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1796);
                                                    let _e1802 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1793) / _e1802) - vec2<f32>(1f, 1f));
                                                    let _e1806 = local_16[1i];
                                                    local_17[1i] = ((_e1793 / _e1806) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1810 = (_e1793 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1810);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1810);
                                                    let _e1818 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1793 * 2f)) / _e1818) - vec2<f32>(2f, 2f));
                                                    let _e1823 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1793) / _e1823);
                                                    let _e1826 = local_16[2i];
                                                    local_17[2i] = ((_e1793 / _e1826) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1831 = select(3i, 2i, _e1795);
                                                phi_11499_ = 0f;
                                                phi_11496_ = 0i;
                                                loop {
                                                    let _e1833 = phi_11499_;
                                                    let _e1835 = phi_11496_;
                                                    local_41 = _e1833;
                                                    if (_e1835 < _e1831) {
                                                        phi_11505_ = _e1833;
                                                        phi_11502_ = 0i;
                                                        loop {
                                                            let _e1838 = phi_11505_;
                                                            let _e1840 = phi_11502_;
                                                            local_67 = _e1838;
                                                            if (_e1840 < _e1831) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1844 = local_17[_e1840][0u];
                                                                let _e1847 = local_17[_e1835][1u];
                                                                let _e1853 = clamp((_e1698 * ((_e1792 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1844, _e1847))), _e1707.xy, _e1707.zw);
                                                                let _e1856 = local_16[_e1840][0u];
                                                                let _e1859 = local_16[_e1835][1u];
                                                                let _e1865 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1853.x, _e1853.y, _e1692).xy, _e1692);
                                                                phi_11505_ = (_e1838 + ((_e1856 * _e1859) * _e1865));
                                                                phi_11502_ = (_e1840 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4322 = local_67;
                                                        phi_11499_ = _e4322;
                                                        phi_11496_ = (_e1835 + 1i);
                                                    }
                                                }
                                                let _e1871 = local_41;
                                                phi_11506_ = (_e1871 * select(0.0069444445f, 0.0625f, _e1795));
                                                break;
                                            }
                                        }
                                        let _e1874 = phi_11506_;
                                        phi_11510_ = _e1874;
                                        break;
                                    }
                                }
                                let _e1876 = phi_11510_;
                                phi_11512_ = _e1876;
                                break;
                            }
                        }
                        let _e1878 = phi_11512_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1881 = local_21[_e1605];
                        phi_11538_ = mix(_e1589, _e1878, _e1602);
                        phi_11535_ = mix(_e1593, _e1881, vec3(_e1602));
                    } else {
                        phi_11538_ = mix(_e1589, 1f, _e1602);
                        phi_11535_ = _e1593;
                    }
                    let _e1886 = phi_11538_;
                    let _e1888 = phi_11535_;
                    phi_11537_ = _e1886;
                    phi_11534_ = _e1888;
                }
                let _e1890 = phi_11537_;
                let _e1892 = phi_11534_;
                let _e1895 = global.member_22[3u];
                phi_11540_ = select(vec3<f32>(1f, 1f, 1f), _e1892, vec3((_e1895 > 0.5f)));
                phi_11539_ = _e1890;
                break;
            }
        }
        let _e1900 = phi_11540_;
        let _e1902 = phi_11539_;
        phi_12424_ = _e1902;
        if (_e1902 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1906 = smoothstep(0f, 0.05f, dot(_e1245, _e1249));
                    let _e1909 = global.member_21[1u];
                    if ((_e1909 < 0.5f) || (_e1906 <= 0f)) {
                        phi_11620_ = 1f;
                        break;
                    }
                    let _e1915 = global.member_24[3u];
                    let _e1916 = i32(_e1915);
                    let _e1917 = global_3;
                    let _e1919 = vec2<i32>(_e1917.xy);
                    let _e1929 = i32(_e1909);
                    let _e1931 = local_42;
                    let _e1935 = local_43;
                    phi_11600_ = 0f;
                    phi_11599_ = 255f;
                    phi_11598_ = 0f;
                    phi_11597_ = -1i;
                    phi_11607_ = (0.1f * _e1935);
                    loop {
                        let _e1938 = phi_11600_;
                        let _e1940 = phi_11599_;
                        let _e1942 = phi_11598_;
                        let _e1944 = phi_11597_;
                        let _e1946 = phi_11607_;
                        local_45 = _e1942;
                        local_46 = _e1942;
                        local_47 = _e1938;
                        local_48 = _e1940;
                        if (_e1944 <= 1i) {
                            phi_11615_ = _e1942;
                            phi_11611_ = _e1938;
                            phi_11606_ = _e1946;
                            phi_11602_ = -1i;
                            phi_13037_ = _e1940;
                            loop {
                                let _e1949 = phi_11615_;
                                let _e1951 = phi_11611_;
                                let _e1953 = phi_11606_;
                                let _e1955 = phi_11602_;
                                let _e1957 = phi_13037_;
                                local_68 = _e1951;
                                local_69 = _e1957;
                                local_70 = _e1949;
                                local_71 = _e1953;
                                if (_e1955 <= 1i) {
                                    let _e1960 = ((_e1919 >> bitcast<vec2<u32>>(vec2(_e1916))) + vec2<i32>(_e1955, _e1944));
                                    let _e1962 = (_e1960.x < 0i);
                                    phi_7165_ = _e1962;
                                    if !(_e1962) {
                                        phi_7165_ = (_e1960.y < 0i);
                                    }
                                    let _e1967 = phi_7165_;
                                    phi_7173_ = _e1967;
                                    if !(_e1967) {
                                        phi_7173_ = (_e1960.x >= _e1929);
                                    }
                                    let _e1971 = phi_7173_;
                                    if _e1971 {
                                        phi_13049_ = _e1949;
                                        phi_13048_ = _e1951;
                                        phi_13046_ = _e1953;
                                        phi_13038_ = _e1957;
                                        continue;
                                    }
                                    let _e1976 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1919) / vec2(f32((1i << bitcast<u32>(_e1916))))) - vec2<f32>(_e1960)))), vec2<f32>(0f, 0f));
                                    let _e1979 = (_e1976.x * _e1976.y);
                                    let _e1985 = global_4.member[((_e1960.y * _e1929) + _e1960.x)];
                                    let _e1989 = local_44;
                                    let _e1991 = abs((bitcast<f32>((_e1985 & 4294967040u)) - _e1989));
                                    let _e1992 = (_e1991 < _e1953);
                                    phi_13041_ = _e1957;
                                    if _e1992 {
                                        phi_13041_ = f32((_e1985 & 255u));
                                    }
                                    let _e1996 = phi_13041_;
                                    let _e1997 = select(_e1953, _e1991, _e1992);
                                    if ((_e1979 <= 0f) || (_e1991 > ((0.005f * _e1931) + 0.001f))) {
                                        phi_13049_ = _e1949;
                                        phi_13048_ = _e1951;
                                        phi_13046_ = _e1997;
                                        phi_13038_ = _e1996;
                                        continue;
                                    }
                                    phi_13049_ = (_e1949 + _e1979);
                                    phi_13048_ = (_e1951 + (_e1979 * f32((_e1985 & 255u))));
                                    phi_13046_ = _e1997;
                                    phi_13038_ = _e1996;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2007 = phi_13049_;
                                    let _e2009 = phi_13048_;
                                    let _e2011 = phi_13046_;
                                    let _e2013 = phi_13038_;
                                    phi_11615_ = _e2007;
                                    phi_11611_ = _e2009;
                                    phi_11606_ = _e2011;
                                    phi_11602_ = (_e1955 + 1i);
                                    phi_13037_ = _e2013;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4340 = local_68;
                            phi_11600_ = _e4340;
                            let _e4343 = local_69;
                            phi_11599_ = _e4343;
                            let _e4346 = local_70;
                            phi_11598_ = _e4346;
                            phi_11597_ = (_e1944 + 1i);
                            let _e4350 = local_71;
                            phi_11607_ = _e4350;
                        }
                    }
                    let _e2017 = local_45;
                    if (_e2017 > 0f) {
                        let _e2020 = local_46;
                        let _e2023 = local_47;
                        phi_11601_ = (_e2023 / (255f * _e2020));
                    } else {
                        let _e2026 = local_48;
                        phi_11601_ = (_e2026 * 0.003921569f);
                    }
                    let _e2029 = phi_11601_;
                    phi_11620_ = mix(1f, _e2029, _e1906);
                    break;
                }
            }
            let _e2032 = phi_11620_;
            phi_12424_ = (_e1902 * _e2032);
        }
        let _e2035 = phi_12424_;
        phi_12423_ = _e2035;
        phi_12371_ = (_e873 * _e1900);
    }
    let _e2038 = phi_12423_;
    let _e2040 = phi_12371_;
    let _e2042 = global.member_5;
    let _e2046 = global.member_4[3u];
    let _e2047 = (_e2042.xyz * _e2046);
    let _e2048 = (_e878 > 0.5f);
    if _e2048 {
        phi_12060_ = 1f;
    } else {
        let _e2051 = global_9.member_4[3u];
        if _e277 {
            phi_11953_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2056 = textureSampleGrad(global_23, global_6, _e425, _e423.xy, _e423.zw);
                phi_11953_ = (_e2056 * _e427.x);
            }
            let _e2059 = phi_11953_;
            phi_12057_ = _e2059;
            if (_e427.y > 0f) {
                let _e2064 = textureSampleGrad(global_23, global_6, _e421, _e419.xy, _e419.zw);
                phi_12057_ = (_e2059 + (_e2064 * _e427.y));
            }
            let _e2068 = phi_12057_;
            phi_12058_ = _e2068;
            if (_e427.z > 0f) {
                let _e2073 = textureSampleGrad(global_23, global_6, _e417, _e415.xy, _e415.zw);
                phi_12058_ = (_e2068 + (_e2073 * _e427.z));
            }
            let _e2077 = phi_12058_;
            phi_12059_ = _e2077;
        } else {
            let _e2078 = textureSample(global_23, global_6, _e273);
            phi_12059_ = _e2078;
        }
        let _e2080 = phi_12059_;
        phi_12060_ = (1f + (_e2051 * (_e2080.x - 1f)));
    }
    let _e2086 = phi_12060_;
    phi_12167_ = _e2086;
    if _e879 {
        let _e2089 = global_9.member_4[3u];
        if _e277 {
            phi_12085_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2094 = textureSampleGrad(global_29, global_6, _e425, _e423.xy, _e423.zw);
                phi_12085_ = (_e2094 * _e427.x);
            }
            let _e2097 = phi_12085_;
            phi_12097_ = _e2097;
            if (_e427.y > 0f) {
                let _e2102 = textureSampleGrad(global_29, global_6, _e421, _e419.xy, _e419.zw);
                phi_12097_ = (_e2097 + (_e2102 * _e427.y));
            }
            let _e2106 = phi_12097_;
            phi_12098_ = _e2106;
            if (_e427.z > 0f) {
                let _e2111 = textureSampleGrad(global_29, global_6, _e417, _e415.xy, _e415.zw);
                phi_12098_ = (_e2106 + (_e2111 * _e427.z));
            }
            let _e2115 = phi_12098_;
            phi_12099_ = _e2115;
        } else {
            let _e2116 = textureSample(global_29, global_6, _e273);
            phi_12099_ = _e2116;
        }
        let _e2118 = phi_12099_;
        phi_12167_ = ((1f + (_e2089 * (_e2118.x - 1f))) * _e922.w);
    }
    let _e2126 = phi_12167_;
    let _e2128 = global_11[3u];
    let _e2129 = abs(_e2128);
    phi_12526_ = _e2126;
    if (_e2129 > 0f) {
        phi_12526_ = (_e2126 * min(_e2129, 1f));
    }
    let _e2134 = phi_12526_;
    if !(_e1230) {
        let _e2136 = dot(_e1245, _e1249);
        let _e2143 = global_9.member_1[3u];
        let _e2147 = global_9.member_1[2u];
        let _e2154 = global.member_29[0u];
        if (_e2154 > 0.5f) {
            let _e2157 = global.member_29;
            let _e2164 = ((_e2157.z * _e1245.x) - (_e2157.w * _e1245.z));
            let _e2168 = ((_e2157.w * _e1245.x) + (_e2157.z * _e1245.z));
            let _e2172 = (1.092548f * _e2164);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1245.y), (0.488603f * _e2168), (0.488603f * _e2164), (_e2172 * _e1245.y), ((1.092548f * _e1245.y) * _e2168), (0.315392f * (((3f * _e2168) * _e2168) - 1f)), (_e2172 * _e2168), (0.546274f * ((_e2164 * _e2164) - (_e1245.y * _e1245.y))));
            phi_12705_ = vec3<f32>(0f, 0f, 0f);
            phi_12704_ = 0i;
            loop {
                let _e2187 = phi_12705_;
                let _e2189 = phi_12704_;
                local_49 = _e2187;
                if (_e2189 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2193 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e2189, 0i)), 0i);
                    let _e2196 = local_15[_e2189];
                    phi_12705_ = (_e2187 + (_e2193.xyz * _e2196));
                    phi_12704_ = (_e2189 + 1i);
                }
            }
            let _e2201 = local_49;
            let _e2205 = global.member_29[1u];
            phi_12706_ = (max(_e2201, vec3<f32>(0f, 0f, 0f)) * _e2205);
        } else {
            let _e2208 = global.member_9;
            let _e2211 = global.member_8;
            let _e2220 = global.member_8[3u];
            phi_12706_ = (mix(_e2208.xyz, _e2211.xyz, vec3(((_e1245.y * 0.5f) + 0.5f))) * _e2220);
        }
        let _e2223 = phi_12706_;
        let _e2229 = ((_e2040 * ((_e2223 * _e2134) + ((_e2047 * max(_e2136, 0f)) * _e2038))) + ((_e2047 * ((pow(max(dot(_e1245, _e1257), 0f), _e2143) * _e2147) * step(0f, _e2136))) * _e2038));
        let _e2232 = global.member_13[3u];
        phi_12715_ = _e2229;
        if (_e2232 > 0.5f) {
            let _e2235 = global.member_11;
            let _e2240 = global.member_11[3u];
            let _e2242 = global_3;
            let _e2243 = _e2242.xy;
            let _e2245 = global.member_12;
            let _e2250 = global.member_13;
            let _e2253 = clamp(floor((_e2243 * _e2245.xy)), vec2<f32>(0f, 0f), (_e2250.xy - vec2<f32>(1f, 1f)));
            let _e2258 = global.member_12[2u];
            let _e2262 = global.member_12[3u];
            let _e2267 = global.member_13[2u];
            let _e2272 = global.member_13[1u];
            let _e2278 = global.member_13[0u];
            let _e2282 = u32(((((clamp(floor(((log2(max((dot(_e2235.xyz, _e1253) + _e2240), 0.000001f)) * _e2258) + _e2262)), 0f, (_e2267 - 1f)) * _e2272) + _e2253.y) * _e2278) + _e2253.x));
            let _e2289 = global_21.member[(_e2282 >> bitcast<u32>(2i))][(_e2282 & 3u)];
            let _e2290 = (_e2289 & 65535u);
            phi_12716_ = _e2229;
            phi_12713_ = _e2290;
            loop {
                let _e2294 = phi_12716_;
                let _e2296 = phi_12713_;
                local_75 = _e2294;
                if (_e2296 < (_e2290 + (_e2289 >> bitcast<u32>(16i)))) {
                    let _e2299 = (_e2296 / 3u);
                    let _e2306 = global_22.member[(_e2299 >> bitcast<u32>(2i))][(_e2299 & 3u)];
                    let _e2312 = ((_e2306 >> bitcast<u32>(((_e2296 - (_e2299 * 3u)) * 10u))) & 1023u);
                    let _e2315 = global_17.member[_e2312];
                    let _e2317 = (_e2315.xyz - _e1253);
                    let _e2318 = dot(_e2317, _e2317);
                    let _e2320 = (_e2318 * _e2315.w);
                    let _e2323 = clamp((1f - (_e2320 * _e2320)), 0f, 1f);
                    let _e2326 = (_e2317 * inverseSqrt(max(_e2318, 0.00000001f)));
                    let _e2329 = global_19.member[_e2312];
                    let _e2332 = global_20.member[_e2312];
                    let _e2340 = clamp(((dot(-(_e2326), _e2332.xyz) * _e2329.w) + _e2332.w), 0f, 1f);
                    let _e2347 = (_e2329.xyz * ((((_e2323 * _e2323) * _e2340) * _e2340) / max(_e2318, 0.0001f)));
                    phi_12992_ = _e2347;
                    if _e1263 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2351 = global.member_21[2u];
                                let _e2352 = u32(_e2351);
                                if (_e2312 < _e2352) {
                                    let _e2356 = global.member_26[_e2312];
                                    let _e2359 = global.member_15[_e2312];
                                    let _e2368 = (_e2356.z * max((_e2359 * vec4<f32>(_e1253.x, _e1253.y, _e1253.z, 1f)).w, 0f));
                                    let _e2371 = global.member_25[0u];
                                    let _e2377 = global.member_25[1u];
                                    let _e2380 = ((_e1253 + (_e1260 * (_e2368 * _e2371))) + (_e2326 * (_e2368 * _e2377)));
                                    let _e2385 = (_e2359 * vec4<f32>(_e2380.x, _e2380.y, _e2380.z, 1f));
                                    if (_e2385.w <= 0f) {
                                        phi_12926_ = 1f;
                                        break;
                                    }
                                    let _e2390 = (_e2385.xyz / vec3(_e2385.w));
                                    let _e2392 = (_e2390.x < 0f);
                                    phi_7777_ = _e2392;
                                    if !(_e2392) {
                                        phi_7777_ = (_e2390.x > 1f);
                                    }
                                    let _e2396 = phi_7777_;
                                    phi_7784_ = _e2396;
                                    if !(_e2396) {
                                        phi_7784_ = (_e2390.y < 0f);
                                    }
                                    let _e2401 = phi_7784_;
                                    phi_7791_ = _e2401;
                                    if !(_e2401) {
                                        phi_7791_ = (_e2390.y > 1f);
                                    }
                                    let _e2406 = phi_7791_;
                                    phi_7798_ = _e2406;
                                    if !(_e2406) {
                                        phi_7798_ = (_e2390.z > 1f);
                                    }
                                    let _e2411 = phi_7798_;
                                    if _e2411 {
                                        phi_12926_ = 1f;
                                        break;
                                    }
                                    let _e2414 = _e2356.xy;
                                    let _e2416 = global.member_23;
                                    let _e2417 = _e2416.zw;
                                    let _e2420 = global.member_25[3u];
                                    let _e2422 = (_e2414 + (_e2390.xy * _e2417));
                                    let _e2424 = global.member_22;
                                    let _e2425 = _e2424.xy;
                                    let _e2426 = (_e2425 * 0.5f);
                                    let _e2427 = (_e2414 + _e2426);
                                    let _e2429 = ((_e2414 + _e2417) - _e2426);
                                    let _e2434 = vec4<f32>(_e2427.x, _e2427.y, _e2429.x, _e2429.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2438 = global.member_25[2u];
                                            let _e2439 = i32(_e2438);
                                            if (_e2439 > 0i) {
                                                let _e2444 = global.member_10[3u];
                                                let _e2452 = (fract((52.982918f * fract(dot((_e2243 + vec2((5.588238f * _e2444))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12925_ = vec2<f32>(cos(_e2452), sin(_e2452));
                                                phi_12923_ = 0f;
                                                phi_12922_ = 0f;
                                                phi_12921_ = 0i;
                                                loop {
                                                    let _e2459 = phi_12925_;
                                                    let _e2461 = phi_12923_;
                                                    let _e2463 = phi_12922_;
                                                    let _e2465 = phi_12921_;
                                                    local_50 = _e2463;
                                                    local_51 = _e2461;
                                                    if (_e2465 < _e2439) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2469 = ((f32(_e2465) + 0.5f) * (1f / f32(_e2439)));
                                                        let _e2473 = (1f - (0.5f * _e2469));
                                                        let _e2478 = clamp((_e2422 + ((_e2459 * sqrt(_e2469)) * (_e2425 * _e2420))), _e2434.xy, _e2434.zw);
                                                        let _e2483 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2478.x, _e2478.y, _e2390.z).xy, _e2390.z);
                                                        phi_12925_ = vec2<f32>(((_e2459.x * -0.7373688f) - (_e2459.y * 0.6754903f)), ((_e2459.x * 0.6754903f) + (_e2459.y * -0.7373688f)));
                                                        phi_12923_ = (_e2461 + _e2473);
                                                        phi_12922_ = (_e2463 + (_e2473 * _e2483));
                                                        phi_12921_ = (_e2465 + 1i);
                                                    }
                                                }
                                                let _e2498 = local_50;
                                                let _e2500 = local_51;
                                                phi_12924_ = (_e2498 / _e2500);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2505 = global.member_22[2u];
                                                    let _e2506 = i32(_e2505);
                                                    if (_e2506 <= 0i) {
                                                        let _e2510 = clamp(_e2422, _e2434.xy, _e2434.zw);
                                                        let _e2515 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2510.x, _e2510.y, _e2390.z).xy, _e2390.z);
                                                        phi_12920_ = _e2515;
                                                        break;
                                                    }
                                                    let _e2517 = ((_e2422 / _e2425) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2518 = floor(_e2517);
                                                    let _e2519 = (_e2517 - _e2518);
                                                    let _e2521 = (_e2506 == 1i);
                                                    if _e2521 {
                                                        let _e2522 = (_e2519 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e2522);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e2522);
                                                        let _e2528 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e2519) / _e2528) - vec2<f32>(1f, 1f));
                                                        let _e2532 = local_11[1i];
                                                        local_12[1i] = ((_e2519 / _e2532) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2536 = (_e2519 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e2536);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e2536);
                                                        let _e2544 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e2519 * 2f)) / _e2544) - vec2<f32>(2f, 2f));
                                                        let _e2549 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e2519) / _e2549);
                                                        let _e2552 = local_11[2i];
                                                        local_12[2i] = ((_e2519 / _e2552) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2557 = select(3i, 2i, _e2521);
                                                    phi_12913_ = 0f;
                                                    phi_12910_ = 0i;
                                                    loop {
                                                        let _e2559 = phi_12913_;
                                                        let _e2561 = phi_12910_;
                                                        local_52 = _e2559;
                                                        if (_e2561 < _e2557) {
                                                            phi_12919_ = _e2559;
                                                            phi_12916_ = 0i;
                                                            loop {
                                                                let _e2564 = phi_12919_;
                                                                let _e2566 = phi_12916_;
                                                                local_73 = _e2564;
                                                                if (_e2566 < _e2557) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2570 = local_12[_e2566][0u];
                                                                    let _e2573 = local_12[_e2561][1u];
                                                                    let _e2579 = clamp((_e2425 * ((_e2518 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2570, _e2573))), _e2434.xy, _e2434.zw);
                                                                    let _e2582 = local_11[_e2566][0u];
                                                                    let _e2585 = local_11[_e2561][1u];
                                                                    let _e2591 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2579.x, _e2579.y, _e2390.z).xy, _e2390.z);
                                                                    phi_12919_ = (_e2564 + ((_e2582 * _e2585) * _e2591));
                                                                    phi_12916_ = (_e2566 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4404 = local_73;
                                                            phi_12913_ = _e4404;
                                                            phi_12910_ = (_e2561 + 1i);
                                                        }
                                                    }
                                                    let _e2597 = local_52;
                                                    phi_12920_ = (_e2597 * select(0.0069444445f, 0.0625f, _e2521));
                                                    break;
                                                }
                                            }
                                            let _e2600 = phi_12920_;
                                            phi_12924_ = _e2600;
                                            break;
                                        }
                                    }
                                    let _e2602 = phi_12924_;
                                    phi_12926_ = _e2602;
                                    break;
                                }
                                let _e2603 = (_e2312 - _e2352);
                                let _e2606 = global.member_21[3u];
                                if (_e2603 >= u32(_e2606)) {
                                    phi_12926_ = 1f;
                                    break;
                                }
                                let _e2611 = global.member_27[_e2603];
                                let _e2614 = global.member_28[_e2603];
                                let _e2616 = _e2611.xyz;
                                let _e2619 = (_e2611.w * length((_e1253 - _e2616)));
                                let _e2622 = global.member_25[0u];
                                let _e2628 = global.member_25[1u];
                                let _e2632 = (((_e1253 + (_e1260 * (_e2619 * _e2622))) + (_e2326 * (_e2619 * _e2628))) - _e2616);
                                let _e2633 = abs(_e2632);
                                let _e2636 = (_e2633.x >= _e2633.y);
                                phi_7870_ = _e2636;
                                if _e2636 {
                                    phi_7870_ = (_e2633.x >= _e2633.z);
                                }
                                let _e2640 = phi_7870_;
                                if _e2640 {
                                    phi_12892_ = select(1i, 0i, (_e2632.x > 0f));
                                    phi_12890_ = _e2633.x;
                                } else {
                                    let _e2645 = (_e2633.y >= _e2633.z);
                                    if _e2645 {
                                        phi_12893_ = select(3i, 2i, (_e2632.y > 0f));
                                    } else {
                                        phi_12893_ = select(5i, 4i, (_e2632.z > 0f));
                                    }
                                    let _e2653 = phi_12893_;
                                    phi_12892_ = _e2653;
                                    phi_12890_ = select(_e2633.z, _e2633.y, _e2645);
                                }
                                let _e2656 = phi_12892_;
                                let _e2658 = phi_12890_;
                                if (_e2658 <= 0f) {
                                    phi_12926_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2661 = local_13[_e2656];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2664 = local_14[_e2656];
                                let _e2669 = global.member_24[2u];
                                let _e2672 = (vec2<f32>(dot(_e2632, _e2661), dot(_e2632, _e2664)) / vec2((_e2658 * _e2669)));
                                let _e2676 = (_e2614.z + (_e2614.w / _e2658));
                                if (_e2676 > 1f) {
                                    phi_12926_ = 1f;
                                    break;
                                }
                                let _e2691 = global.member_24;
                                let _e2692 = _e2691.xy;
                                let _e2694 = (_e2614.xy + (vec2<f32>(f32((_e2656 - (i32(floor((f32(_e2656) / f32(3i)))) * 3i))), f32((_e2656 / 3i))) * _e2692));
                                let _e2704 = global.member_25[3u];
                                let _e2706 = (_e2694 + (vec2<f32>((0.5f + (0.5f * _e2672.x)), (0.5f - (0.5f * _e2672.y))) * _e2692));
                                let _e2708 = global.member_22;
                                let _e2709 = _e2708.xy;
                                let _e2710 = (_e2709 * 0.5f);
                                let _e2711 = (_e2694 + _e2710);
                                let _e2713 = ((_e2694 + _e2692) - _e2710);
                                let _e2718 = vec4<f32>(_e2711.x, _e2711.y, _e2713.x, _e2713.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2722 = global.member_25[2u];
                                        let _e2723 = i32(_e2722);
                                        if (_e2723 > 0i) {
                                            let _e2728 = global.member_10[3u];
                                            let _e2736 = (fract((52.982918f * fract(dot((_e2243 + vec2((5.588238f * _e2728))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12909_ = vec2<f32>(cos(_e2736), sin(_e2736));
                                            phi_12907_ = 0f;
                                            phi_12906_ = 0f;
                                            phi_12905_ = 0i;
                                            loop {
                                                let _e2743 = phi_12909_;
                                                let _e2745 = phi_12907_;
                                                let _e2747 = phi_12906_;
                                                let _e2749 = phi_12905_;
                                                local_53 = _e2747;
                                                local_54 = _e2745;
                                                if (_e2749 < _e2723) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2753 = ((f32(_e2749) + 0.5f) * (1f / f32(_e2723)));
                                                    let _e2757 = (1f - (0.5f * _e2753));
                                                    let _e2762 = clamp((_e2706 + ((_e2743 * sqrt(_e2753)) * (_e2709 * _e2704))), _e2718.xy, _e2718.zw);
                                                    let _e2767 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2762.x, _e2762.y, _e2676).xy, _e2676);
                                                    phi_12909_ = vec2<f32>(((_e2743.x * -0.7373688f) - (_e2743.y * 0.6754903f)), ((_e2743.x * 0.6754903f) + (_e2743.y * -0.7373688f)));
                                                    phi_12907_ = (_e2745 + _e2757);
                                                    phi_12906_ = (_e2747 + (_e2757 * _e2767));
                                                    phi_12905_ = (_e2749 + 1i);
                                                }
                                            }
                                            let _e2782 = local_53;
                                            let _e2784 = local_54;
                                            phi_12908_ = (_e2782 / _e2784);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2789 = global.member_22[2u];
                                                let _e2790 = i32(_e2789);
                                                if (_e2790 <= 0i) {
                                                    let _e2794 = clamp(_e2706, _e2718.xy, _e2718.zw);
                                                    let _e2799 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2794.x, _e2794.y, _e2676).xy, _e2676);
                                                    phi_12904_ = _e2799;
                                                    break;
                                                }
                                                let _e2801 = ((_e2706 / _e2709) + vec2<f32>(0.5f, 0.5f));
                                                let _e2802 = floor(_e2801);
                                                let _e2803 = (_e2801 - _e2802);
                                                let _e2805 = (_e2790 == 1i);
                                                if _e2805 {
                                                    let _e2806 = (_e2803 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2806);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2806);
                                                    let _e2812 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2803) / _e2812) - vec2<f32>(1f, 1f));
                                                    let _e2816 = local_9[1i];
                                                    local_10[1i] = ((_e2803 / _e2816) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2820 = (_e2803 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2820);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2820);
                                                    let _e2828 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2803 * 2f)) / _e2828) - vec2<f32>(2f, 2f));
                                                    let _e2833 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2803) / _e2833);
                                                    let _e2836 = local_9[2i];
                                                    local_10[2i] = ((_e2803 / _e2836) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2841 = select(3i, 2i, _e2805);
                                                phi_12897_ = 0f;
                                                phi_12894_ = 0i;
                                                loop {
                                                    let _e2843 = phi_12897_;
                                                    let _e2845 = phi_12894_;
                                                    local_55 = _e2843;
                                                    if (_e2845 < _e2841) {
                                                        phi_12903_ = _e2843;
                                                        phi_12900_ = 0i;
                                                        loop {
                                                            let _e2848 = phi_12903_;
                                                            let _e2850 = phi_12900_;
                                                            local_74 = _e2848;
                                                            if (_e2850 < _e2841) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2854 = local_10[_e2850][0u];
                                                                let _e2857 = local_10[_e2845][1u];
                                                                let _e2863 = clamp((_e2709 * ((_e2802 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2854, _e2857))), _e2718.xy, _e2718.zw);
                                                                let _e2866 = local_9[_e2850][0u];
                                                                let _e2869 = local_9[_e2845][1u];
                                                                let _e2875 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2863.x, _e2863.y, _e2676).xy, _e2676);
                                                                phi_12903_ = (_e2848 + ((_e2866 * _e2869) * _e2875));
                                                                phi_12900_ = (_e2850 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4423 = local_74;
                                                        phi_12897_ = _e4423;
                                                        phi_12894_ = (_e2845 + 1i);
                                                    }
                                                }
                                                let _e2881 = local_55;
                                                phi_12904_ = (_e2881 * select(0.0069444445f, 0.0625f, _e2805));
                                                break;
                                            }
                                        }
                                        let _e2884 = phi_12904_;
                                        phi_12908_ = _e2884;
                                        break;
                                    }
                                }
                                let _e2886 = phi_12908_;
                                phi_12926_ = _e2886;
                                break;
                            }
                        }
                        let _e2888 = phi_12926_;
                        phi_12992_ = (_e2347 * _e2888);
                    }
                    let _e2891 = phi_12992_;
                    let _e2892 = dot(_e1245, _e2326);
                    local_72 = (_e2294 + (((_e2040 * max(_e2892, 0f)) * _e2891) + (_e2891 * ((pow(max(dot(_e1245, normalize((_e2326 + _e1255))), 0f), _e2143) * _e2147) * step(0f, _e2892)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4390 = local_72;
                    phi_12716_ = _e4390;
                    phi_12713_ = (_e2296 + bitcast<u32>(1i));
                }
            }
            let _e4434 = local_75;
            phi_12715_ = _e4434;
        }
        let _e2910 = phi_12715_;
        phi_12714_ = _e2910;
    } else {
        if _e277 {
            phi_12197_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e427.x > 0f) {
                let _e2915 = textureSampleGrad(global_29, global_6, _e425, _e423.xy, _e423.zw);
                phi_12197_ = (_e2915 * _e427.x);
            }
            let _e2918 = phi_12197_;
            phi_12211_ = _e2918;
            if (_e427.y > 0f) {
                let _e2923 = textureSampleGrad(global_29, global_6, _e421, _e419.xy, _e419.zw);
                phi_12211_ = (_e2918 + (_e2923 * _e427.y));
            }
            let _e2927 = phi_12211_;
            phi_12212_ = _e2927;
            if (_e427.z > 0f) {
                let _e2932 = textureSampleGrad(global_29, global_6, _e417, _e415.xy, _e415.zw);
                phi_12212_ = (_e2927 + (_e2932 * _e427.z));
            }
            let _e2936 = phi_12212_;
            phi_12213_ = _e2936;
        } else {
            let _e2937 = textureSample(global_29, global_6, _e273);
            phi_12213_ = _e2937;
        }
        let _e2939 = phi_12213_;
        let _e2942 = global_9.member_4[0u];
        let _e2945 = clamp((_e2942 * _e2939.z), 0f, 1f);
        let _e2948 = global_9.member_4[1u];
        let _e2951 = clamp((_e2948 * _e2939.y), 0.045f, 1f);
        phi_12380_ = _e2945;
        phi_12362_ = _e2951;
        if (_e871 > 0f) {
            phi_12380_ = mix(_e2945, _e869.y, _e871);
            phi_12362_ = mix(_e2951, max(_e869.x, 0.045f), _e871);
        }
        let _e2959 = phi_12380_;
        let _e2961 = phi_12362_;
        let _e2962 = (_e2961 * _e2961);
        let _e2964 = (_e2040 * (1f - _e2959));
        let _e2966 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e2040, vec3(_e2959));
        let _e2967 = (_e1236 > 0f);
        phi_12407_ = _e1245;
        if _e2967 {
            let _e2968 = dpdx(_e1253);
            let _e2969 = dpdy(_e1253);
            let _e2970 = cross(_e2968, _e2969);
            phi_12408_ = _e1245;
            if (dot(_e2970, _e2970) > 0.00000000000000000001f) {
                phi_12408_ = normalize(((normalize(_e2970) * select(1f, -1f, (dot(_e2970, _e1255) < 0f))) + (_e1245 - _e875)));
            }
            let _e2982 = phi_12408_;
            phi_12407_ = _e2982;
        }
        let _e2984 = phi_12407_;
        let _e2986 = max(dot(_e2984, _e1255), 0.0001f);
        let _e2989 = dot(_e2984, _e1249);
        let _e2990 = clamp(_e2989, 0f, 1f);
        let _e2992 = clamp(dot(_e2984, _e1257), 0f, 1f);
        let _e2994 = clamp(dot(_e1255, _e1257), 0f, 1f);
        phi_12412_ = _e2986;
        phi_12411_ = _e2994;
        if _e2967 {
            phi_12412_ = max(_e2986, 0.5f);
            phi_12411_ = max(_e2994, 0.5f);
        }
        let _e2998 = phi_12412_;
        let _e3000 = phi_12411_;
        let _e3003 = (vec3<f32>(1f, 1f, 1f) - _e2966);
        let _e3005 = (_e2966 + (_e3003 * pow((1f - _e3000), 5f)));
        let _e3006 = (_e2962 * _e2962);
        let _e3008 = (_e3006 - 1f);
        let _e3010 = (((_e2992 * _e2992) * _e3008) + 1f);
        let _e3015 = (1f - _e3006);
        let _e3018 = sqrt((((_e2998 * _e2998) * _e3015) + _e3006));
        let _e3037 = ((((((vec3<f32>(1f, 1f, 1f) - _e3005) * _e2964) * clamp(dot(_e1245, _e1249), 0f, 1f)) + (((_e3005 * ((_e3006 / ((3.1415927f * _e3010) * _e3010)) * (0.5f / max(((_e2990 * _e3018) + (_e2998 * sqrt((((_e2990 * _e2990) * _e3015) + _e3006)))), 0.00001f)))) * 3.1415927f) * _e2990)) * _e2047) * _e2038);
        phi_12540_ = _e3037;
        if _e2967 {
            phi_12540_ = (_e3037 + (((((_e2964 * _e2047) * _e2038) * _e1236) * clamp(-(_e2989), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1255), _e1249), 0f, 1f), 3f)))));
        }
        let _e3053 = phi_12540_;
        let _e3056 = global.member_29[0u];
        if (_e3056 > 0.5f) {
            let _e3062 = textureSample(global_7, global_8, (((vec2<f32>(_e2998, _e2961) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e3065 = global.member_29;
            let _e3072 = ((_e3065.z * _e1245.x) - (_e3065.w * _e1245.z));
            let _e3076 = ((_e3065.w * _e1245.x) + (_e3065.z * _e1245.z));
            let _e3080 = (1.092548f * _e3072);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1245.y), (0.488603f * _e3076), (0.488603f * _e3072), (_e3080 * _e1245.y), ((1.092548f * _e1245.y) * _e3076), (0.315392f * (((3f * _e3076) * _e3076) - 1f)), (_e3080 * _e3076), (0.546274f * ((_e3072 * _e3072) - (_e1245.y * _e1245.y))));
            phi_12444_ = vec3<f32>(0f, 0f, 0f);
            phi_12443_ = 0i;
            loop {
                let _e3095 = phi_12444_;
                let _e3097 = phi_12443_;
                local_56 = _e3095;
                if (_e3097 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3101 = textureLoad(global_5, (vec2<i32>(496i, 256i) + vec2<i32>(_e3097, 0i)), 0i);
                    let _e3104 = local_8[_e3097];
                    phi_12444_ = (_e3095 + (_e3101.xyz * _e3104));
                    phi_12443_ = (_e3097 + 1i);
                }
            }
            let _e3109 = local_56;
            let _e3113 = global.member_29[1u];
            let _e3116 = reflect(-(_e1255), _e2984);
            let _e3133 = vec2<f32>(((atan2(((_e3065.z * _e3116.x) - (_e3065.w * _e3116.z)), -(((_e3065.w * _e3116.x) + (_e3065.z * _e3116.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e3116.y, -1f, 1f)) * 0.31830987f));
            let _e3134 = (_e2961 * 5f);
            let _e3136 = min(i32(_e3134), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3138 = local_6[_e3136];
            let _e3142 = ((_e3133 * vec2<f32>(_e3138.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3143 = floor(_e3142);
            let _e3144 = (_e3142 - _e3143);
            let _e3146 = i32(_e3143.x);
            let _e3148 = i32(_e3143.y);
            phi_12447_ = _e3146;
            if (_e3146 < 0i) {
                phi_12447_ = (_e3146 + _e3138.z);
            }
            let _e3153 = phi_12447_;
            phi_12448_ = _e3153;
            if (_e3153 >= _e3138.z) {
                phi_12448_ = (_e3153 - _e3138.z);
            }
            let _e3158 = phi_12448_;
            let _e3159 = (_e3158 + 1i);
            let _e3161 = select(_e3159, 0i, (_e3159 == _e3138.z));
            let _e3165 = min((_e3148 + 1i), (_e3138.w - 1i));
            let _e3166 = max(_e3148, 0i);
            let _e3167 = _e3138.xy;
            let _e3170 = textureLoad(global_5, (_e3167 + vec2<i32>(_e3158, _e3166)), 0i);
            let _e3174 = textureLoad(global_5, (_e3167 + vec2<i32>(_e3161, _e3166)), 0i);
            let _e3178 = textureLoad(global_5, (_e3167 + vec2<i32>(_e3158, _e3165)), 0i);
            let _e3182 = textureLoad(global_5, (_e3167 + vec2<i32>(_e3161, _e3165)), 0i);
            let _e3185 = vec3(_e3144.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e3193 = local_7[(_e3136 + 1i)];
            let _e3197 = ((_e3133 * vec2<f32>(_e3193.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e3198 = floor(_e3197);
            let _e3199 = (_e3197 - _e3198);
            let _e3201 = i32(_e3198.x);
            let _e3203 = i32(_e3198.y);
            phi_12454_ = _e3201;
            if (_e3201 < 0i) {
                phi_12454_ = (_e3201 + _e3193.z);
            }
            let _e3208 = phi_12454_;
            phi_12455_ = _e3208;
            if (_e3208 >= _e3193.z) {
                phi_12455_ = (_e3208 - _e3193.z);
            }
            let _e3213 = phi_12455_;
            let _e3214 = (_e3213 + 1i);
            let _e3216 = select(_e3214, 0i, (_e3214 == _e3193.z));
            let _e3220 = min((_e3203 + 1i), (_e3193.w - 1i));
            let _e3221 = max(_e3203, 0i);
            let _e3222 = _e3193.xy;
            let _e3225 = textureLoad(global_5, (_e3222 + vec2<i32>(_e3213, _e3221)), 0i);
            let _e3229 = textureLoad(global_5, (_e3222 + vec2<i32>(_e3216, _e3221)), 0i);
            let _e3233 = textureLoad(global_5, (_e3222 + vec2<i32>(_e3213, _e3220)), 0i);
            let _e3237 = textureLoad(global_5, (_e3222 + vec2<i32>(_e3216, _e3220)), 0i);
            let _e3240 = vec3(_e3199.x);
            phi_12498_ = (max(_e3109, vec3<f32>(0f, 0f, 0f)) * _e3113);
            phi_12486_ = _e3062.xy;
            phi_12462_ = (mix(mix(mix(_e3170.xyz, _e3174.xyz, _e3185), mix(_e3178.xyz, _e3182.xyz, _e3185), vec3(_e3144.y)), mix(mix(_e3225.xyz, _e3229.xyz, _e3240), mix(_e3233.xyz, _e3237.xyz, _e3240), vec3(_e3199.y)), vec3((_e3134 - f32(_e3136)))) * _e3113);
        } else {
            let _e3252 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2961) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e3265 = global.member_9;
            let _e3266 = _e3265.xyz;
            let _e3268 = global.member_8;
            let _e3269 = _e3268.xyz;
            let _e3277 = global.member_8[3u];
            let _e3278 = (mix(_e3266, _e3269, vec3(((_e1245.y * 0.5f) + 0.5f))) * _e3277);
            phi_12498_ = _e3278;
            phi_12486_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e3252.x * _e3252.x), exp2((-9.28f * _e2998))) * _e3252.x) + _e3252.y)) + _e3252.zw);
            phi_12462_ = mix((mix(_e3266, _e3269, vec3(((reflect(-(_e1255), _e2984).y * 0.5f) + 0.5f))) * _e3277), _e3278, vec3(_e2961));
        }
        let _e3290 = phi_12498_;
        let _e3292 = phi_12486_;
        let _e3294 = phi_12462_;
        phi_4011_ = _e2048;
        if _e2048 {
            let _e3297 = global.member_33[2u];
            phi_4011_ = (_e3297 > 0.5f);
        }
        let _e3300 = phi_4011_;
        phi_12507_ = _e3294;
        if _e3300 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3303 = global.member_31;
                    let _e3304 = _e3303.xyz;
                    let _e3307 = global.member_33[0u];
                    let _e3312 = global.member_31[3u];
                    let _e3321 = global.member_32[1u];
                    let _e3327 = global.member_32[0u];
                    let _e3330 = (((_e3327 * (1f - smoothstep((_e3307 * 0.5f), _e3307, abs((dot(_e3304, _e1253) - _e3312))))) * smoothstep(0.5f, 0.9f, dot(_e1260, _e3304))) * (1f - smoothstep((_e3321 * 0.5f), _e3321, _e2961)));
                    if (_e3330 <= 0f) {
                        phi_12483_ = _e3294;
                        break;
                    }
                    let _e3337 = global.member_32[3u];
                    let _e3339 = (_e1253 + ((_e1245 - (_e3304 * dot(_e1245, _e3304))) * _e3337));
                    let _e3341 = global.member_30;
                    let _e3346 = (_e3341 * vec4<f32>(_e3339.x, _e3339.y, _e3339.z, 1f));
                    let _e3358 = global.member_32[2u];
                    phi_12482_ = 0f;
                    phi_12481_ = vec3<f32>(0f, 0f, 0f);
                    phi_12480_ = 0i;
                    loop {
                        let _e3361 = phi_12482_;
                        let _e3363 = phi_12481_;
                        let _e3365 = phi_12480_;
                        local_57 = _e3363;
                        local_58 = _e3361;
                        if (_e3365 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e3367 = f32(_e3365);
                            let _e3372 = (_e3367 * 2.3999631f);
                            let _e3376 = global.member_33[1u];
                            let _e3381 = ((((vec2<f32>(_e3346.x, -(_e3346.y)) / vec2(_e3346.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e3372) * _e3376), sin(_e3372)) * (sqrt(((_e3367 + 0.5f) * 0.083333336f)) * (_e3358 * _e2961))));
                            let _e3383 = min(_e3381, (vec2<f32>(1f, 1f) - _e3381));
                            let _e3387 = smoothstep(0f, 0.04f, min(_e3383.x, _e3383.y));
                            let _e3389 = textureSampleLevel(global_23, global_6, clamp(_e3381, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e3390 = _e3389.xyz;
                            phi_12482_ = (_e3361 + (_e3389.w * _e3387));
                            phi_12481_ = (_e3363 + ((_e3390 / (vec3<f32>(1f, 1f, 1f) - min(_e3390, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e3387));
                            phi_12480_ = (_e3365 + 1i);
                        }
                    }
                    let _e3401 = local_57;
                    let _e3404 = local_58;
                    phi_12483_ = mix(_e3294, ((_e3401 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e3294 * (1f - (_e3404 * 0.083333336f)))), vec3(_e3330));
                    break;
                }
            }
            let _e3412 = phi_12483_;
            phi_12507_ = _e3412;
        }
        let _e3414 = phi_12507_;
        let _e3419 = ((_e2966 * _e3292.x) + vec3(_e3292.y));
        let _e3426 = (_e3053 + (((((vec3<f32>(1f, 1f, 1f) - _e3419) * _e2964) * _e3290) + (_e3419 * _e3414)) * _e2134));
        let _e3429 = global.member_13[3u];
        phi_12717_ = _e3426;
        if (_e3429 > 0.5f) {
            let _e3432 = global.member_11;
            let _e3437 = global.member_11[3u];
            let _e3439 = global_3;
            let _e3440 = _e3439.xy;
            let _e3442 = global.member_12;
            let _e3447 = global.member_13;
            let _e3450 = clamp(floor((_e3440 * _e3442.xy)), vec2<f32>(0f, 0f), (_e3447.xy - vec2<f32>(1f, 1f)));
            let _e3455 = global.member_12[2u];
            let _e3459 = global.member_12[3u];
            let _e3464 = global.member_13[2u];
            let _e3469 = global.member_13[1u];
            let _e3475 = global.member_13[0u];
            let _e3479 = u32(((((clamp(floor(((log2(max((dot(_e3432.xyz, _e1253) + _e3437), 0.000001f)) * _e3455) + _e3459)), 0f, (_e3464 - 1f)) * _e3469) + _e3450.y) * _e3475) + _e3450.x));
            let _e3486 = global_21.member[(_e3479 >> bitcast<u32>(2i))][(_e3479 & 3u)];
            let _e3487 = (_e3486 & 65535u);
            phi_12662_ = _e3426;
            phi_12543_ = _e3487;
            loop {
                let _e3491 = phi_12662_;
                let _e3493 = phi_12543_;
                local_79 = _e3491;
                if (_e3493 < (_e3487 + (_e3486 >> bitcast<u32>(16i)))) {
                    let _e3496 = (_e3493 / 3u);
                    let _e3503 = global_22.member[(_e3496 >> bitcast<u32>(2i))][(_e3496 & 3u)];
                    let _e3509 = ((_e3503 >> bitcast<u32>(((_e3493 - (_e3496 * 3u)) * 10u))) & 1023u);
                    let _e3512 = global_17.member[_e3509];
                    let _e3514 = (_e3512.xyz - _e1253);
                    let _e3515 = dot(_e3514, _e3514);
                    let _e3517 = (_e3515 * _e3512.w);
                    let _e3520 = clamp((1f - (_e3517 * _e3517)), 0f, 1f);
                    let _e3523 = (_e3514 * inverseSqrt(max(_e3515, 0.00000001f)));
                    let _e3526 = global_19.member[_e3509];
                    let _e3529 = global_20.member[_e3509];
                    let _e3537 = clamp(((dot(-(_e3523), _e3529.xyz) * _e3526.w) + _e3529.w), 0f, 1f);
                    let _e3544 = (_e3526.xyz * ((((_e3520 * _e3520) * _e3537) * _e3537) / max(_e3515, 0.0001f)));
                    phi_12660_ = _e3544;
                    if _e1263 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3548 = global.member_21[2u];
                                let _e3549 = u32(_e3548);
                                if (_e3509 < _e3549) {
                                    let _e3553 = global.member_26[_e3509];
                                    let _e3556 = global.member_15[_e3509];
                                    let _e3565 = (_e3553.z * max((_e3556 * vec4<f32>(_e1253.x, _e1253.y, _e1253.z, 1f)).w, 0f));
                                    let _e3568 = global.member_25[0u];
                                    let _e3574 = global.member_25[1u];
                                    let _e3577 = ((_e1253 + (_e1260 * (_e3565 * _e3568))) + (_e3523 * (_e3565 * _e3574)));
                                    let _e3582 = (_e3556 * vec4<f32>(_e3577.x, _e3577.y, _e3577.z, 1f));
                                    if (_e3582.w <= 0f) {
                                        phi_12580_ = 1f;
                                        break;
                                    }
                                    let _e3587 = (_e3582.xyz / vec3(_e3582.w));
                                    let _e3589 = (_e3587.x < 0f);
                                    phi_9826_ = _e3589;
                                    if !(_e3589) {
                                        phi_9826_ = (_e3587.x > 1f);
                                    }
                                    let _e3593 = phi_9826_;
                                    phi_9833_ = _e3593;
                                    if !(_e3593) {
                                        phi_9833_ = (_e3587.y < 0f);
                                    }
                                    let _e3598 = phi_9833_;
                                    phi_9840_ = _e3598;
                                    if !(_e3598) {
                                        phi_9840_ = (_e3587.y > 1f);
                                    }
                                    let _e3603 = phi_9840_;
                                    phi_9847_ = _e3603;
                                    if !(_e3603) {
                                        phi_9847_ = (_e3587.z > 1f);
                                    }
                                    let _e3608 = phi_9847_;
                                    if _e3608 {
                                        phi_12580_ = 1f;
                                        break;
                                    }
                                    let _e3611 = _e3553.xy;
                                    let _e3613 = global.member_23;
                                    let _e3614 = _e3613.zw;
                                    let _e3617 = global.member_25[3u];
                                    let _e3619 = (_e3611 + (_e3587.xy * _e3614));
                                    let _e3621 = global.member_22;
                                    let _e3622 = _e3621.xy;
                                    let _e3623 = (_e3622 * 0.5f);
                                    let _e3624 = (_e3611 + _e3623);
                                    let _e3626 = ((_e3611 + _e3614) - _e3623);
                                    let _e3631 = vec4<f32>(_e3624.x, _e3624.y, _e3626.x, _e3626.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3635 = global.member_25[2u];
                                            let _e3636 = i32(_e3635);
                                            if (_e3636 > 0i) {
                                                let _e3641 = global.member_10[3u];
                                                let _e3649 = (fract((52.982918f * fract(dot((_e3440 + vec2((5.588238f * _e3641))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12579_ = vec2<f32>(cos(_e3649), sin(_e3649));
                                                phi_12577_ = 0f;
                                                phi_12576_ = 0f;
                                                phi_12575_ = 0i;
                                                loop {
                                                    let _e3656 = phi_12579_;
                                                    let _e3658 = phi_12577_;
                                                    let _e3660 = phi_12576_;
                                                    let _e3662 = phi_12575_;
                                                    local_59 = _e3660;
                                                    local_60 = _e3658;
                                                    if (_e3662 < _e3636) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3666 = ((f32(_e3662) + 0.5f) * (1f / f32(_e3636)));
                                                        let _e3670 = (1f - (0.5f * _e3666));
                                                        let _e3675 = clamp((_e3619 + ((_e3656 * sqrt(_e3666)) * (_e3622 * _e3617))), _e3631.xy, _e3631.zw);
                                                        let _e3680 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3675.x, _e3675.y, _e3587.z).xy, _e3587.z);
                                                        phi_12579_ = vec2<f32>(((_e3656.x * -0.7373688f) - (_e3656.y * 0.6754903f)), ((_e3656.x * 0.6754903f) + (_e3656.y * -0.7373688f)));
                                                        phi_12577_ = (_e3658 + _e3670);
                                                        phi_12576_ = (_e3660 + (_e3670 * _e3680));
                                                        phi_12575_ = (_e3662 + 1i);
                                                    }
                                                }
                                                let _e3695 = local_59;
                                                let _e3697 = local_60;
                                                phi_12578_ = (_e3695 / _e3697);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3702 = global.member_22[2u];
                                                    let _e3703 = i32(_e3702);
                                                    if (_e3703 <= 0i) {
                                                        let _e3707 = clamp(_e3619, _e3631.xy, _e3631.zw);
                                                        let _e3712 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3707.x, _e3707.y, _e3587.z).xy, _e3587.z);
                                                        phi_12574_ = _e3712;
                                                        break;
                                                    }
                                                    let _e3714 = ((_e3619 / _e3622) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3715 = floor(_e3714);
                                                    let _e3716 = (_e3714 - _e3715);
                                                    let _e3718 = (_e3703 == 1i);
                                                    if _e3718 {
                                                        let _e3719 = (_e3716 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3719);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3719);
                                                        let _e3725 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3716) / _e3725) - vec2<f32>(1f, 1f));
                                                        let _e3729 = local_2[1i];
                                                        local_3[1i] = ((_e3716 / _e3729) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3733 = (_e3716 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3733);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3733);
                                                        let _e3741 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3716 * 2f)) / _e3741) - vec2<f32>(2f, 2f));
                                                        let _e3746 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3716) / _e3746);
                                                        let _e3749 = local_2[2i];
                                                        local_3[2i] = ((_e3716 / _e3749) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3754 = select(3i, 2i, _e3718);
                                                    phi_12567_ = 0f;
                                                    phi_12564_ = 0i;
                                                    loop {
                                                        let _e3756 = phi_12567_;
                                                        let _e3758 = phi_12564_;
                                                        local_61 = _e3756;
                                                        if (_e3758 < _e3754) {
                                                            phi_12573_ = _e3756;
                                                            phi_12570_ = 0i;
                                                            loop {
                                                                let _e3761 = phi_12573_;
                                                                let _e3763 = phi_12570_;
                                                                local_77 = _e3761;
                                                                if (_e3763 < _e3754) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3767 = local_3[_e3763][0u];
                                                                    let _e3770 = local_3[_e3758][1u];
                                                                    let _e3776 = clamp((_e3622 * ((_e3715 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3767, _e3770))), _e3631.xy, _e3631.zw);
                                                                    let _e3779 = local_2[_e3763][0u];
                                                                    let _e3782 = local_2[_e3758][1u];
                                                                    let _e3788 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3776.x, _e3776.y, _e3587.z).xy, _e3587.z);
                                                                    phi_12573_ = (_e3761 + ((_e3779 * _e3782) * _e3788));
                                                                    phi_12570_ = (_e3763 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4480 = local_77;
                                                            phi_12567_ = _e4480;
                                                            phi_12564_ = (_e3758 + 1i);
                                                        }
                                                    }
                                                    let _e3794 = local_61;
                                                    phi_12574_ = (_e3794 * select(0.0069444445f, 0.0625f, _e3718));
                                                    break;
                                                }
                                            }
                                            let _e3797 = phi_12574_;
                                            phi_12578_ = _e3797;
                                            break;
                                        }
                                    }
                                    let _e3799 = phi_12578_;
                                    phi_12580_ = _e3799;
                                    break;
                                }
                                let _e3800 = (_e3509 - _e3549);
                                let _e3803 = global.member_21[3u];
                                if (_e3800 >= u32(_e3803)) {
                                    phi_12580_ = 1f;
                                    break;
                                }
                                let _e3808 = global.member_27[_e3800];
                                let _e3811 = global.member_28[_e3800];
                                let _e3813 = _e3808.xyz;
                                let _e3816 = (_e3808.w * length((_e1253 - _e3813)));
                                let _e3819 = global.member_25[0u];
                                let _e3825 = global.member_25[1u];
                                let _e3829 = (((_e1253 + (_e1260 * (_e3816 * _e3819))) + (_e3523 * (_e3816 * _e3825))) - _e3813);
                                let _e3830 = abs(_e3829);
                                let _e3833 = (_e3830.x >= _e3830.y);
                                phi_9919_ = _e3833;
                                if _e3833 {
                                    phi_9919_ = (_e3830.x >= _e3830.z);
                                }
                                let _e3837 = phi_9919_;
                                if _e3837 {
                                    phi_12546_ = select(1i, 0i, (_e3829.x > 0f));
                                    phi_12544_ = _e3830.x;
                                } else {
                                    let _e3842 = (_e3830.y >= _e3830.z);
                                    if _e3842 {
                                        phi_12547_ = select(3i, 2i, (_e3829.y > 0f));
                                    } else {
                                        phi_12547_ = select(5i, 4i, (_e3829.z > 0f));
                                    }
                                    let _e3850 = phi_12547_;
                                    phi_12546_ = _e3850;
                                    phi_12544_ = select(_e3830.z, _e3830.y, _e3842);
                                }
                                let _e3853 = phi_12546_;
                                let _e3855 = phi_12544_;
                                if (_e3855 <= 0f) {
                                    phi_12580_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3858 = local_4[_e3853];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3861 = local_5[_e3853];
                                let _e3866 = global.member_24[2u];
                                let _e3869 = (vec2<f32>(dot(_e3829, _e3858), dot(_e3829, _e3861)) / vec2((_e3855 * _e3866)));
                                let _e3873 = (_e3811.z + (_e3811.w / _e3855));
                                if (_e3873 > 1f) {
                                    phi_12580_ = 1f;
                                    break;
                                }
                                let _e3888 = global.member_24;
                                let _e3889 = _e3888.xy;
                                let _e3891 = (_e3811.xy + (vec2<f32>(f32((_e3853 - (i32(floor((f32(_e3853) / f32(3i)))) * 3i))), f32((_e3853 / 3i))) * _e3889));
                                let _e3901 = global.member_25[3u];
                                let _e3903 = (_e3891 + (vec2<f32>((0.5f + (0.5f * _e3869.x)), (0.5f - (0.5f * _e3869.y))) * _e3889));
                                let _e3905 = global.member_22;
                                let _e3906 = _e3905.xy;
                                let _e3907 = (_e3906 * 0.5f);
                                let _e3908 = (_e3891 + _e3907);
                                let _e3910 = ((_e3891 + _e3889) - _e3907);
                                let _e3915 = vec4<f32>(_e3908.x, _e3908.y, _e3910.x, _e3910.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3919 = global.member_25[2u];
                                        let _e3920 = i32(_e3919);
                                        if (_e3920 > 0i) {
                                            let _e3925 = global.member_10[3u];
                                            let _e3933 = (fract((52.982918f * fract(dot((_e3440 + vec2((5.588238f * _e3925))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12563_ = vec2<f32>(cos(_e3933), sin(_e3933));
                                            phi_12561_ = 0f;
                                            phi_12560_ = 0f;
                                            phi_12559_ = 0i;
                                            loop {
                                                let _e3940 = phi_12563_;
                                                let _e3942 = phi_12561_;
                                                let _e3944 = phi_12560_;
                                                let _e3946 = phi_12559_;
                                                local_62 = _e3944;
                                                local_63 = _e3942;
                                                if (_e3946 < _e3920) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3950 = ((f32(_e3946) + 0.5f) * (1f / f32(_e3920)));
                                                    let _e3954 = (1f - (0.5f * _e3950));
                                                    let _e3959 = clamp((_e3903 + ((_e3940 * sqrt(_e3950)) * (_e3906 * _e3901))), _e3915.xy, _e3915.zw);
                                                    let _e3964 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3959.x, _e3959.y, _e3873).xy, _e3873);
                                                    phi_12563_ = vec2<f32>(((_e3940.x * -0.7373688f) - (_e3940.y * 0.6754903f)), ((_e3940.x * 0.6754903f) + (_e3940.y * -0.7373688f)));
                                                    phi_12561_ = (_e3942 + _e3954);
                                                    phi_12560_ = (_e3944 + (_e3954 * _e3964));
                                                    phi_12559_ = (_e3946 + 1i);
                                                }
                                            }
                                            let _e3979 = local_62;
                                            let _e3981 = local_63;
                                            phi_12562_ = (_e3979 / _e3981);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3986 = global.member_22[2u];
                                                let _e3987 = i32(_e3986);
                                                if (_e3987 <= 0i) {
                                                    let _e3991 = clamp(_e3903, _e3915.xy, _e3915.zw);
                                                    let _e3996 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3991.x, _e3991.y, _e3873).xy, _e3873);
                                                    phi_12558_ = _e3996;
                                                    break;
                                                }
                                                let _e3998 = ((_e3903 / _e3906) + vec2<f32>(0.5f, 0.5f));
                                                let _e3999 = floor(_e3998);
                                                let _e4000 = (_e3998 - _e3999);
                                                let _e4002 = (_e3987 == 1i);
                                                if _e4002 {
                                                    let _e4003 = (_e4000 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e4003);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e4003);
                                                    let _e4009 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e4000) / _e4009) - vec2<f32>(1f, 1f));
                                                    let _e4013 = local[1i];
                                                    local_1[1i] = ((_e4000 / _e4013) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4017 = (_e4000 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e4017);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e4017);
                                                    let _e4025 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e4000 * 2f)) / _e4025) - vec2<f32>(2f, 2f));
                                                    let _e4030 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e4000) / _e4030);
                                                    let _e4033 = local[2i];
                                                    local_1[2i] = ((_e4000 / _e4033) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4038 = select(3i, 2i, _e4002);
                                                phi_12551_ = 0f;
                                                phi_12548_ = 0i;
                                                loop {
                                                    let _e4040 = phi_12551_;
                                                    let _e4042 = phi_12548_;
                                                    local_64 = _e4040;
                                                    if (_e4042 < _e4038) {
                                                        phi_12557_ = _e4040;
                                                        phi_12554_ = 0i;
                                                        loop {
                                                            let _e4045 = phi_12557_;
                                                            let _e4047 = phi_12554_;
                                                            local_78 = _e4045;
                                                            if (_e4047 < _e4038) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4051 = local_1[_e4047][0u];
                                                                let _e4054 = local_1[_e4042][1u];
                                                                let _e4060 = clamp((_e3906 * ((_e3999 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4051, _e4054))), _e3915.xy, _e3915.zw);
                                                                let _e4063 = local[_e4047][0u];
                                                                let _e4066 = local[_e4042][1u];
                                                                let _e4072 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4060.x, _e4060.y, _e3873).xy, _e3873);
                                                                phi_12557_ = (_e4045 + ((_e4063 * _e4066) * _e4072));
                                                                phi_12554_ = (_e4047 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4499 = local_78;
                                                        phi_12551_ = _e4499;
                                                        phi_12548_ = (_e4042 + 1i);
                                                    }
                                                }
                                                let _e4078 = local_64;
                                                phi_12558_ = (_e4078 * select(0.0069444445f, 0.0625f, _e4002));
                                                break;
                                            }
                                        }
                                        let _e4081 = phi_12558_;
                                        phi_12562_ = _e4081;
                                        break;
                                    }
                                }
                                let _e4083 = phi_12562_;
                                phi_12580_ = _e4083;
                                break;
                            }
                        }
                        let _e4085 = phi_12580_;
                        phi_12660_ = (_e3544 * _e4085);
                    }
                    let _e4088 = phi_12660_;
                    let _e4090 = normalize((_e3523 + _e1255));
                    let _e4092 = clamp(dot(_e1245, _e3523), 0f, 1f);
                    let _e4094 = clamp(dot(_e1245, _e4090), 0f, 1f);
                    let _e4100 = (_e2966 + (_e3003 * pow((1f - clamp(dot(_e1255, _e4090), 0f, 1f)), 5f)));
                    let _e4103 = (((_e4094 * _e4094) * _e3008) + 1f);
                    local_76 = (_e3491 + (((((vec3<f32>(1f, 1f, 1f) - _e4100) * _e2964) + ((_e4100 * ((_e3006 / ((3.1415927f * _e4103) * _e4103)) * (0.5f / max(((_e4092 * _e3018) + (_e2998 * sqrt((((_e4092 * _e4092) * _e3015) + _e3006)))), 0.00001f)))) * 3.1415927f)) * _e4092) * _e4088));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4466 = local_76;
                    phi_12662_ = _e4466;
                    phi_12543_ = (_e3493 + bitcast<u32>(1i));
                }
            }
            let _e4510 = local_79;
            phi_12717_ = _e4510;
        }
        let _e4128 = phi_12717_;
        phi_12714_ = _e4128;
    }
    let _e4130 = phi_12714_;
    let _e4133 = global_9.member_1[1u];
    let _e4137 = global_9.member_5;
    let _e4139 = textureSample(global_30, global_6, _e273);
    let _e4142 = global_28;
    let _e4148 = -(length(_e1254));
    let _e4151 = global.member_7[3u];
    let _e4157 = global.member_9[3u];
    phi_12763_ = (1f - exp((_e4148 * _e4151)));
    if (_e4157 != 0f) {
        let _e4161 = (_e4157 * (_e1253 - _e1252).y);
        if (abs(_e4161) < 0.0001f) {
            phi_12760_ = (1f - (0.5f * _e4161));
        } else {
            phi_12760_ = ((1f - exp(min(-(_e4161), 60f))) / _e4161);
        }
        let _e4172 = phi_12760_;
        let _e4176 = global.member_6[1u];
        let _e4179 = global.member_6[3u];
        phi_12763_ = (1f - exp(((_e4148 * (_e4151 * exp(min((-(_e4157) * (_e4176 - _e4179)), 30f)))) * _e4172)));
    }
    let _e4190 = phi_12763_;
    let _e4192 = global.member_7;
    let _e4195 = mix((mix(_e4130, _e2040, vec3(_e4133)) + ((_e4137.xyz * _e4139.xyz) * (vec3<f32>(1f, 1f, 1f) + _e4142.yzw))), _e4192.xyz, vec3(_e4190));
    let _e4198 = global.member_33[3u];
    phi_12764_ = _e4195;
    if (_e4198 > 0.5f) {
        phi_12764_ = (_e4195 / (vec3<f32>(1f, 1f, 1f) + _e4195));
    }
    let _e4203 = phi_12764_;
    global_31 = vec4<f32>(_e4203.x, _e4203.y, _e4203.z, _e450);
    let _e4208 = global_33;
    let _e4209 = global_34;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4209.w <= 0f) {
                phi_12889_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12889_ = (((_e4209.xy / vec2(_e4209.w)) - (_e4208.xy / vec2(_e4208.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4223 = phi_12889_;
    global_32 = _e4223;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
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
    global_33 = param_12;
    global_34 = param_13;
    function_();
    let _e30 = global_31;
    let _e31 = global_32;
    return FragmentOutput(_e30, _e31);
}
