// Generated from mesh_lite.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 261ae2911a7373ca
// glsl-fnv1a64: 583b38992d573e56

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

struct type_39 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_45 {
    member: array<vec4<f32>, 1024>,
}

struct type_49 {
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
@group(2) @binding(14) 
var global_4: texture_2d<f32>;
@group(2) @binding(17) 
var global_5: sampler;
@group(2) @binding(15) 
var global_6: texture_2d<f32>;
@group(2) @binding(23) 
var global_7: sampler;
@group(2) @binding(2) 
var<uniform> global_8: type_39;
var<private> global_9: vec3<f32>;
var<private> global_10: vec4<f32>;
var<private> global_11: vec3<f32>;
var<private> global_12: vec3<f32>;
var<private> global_13: vec3<f32>;
var<private> global_14: vec3<f32>;
@group(2) @binding(11) 
var global_15: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_16: type_45;
var<private> global_17: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_18: type_45;
@group(2) @binding(5) 
var<uniform> global_19: type_45;
@group(2) @binding(6) 
var<uniform> global_20: type_49;
@group(2) @binding(7) 
var<uniform> global_21: type_49;
@group(2) @binding(12) 
var global_22: texture_2d<f32>;
var<private> global_23: vec2<f32>;
@group(2) @binding(9) 
var global_24: texture_2d<f32>;
var<private> global_25: vec4<f32>;
var<private> global_26: bool;
var<private> global_27: vec4<f32>;
@group(2) @binding(10) 
var global_28: texture_2d<f32>;
@group(2) @binding(13) 
var global_29: texture_2d<f32>;
var<private> global_30: vec4<f32>;
var<private> global_31: vec2<f32>;
var<private> global_32: vec4<f32>;
var<private> global_33: vec4<f32>;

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
    var phi_11470_: vec2<f32>;
    var phi_11471_: vec2<f32>;
    var phi_11472_: vec2<f32>;
    var phi_11473_: vec2<f32>;
    var phi_11474_: vec2<f32>;
    var phi_11475_: vec2<f32>;
    var phi_11476_: vec2<f32>;
    var phi_11477_: vec2<f32>;
    var phi_11478_: vec2<f32>;
    var phi_11479_: vec4<f32>;
    var phi_11480_: vec4<f32>;
    var phi_11481_: vec4<f32>;
    var phi_11652_: vec4<f32>;
    var phi_11630_: vec2<f32>;
    var phi_11603_: vec4<f32>;
    var phi_11583_: vec2<f32>;
    var phi_11558_: vec4<f32>;
    var phi_11539_: vec2<f32>;
    var phi_11520_: vec3<f32>;
    var phi_11500_: vec3<f32>;
    var phi_11482_: vec4<f32>;
    var phi_11485_: vec3<f32>;
    var phi_11483_: f32;
    var local_22: vec3<f32>;
    var phi_12379_: vec2<f32>;
    var phi_12313_: f32;
    var phi_11796_: vec3<f32>;
    var phi_11488_: vec3<f32>;
    var phi_11515_: vec3<f32>;
    var phi_12204_: vec4<f32>;
    var phi_11497_: vec3<f32>;
    var phi_11489_: vec3<f32>;
    var phi_11491_: vec2<f32>;
    var phi_11492_: vec3<f32>;
    var phi_11677_: vec3<f32>;
    var phi_11676_: vec3<f32>;
    var phi_11570_: vec2<f32>;
    var phi_11571_: vec3<f32>;
    var phi_11621_: vec3<f32>;
    var phi_11614_: vec2<f32>;
    var phi_11615_: vec3<f32>;
    var phi_11670_: vec3<f32>;
    var phi_11663_: vec2<f32>;
    var phi_11664_: vec3<f32>;
    var phi_11671_: vec3<f32>;
    var phi_11675_: vec3<f32>;
    var phi_11672_: f32;
    var phi_3482_: bool;
    var phi_12457_: vec3<f32>;
    var phi_11678_: i32;
    var phi_6063_: bool;
    var local_23: i32;
    var local_24: i32;
    var phi_11680_: f32;
    var local_25: i32;
    var local_26: i32;
    var phi_6253_: bool;
    var phi_6260_: bool;
    var phi_6267_: bool;
    var local_27: i32;
    var local_28: i32;
    var local_29: i32;
    var local_30: f32;
    var phi_11697_: vec2<f32>;
    var phi_11695_: f32;
    var phi_11694_: f32;
    var phi_11693_: i32;
    var local_31: f32;
    var local_32: f32;
    var phi_11685_: f32;
    var phi_11682_: i32;
    var phi_11691_: f32;
    var phi_11688_: i32;
    var local_33: f32;
    var phi_11692_: f32;
    var phi_11696_: f32;
    var phi_11698_: f32;
    var local_34: i32;
    var local_35: i32;
    var local_36: i32;
    var local_37: bool;
    var phi_11709_: f32;
    var phi_6739_: bool;
    var phi_6746_: bool;
    var phi_6753_: bool;
    var local_38: f32;
    var phi_11727_: vec2<f32>;
    var phi_11725_: f32;
    var phi_11724_: f32;
    var phi_11723_: i32;
    var local_39: f32;
    var local_40: f32;
    var phi_11715_: f32;
    var phi_11712_: i32;
    var phi_11721_: f32;
    var phi_11718_: i32;
    var local_41: f32;
    var phi_11722_: f32;
    var phi_11726_: f32;
    var phi_11728_: f32;
    var phi_11754_: f32;
    var phi_11751_: vec3<f32>;
    var phi_11753_: f32;
    var phi_11750_: vec3<f32>;
    var phi_11756_: vec3<f32>;
    var phi_11755_: f32;
    var phi_12511_: f32;
    var phi_12438_: vec3<f32>;
    var phi_12060_: vec4<f32>;
    var phi_12148_: vec4<f32>;
    var phi_12149_: vec4<f32>;
    var phi_12150_: vec4<f32>;
    var phi_12151_: f32;
    var phi_12176_: vec4<f32>;
    var phi_12188_: vec4<f32>;
    var phi_12189_: vec4<f32>;
    var phi_12190_: vec4<f32>;
    var phi_12250_: f32;
    var phi_12614_: f32;
    var phi_12280_: vec4<f32>;
    var phi_12294_: vec4<f32>;
    var phi_12295_: vec4<f32>;
    var phi_12296_: vec4<f32>;
    var phi_12447_: f32;
    var phi_12429_: f32;
    var phi_12496_: vec3<f32>;
    var phi_12495_: vec3<f32>;
    var phi_12500_: f32;
    var phi_12499_: f32;
    var phi_12628_: vec3<f32>;
    var phi_12532_: vec3<f32>;
    var phi_12531_: i32;
    var local_42: vec3<f32>;
    var phi_12535_: i32;
    var phi_12536_: i32;
    var phi_12542_: i32;
    var phi_12543_: i32;
    var phi_12586_: vec3<f32>;
    var phi_12574_: vec2<f32>;
    var phi_12550_: vec3<f32>;
    var phi_4033_: bool;
    var phi_12570_: f32;
    var phi_12569_: vec3<f32>;
    var phi_12568_: i32;
    var local_43: vec3<f32>;
    var local_44: f32;
    var phi_12571_: vec3<f32>;
    var phi_12595_: vec3<f32>;
    var phi_12790_: vec3<f32>;
    var phi_12661_: u32;
    var phi_9991_: bool;
    var phi_9998_: bool;
    var phi_10005_: bool;
    var phi_10012_: bool;
    var phi_12697_: vec2<f32>;
    var phi_12695_: f32;
    var phi_12694_: f32;
    var phi_12693_: i32;
    var local_45: f32;
    var local_46: f32;
    var phi_12685_: f32;
    var phi_12682_: i32;
    var phi_12691_: f32;
    var phi_12688_: i32;
    var local_47: f32;
    var phi_12692_: f32;
    var phi_12696_: f32;
    var phi_10084_: bool;
    var phi_12665_: i32;
    var phi_12664_: i32;
    var phi_12662_: f32;
    var phi_12681_: vec2<f32>;
    var phi_12679_: f32;
    var phi_12678_: f32;
    var phi_12677_: i32;
    var local_48: f32;
    var local_49: f32;
    var phi_12669_: f32;
    var phi_12666_: i32;
    var phi_12675_: f32;
    var phi_12672_: i32;
    var local_50: f32;
    var phi_12676_: f32;
    var phi_12680_: f32;
    var phi_12698_: f32;
    var phi_12788_: vec3<f32>;
    var phi_12853_: vec3<f32>;
    var phi_12834_: vec3<f32>;
    var phi_12833_: i32;
    var local_51: vec3<f32>;
    var phi_12835_: vec3<f32>;
    var phi_12852_: vec3<f32>;
    var phi_12848_: u32;
    var phi_7763_: bool;
    var phi_7770_: bool;
    var phi_7777_: bool;
    var phi_7784_: bool;
    var phi_12945_: vec2<f32>;
    var phi_12943_: f32;
    var phi_12942_: f32;
    var phi_12941_: i32;
    var local_52: f32;
    var local_53: f32;
    var phi_12933_: f32;
    var phi_12930_: i32;
    var phi_12939_: f32;
    var phi_12936_: i32;
    var local_54: f32;
    var phi_12940_: f32;
    var phi_12944_: f32;
    var phi_7856_: bool;
    var phi_12913_: i32;
    var phi_12912_: i32;
    var phi_12910_: f32;
    var phi_12929_: vec2<f32>;
    var phi_12927_: f32;
    var phi_12926_: f32;
    var phi_12925_: i32;
    var local_55: f32;
    var local_56: f32;
    var phi_12917_: f32;
    var phi_12914_: i32;
    var phi_12923_: f32;
    var phi_12920_: i32;
    var local_57: f32;
    var phi_12924_: f32;
    var phi_12928_: f32;
    var phi_12946_: f32;
    var phi_13015_: vec3<f32>;
    var phi_12850_: vec3<f32>;
    var phi_12849_: vec3<f32>;
    var phi_12904_: f32;
    var phi_12907_: f32;
    var phi_12908_: vec3<f32>;
    var phi_12909_: vec2<f32>;
    var local_58: vec2<f32>;
    var local_59: f32;
    var local_60: f32;
    var local_61: vec3<f32>;
    var local_62: f32;
    var local_63: f32;
    var local_64: vec3<f32>;
    var local_65: vec3<f32>;
    var local_66: f32;
    var local_67: f32;
    var local_68: vec3<f32>;

    let _e248 = global_8.member_2;
    let _e250 = global_23;
    let _e254 = global_8.member_2[2u];
    let _e257 = global_8.member_3;
    let _e262 = global_8.member_3[2u];
    let _e264 = vec2<f32>((dot(_e248.xy, _e250) + _e254), (dot(_e257.xy, _e250) + _e262));
    let _e267 = global_8.member_7[0u];
    let _e268 = (_e267 > 0f);
    if _e268 {
        let _e272 = global_8.member_7[1u];
        let _e273 = global_12;
        let _e274 = global_13;
        let _e275 = global_14;
        let _e278 = global_9;
        let _e281 = normalize((transpose(mat3x3<f32>(_e273, _e274, _e275)) * normalize(_e278)));
        let _e284 = max((abs(_e281) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e285 = (_e284 * _e284);
        let _e293 = (_e285 / vec3(max(((_e285.x + _e285.y) + _e285.z), 0.00000001f)));
        let _e294 = global_11;
        let _e295 = (_e294 * _e267);
        let _e296 = dpdx(_e294);
        let _e297 = (_e296 * _e267);
        let _e298 = dpdy(_e294);
        let _e299 = (_e298 * _e267);
        let _e301 = global_8.member_7;
        let _e302 = _e301.zw;
        let _e305 = ((_e272 > 0.5f) && (_e272 < 1.5f));
        if _e305 {
            phi_11470_ = _e295.yz;
        } else {
            phi_11470_ = vec2<f32>(_e295.z, -(_e295.y));
        }
        let _e312 = phi_11470_;
        let _e313 = (_e312 + _e302);
        let _e314 = (_e272 > 1.5f);
        if _e314 {
            phi_11471_ = _e295.zx;
        } else {
            phi_11471_ = _e295.xz;
        }
        let _e318 = phi_11471_;
        let _e319 = (_e318 + _e302);
        if _e305 {
            phi_11472_ = _e295.yx;
        } else {
            phi_11472_ = vec2<f32>(_e295.x, -(_e295.y));
        }
        let _e326 = phi_11472_;
        let _e327 = (_e326 + _e302);
        if _e305 {
            phi_11473_ = _e297.yz;
        } else {
            phi_11473_ = vec2<f32>(_e297.z, -(_e297.y));
        }
        let _e334 = phi_11473_;
        if _e305 {
            phi_11474_ = _e299.yz;
        } else {
            phi_11474_ = vec2<f32>(_e299.z, -(_e299.y));
        }
        let _e341 = phi_11474_;
        let _e346 = vec4<f32>(_e334.x, _e334.y, _e341.x, _e341.y);
        if _e314 {
            phi_11475_ = _e297.zx;
        } else {
            phi_11475_ = _e297.xz;
        }
        let _e350 = phi_11475_;
        if _e314 {
            phi_11476_ = _e299.zx;
        } else {
            phi_11476_ = _e299.xz;
        }
        let _e354 = phi_11476_;
        let _e359 = vec4<f32>(_e350.x, _e350.y, _e354.x, _e354.y);
        if _e305 {
            phi_11477_ = _e297.yx;
        } else {
            phi_11477_ = vec2<f32>(_e297.x, -(_e297.y));
        }
        let _e366 = phi_11477_;
        if _e305 {
            phi_11478_ = _e299.yx;
        } else {
            phi_11478_ = vec2<f32>(_e299.x, -(_e299.y));
        }
        let _e373 = phi_11478_;
        let _e378 = vec4<f32>(_e366.x, _e366.y, _e373.x, _e373.y);
        phi_11479_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e293.x > 0f) {
            let _e383 = textureSampleGrad(global_24, global_5, _e313, _e346.xy, _e346.zw);
            phi_11479_ = (_e383 * _e293.x);
        }
        let _e386 = phi_11479_;
        phi_11480_ = _e386;
        if (_e293.y > 0f) {
            let _e391 = textureSampleGrad(global_24, global_5, _e319, _e359.xy, _e359.zw);
            phi_11480_ = (_e386 + (_e391 * _e293.y));
        }
        let _e395 = phi_11480_;
        phi_11481_ = _e395;
        if (_e293.z > 0f) {
            let _e400 = textureSampleGrad(global_24, global_5, _e327, _e378.xy, _e378.zw);
            phi_11481_ = (_e395 + (_e400 * _e293.z));
        }
        let _e404 = phi_11481_;
        phi_11652_ = _e378;
        phi_11630_ = _e327;
        phi_11603_ = _e359;
        phi_11583_ = _e319;
        phi_11558_ = _e346;
        phi_11539_ = _e313;
        phi_11520_ = _e293;
        phi_11500_ = _e281;
        phi_11482_ = _e404;
    } else {
        let _e269 = textureSample(global_24, global_5, _e264);
        phi_11652_ = vec4<f32>();
        phi_11630_ = vec2<f32>();
        phi_11603_ = vec4<f32>();
        phi_11583_ = vec2<f32>();
        phi_11558_ = vec4<f32>();
        phi_11539_ = vec2<f32>();
        phi_11520_ = vec3<f32>();
        phi_11500_ = vec3<f32>();
        phi_11482_ = _e269;
    }
    let _e406 = phi_11652_;
    let _e408 = phi_11630_;
    let _e410 = phi_11603_;
    let _e412 = phi_11583_;
    let _e414 = phi_11558_;
    let _e416 = phi_11539_;
    let _e418 = phi_11520_;
    let _e420 = phi_11500_;
    let _e422 = phi_11482_;
    let _e423 = global_25;
    let _e424 = _e423.xyz;
    let _e426 = global_8.member;
    let _e429 = _e422.xyz;
    let _e430 = ((_e424 * _e426.xyz) * _e429);
    let _e432 = global_25[3u];
    let _e435 = global_8.member[3u];
    let _e441 = global_8.member_1[0u];
    phi_11485_ = _e430;
    if (_e441 > 0.5f) {
        let _e443 = global_17;
        let _e446 = floor((_e443.xz * vec2<f32>(0.5f, 0.5f)));
        let _e450 = abs((_e446.x + _e446.y));
        phi_11485_ = (_e430 * select(0.75f, 1f, ((_e450 - (floor((_e450 / 2f)) * 2f)) < 0.5f)));
    }
    let _e459 = phi_11485_;
    let _e462 = global_8.member_3[3u];
    phi_12379_ = vec2<f32>(0f, 0f);
    phi_12313_ = 0f;
    phi_11796_ = _e459;
    if (_e462 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e467 = global_8.member_2[3u];
                let _e469 = vec4<f32>(_e467, _e462, 0f, 0f).xyy;
                let _e471 = floor((_e469 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e473 = (_e469 - (_e471 * 65536f));
                let _e475 = floor((_e473 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e477 = (_e473 - (_e475 * 256f));
                let _e489 = (_e471.y - 128f);
                let _e496 = (floor((_e489 * 0.03125f)) * 0.33333334f);
                let _e500 = global_9;
                let _e501 = normalize(_e500);
                let _e502 = global_10;
                let _e503 = _e502.xyz;
                let _e504 = dot(_e501, _e503);
                let _e510 = ((_e504 / max(length((_e503 - (_e501 * _e504))), 0.000001f)) * 25.5f);
                local_22 = ((vec3<f32>(_e477.x, _e475.x, _e471.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_58 = (vec2<f32>(_e477.y, _e475.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e510) < -2f) {
                    phi_11483_ = 0f;
                    break;
                }
                let _e513 = global_11;
                let _e514 = (_e513 * (4f * exp2(((_e489 - (floor((_e489 / 32f)) * 32f)) * 0.33333334f))));
                let _e515 = floor(_e514);
                let _e516 = (_e514 - _e515);
                let _e520 = ((_e516 * _e516) * (vec3<f32>(3f, 3f, 3f) - (_e516 * 2f)));
                let _e522 = bitcast<vec3<u32>>(vec3<i32>(_e515));
                let _e531 = ((((_e522.x * 1597334677u) ^ (_e522.y * 3812015801u)) ^ (_e522.z * 2798796415u)) * 1597334677u);
                let _e540 = bitcast<vec3<u32>>(vec3<i32>((_e515 + vec3<f32>(1f, 0f, 0f))));
                let _e549 = ((((_e540.x * 1597334677u) ^ (_e540.y * 3812015801u)) ^ (_e540.z * 2798796415u)) * 1597334677u);
                let _e560 = bitcast<vec3<u32>>(vec3<i32>((_e515 + vec3<f32>(0f, 1f, 0f))));
                let _e569 = ((((_e560.x * 1597334677u) ^ (_e560.y * 3812015801u)) ^ (_e560.z * 2798796415u)) * 1597334677u);
                let _e578 = bitcast<vec3<u32>>(vec3<i32>((_e515 + vec3<f32>(1f, 1f, 0f))));
                let _e587 = ((((_e578.x * 1597334677u) ^ (_e578.y * 3812015801u)) ^ (_e578.z * 2798796415u)) * 1597334677u);
                let _e599 = bitcast<vec3<u32>>(vec3<i32>((_e515 + vec3<f32>(0f, 0f, 1f))));
                let _e608 = ((((_e599.x * 1597334677u) ^ (_e599.y * 3812015801u)) ^ (_e599.z * 2798796415u)) * 1597334677u);
                let _e617 = bitcast<vec3<u32>>(vec3<i32>((_e515 + vec3<f32>(1f, 0f, 1f))));
                let _e626 = ((((_e617.x * 1597334677u) ^ (_e617.y * 3812015801u)) ^ (_e617.z * 2798796415u)) * 1597334677u);
                let _e636 = bitcast<vec3<u32>>(vec3<i32>((_e515 + vec3<f32>(0f, 1f, 1f))));
                let _e645 = ((((_e636.x * 1597334677u) ^ (_e636.y * 3812015801u)) ^ (_e636.z * 2798796415u)) * 1597334677u);
                let _e654 = bitcast<vec3<u32>>(vec3<i32>((_e515 + vec3<f32>(1f, 1f, 1f))));
                let _e663 = ((((_e654.x * 1597334677u) ^ (_e654.y * 3812015801u)) ^ (_e654.z * 2798796415u)) * 1597334677u);
                let _e676 = ((_e514 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e677 = floor(_e676);
                let _e678 = (_e676 - _e677);
                let _e682 = ((_e678 * _e678) * (vec3<f32>(3f, 3f, 3f) - (_e678 * 2f)));
                let _e684 = bitcast<vec3<u32>>(vec3<i32>(_e677));
                let _e693 = ((((_e684.x * 1597334677u) ^ (_e684.y * 3812015801u)) ^ (_e684.z * 2798796415u)) * 1597334677u);
                let _e702 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(1f, 0f, 0f))));
                let _e711 = ((((_e702.x * 1597334677u) ^ (_e702.y * 3812015801u)) ^ (_e702.z * 2798796415u)) * 1597334677u);
                let _e722 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(0f, 1f, 0f))));
                let _e731 = ((((_e722.x * 1597334677u) ^ (_e722.y * 3812015801u)) ^ (_e722.z * 2798796415u)) * 1597334677u);
                let _e740 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(1f, 1f, 0f))));
                let _e749 = ((((_e740.x * 1597334677u) ^ (_e740.y * 3812015801u)) ^ (_e740.z * 2798796415u)) * 1597334677u);
                let _e761 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(0f, 0f, 1f))));
                let _e770 = ((((_e761.x * 1597334677u) ^ (_e761.y * 3812015801u)) ^ (_e761.z * 2798796415u)) * 1597334677u);
                let _e779 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(1f, 0f, 1f))));
                let _e788 = ((((_e779.x * 1597334677u) ^ (_e779.y * 3812015801u)) ^ (_e779.z * 2798796415u)) * 1597334677u);
                let _e798 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(0f, 1f, 1f))));
                let _e807 = ((((_e798.x * 1597334677u) ^ (_e798.y * 3812015801u)) ^ (_e798.z * 2798796415u)) * 1597334677u);
                let _e816 = bitcast<vec3<u32>>(vec3<i32>((_e677 + vec3<f32>(1f, 1f, 1f))));
                let _e825 = ((((_e816.x * 1597334677u) ^ (_e816.y * 3812015801u)) ^ (_e816.z * 2798796415u)) * 1597334677u);
                let _e838 = mix(0.45f, 0.05f, _e496);
                phi_11483_ = smoothstep(-(_e838), _e838, ((_e510 + -24.45f) + ((((mix(mix(mix((f32(((_e531 ^ (_e531 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e549 ^ (_e549 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e520.x), mix((f32(((_e569 ^ (_e569 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e587 ^ (_e587 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e520.x), _e520.y), mix(mix((f32(((_e608 ^ (_e608 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e626 ^ (_e626 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e520.x), mix((f32(((_e645 ^ (_e645 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e663 ^ (_e663 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e520.x), _e520.y), _e520.z) * 0.65f) + (mix(mix(mix((f32(((_e693 ^ (_e693 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e711 ^ (_e711 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e682.x), mix((f32(((_e731 ^ (_e731 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e749 ^ (_e749 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e682.x), _e682.y), mix(mix((f32(((_e770 ^ (_e770 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e788 ^ (_e788 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e682.x), mix((f32(((_e807 ^ (_e807 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e825 ^ (_e825 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e682.x), _e682.y), _e682.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e496))));
                break;
            }
        }
        let _e847 = phi_11483_;
        let _e849 = local_22;
        let _e4105 = local_58;
        phi_12379_ = _e4105;
        phi_12313_ = _e847;
        phi_11796_ = mix(_e459, ((_e424 * _e849) * mix(vec3<f32>(1f, 1f, 1f), (_e429 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e847));
    }
    let _e857 = phi_12379_;
    let _e859 = phi_12313_;
    let _e861 = phi_11796_;
    let _e862 = global_9;
    let _e863 = normalize(_e862);
    let _e866 = global_8.member_6[3u];
    let _e867 = (_e866 < -0.5f);
    phi_12204_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_11497_ = _e420;
    phi_11489_ = _e863;
    if _e867 {
        let _e868 = textureSample(global_22, global_5, _e250);
        let _e869 = global_10;
        let _e870 = _e869.xyz;
        let _e873 = (_e870 - (_e863 * dot(_e863, _e870)));
        phi_11488_ = _e863;
        if (dot(_e873, _e873) > 0.000000000001f) {
            let _e876 = normalize(_e873);
            let _e879 = global_10[3u];
            phi_11488_ = normalize((((_e876 * ((_e868.x * 2f) - 1f)) + ((cross(_e863, _e876) * select(1f, -1f, (_e879 < 0f))) * ((_e868.y * 2f) - 1f))) + (_e863 * ((_e868.z * 2f) - 1f))));
        }
        let _e899 = phi_11488_;
        phi_11515_ = _e420;
        if _e268 {
            let _e900 = global_12;
            let _e901 = global_13;
            let _e902 = global_14;
            phi_11515_ = normalize((transpose(mat3x3<f32>(_e900, _e901, _e902)) * _e899));
        }
        let _e908 = phi_11515_;
        phi_12204_ = _e868;
        phi_11497_ = _e908;
        phi_11489_ = _e899;
    }
    let _e910 = phi_12204_;
    let _e912 = phi_11497_;
    let _e914 = phi_11489_;
    let _e917 = global_8.member_6[1u];
    let _e918 = (_e917 > 0.5f);
    if (_e918 && _e268) {
        let _e978 = global_8.member_7[1u];
        let _e981 = ((_e978 > 0.5f) && (_e978 < 1.5f));
        let _e983 = sign((_e912 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_11621_ = vec3<f32>(0f, 0f, 0f);
        if (_e418.x > 0f) {
            let _e986 = vec3(_e981);
            let _e987 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e986);
            let _e988 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e986);
            let _e990 = vec3<f32>(_e983.x, 0f, 0f);
            let _e993 = textureSampleGrad(global_15, global_5, _e416, _e414.xy, _e414.zw);
            let _e996 = global_8.member_6[2u];
            if (_e996 > 0.5f) {
                if (_e996 > 1.5f) {
                    phi_11570_ = _e993.xw;
                } else {
                    phi_11570_ = _e993.xy;
                }
                let _e1005 = phi_11570_;
                let _e1007 = ((_e1005 * 2f) - vec2<f32>(1f, 1f));
                phi_11571_ = vec3<f32>(_e1007.x, _e1007.y, sqrt(clamp((1f - dot(_e1007, _e1007)), 0f, 1f)));
            } else {
                phi_11571_ = ((_e993.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1016 = phi_11571_;
            let _e1019 = global_8.member_4[2u];
            let _e1021 = (_e1016.xy * _e1019);
            let _e1026 = vec3<f32>(_e1021.x, _e1016.y, _e1016.z);
            let _e1036 = (vec3<f32>(dot(_e912, _e987), dot(_e912, _e988), dot(_e912, _e990)) + vec3<f32>(0f, 0f, 1f));
            let _e1037 = (vec3<f32>(_e1026.x, _e1021.y, _e1026.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1043 = (((_e1036 * dot(_e1036, _e1037)) / vec3(_e1036.z)) - _e1037);
            phi_11621_ = ((((_e987 * _e1043.x) + (_e988 * _e1043.y)) + (_e990 * _e1043.z)) * _e418.x);
        }
        let _e1054 = phi_11621_;
        phi_11670_ = _e1054;
        if (_e418.y > 0f) {
            let _e1058 = vec3((_e978 > 1.5f));
            let _e1059 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1058);
            let _e1060 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1058);
            let _e1062 = vec3<f32>(0f, _e983.y, 0f);
            let _e1065 = textureSampleGrad(global_15, global_5, _e412, _e410.xy, _e410.zw);
            let _e1068 = global_8.member_6[2u];
            if (_e1068 > 0.5f) {
                if (_e1068 > 1.5f) {
                    phi_11614_ = _e1065.xw;
                } else {
                    phi_11614_ = _e1065.xy;
                }
                let _e1077 = phi_11614_;
                let _e1079 = ((_e1077 * 2f) - vec2<f32>(1f, 1f));
                phi_11615_ = vec3<f32>(_e1079.x, _e1079.y, sqrt(clamp((1f - dot(_e1079, _e1079)), 0f, 1f)));
            } else {
                phi_11615_ = ((_e1065.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1088 = phi_11615_;
            let _e1091 = global_8.member_4[2u];
            let _e1093 = (_e1088.xy * _e1091);
            let _e1098 = vec3<f32>(_e1093.x, _e1088.y, _e1088.z);
            let _e1108 = (vec3<f32>(dot(_e912, _e1059), dot(_e912, _e1060), dot(_e912, _e1062)) + vec3<f32>(0f, 0f, 1f));
            let _e1109 = (vec3<f32>(_e1098.x, _e1093.y, _e1098.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1115 = (((_e1108 * dot(_e1108, _e1109)) / vec3(_e1108.z)) - _e1109);
            phi_11670_ = (_e1054 + ((((_e1059 * _e1115.x) + (_e1060 * _e1115.y)) + (_e1062 * _e1115.z)) * _e418.y));
        }
        let _e1127 = phi_11670_;
        phi_11671_ = _e1127;
        if (_e418.z > 0f) {
            let _e1130 = vec3(_e981);
            let _e1131 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1130);
            let _e1132 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1130);
            let _e1134 = vec3<f32>(0f, 0f, _e983.z);
            let _e1137 = textureSampleGrad(global_15, global_5, _e408, _e406.xy, _e406.zw);
            let _e1140 = global_8.member_6[2u];
            if (_e1140 > 0.5f) {
                if (_e1140 > 1.5f) {
                    phi_11663_ = _e1137.xw;
                } else {
                    phi_11663_ = _e1137.xy;
                }
                let _e1149 = phi_11663_;
                let _e1151 = ((_e1149 * 2f) - vec2<f32>(1f, 1f));
                phi_11664_ = vec3<f32>(_e1151.x, _e1151.y, sqrt(clamp((1f - dot(_e1151, _e1151)), 0f, 1f)));
            } else {
                phi_11664_ = ((_e1137.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1160 = phi_11664_;
            let _e1163 = global_8.member_4[2u];
            let _e1165 = (_e1160.xy * _e1163);
            let _e1170 = vec3<f32>(_e1165.x, _e1160.y, _e1160.z);
            let _e1180 = (vec3<f32>(dot(_e912, _e1131), dot(_e912, _e1132), dot(_e912, _e1134)) + vec3<f32>(0f, 0f, 1f));
            let _e1181 = (vec3<f32>(_e1170.x, _e1165.y, _e1170.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1187 = (((_e1180 * dot(_e1180, _e1181)) / vec3(_e1180.z)) - _e1181);
            phi_11671_ = (_e1127 + ((((_e1131 * _e1187.x) + (_e1132 * _e1187.y)) + (_e1134 * _e1187.z)) * _e418.z));
        }
        let _e1199 = phi_11671_;
        let _e1200 = global_12;
        let _e1201 = global_13;
        let _e1202 = global_14;
        let _e1205 = cross(_e1200, _e1201);
        phi_11675_ = normalize(((mat3x3<f32>(cross(_e1201, _e1202), cross(_e1202, _e1200), _e1205) * _e1199) * select(1f, -1f, (dot(_e1205, _e1202) < 0f))));
    } else {
        phi_11676_ = _e914;
        if _e918 {
            let _e920 = global_10;
            let _e921 = _e920.xyz;
            let _e924 = (_e921 - (_e914 * dot(_e914, _e921)));
            phi_11677_ = _e914;
            if (dot(_e924, _e924) > 0.000000000001f) {
                let _e927 = normalize(_e924);
                let _e930 = global_10[3u];
                let _e934 = textureSample(global_15, global_5, _e264);
                let _e937 = global_8.member_6[2u];
                if (_e937 > 0.5f) {
                    if (_e937 > 1.5f) {
                        phi_11491_ = _e934.xw;
                    } else {
                        phi_11491_ = _e934.xy;
                    }
                    let _e946 = phi_11491_;
                    let _e948 = ((_e946 * 2f) - vec2<f32>(1f, 1f));
                    phi_11492_ = vec3<f32>(_e948.x, _e948.y, sqrt(clamp((1f - dot(_e948, _e948)), 0f, 1f)));
                } else {
                    phi_11492_ = ((_e934.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e957 = phi_11492_;
                let _e960 = global_8.member_4[2u];
                let _e962 = (_e957.xy * _e960);
                phi_11677_ = normalize((((_e927 * _e962.x) + ((cross(_e914, _e927) * select(1f, -1f, (_e930 < 0f))) * _e962.y)) + (_e914 * _e957.z)));
            }
            let _e973 = phi_11677_;
            phi_11676_ = _e973;
        }
        let _e975 = phi_11676_;
        phi_11675_ = _e975;
    }
    let _e1214 = phi_11675_;
    let _e1217 = global_8.member_5[3u];
    let _e1218 = (_e1217 > 0.5f);
    if _e1218 {
        let _e1221 = global_8.member_1[2u];
        phi_11672_ = clamp(_e1221, 0f, 1f);
    } else {
        phi_11672_ = 0f;
    }
    let _e1224 = phi_11672_;
    phi_3482_ = _e1218;
    if _e1218 {
        let _e1225 = global_26;
        phi_3482_ = !(_e1225);
    }
    let _e1228 = phi_3482_;
    phi_12457_ = _e1214;
    if (_e1228 && (_e1224 <= 0f)) {
        phi_12457_ = -(_e1214);
    }
    let _e1233 = phi_12457_;
    let _e1235 = global.member_4;
    let _e1237 = normalize(_e1235.xyz);
    let _e1239 = global.member_6;
    let _e1240 = _e1239.xyz;
    let _e1241 = global_17;
    let _e1242 = (_e1240 - _e1241);
    let _e1243 = normalize(_e1242);
    let _e1245 = normalize((_e1237 + _e1243));
    let _e1246 = global_26;
    let _e1248 = (_e863 * select(-1f, 1f, _e1246));
    let _e1250 = global_27[0u];
    let _e1251 = (_e1250 > 0.5f);
    let _e1254 = global.member_5[3u];
    phi_12511_ = 1f;
    phi_12438_ = _e861;
    if ((_e1254 > 0.5f) && _e1251) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1260 = global.member_21[0u];
                let _e1261 = i32(_e1260);
                let _e1263 = global.member_20;
                let _e1268 = global.member_20[3u];
                let _e1269 = (dot(_e1263.xyz, _e1241) + _e1268);
                phi_11678_ = 0i;
                loop {
                    let _e1271 = phi_11678_;
                    local_23 = _e1271;
                    local_24 = _e1271;
                    local_25 = _e1271;
                    local_26 = _e1271;
                    local_27 = _e1271;
                    local_28 = _e1271;
                    local_29 = _e1271;
                    local_34 = _e1271;
                    local_35 = _e1271;
                    local_36 = _e1271;
                    let _e1273 = (_e1271 < (_e1261 - 1i));
                    phi_6063_ = _e1273;
                    if _e1273 {
                        let _e1276 = global.member_16[_e1271];
                        phi_6063_ = (_e1269 > _e1276);
                    }
                    let _e1279 = phi_6063_;
                    if _e1279 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_11678_ = (_e1271 + 1i);
                    }
                }
                let _e1283 = local_23;
                let _e1285 = global.member_16[_e1283];
                if (_e1269 > _e1285) {
                    phi_11756_ = vec3<f32>(1f, 1f, 1f);
                    phi_11755_ = 1f;
                    break;
                }
                let _e1287 = dot(_e1248, _e1237);
                let _e1291 = sqrt(max((1f - (_e1287 * _e1287)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1295 = global.member_25[2u];
                        let _e1296 = (_e1295 <= 0f);
                        local_30 = _e1295;
                        local_37 = _e1296;
                        local_38 = _e1295;
                        if _e1296 {
                            let _e1299 = global.member_22[2u];
                            phi_11680_ = _e1299;
                            break;
                        }
                        let _e1302 = global.member_14[0i];
                        let _e1305 = local_24;
                        let _e1307 = global.member_14[_e1305];
                        let _e1327 = global.member_25[3u];
                        phi_11680_ = max((_e1327 * (length(vec3<f32>(_e1307[0].x, _e1307[1].x, _e1307[2].x)) / length(vec3<f32>(_e1302[0].x, _e1302[1].x, _e1302[2].x)))), min(_e1327, 1f));
                        break;
                    }
                }
                let _e1332 = phi_11680_;
                let _e1335 = local_25;
                let _e1337 = global.member_18[_e1335];
                let _e1342 = (_e1241 + (_e1248 * (_e1337 * (1f + (_e1332 * _e1291)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1346 = local_26;
                        let _e1348 = global.member_14[_e1346];
                        let _e1353 = (_e1348 * vec4<f32>(_e1342.x, _e1342.y, _e1342.z, 1f));
                        let _e1355 = (_e1353.x < 0f);
                        phi_6253_ = _e1355;
                        if !(_e1355) {
                            phi_6253_ = (_e1353.x > 1f);
                        }
                        let _e1359 = phi_6253_;
                        phi_6260_ = _e1359;
                        if !(_e1359) {
                            phi_6260_ = (_e1353.y < 0f);
                        }
                        let _e1364 = phi_6260_;
                        phi_6267_ = _e1364;
                        if !(_e1364) {
                            phi_6267_ = (_e1353.y > 1f);
                        }
                        let _e1369 = phi_6267_;
                        if _e1369 {
                            phi_11698_ = 1f;
                            break;
                        }
                        let _e1371 = local_27;
                        let _e1375 = local_28;
                        let _e1381 = global.member_23;
                        let _e1382 = _e1381.xy;
                        let _e1383 = (vec2<f32>(f32((_e1371 & 1i)), f32((_e1375 >> bitcast<u32>(1i)))) * _e1382);
                        let _e1388 = local_29;
                        let _e1390 = global.member_19[_e1388];
                        let _e1391 = (min(_e1353.z, 1f) - _e1390);
                        let _e1394 = (_e1383 + (_e1353.xy * _e1382));
                        let _e1396 = global.member_22;
                        let _e1397 = _e1396.xy;
                        let _e1398 = (_e1397 * 0.5f);
                        let _e1399 = (_e1383 + _e1398);
                        let _e1401 = ((_e1383 + _e1382) - _e1398);
                        let _e1406 = vec4<f32>(_e1399.x, _e1399.y, _e1401.x, _e1401.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1409 = local_30;
                                let _e1410 = i32(_e1409);
                                if (_e1410 > 0i) {
                                    let _e1413 = global_3;
                                    let _e1417 = global.member_10[3u];
                                    let _e1425 = (fract((52.982918f * fract(dot((_e1413.xy + vec2((5.588238f * _e1417))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_11697_ = vec2<f32>(cos(_e1425), sin(_e1425));
                                    phi_11695_ = 0f;
                                    phi_11694_ = 0f;
                                    phi_11693_ = 0i;
                                    loop {
                                        let _e1432 = phi_11697_;
                                        let _e1434 = phi_11695_;
                                        let _e1436 = phi_11694_;
                                        let _e1438 = phi_11693_;
                                        local_31 = _e1436;
                                        local_32 = _e1434;
                                        if (_e1438 < _e1410) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1442 = ((f32(_e1438) + 0.5f) * (1f / f32(_e1410)));
                                            let _e1446 = (1f - (0.5f * _e1442));
                                            let _e1451 = clamp((_e1394 + ((_e1432 * sqrt(_e1442)) * (_e1397 * _e1332))), _e1406.xy, _e1406.zw);
                                            let _e1456 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1451.x, _e1451.y, _e1391).xy, _e1391);
                                            phi_11697_ = vec2<f32>(((_e1432.x * -0.7373688f) - (_e1432.y * 0.6754903f)), ((_e1432.x * 0.6754903f) + (_e1432.y * -0.7373688f)));
                                            phi_11695_ = (_e1434 + _e1446);
                                            phi_11694_ = (_e1436 + (_e1446 * _e1456));
                                            phi_11693_ = (_e1438 + 1i);
                                        }
                                    }
                                    let _e1471 = local_31;
                                    let _e1473 = local_32;
                                    phi_11696_ = (_e1471 / _e1473);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1478 = global.member_22[2u];
                                        let _e1479 = i32(_e1478);
                                        if (_e1479 <= 0i) {
                                            let _e1483 = clamp(_e1394, _e1406.xy, _e1406.zw);
                                            let _e1488 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1483.x, _e1483.y, _e1391).xy, _e1391);
                                            phi_11692_ = _e1488;
                                            break;
                                        }
                                        let _e1490 = ((_e1394 / _e1397) + vec2<f32>(0.5f, 0.5f));
                                        let _e1491 = floor(_e1490);
                                        let _e1492 = (_e1490 - _e1491);
                                        let _e1494 = (_e1479 == 1i);
                                        if _e1494 {
                                            let _e1515 = (_e1492 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e1515);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e1515);
                                            let _e1521 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e1492) / _e1521) - vec2<f32>(1f, 1f));
                                            let _e1525 = local_18[1i];
                                            local_19[1i] = ((_e1492 / _e1525) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1495 = (_e1492 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e1495);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e1495);
                                            let _e1503 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e1492 * 2f)) / _e1503) - vec2<f32>(2f, 2f));
                                            let _e1508 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e1492) / _e1508);
                                            let _e1511 = local_18[2i];
                                            local_19[2i] = ((_e1492 / _e1511) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1530 = select(3i, 2i, _e1494);
                                        phi_11685_ = 0f;
                                        phi_11682_ = 0i;
                                        loop {
                                            let _e1532 = phi_11685_;
                                            let _e1534 = phi_11682_;
                                            local_33 = _e1532;
                                            if (_e1534 < _e1530) {
                                                phi_11691_ = _e1532;
                                                phi_11688_ = 0i;
                                                loop {
                                                    let _e1537 = phi_11691_;
                                                    let _e1539 = phi_11688_;
                                                    local_59 = _e1537;
                                                    if (_e1539 < _e1530) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1543 = local_19[_e1539][0u];
                                                        let _e1546 = local_19[_e1534][1u];
                                                        let _e1552 = clamp((_e1397 * ((_e1491 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1543, _e1546))), _e1406.xy, _e1406.zw);
                                                        let _e1555 = local_18[_e1539][0u];
                                                        let _e1558 = local_18[_e1534][1u];
                                                        let _e1564 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1552.x, _e1552.y, _e1391).xy, _e1391);
                                                        phi_11691_ = (_e1537 + ((_e1555 * _e1558) * _e1564));
                                                        phi_11688_ = (_e1539 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e4152 = local_59;
                                                phi_11685_ = _e4152;
                                                phi_11682_ = (_e1534 + 1i);
                                            }
                                        }
                                        let _e1570 = local_33;
                                        phi_11692_ = (_e1570 * select(0.0069444445f, 0.0625f, _e1494));
                                        break;
                                    }
                                }
                                let _e1573 = phi_11692_;
                                phi_11696_ = _e1573;
                                break;
                            }
                        }
                        let _e1575 = phi_11696_;
                        phi_11698_ = _e1575;
                        break;
                    }
                }
                let _e1577 = phi_11698_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1579 = local_34;
                let _e1581 = local_20[_e1579];
                let _e1584 = local_35;
                let _e1586 = global.member_17[_e1584];
                phi_11753_ = _e1577;
                phi_11750_ = _e1581;
                if (_e1269 > _e1586) {
                    let _e1590 = ((_e1269 - _e1586) / (_e1285 - _e1586));
                    let _e1592 = local_36;
                    let _e1593 = (_e1592 + 1i);
                    if (_e1593 < _e1261) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1598 = local_37;
                                if _e1598 {
                                    let _e1601 = global.member_22[2u];
                                    phi_11709_ = _e1601;
                                    break;
                                }
                                let _e1604 = global.member_14[0i];
                                let _e1607 = global.member_14[_e1593];
                                let _e1627 = global.member_25[3u];
                                phi_11709_ = max((_e1627 * (length(vec3<f32>(_e1607[0].x, _e1607[1].x, _e1607[2].x)) / length(vec3<f32>(_e1604[0].x, _e1604[1].x, _e1604[2].x)))), min(_e1627, 1f));
                                break;
                            }
                        }
                        let _e1632 = phi_11709_;
                        let _e1635 = global.member_18[_e1593];
                        let _e1640 = (_e1241 + (_e1248 * (_e1635 * (1f + (_e1632 * _e1291)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1644 = global.member_14[_e1593];
                                let _e1649 = (_e1644 * vec4<f32>(_e1640.x, _e1640.y, _e1640.z, 1f));
                                let _e1651 = (_e1649.x < 0f);
                                phi_6739_ = _e1651;
                                if !(_e1651) {
                                    phi_6739_ = (_e1649.x > 1f);
                                }
                                let _e1655 = phi_6739_;
                                phi_6746_ = _e1655;
                                if !(_e1655) {
                                    phi_6746_ = (_e1649.y < 0f);
                                }
                                let _e1660 = phi_6746_;
                                phi_6753_ = _e1660;
                                if !(_e1660) {
                                    phi_6753_ = (_e1649.y > 1f);
                                }
                                let _e1665 = phi_6753_;
                                if _e1665 {
                                    phi_11728_ = 1f;
                                    break;
                                }
                                let _e1673 = global.member_23;
                                let _e1674 = _e1673.xy;
                                let _e1675 = (vec2<f32>(f32((_e1593 & 1i)), f32((_e1593 >> bitcast<u32>(1i)))) * _e1674);
                                let _e1680 = global.member_19[_e1593];
                                let _e1681 = (min(_e1649.z, 1f) - _e1680);
                                let _e1684 = (_e1675 + (_e1649.xy * _e1674));
                                let _e1686 = global.member_22;
                                let _e1687 = _e1686.xy;
                                let _e1688 = (_e1687 * 0.5f);
                                let _e1689 = (_e1675 + _e1688);
                                let _e1691 = ((_e1675 + _e1674) - _e1688);
                                let _e1696 = vec4<f32>(_e1689.x, _e1689.y, _e1691.x, _e1691.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1699 = local_38;
                                        let _e1700 = i32(_e1699);
                                        if (_e1700 > 0i) {
                                            let _e1703 = global_3;
                                            let _e1707 = global.member_10[3u];
                                            let _e1715 = (fract((52.982918f * fract(dot((_e1703.xy + vec2((5.588238f * _e1707))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11727_ = vec2<f32>(cos(_e1715), sin(_e1715));
                                            phi_11725_ = 0f;
                                            phi_11724_ = 0f;
                                            phi_11723_ = 0i;
                                            loop {
                                                let _e1722 = phi_11727_;
                                                let _e1724 = phi_11725_;
                                                let _e1726 = phi_11724_;
                                                let _e1728 = phi_11723_;
                                                local_39 = _e1726;
                                                local_40 = _e1724;
                                                if (_e1728 < _e1700) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1732 = ((f32(_e1728) + 0.5f) * (1f / f32(_e1700)));
                                                    let _e1736 = (1f - (0.5f * _e1732));
                                                    let _e1741 = clamp((_e1684 + ((_e1722 * sqrt(_e1732)) * (_e1687 * _e1632))), _e1696.xy, _e1696.zw);
                                                    let _e1746 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1741.x, _e1741.y, _e1681).xy, _e1681);
                                                    phi_11727_ = vec2<f32>(((_e1722.x * -0.7373688f) - (_e1722.y * 0.6754903f)), ((_e1722.x * 0.6754903f) + (_e1722.y * -0.7373688f)));
                                                    phi_11725_ = (_e1724 + _e1736);
                                                    phi_11724_ = (_e1726 + (_e1736 * _e1746));
                                                    phi_11723_ = (_e1728 + 1i);
                                                }
                                            }
                                            let _e1761 = local_39;
                                            let _e1763 = local_40;
                                            phi_11726_ = (_e1761 / _e1763);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1768 = global.member_22[2u];
                                                let _e1769 = i32(_e1768);
                                                if (_e1769 <= 0i) {
                                                    let _e1773 = clamp(_e1684, _e1696.xy, _e1696.zw);
                                                    let _e1778 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1773.x, _e1773.y, _e1681).xy, _e1681);
                                                    phi_11722_ = _e1778;
                                                    break;
                                                }
                                                let _e1780 = ((_e1684 / _e1687) + vec2<f32>(0.5f, 0.5f));
                                                let _e1781 = floor(_e1780);
                                                let _e1782 = (_e1780 - _e1781);
                                                let _e1784 = (_e1769 == 1i);
                                                if _e1784 {
                                                    let _e1805 = (_e1782 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1805);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1805);
                                                    let _e1811 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1782) / _e1811) - vec2<f32>(1f, 1f));
                                                    let _e1815 = local_16[1i];
                                                    local_17[1i] = ((_e1782 / _e1815) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1785 = (_e1782 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1785);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1785);
                                                    let _e1793 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1782 * 2f)) / _e1793) - vec2<f32>(2f, 2f));
                                                    let _e1798 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1782) / _e1798);
                                                    let _e1801 = local_16[2i];
                                                    local_17[2i] = ((_e1782 / _e1801) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1820 = select(3i, 2i, _e1784);
                                                phi_11715_ = 0f;
                                                phi_11712_ = 0i;
                                                loop {
                                                    let _e1822 = phi_11715_;
                                                    let _e1824 = phi_11712_;
                                                    local_41 = _e1822;
                                                    if (_e1824 < _e1820) {
                                                        phi_11721_ = _e1822;
                                                        phi_11718_ = 0i;
                                                        loop {
                                                            let _e1827 = phi_11721_;
                                                            let _e1829 = phi_11718_;
                                                            local_60 = _e1827;
                                                            if (_e1829 < _e1820) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1833 = local_17[_e1829][0u];
                                                                let _e1836 = local_17[_e1824][1u];
                                                                let _e1842 = clamp((_e1687 * ((_e1781 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1833, _e1836))), _e1696.xy, _e1696.zw);
                                                                let _e1845 = local_16[_e1829][0u];
                                                                let _e1848 = local_16[_e1824][1u];
                                                                let _e1854 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1842.x, _e1842.y, _e1681).xy, _e1681);
                                                                phi_11721_ = (_e1827 + ((_e1845 * _e1848) * _e1854));
                                                                phi_11718_ = (_e1829 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4177 = local_60;
                                                        phi_11715_ = _e4177;
                                                        phi_11712_ = (_e1824 + 1i);
                                                    }
                                                }
                                                let _e1860 = local_41;
                                                phi_11722_ = (_e1860 * select(0.0069444445f, 0.0625f, _e1784));
                                                break;
                                            }
                                        }
                                        let _e1863 = phi_11722_;
                                        phi_11726_ = _e1863;
                                        break;
                                    }
                                }
                                let _e1865 = phi_11726_;
                                phi_11728_ = _e1865;
                                break;
                            }
                        }
                        let _e1867 = phi_11728_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1870 = local_21[_e1593];
                        phi_11754_ = mix(_e1577, _e1867, _e1590);
                        phi_11751_ = mix(_e1581, _e1870, vec3(_e1590));
                    } else {
                        phi_11754_ = mix(_e1577, 1f, _e1590);
                        phi_11751_ = _e1581;
                    }
                    let _e1874 = phi_11754_;
                    let _e1876 = phi_11751_;
                    phi_11753_ = _e1874;
                    phi_11750_ = _e1876;
                }
                let _e1878 = phi_11753_;
                let _e1880 = phi_11750_;
                let _e1883 = global.member_22[3u];
                phi_11756_ = select(vec3<f32>(1f, 1f, 1f), _e1880, vec3((_e1883 > 0.5f)));
                phi_11755_ = _e1878;
                break;
            }
        }
        let _e1888 = phi_11756_;
        let _e1890 = phi_11755_;
        phi_12511_ = _e1890;
        phi_12438_ = (_e861 * _e1888);
    }
    let _e1893 = phi_12511_;
    let _e1895 = phi_12438_;
    let _e1897 = global.member_5;
    let _e1901 = global.member_4[3u];
    let _e1902 = (_e1897.xyz * _e1901);
    let _e1903 = (_e866 > 0.5f);
    if _e1903 {
        phi_12151_ = 1f;
    } else {
        let _e1906 = global_8.member_4[3u];
        if _e268 {
            phi_12060_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e418.x > 0f) {
                let _e1912 = textureSampleGrad(global_22, global_5, _e416, _e414.xy, _e414.zw);
                phi_12060_ = (_e1912 * _e418.x);
            }
            let _e1915 = phi_12060_;
            phi_12148_ = _e1915;
            if (_e418.y > 0f) {
                let _e1920 = textureSampleGrad(global_22, global_5, _e412, _e410.xy, _e410.zw);
                phi_12148_ = (_e1915 + (_e1920 * _e418.y));
            }
            let _e1924 = phi_12148_;
            phi_12149_ = _e1924;
            if (_e418.z > 0f) {
                let _e1929 = textureSampleGrad(global_22, global_5, _e408, _e406.xy, _e406.zw);
                phi_12149_ = (_e1924 + (_e1929 * _e418.z));
            }
            let _e1933 = phi_12149_;
            phi_12150_ = _e1933;
        } else {
            let _e1907 = textureSample(global_22, global_5, _e264);
            phi_12150_ = _e1907;
        }
        let _e1935 = phi_12150_;
        phi_12151_ = (1f + (_e1906 * (_e1935.x - 1f)));
    }
    let _e1941 = phi_12151_;
    phi_12250_ = _e1941;
    if _e867 {
        let _e1944 = global_8.member_4[3u];
        if _e268 {
            phi_12176_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e418.x > 0f) {
                let _e1950 = textureSampleGrad(global_28, global_5, _e416, _e414.xy, _e414.zw);
                phi_12176_ = (_e1950 * _e418.x);
            }
            let _e1953 = phi_12176_;
            phi_12188_ = _e1953;
            if (_e418.y > 0f) {
                let _e1958 = textureSampleGrad(global_28, global_5, _e412, _e410.xy, _e410.zw);
                phi_12188_ = (_e1953 + (_e1958 * _e418.y));
            }
            let _e1962 = phi_12188_;
            phi_12189_ = _e1962;
            if (_e418.z > 0f) {
                let _e1967 = textureSampleGrad(global_28, global_5, _e408, _e406.xy, _e406.zw);
                phi_12189_ = (_e1962 + (_e1967 * _e418.z));
            }
            let _e1971 = phi_12189_;
            phi_12190_ = _e1971;
        } else {
            let _e1945 = textureSample(global_28, global_5, _e264);
            phi_12190_ = _e1945;
        }
        let _e1973 = phi_12190_;
        phi_12250_ = ((1f + (_e1944 * (_e1973.x - 1f))) * _e910.w);
    }
    let _e1981 = phi_12250_;
    let _e1983 = global_10[3u];
    let _e1984 = abs(_e1983);
    phi_12614_ = _e1981;
    if (_e1984 > 0f) {
        phi_12614_ = (_e1981 * min(_e1984, 1f));
    }
    let _e1989 = phi_12614_;
    if !(_e1218) {
        let _e3209 = dot(_e1233, _e1237);
        let _e3216 = global_8.member_1[3u];
        let _e3220 = global_8.member_1[2u];
        let _e3227 = global.member_29[0u];
        if (_e3227 > 0.5f) {
            let _e3245 = global.member_29;
            let _e3252 = ((_e3245.z * _e1233.x) - (_e3245.w * _e1233.z));
            let _e3256 = ((_e3245.w * _e1233.x) + (_e3245.z * _e1233.z));
            let _e3260 = (1.092548f * _e3252);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e1233.y), (0.488603f * _e3256), (0.488603f * _e3252), (_e3260 * _e1233.y), ((1.092548f * _e1233.y) * _e3256), (0.315392f * (((3f * _e3256) * _e3256) - 1f)), (_e3260 * _e3256), (0.546274f * ((_e3252 * _e3252) - (_e1233.y * _e1233.y))));
            phi_12834_ = vec3<f32>(0f, 0f, 0f);
            phi_12833_ = 0i;
            loop {
                let _e3275 = phi_12834_;
                let _e3277 = phi_12833_;
                local_51 = _e3275;
                if (_e3277 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3281 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e3277, 0i)), 0i);
                    let _e3284 = local_15[_e3277];
                    phi_12834_ = (_e3275 + (_e3281.xyz * _e3284));
                    phi_12833_ = (_e3277 + 1i);
                }
            }
            let _e3289 = local_51;
            let _e3293 = global.member_29[1u];
            phi_12835_ = (max(_e3289, vec3<f32>(0f, 0f, 0f)) * _e3293);
        } else {
            let _e3230 = global.member_9;
            let _e3233 = global.member_8;
            let _e3242 = global.member_8[3u];
            phi_12835_ = (mix(_e3230.xyz, _e3233.xyz, vec3(((_e1233.y * 0.5f) + 0.5f))) * _e3242);
        }
        let _e3296 = phi_12835_;
        let _e3302 = ((_e1895 * ((_e3296 * _e1989) + ((_e1902 * max(_e3209, 0f)) * _e1893))) + ((_e1902 * ((pow(max(dot(_e1233, _e1245), 0f), _e3216) * _e3220) * step(0f, _e3209))) * _e1893));
        let _e3305 = global.member_13[3u];
        phi_12850_ = _e3302;
        if (_e3305 > 0.5f) {
            let _e3308 = global.member_11;
            let _e3313 = global.member_11[3u];
            let _e3315 = global_3;
            let _e3316 = _e3315.xy;
            let _e3318 = global.member_12;
            let _e3323 = global.member_13;
            let _e3326 = clamp(floor((_e3316 * _e3318.xy)), vec2<f32>(0f, 0f), (_e3323.xy - vec2<f32>(1f, 1f)));
            let _e3331 = global.member_12[2u];
            let _e3335 = global.member_12[3u];
            let _e3340 = global.member_13[2u];
            let _e3345 = global.member_13[1u];
            let _e3351 = global.member_13[0u];
            let _e3355 = u32(((((clamp(floor(((log2(max((dot(_e3308.xyz, _e1241) + _e3313), 0.000001f)) * _e3331) + _e3335)), 0f, (_e3340 - 1f)) * _e3345) + _e3326.y) * _e3351) + _e3326.x));
            let _e3362 = global_20.member[(_e3355 >> bitcast<u32>(2i))][(_e3355 & 3u)];
            let _e3363 = (_e3362 & 65535u);
            phi_12852_ = _e3302;
            phi_12848_ = _e3363;
            loop {
                let _e3367 = phi_12852_;
                let _e3369 = phi_12848_;
                local_68 = _e3367;
                if (_e3369 < (_e3363 + (_e3362 >> bitcast<u32>(16i)))) {
                    let _e3372 = (_e3369 / 3u);
                    let _e3379 = global_21.member[(_e3372 >> bitcast<u32>(2i))][(_e3372 & 3u)];
                    let _e3385 = ((_e3379 >> bitcast<u32>(((_e3369 - (_e3372 * 3u)) * 10u))) & 1023u);
                    let _e3388 = global_16.member[_e3385];
                    let _e3390 = (_e3388.xyz - _e1241);
                    let _e3391 = dot(_e3390, _e3390);
                    let _e3393 = (_e3391 * _e3388.w);
                    let _e3396 = clamp((1f - (_e3393 * _e3393)), 0f, 1f);
                    let _e3399 = (_e3390 * inverseSqrt(max(_e3391, 0.00000001f)));
                    let _e3402 = global_18.member[_e3385];
                    let _e3405 = global_19.member[_e3385];
                    let _e3413 = clamp(((dot(-(_e3399), _e3405.xyz) * _e3402.w) + _e3405.w), 0f, 1f);
                    let _e3420 = (_e3402.xyz * ((((_e3396 * _e3396) * _e3413) * _e3413) / max(_e3391, 0.0001f)));
                    phi_13015_ = _e3420;
                    if _e1251 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3424 = global.member_21[2u];
                                let _e3425 = u32(_e3424);
                                if (_e3385 < _e3425) {
                                    let _e3429 = global.member_26[_e3385];
                                    let _e3432 = global.member_15[_e3385];
                                    let _e3441 = (_e3429.z * max((_e3432 * vec4<f32>(_e1241.x, _e1241.y, _e1241.z, 1f)).w, 0f));
                                    let _e3444 = global.member_25[0u];
                                    let _e3450 = global.member_25[1u];
                                    let _e3453 = ((_e1241 + (_e1248 * (_e3441 * _e3444))) + (_e3399 * (_e3441 * _e3450)));
                                    let _e3458 = (_e3432 * vec4<f32>(_e3453.x, _e3453.y, _e3453.z, 1f));
                                    if (_e3458.w <= 0f) {
                                        phi_12946_ = 1f;
                                        break;
                                    }
                                    let _e3463 = (_e3458.xyz / vec3(_e3458.w));
                                    let _e3465 = (_e3463.x < 0f);
                                    phi_7763_ = _e3465;
                                    if !(_e3465) {
                                        phi_7763_ = (_e3463.x > 1f);
                                    }
                                    let _e3469 = phi_7763_;
                                    phi_7770_ = _e3469;
                                    if !(_e3469) {
                                        phi_7770_ = (_e3463.y < 0f);
                                    }
                                    let _e3474 = phi_7770_;
                                    phi_7777_ = _e3474;
                                    if !(_e3474) {
                                        phi_7777_ = (_e3463.y > 1f);
                                    }
                                    let _e3479 = phi_7777_;
                                    phi_7784_ = _e3479;
                                    if !(_e3479) {
                                        phi_7784_ = (_e3463.z > 1f);
                                    }
                                    let _e3484 = phi_7784_;
                                    if _e3484 {
                                        phi_12946_ = 1f;
                                        break;
                                    }
                                    let _e3487 = _e3429.xy;
                                    let _e3489 = global.member_23;
                                    let _e3490 = _e3489.zw;
                                    let _e3493 = global.member_25[3u];
                                    let _e3495 = (_e3487 + (_e3463.xy * _e3490));
                                    let _e3497 = global.member_22;
                                    let _e3498 = _e3497.xy;
                                    let _e3499 = (_e3498 * 0.5f);
                                    let _e3500 = (_e3487 + _e3499);
                                    let _e3502 = ((_e3487 + _e3490) - _e3499);
                                    let _e3507 = vec4<f32>(_e3500.x, _e3500.y, _e3502.x, _e3502.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3511 = global.member_25[2u];
                                            let _e3512 = i32(_e3511);
                                            if (_e3512 > 0i) {
                                                let _e3517 = global.member_10[3u];
                                                let _e3525 = (fract((52.982918f * fract(dot((_e3316 + vec2((5.588238f * _e3517))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12945_ = vec2<f32>(cos(_e3525), sin(_e3525));
                                                phi_12943_ = 0f;
                                                phi_12942_ = 0f;
                                                phi_12941_ = 0i;
                                                loop {
                                                    let _e3532 = phi_12945_;
                                                    let _e3534 = phi_12943_;
                                                    let _e3536 = phi_12942_;
                                                    let _e3538 = phi_12941_;
                                                    local_52 = _e3536;
                                                    local_53 = _e3534;
                                                    if (_e3538 < _e3512) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3542 = ((f32(_e3538) + 0.5f) * (1f / f32(_e3512)));
                                                        let _e3546 = (1f - (0.5f * _e3542));
                                                        let _e3551 = clamp((_e3495 + ((_e3532 * sqrt(_e3542)) * (_e3498 * _e3493))), _e3507.xy, _e3507.zw);
                                                        let _e3556 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3551.x, _e3551.y, _e3463.z).xy, _e3463.z);
                                                        phi_12945_ = vec2<f32>(((_e3532.x * -0.7373688f) - (_e3532.y * 0.6754903f)), ((_e3532.x * 0.6754903f) + (_e3532.y * -0.7373688f)));
                                                        phi_12943_ = (_e3534 + _e3546);
                                                        phi_12942_ = (_e3536 + (_e3546 * _e3556));
                                                        phi_12941_ = (_e3538 + 1i);
                                                    }
                                                }
                                                let _e3571 = local_52;
                                                let _e3573 = local_53;
                                                phi_12944_ = (_e3571 / _e3573);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3578 = global.member_22[2u];
                                                    let _e3579 = i32(_e3578);
                                                    if (_e3579 <= 0i) {
                                                        let _e3583 = clamp(_e3495, _e3507.xy, _e3507.zw);
                                                        let _e3588 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3583.x, _e3583.y, _e3463.z).xy, _e3463.z);
                                                        phi_12940_ = _e3588;
                                                        break;
                                                    }
                                                    let _e3590 = ((_e3495 / _e3498) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3591 = floor(_e3590);
                                                    let _e3592 = (_e3590 - _e3591);
                                                    let _e3594 = (_e3579 == 1i);
                                                    if _e3594 {
                                                        let _e3615 = (_e3592 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e3615);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e3615);
                                                        let _e3621 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e3592) / _e3621) - vec2<f32>(1f, 1f));
                                                        let _e3625 = local_11[1i];
                                                        local_12[1i] = ((_e3592 / _e3625) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3595 = (_e3592 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e3595);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e3595);
                                                        let _e3603 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e3592 * 2f)) / _e3603) - vec2<f32>(2f, 2f));
                                                        let _e3608 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e3592) / _e3608);
                                                        let _e3611 = local_11[2i];
                                                        local_12[2i] = ((_e3592 / _e3611) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3630 = select(3i, 2i, _e3594);
                                                    phi_12933_ = 0f;
                                                    phi_12930_ = 0i;
                                                    loop {
                                                        let _e3632 = phi_12933_;
                                                        let _e3634 = phi_12930_;
                                                        local_54 = _e3632;
                                                        if (_e3634 < _e3630) {
                                                            phi_12939_ = _e3632;
                                                            phi_12936_ = 0i;
                                                            loop {
                                                                let _e3637 = phi_12939_;
                                                                let _e3639 = phi_12936_;
                                                                local_66 = _e3637;
                                                                if (_e3639 < _e3630) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3643 = local_12[_e3639][0u];
                                                                    let _e3646 = local_12[_e3634][1u];
                                                                    let _e3652 = clamp((_e3498 * ((_e3591 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3643, _e3646))), _e3507.xy, _e3507.zw);
                                                                    let _e3655 = local_11[_e3639][0u];
                                                                    let _e3658 = local_11[_e3634][1u];
                                                                    let _e3664 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3652.x, _e3652.y, _e3463.z).xy, _e3463.z);
                                                                    phi_12939_ = (_e3637 + ((_e3655 * _e3658) * _e3664));
                                                                    phi_12936_ = (_e3639 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4300 = local_66;
                                                            phi_12933_ = _e4300;
                                                            phi_12930_ = (_e3634 + 1i);
                                                        }
                                                    }
                                                    let _e3670 = local_54;
                                                    phi_12940_ = (_e3670 * select(0.0069444445f, 0.0625f, _e3594));
                                                    break;
                                                }
                                            }
                                            let _e3673 = phi_12940_;
                                            phi_12944_ = _e3673;
                                            break;
                                        }
                                    }
                                    let _e3675 = phi_12944_;
                                    phi_12946_ = _e3675;
                                    break;
                                }
                                let _e3676 = (_e3385 - _e3425);
                                let _e3679 = global.member_21[3u];
                                if (_e3676 >= u32(_e3679)) {
                                    phi_12946_ = 1f;
                                    break;
                                }
                                let _e3684 = global.member_27[_e3676];
                                let _e3687 = global.member_28[_e3676];
                                let _e3689 = _e3684.xyz;
                                let _e3692 = (_e3684.w * length((_e1241 - _e3689)));
                                let _e3695 = global.member_25[0u];
                                let _e3701 = global.member_25[1u];
                                let _e3705 = (((_e1241 + (_e1248 * (_e3692 * _e3695))) + (_e3399 * (_e3692 * _e3701))) - _e3689);
                                let _e3706 = abs(_e3705);
                                let _e3709 = (_e3706.x >= _e3706.y);
                                phi_7856_ = _e3709;
                                if _e3709 {
                                    phi_7856_ = (_e3706.x >= _e3706.z);
                                }
                                let _e3713 = phi_7856_;
                                if _e3713 {
                                    phi_12912_ = select(1i, 0i, (_e3705.x > 0f));
                                    phi_12910_ = _e3706.x;
                                } else {
                                    let _e3715 = (_e3706.y >= _e3706.z);
                                    if _e3715 {
                                        phi_12913_ = select(3i, 2i, (_e3705.y > 0f));
                                    } else {
                                        phi_12913_ = select(5i, 4i, (_e3705.z > 0f));
                                    }
                                    let _e3723 = phi_12913_;
                                    phi_12912_ = _e3723;
                                    phi_12910_ = select(_e3706.z, _e3706.y, _e3715);
                                }
                                let _e3729 = phi_12912_;
                                let _e3731 = phi_12910_;
                                if (_e3731 <= 0f) {
                                    phi_12946_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3734 = local_13[_e3729];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3737 = local_14[_e3729];
                                let _e3742 = global.member_24[2u];
                                let _e3745 = (vec2<f32>(dot(_e3705, _e3734), dot(_e3705, _e3737)) / vec2((_e3731 * _e3742)));
                                let _e3749 = (_e3687.z + (_e3687.w / _e3731));
                                if (_e3749 > 1f) {
                                    phi_12946_ = 1f;
                                    break;
                                }
                                let _e3764 = global.member_24;
                                let _e3765 = _e3764.xy;
                                let _e3767 = (_e3687.xy + (vec2<f32>(f32((_e3729 - (i32(floor((f32(_e3729) / f32(3i)))) * 3i))), f32((_e3729 / 3i))) * _e3765));
                                let _e3777 = global.member_25[3u];
                                let _e3779 = (_e3767 + (vec2<f32>((0.5f + (0.5f * _e3745.x)), (0.5f - (0.5f * _e3745.y))) * _e3765));
                                let _e3781 = global.member_22;
                                let _e3782 = _e3781.xy;
                                let _e3783 = (_e3782 * 0.5f);
                                let _e3784 = (_e3767 + _e3783);
                                let _e3786 = ((_e3767 + _e3765) - _e3783);
                                let _e3791 = vec4<f32>(_e3784.x, _e3784.y, _e3786.x, _e3786.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3795 = global.member_25[2u];
                                        let _e3796 = i32(_e3795);
                                        if (_e3796 > 0i) {
                                            let _e3801 = global.member_10[3u];
                                            let _e3809 = (fract((52.982918f * fract(dot((_e3316 + vec2((5.588238f * _e3801))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12929_ = vec2<f32>(cos(_e3809), sin(_e3809));
                                            phi_12927_ = 0f;
                                            phi_12926_ = 0f;
                                            phi_12925_ = 0i;
                                            loop {
                                                let _e3816 = phi_12929_;
                                                let _e3818 = phi_12927_;
                                                let _e3820 = phi_12926_;
                                                let _e3822 = phi_12925_;
                                                local_55 = _e3820;
                                                local_56 = _e3818;
                                                if (_e3822 < _e3796) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3826 = ((f32(_e3822) + 0.5f) * (1f / f32(_e3796)));
                                                    let _e3830 = (1f - (0.5f * _e3826));
                                                    let _e3835 = clamp((_e3779 + ((_e3816 * sqrt(_e3826)) * (_e3782 * _e3777))), _e3791.xy, _e3791.zw);
                                                    let _e3840 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3835.x, _e3835.y, _e3749).xy, _e3749);
                                                    phi_12929_ = vec2<f32>(((_e3816.x * -0.7373688f) - (_e3816.y * 0.6754903f)), ((_e3816.x * 0.6754903f) + (_e3816.y * -0.7373688f)));
                                                    phi_12927_ = (_e3818 + _e3830);
                                                    phi_12926_ = (_e3820 + (_e3830 * _e3840));
                                                    phi_12925_ = (_e3822 + 1i);
                                                }
                                            }
                                            let _e3855 = local_55;
                                            let _e3857 = local_56;
                                            phi_12928_ = (_e3855 / _e3857);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3862 = global.member_22[2u];
                                                let _e3863 = i32(_e3862);
                                                if (_e3863 <= 0i) {
                                                    let _e3867 = clamp(_e3779, _e3791.xy, _e3791.zw);
                                                    let _e3872 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3867.x, _e3867.y, _e3749).xy, _e3749);
                                                    phi_12924_ = _e3872;
                                                    break;
                                                }
                                                let _e3874 = ((_e3779 / _e3782) + vec2<f32>(0.5f, 0.5f));
                                                let _e3875 = floor(_e3874);
                                                let _e3876 = (_e3874 - _e3875);
                                                let _e3878 = (_e3863 == 1i);
                                                if _e3878 {
                                                    let _e3899 = (_e3876 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e3899);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e3899);
                                                    let _e3905 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e3876) / _e3905) - vec2<f32>(1f, 1f));
                                                    let _e3909 = local_9[1i];
                                                    local_10[1i] = ((_e3876 / _e3909) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3879 = (_e3876 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e3879);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e3879);
                                                    let _e3887 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e3876 * 2f)) / _e3887) - vec2<f32>(2f, 2f));
                                                    let _e3892 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e3876) / _e3892);
                                                    let _e3895 = local_9[2i];
                                                    local_10[2i] = ((_e3876 / _e3895) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3914 = select(3i, 2i, _e3878);
                                                phi_12917_ = 0f;
                                                phi_12914_ = 0i;
                                                loop {
                                                    let _e3916 = phi_12917_;
                                                    let _e3918 = phi_12914_;
                                                    local_57 = _e3916;
                                                    if (_e3918 < _e3914) {
                                                        phi_12923_ = _e3916;
                                                        phi_12920_ = 0i;
                                                        loop {
                                                            let _e3921 = phi_12923_;
                                                            let _e3923 = phi_12920_;
                                                            local_67 = _e3921;
                                                            if (_e3923 < _e3914) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3927 = local_10[_e3923][0u];
                                                                let _e3930 = local_10[_e3918][1u];
                                                                let _e3936 = clamp((_e3782 * ((_e3875 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3927, _e3930))), _e3791.xy, _e3791.zw);
                                                                let _e3939 = local_9[_e3923][0u];
                                                                let _e3942 = local_9[_e3918][1u];
                                                                let _e3948 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3936.x, _e3936.y, _e3749).xy, _e3749);
                                                                phi_12923_ = (_e3921 + ((_e3939 * _e3942) * _e3948));
                                                                phi_12920_ = (_e3923 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4319 = local_67;
                                                        phi_12917_ = _e4319;
                                                        phi_12914_ = (_e3918 + 1i);
                                                    }
                                                }
                                                let _e3954 = local_57;
                                                phi_12924_ = (_e3954 * select(0.0069444445f, 0.0625f, _e3878));
                                                break;
                                            }
                                        }
                                        let _e3957 = phi_12924_;
                                        phi_12928_ = _e3957;
                                        break;
                                    }
                                }
                                let _e3959 = phi_12928_;
                                phi_12946_ = _e3959;
                                break;
                            }
                        }
                        let _e3961 = phi_12946_;
                        phi_13015_ = (_e3420 * _e3961);
                    }
                    let _e3964 = phi_13015_;
                    let _e3965 = dot(_e1233, _e3399);
                    local_65 = (_e3367 + (((_e1895 * max(_e3965, 0f)) * _e3964) + (_e3964 * ((pow(max(dot(_e1233, normalize((_e3399 + _e1243))), 0f), _e3216) * _e3220) * step(0f, _e3965)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4286 = local_65;
                    phi_12852_ = _e4286;
                    phi_12848_ = (_e3369 + bitcast<u32>(1i));
                }
            }
            let _e4330 = local_68;
            phi_12850_ = _e4330;
        }
        let _e3983 = phi_12850_;
        phi_12849_ = _e3983;
    } else {
        if _e268 {
            phi_12280_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e418.x > 0f) {
                let _e1996 = textureSampleGrad(global_28, global_5, _e416, _e414.xy, _e414.zw);
                phi_12280_ = (_e1996 * _e418.x);
            }
            let _e1999 = phi_12280_;
            phi_12294_ = _e1999;
            if (_e418.y > 0f) {
                let _e2004 = textureSampleGrad(global_28, global_5, _e412, _e410.xy, _e410.zw);
                phi_12294_ = (_e1999 + (_e2004 * _e418.y));
            }
            let _e2008 = phi_12294_;
            phi_12295_ = _e2008;
            if (_e418.z > 0f) {
                let _e2013 = textureSampleGrad(global_28, global_5, _e408, _e406.xy, _e406.zw);
                phi_12295_ = (_e2008 + (_e2013 * _e418.z));
            }
            let _e2017 = phi_12295_;
            phi_12296_ = _e2017;
        } else {
            let _e1991 = textureSample(global_28, global_5, _e264);
            phi_12296_ = _e1991;
        }
        let _e2019 = phi_12296_;
        let _e2022 = global_8.member_4[0u];
        let _e2025 = clamp((_e2022 * _e2019.z), 0f, 1f);
        let _e2028 = global_8.member_4[1u];
        let _e2031 = clamp((_e2028 * _e2019.y), 0.045f, 1f);
        phi_12447_ = _e2025;
        phi_12429_ = _e2031;
        if (_e859 > 0f) {
            phi_12447_ = mix(_e2025, _e857.y, _e859);
            phi_12429_ = mix(_e2031, max(_e857.x, 0.045f), _e859);
        }
        let _e2039 = phi_12447_;
        let _e2041 = phi_12429_;
        let _e2042 = (_e2041 * _e2041);
        let _e2044 = (_e1895 * (1f - _e2039));
        let _e2046 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1895, vec3(_e2039));
        let _e2047 = (_e1224 > 0f);
        phi_12495_ = _e1233;
        if _e2047 {
            let _e2048 = dpdx(_e1241);
            let _e2049 = dpdy(_e1241);
            let _e2050 = cross(_e2048, _e2049);
            phi_12496_ = _e1233;
            if (dot(_e2050, _e2050) > 0.00000000000000000001f) {
                phi_12496_ = normalize(((normalize(_e2050) * select(1f, -1f, (dot(_e2050, _e1243) < 0f))) + (_e1233 - _e863)));
            }
            let _e2062 = phi_12496_;
            phi_12495_ = _e2062;
        }
        let _e2064 = phi_12495_;
        let _e2066 = max(dot(_e2064, _e1243), 0.0001f);
        let _e2069 = dot(_e2064, _e1237);
        let _e2070 = clamp(_e2069, 0f, 1f);
        let _e2072 = clamp(dot(_e2064, _e1245), 0f, 1f);
        let _e2074 = clamp(dot(_e1243, _e1245), 0f, 1f);
        phi_12500_ = _e2066;
        phi_12499_ = _e2074;
        if _e2047 {
            phi_12500_ = max(_e2066, 0.5f);
            phi_12499_ = max(_e2074, 0.5f);
        }
        let _e2078 = phi_12500_;
        let _e2080 = phi_12499_;
        let _e2083 = (vec3<f32>(1f, 1f, 1f) - _e2046);
        let _e2085 = (_e2046 + (_e2083 * pow((1f - _e2080), 5f)));
        let _e2086 = (_e2042 * _e2042);
        let _e2088 = (_e2086 - 1f);
        let _e2090 = (((_e2072 * _e2072) * _e2088) + 1f);
        let _e2095 = (1f - _e2086);
        let _e2098 = sqrt((((_e2078 * _e2078) * _e2095) + _e2086));
        let _e2117 = ((((((vec3<f32>(1f, 1f, 1f) - _e2085) * _e2044) * clamp(dot(_e1233, _e1237), 0f, 1f)) + (((_e2085 * ((_e2086 / ((3.1415927f * _e2090) * _e2090)) * (0.5f / max(((_e2070 * _e2098) + (_e2078 * sqrt((((_e2070 * _e2070) * _e2095) + _e2086)))), 0.00001f)))) * 3.1415927f) * _e2070)) * _e1902) * _e1893);
        phi_12628_ = _e2117;
        if _e2047 {
            phi_12628_ = (_e2117 + (((((_e2044 * _e1902) * _e1893) * _e1224) * clamp(-(_e2069), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e1243), _e1237), 0f, 1f), 3f)))));
        }
        let _e2133 = phi_12628_;
        let _e2136 = global.member_29[0u];
        if (_e2136 > 0.5f) {
            let _e2180 = textureSample(global_6, global_7, (((vec2<f32>(_e2078, _e2041) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2183 = global.member_29;
            let _e2190 = ((_e2183.z * _e1233.x) - (_e2183.w * _e1233.z));
            let _e2194 = ((_e2183.w * _e1233.x) + (_e2183.z * _e1233.z));
            let _e2198 = (1.092548f * _e2190);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e1233.y), (0.488603f * _e2194), (0.488603f * _e2190), (_e2198 * _e1233.y), ((1.092548f * _e1233.y) * _e2194), (0.315392f * (((3f * _e2194) * _e2194) - 1f)), (_e2198 * _e2194), (0.546274f * ((_e2190 * _e2190) - (_e1233.y * _e1233.y))));
            phi_12532_ = vec3<f32>(0f, 0f, 0f);
            phi_12531_ = 0i;
            loop {
                let _e2213 = phi_12532_;
                let _e2215 = phi_12531_;
                local_42 = _e2213;
                if (_e2215 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2219 = textureLoad(global_4, (vec2<i32>(496i, 256i) + vec2<i32>(_e2215, 0i)), 0i);
                    let _e2222 = local_8[_e2215];
                    phi_12532_ = (_e2213 + (_e2219.xyz * _e2222));
                    phi_12531_ = (_e2215 + 1i);
                }
            }
            let _e2227 = local_42;
            let _e2231 = global.member_29[1u];
            let _e2234 = reflect(-(_e1243), _e2064);
            let _e2251 = vec2<f32>(((atan2(((_e2183.z * _e2234.x) - (_e2183.w * _e2234.z)), -(((_e2183.w * _e2234.x) + (_e2183.z * _e2234.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2234.y, -1f, 1f)) * 0.31830987f));
            let _e2252 = (_e2041 * 5f);
            let _e2254 = min(i32(_e2252), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2256 = local_6[_e2254];
            let _e2260 = ((_e2251 * vec2<f32>(_e2256.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2261 = floor(_e2260);
            let _e2262 = (_e2260 - _e2261);
            let _e2264 = i32(_e2261.x);
            let _e2266 = i32(_e2261.y);
            phi_12535_ = _e2264;
            if (_e2264 < 0i) {
                phi_12535_ = (_e2264 + _e2256.z);
            }
            let _e2271 = phi_12535_;
            phi_12536_ = _e2271;
            if (_e2271 >= _e2256.z) {
                phi_12536_ = (_e2271 - _e2256.z);
            }
            let _e2276 = phi_12536_;
            let _e2277 = (_e2276 + 1i);
            let _e2279 = select(_e2277, 0i, (_e2277 == _e2256.z));
            let _e2283 = min((_e2266 + 1i), (_e2256.w - 1i));
            let _e2284 = max(_e2266, 0i);
            let _e2285 = _e2256.xy;
            let _e2288 = textureLoad(global_4, (_e2285 + vec2<i32>(_e2276, _e2284)), 0i);
            let _e2292 = textureLoad(global_4, (_e2285 + vec2<i32>(_e2279, _e2284)), 0i);
            let _e2296 = textureLoad(global_4, (_e2285 + vec2<i32>(_e2276, _e2283)), 0i);
            let _e2300 = textureLoad(global_4, (_e2285 + vec2<i32>(_e2279, _e2283)), 0i);
            let _e2303 = vec3(_e2262.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2311 = local_7[(_e2254 + 1i)];
            let _e2315 = ((_e2251 * vec2<f32>(_e2311.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2316 = floor(_e2315);
            let _e2317 = (_e2315 - _e2316);
            let _e2319 = i32(_e2316.x);
            let _e2321 = i32(_e2316.y);
            phi_12542_ = _e2319;
            if (_e2319 < 0i) {
                phi_12542_ = (_e2319 + _e2311.z);
            }
            let _e2326 = phi_12542_;
            phi_12543_ = _e2326;
            if (_e2326 >= _e2311.z) {
                phi_12543_ = (_e2326 - _e2311.z);
            }
            let _e2331 = phi_12543_;
            let _e2332 = (_e2331 + 1i);
            let _e2334 = select(_e2332, 0i, (_e2332 == _e2311.z));
            let _e2338 = min((_e2321 + 1i), (_e2311.w - 1i));
            let _e2339 = max(_e2321, 0i);
            let _e2340 = _e2311.xy;
            let _e2343 = textureLoad(global_4, (_e2340 + vec2<i32>(_e2331, _e2339)), 0i);
            let _e2347 = textureLoad(global_4, (_e2340 + vec2<i32>(_e2334, _e2339)), 0i);
            let _e2351 = textureLoad(global_4, (_e2340 + vec2<i32>(_e2331, _e2338)), 0i);
            let _e2355 = textureLoad(global_4, (_e2340 + vec2<i32>(_e2334, _e2338)), 0i);
            let _e2358 = vec3(_e2317.x);
            phi_12586_ = (max(_e2227, vec3<f32>(0f, 0f, 0f)) * _e2231);
            phi_12574_ = _e2180.xy;
            phi_12550_ = (mix(mix(mix(_e2288.xyz, _e2292.xyz, _e2303), mix(_e2296.xyz, _e2300.xyz, _e2303), vec3(_e2262.y)), mix(mix(_e2343.xyz, _e2347.xyz, _e2358), mix(_e2351.xyz, _e2355.xyz, _e2358), vec3(_e2317.y)), vec3((_e2252 - f32(_e2254)))) * _e2231);
        } else {
            let _e2139 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2041) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2152 = global.member_9;
            let _e2153 = _e2152.xyz;
            let _e2155 = global.member_8;
            let _e2156 = _e2155.xyz;
            let _e2164 = global.member_8[3u];
            let _e2165 = (mix(_e2153, _e2156, vec3(((_e1233.y * 0.5f) + 0.5f))) * _e2164);
            phi_12586_ = _e2165;
            phi_12574_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2139.x * _e2139.x), exp2((-9.28f * _e2078))) * _e2139.x) + _e2139.y)) + _e2139.zw);
            phi_12550_ = mix((mix(_e2153, _e2156, vec3(((reflect(-(_e1243), _e2064).y * 0.5f) + 0.5f))) * _e2164), _e2165, vec3(_e2041));
        }
        let _e2370 = phi_12586_;
        let _e2372 = phi_12574_;
        let _e2374 = phi_12550_;
        phi_4033_ = _e1903;
        if _e1903 {
            let _e2377 = global.member_33[2u];
            phi_4033_ = (_e2377 > 0.5f);
        }
        let _e2380 = phi_4033_;
        phi_12595_ = _e2374;
        if _e2380 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2383 = global.member_31;
                    let _e2384 = _e2383.xyz;
                    let _e2387 = global.member_33[0u];
                    let _e2392 = global.member_31[3u];
                    let _e2401 = global.member_32[1u];
                    let _e2407 = global.member_32[0u];
                    let _e2410 = (((_e2407 * (1f - smoothstep((_e2387 * 0.5f), _e2387, abs((dot(_e2384, _e1241) - _e2392))))) * smoothstep(0.5f, 0.9f, dot(_e1248, _e2384))) * (1f - smoothstep((_e2401 * 0.5f), _e2401, _e2041)));
                    if (_e2410 <= 0f) {
                        phi_12571_ = _e2374;
                        break;
                    }
                    let _e2417 = global.member_32[3u];
                    let _e2419 = (_e1241 + ((_e1233 - (_e2384 * dot(_e1233, _e2384))) * _e2417));
                    let _e2421 = global.member_30;
                    let _e2426 = (_e2421 * vec4<f32>(_e2419.x, _e2419.y, _e2419.z, 1f));
                    let _e2438 = global.member_32[2u];
                    phi_12570_ = 0f;
                    phi_12569_ = vec3<f32>(0f, 0f, 0f);
                    phi_12568_ = 0i;
                    loop {
                        let _e2441 = phi_12570_;
                        let _e2443 = phi_12569_;
                        let _e2445 = phi_12568_;
                        local_43 = _e2443;
                        local_44 = _e2441;
                        if (_e2445 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2447 = f32(_e2445);
                            let _e2452 = (_e2447 * 2.3999631f);
                            let _e2456 = global.member_33[1u];
                            let _e2461 = ((((vec2<f32>(_e2426.x, -(_e2426.y)) / vec2(_e2426.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2452) * _e2456), sin(_e2452)) * (sqrt(((_e2447 + 0.5f) * 0.083333336f)) * (_e2438 * _e2041))));
                            let _e2463 = min(_e2461, (vec2<f32>(1f, 1f) - _e2461));
                            let _e2467 = smoothstep(0f, 0.04f, min(_e2463.x, _e2463.y));
                            let _e2469 = textureSampleLevel(global_22, global_5, clamp(_e2461, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2470 = _e2469.xyz;
                            phi_12570_ = (_e2441 + (_e2469.w * _e2467));
                            phi_12569_ = (_e2443 + ((_e2470 / (vec3<f32>(1f, 1f, 1f) - min(_e2470, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2467));
                            phi_12568_ = (_e2445 + 1i);
                        }
                    }
                    let _e2481 = local_43;
                    let _e2484 = local_44;
                    phi_12571_ = mix(_e2374, ((_e2481 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2374 * (1f - (_e2484 * 0.083333336f)))), vec3(_e2410));
                    break;
                }
            }
            let _e2492 = phi_12571_;
            phi_12595_ = _e2492;
        }
        let _e2494 = phi_12595_;
        let _e2499 = ((_e2046 * _e2372.x) + vec3(_e2372.y));
        let _e2506 = (_e2133 + (((((vec3<f32>(1f, 1f, 1f) - _e2499) * _e2044) * _e2370) + (_e2499 * _e2494)) * _e1989));
        let _e2509 = global.member_13[3u];
        phi_12853_ = _e2506;
        if (_e2509 > 0.5f) {
            let _e2512 = global.member_11;
            let _e2517 = global.member_11[3u];
            let _e2519 = global_3;
            let _e2520 = _e2519.xy;
            let _e2522 = global.member_12;
            let _e2527 = global.member_13;
            let _e2530 = clamp(floor((_e2520 * _e2522.xy)), vec2<f32>(0f, 0f), (_e2527.xy - vec2<f32>(1f, 1f)));
            let _e2535 = global.member_12[2u];
            let _e2539 = global.member_12[3u];
            let _e2544 = global.member_13[2u];
            let _e2549 = global.member_13[1u];
            let _e2555 = global.member_13[0u];
            let _e2559 = u32(((((clamp(floor(((log2(max((dot(_e2512.xyz, _e1241) + _e2517), 0.000001f)) * _e2535) + _e2539)), 0f, (_e2544 - 1f)) * _e2549) + _e2530.y) * _e2555) + _e2530.x));
            let _e2566 = global_20.member[(_e2559 >> bitcast<u32>(2i))][(_e2559 & 3u)];
            let _e2567 = (_e2566 & 65535u);
            phi_12790_ = _e2506;
            phi_12661_ = _e2567;
            loop {
                let _e2571 = phi_12790_;
                let _e2573 = phi_12661_;
                local_64 = _e2571;
                if (_e2573 < (_e2567 + (_e2566 >> bitcast<u32>(16i)))) {
                    let _e2576 = (_e2573 / 3u);
                    let _e2583 = global_21.member[(_e2576 >> bitcast<u32>(2i))][(_e2576 & 3u)];
                    let _e2589 = ((_e2583 >> bitcast<u32>(((_e2573 - (_e2576 * 3u)) * 10u))) & 1023u);
                    let _e2592 = global_16.member[_e2589];
                    let _e2594 = (_e2592.xyz - _e1241);
                    let _e2595 = dot(_e2594, _e2594);
                    let _e2597 = (_e2595 * _e2592.w);
                    let _e2600 = clamp((1f - (_e2597 * _e2597)), 0f, 1f);
                    let _e2603 = (_e2594 * inverseSqrt(max(_e2595, 0.00000001f)));
                    let _e2606 = global_18.member[_e2589];
                    let _e2609 = global_19.member[_e2589];
                    let _e2617 = clamp(((dot(-(_e2603), _e2609.xyz) * _e2606.w) + _e2609.w), 0f, 1f);
                    let _e2624 = (_e2606.xyz * ((((_e2600 * _e2600) * _e2617) * _e2617) / max(_e2595, 0.0001f)));
                    phi_12788_ = _e2624;
                    if _e1251 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e2628 = global.member_21[2u];
                                let _e2629 = u32(_e2628);
                                if (_e2589 < _e2629) {
                                    let _e2633 = global.member_26[_e2589];
                                    let _e2636 = global.member_15[_e2589];
                                    let _e2645 = (_e2633.z * max((_e2636 * vec4<f32>(_e1241.x, _e1241.y, _e1241.z, 1f)).w, 0f));
                                    let _e2648 = global.member_25[0u];
                                    let _e2654 = global.member_25[1u];
                                    let _e2657 = ((_e1241 + (_e1248 * (_e2645 * _e2648))) + (_e2603 * (_e2645 * _e2654)));
                                    let _e2662 = (_e2636 * vec4<f32>(_e2657.x, _e2657.y, _e2657.z, 1f));
                                    if (_e2662.w <= 0f) {
                                        phi_12698_ = 1f;
                                        break;
                                    }
                                    let _e2667 = (_e2662.xyz / vec3(_e2662.w));
                                    let _e2669 = (_e2667.x < 0f);
                                    phi_9991_ = _e2669;
                                    if !(_e2669) {
                                        phi_9991_ = (_e2667.x > 1f);
                                    }
                                    let _e2673 = phi_9991_;
                                    phi_9998_ = _e2673;
                                    if !(_e2673) {
                                        phi_9998_ = (_e2667.y < 0f);
                                    }
                                    let _e2678 = phi_9998_;
                                    phi_10005_ = _e2678;
                                    if !(_e2678) {
                                        phi_10005_ = (_e2667.y > 1f);
                                    }
                                    let _e2683 = phi_10005_;
                                    phi_10012_ = _e2683;
                                    if !(_e2683) {
                                        phi_10012_ = (_e2667.z > 1f);
                                    }
                                    let _e2688 = phi_10012_;
                                    if _e2688 {
                                        phi_12698_ = 1f;
                                        break;
                                    }
                                    let _e2691 = _e2633.xy;
                                    let _e2693 = global.member_23;
                                    let _e2694 = _e2693.zw;
                                    let _e2697 = global.member_25[3u];
                                    let _e2699 = (_e2691 + (_e2667.xy * _e2694));
                                    let _e2701 = global.member_22;
                                    let _e2702 = _e2701.xy;
                                    let _e2703 = (_e2702 * 0.5f);
                                    let _e2704 = (_e2691 + _e2703);
                                    let _e2706 = ((_e2691 + _e2694) - _e2703);
                                    let _e2711 = vec4<f32>(_e2704.x, _e2704.y, _e2706.x, _e2706.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e2715 = global.member_25[2u];
                                            let _e2716 = i32(_e2715);
                                            if (_e2716 > 0i) {
                                                let _e2721 = global.member_10[3u];
                                                let _e2729 = (fract((52.982918f * fract(dot((_e2520 + vec2((5.588238f * _e2721))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_12697_ = vec2<f32>(cos(_e2729), sin(_e2729));
                                                phi_12695_ = 0f;
                                                phi_12694_ = 0f;
                                                phi_12693_ = 0i;
                                                loop {
                                                    let _e2736 = phi_12697_;
                                                    let _e2738 = phi_12695_;
                                                    let _e2740 = phi_12694_;
                                                    let _e2742 = phi_12693_;
                                                    local_45 = _e2740;
                                                    local_46 = _e2738;
                                                    if (_e2742 < _e2716) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e2746 = ((f32(_e2742) + 0.5f) * (1f / f32(_e2716)));
                                                        let _e2750 = (1f - (0.5f * _e2746));
                                                        let _e2755 = clamp((_e2699 + ((_e2736 * sqrt(_e2746)) * (_e2702 * _e2697))), _e2711.xy, _e2711.zw);
                                                        let _e2760 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2755.x, _e2755.y, _e2667.z).xy, _e2667.z);
                                                        phi_12697_ = vec2<f32>(((_e2736.x * -0.7373688f) - (_e2736.y * 0.6754903f)), ((_e2736.x * 0.6754903f) + (_e2736.y * -0.7373688f)));
                                                        phi_12695_ = (_e2738 + _e2750);
                                                        phi_12694_ = (_e2740 + (_e2750 * _e2760));
                                                        phi_12693_ = (_e2742 + 1i);
                                                    }
                                                }
                                                let _e2775 = local_45;
                                                let _e2777 = local_46;
                                                phi_12696_ = (_e2775 / _e2777);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e2782 = global.member_22[2u];
                                                    let _e2783 = i32(_e2782);
                                                    if (_e2783 <= 0i) {
                                                        let _e2787 = clamp(_e2699, _e2711.xy, _e2711.zw);
                                                        let _e2792 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2787.x, _e2787.y, _e2667.z).xy, _e2667.z);
                                                        phi_12692_ = _e2792;
                                                        break;
                                                    }
                                                    let _e2794 = ((_e2699 / _e2702) + vec2<f32>(0.5f, 0.5f));
                                                    let _e2795 = floor(_e2794);
                                                    let _e2796 = (_e2794 - _e2795);
                                                    let _e2798 = (_e2783 == 1i);
                                                    if _e2798 {
                                                        let _e2819 = (_e2796 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e2819);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e2819);
                                                        let _e2825 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e2796) / _e2825) - vec2<f32>(1f, 1f));
                                                        let _e2829 = local_2[1i];
                                                        local_3[1i] = ((_e2796 / _e2829) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e2799 = (_e2796 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e2799);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e2799);
                                                        let _e2807 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e2796 * 2f)) / _e2807) - vec2<f32>(2f, 2f));
                                                        let _e2812 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e2796) / _e2812);
                                                        let _e2815 = local_2[2i];
                                                        local_3[2i] = ((_e2796 / _e2815) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e2834 = select(3i, 2i, _e2798);
                                                    phi_12685_ = 0f;
                                                    phi_12682_ = 0i;
                                                    loop {
                                                        let _e2836 = phi_12685_;
                                                        let _e2838 = phi_12682_;
                                                        local_47 = _e2836;
                                                        if (_e2838 < _e2834) {
                                                            phi_12691_ = _e2836;
                                                            phi_12688_ = 0i;
                                                            loop {
                                                                let _e2841 = phi_12691_;
                                                                let _e2843 = phi_12688_;
                                                                local_62 = _e2841;
                                                                if (_e2843 < _e2834) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e2847 = local_3[_e2843][0u];
                                                                    let _e2850 = local_3[_e2838][1u];
                                                                    let _e2856 = clamp((_e2702 * ((_e2795 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2847, _e2850))), _e2711.xy, _e2711.zw);
                                                                    let _e2859 = local_2[_e2843][0u];
                                                                    let _e2862 = local_2[_e2838][1u];
                                                                    let _e2868 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2856.x, _e2856.y, _e2667.z).xy, _e2667.z);
                                                                    phi_12691_ = (_e2841 + ((_e2859 * _e2862) * _e2868));
                                                                    phi_12688_ = (_e2843 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4249 = local_62;
                                                            phi_12685_ = _e4249;
                                                            phi_12682_ = (_e2838 + 1i);
                                                        }
                                                    }
                                                    let _e2874 = local_47;
                                                    phi_12692_ = (_e2874 * select(0.0069444445f, 0.0625f, _e2798));
                                                    break;
                                                }
                                            }
                                            let _e2877 = phi_12692_;
                                            phi_12696_ = _e2877;
                                            break;
                                        }
                                    }
                                    let _e2879 = phi_12696_;
                                    phi_12698_ = _e2879;
                                    break;
                                }
                                let _e2880 = (_e2589 - _e2629);
                                let _e2883 = global.member_21[3u];
                                if (_e2880 >= u32(_e2883)) {
                                    phi_12698_ = 1f;
                                    break;
                                }
                                let _e2888 = global.member_27[_e2880];
                                let _e2891 = global.member_28[_e2880];
                                let _e2893 = _e2888.xyz;
                                let _e2896 = (_e2888.w * length((_e1241 - _e2893)));
                                let _e2899 = global.member_25[0u];
                                let _e2905 = global.member_25[1u];
                                let _e2909 = (((_e1241 + (_e1248 * (_e2896 * _e2899))) + (_e2603 * (_e2896 * _e2905))) - _e2893);
                                let _e2910 = abs(_e2909);
                                let _e2913 = (_e2910.x >= _e2910.y);
                                phi_10084_ = _e2913;
                                if _e2913 {
                                    phi_10084_ = (_e2910.x >= _e2910.z);
                                }
                                let _e2917 = phi_10084_;
                                if _e2917 {
                                    phi_12664_ = select(1i, 0i, (_e2909.x > 0f));
                                    phi_12662_ = _e2910.x;
                                } else {
                                    let _e2919 = (_e2910.y >= _e2910.z);
                                    if _e2919 {
                                        phi_12665_ = select(3i, 2i, (_e2909.y > 0f));
                                    } else {
                                        phi_12665_ = select(5i, 4i, (_e2909.z > 0f));
                                    }
                                    let _e2927 = phi_12665_;
                                    phi_12664_ = _e2927;
                                    phi_12662_ = select(_e2910.z, _e2910.y, _e2919);
                                }
                                let _e2933 = phi_12664_;
                                let _e2935 = phi_12662_;
                                if (_e2935 <= 0f) {
                                    phi_12698_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e2938 = local_4[_e2933];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e2941 = local_5[_e2933];
                                let _e2946 = global.member_24[2u];
                                let _e2949 = (vec2<f32>(dot(_e2909, _e2938), dot(_e2909, _e2941)) / vec2((_e2935 * _e2946)));
                                let _e2953 = (_e2891.z + (_e2891.w / _e2935));
                                if (_e2953 > 1f) {
                                    phi_12698_ = 1f;
                                    break;
                                }
                                let _e2968 = global.member_24;
                                let _e2969 = _e2968.xy;
                                let _e2971 = (_e2891.xy + (vec2<f32>(f32((_e2933 - (i32(floor((f32(_e2933) / f32(3i)))) * 3i))), f32((_e2933 / 3i))) * _e2969));
                                let _e2981 = global.member_25[3u];
                                let _e2983 = (_e2971 + (vec2<f32>((0.5f + (0.5f * _e2949.x)), (0.5f - (0.5f * _e2949.y))) * _e2969));
                                let _e2985 = global.member_22;
                                let _e2986 = _e2985.xy;
                                let _e2987 = (_e2986 * 0.5f);
                                let _e2988 = (_e2971 + _e2987);
                                let _e2990 = ((_e2971 + _e2969) - _e2987);
                                let _e2995 = vec4<f32>(_e2988.x, _e2988.y, _e2990.x, _e2990.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2999 = global.member_25[2u];
                                        let _e3000 = i32(_e2999);
                                        if (_e3000 > 0i) {
                                            let _e3005 = global.member_10[3u];
                                            let _e3013 = (fract((52.982918f * fract(dot((_e2520 + vec2((5.588238f * _e3005))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_12681_ = vec2<f32>(cos(_e3013), sin(_e3013));
                                            phi_12679_ = 0f;
                                            phi_12678_ = 0f;
                                            phi_12677_ = 0i;
                                            loop {
                                                let _e3020 = phi_12681_;
                                                let _e3022 = phi_12679_;
                                                let _e3024 = phi_12678_;
                                                let _e3026 = phi_12677_;
                                                local_48 = _e3024;
                                                local_49 = _e3022;
                                                if (_e3026 < _e3000) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3030 = ((f32(_e3026) + 0.5f) * (1f / f32(_e3000)));
                                                    let _e3034 = (1f - (0.5f * _e3030));
                                                    let _e3039 = clamp((_e2983 + ((_e3020 * sqrt(_e3030)) * (_e2986 * _e2981))), _e2995.xy, _e2995.zw);
                                                    let _e3044 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3039.x, _e3039.y, _e2953).xy, _e2953);
                                                    phi_12681_ = vec2<f32>(((_e3020.x * -0.7373688f) - (_e3020.y * 0.6754903f)), ((_e3020.x * 0.6754903f) + (_e3020.y * -0.7373688f)));
                                                    phi_12679_ = (_e3022 + _e3034);
                                                    phi_12678_ = (_e3024 + (_e3034 * _e3044));
                                                    phi_12677_ = (_e3026 + 1i);
                                                }
                                            }
                                            let _e3059 = local_48;
                                            let _e3061 = local_49;
                                            phi_12680_ = (_e3059 / _e3061);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3066 = global.member_22[2u];
                                                let _e3067 = i32(_e3066);
                                                if (_e3067 <= 0i) {
                                                    let _e3071 = clamp(_e2983, _e2995.xy, _e2995.zw);
                                                    let _e3076 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3071.x, _e3071.y, _e2953).xy, _e2953);
                                                    phi_12676_ = _e3076;
                                                    break;
                                                }
                                                let _e3078 = ((_e2983 / _e2986) + vec2<f32>(0.5f, 0.5f));
                                                let _e3079 = floor(_e3078);
                                                let _e3080 = (_e3078 - _e3079);
                                                let _e3082 = (_e3067 == 1i);
                                                if _e3082 {
                                                    let _e3103 = (_e3080 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3103);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3103);
                                                    let _e3109 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3080) / _e3109) - vec2<f32>(1f, 1f));
                                                    let _e3113 = local[1i];
                                                    local_1[1i] = ((_e3080 / _e3113) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3083 = (_e3080 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3083);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3083);
                                                    let _e3091 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3080 * 2f)) / _e3091) - vec2<f32>(2f, 2f));
                                                    let _e3096 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3080) / _e3096);
                                                    let _e3099 = local[2i];
                                                    local_1[2i] = ((_e3080 / _e3099) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3118 = select(3i, 2i, _e3082);
                                                phi_12669_ = 0f;
                                                phi_12666_ = 0i;
                                                loop {
                                                    let _e3120 = phi_12669_;
                                                    let _e3122 = phi_12666_;
                                                    local_50 = _e3120;
                                                    if (_e3122 < _e3118) {
                                                        phi_12675_ = _e3120;
                                                        phi_12672_ = 0i;
                                                        loop {
                                                            let _e3125 = phi_12675_;
                                                            let _e3127 = phi_12672_;
                                                            local_63 = _e3125;
                                                            if (_e3127 < _e3118) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3131 = local_1[_e3127][0u];
                                                                let _e3134 = local_1[_e3122][1u];
                                                                let _e3140 = clamp((_e2986 * ((_e3079 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3131, _e3134))), _e2995.xy, _e2995.zw);
                                                                let _e3143 = local[_e3127][0u];
                                                                let _e3146 = local[_e3122][1u];
                                                                let _e3152 = textureSampleCompare(global_2, global_1, vec3<f32>(_e3140.x, _e3140.y, _e2953).xy, _e2953);
                                                                phi_12675_ = (_e3125 + ((_e3143 * _e3146) * _e3152));
                                                                phi_12672_ = (_e3127 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4268 = local_63;
                                                        phi_12669_ = _e4268;
                                                        phi_12666_ = (_e3122 + 1i);
                                                    }
                                                }
                                                let _e3158 = local_50;
                                                phi_12676_ = (_e3158 * select(0.0069444445f, 0.0625f, _e3082));
                                                break;
                                            }
                                        }
                                        let _e3161 = phi_12676_;
                                        phi_12680_ = _e3161;
                                        break;
                                    }
                                }
                                let _e3163 = phi_12680_;
                                phi_12698_ = _e3163;
                                break;
                            }
                        }
                        let _e3165 = phi_12698_;
                        phi_12788_ = (_e2624 * _e3165);
                    }
                    let _e3168 = phi_12788_;
                    let _e3170 = normalize((_e2603 + _e1243));
                    let _e3172 = clamp(dot(_e1233, _e2603), 0f, 1f);
                    let _e3174 = clamp(dot(_e1233, _e3170), 0f, 1f);
                    let _e3180 = (_e2046 + (_e2083 * pow((1f - clamp(dot(_e1243, _e3170), 0f, 1f)), 5f)));
                    let _e3183 = (((_e3174 * _e3174) * _e2088) + 1f);
                    local_61 = (_e2571 + (((((vec3<f32>(1f, 1f, 1f) - _e3180) * _e2044) + ((_e3180 * ((_e2086 / ((3.1415927f * _e3183) * _e3183)) * (0.5f / max(((_e3172 * _e2098) + (_e2078 * sqrt((((_e3172 * _e3172) * _e2095) + _e2086)))), 0.00001f)))) * 3.1415927f)) * _e3172) * _e3168));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4235 = local_61;
                    phi_12790_ = _e4235;
                    phi_12661_ = (_e2573 + bitcast<u32>(1i));
                }
            }
            let _e4279 = local_64;
            phi_12853_ = _e4279;
        }
        let _e3208 = phi_12853_;
        phi_12849_ = _e3208;
    }
    let _e3985 = phi_12849_;
    let _e3988 = global_8.member_1[1u];
    let _e3992 = global_8.member_5;
    let _e3994 = textureSample(global_29, global_5, _e264);
    let _e3997 = global_27;
    let _e4003 = -(length(_e1242));
    let _e4006 = global.member_7[3u];
    let _e4012 = global.member_9[3u];
    phi_12907_ = (1f - exp((_e4003 * _e4006)));
    if (_e4012 != 0f) {
        let _e4016 = (_e4012 * (_e1241 - _e1240).y);
        if (abs(_e4016) < 0.0001f) {
            phi_12904_ = (1f - (0.5f * _e4016));
        } else {
            phi_12904_ = ((1f - exp(min(-(_e4016), 60f))) / _e4016);
        }
        let _e4027 = phi_12904_;
        let _e4031 = global.member_6[1u];
        let _e4034 = global.member_6[3u];
        phi_12907_ = (1f - exp(((_e4003 * (_e4006 * exp(min((-(_e4012) * (_e4031 - _e4034)), 30f)))) * _e4027)));
    }
    let _e4045 = phi_12907_;
    let _e4047 = global.member_7;
    let _e4050 = mix((mix(_e3985, _e1895, vec3(_e3988)) + ((_e3992.xyz * _e3994.xyz) * (vec3<f32>(1f, 1f, 1f) + _e3997.yzw))), _e4047.xyz, vec3(_e4045));
    let _e4053 = global.member_33[3u];
    phi_12908_ = _e4050;
    if (_e4053 > 0.5f) {
        phi_12908_ = (_e4050 / (vec3<f32>(1f, 1f, 1f) + _e4050));
    }
    let _e4058 = phi_12908_;
    global_30 = vec4<f32>(_e4058.x, _e4058.y, _e4058.z, ((_e432 * _e435) * _e422.w));
    let _e4063 = global_32;
    let _e4064 = global_33;
    switch bitcast<i32>(0u) {
        default: {
            if (_e4064.w <= 0f) {
                phi_12909_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_12909_ = (((_e4064.xy / vec2(_e4064.w)) - (_e4063.xy / vec2(_e4063.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e4078 = phi_12909_;
    global_31 = _e4078;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @location(2) param_8: vec2<f32>, @location(3) param_9: vec4<f32>, @builtin(front_facing) param_10: bool, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_9 = param_1;
    global_10 = param_2;
    global_11 = param_3;
    global_12 = param_4;
    global_13 = param_5;
    global_14 = param_6;
    global_17 = param_7;
    global_23 = param_8;
    global_25 = param_9;
    global_26 = param_10;
    global_27 = param_11;
    global_32 = param_12;
    global_33 = param_13;
    function_();
    let _e30 = global_30;
    let _e31 = global_31;
    return FragmentOutput(_e30, _e31);
}
