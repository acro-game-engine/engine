// Generated from clouds.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: fc6fa9978d1e6b22
// glsl-fnv1a64: 4ea971cec38948c6

diagnostic(off, derivative_uniformity);

struct type_7 {
    member: mat4x4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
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
    member_14: vec4<f32>,
    member_15: mat4x4<f32>,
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
    member_26: mat4x4<f32>,
    member_27: mat4x4<f32>,
    member_28: vec4<f32>,
}

@group(2) @binding(2) 
var<uniform> global: type_7;
@group(2) @binding(17) 
var global_1: sampler;
@group(2) @binding(11) 
var global_2: texture_2d<f32>;
@group(2) @binding(9) 
var global_3: texture_2d<f32>;
@group(2) @binding(10) 
var global_4: texture_2d<f32>;
var<private> global_5: vec4<f32>;
var<private> global_6: vec4<f32>;
@group(2) @binding(12) 
var global_7: texture_2d<f32>;

fn function_() {
    var phi_2504_: f32;
    var phi_2502_: f32;
    var phi_2501_: bool;
    var local: f32;
    var local_1: f32;
    var local_2: f32;
    var local_3: f32;
    var phi_2508_: f32;
    var phi_2506_: f32;
    var phi_2505_: bool;
    var local_4: f32;
    var local_5: f32;
    var local_6: f32;
    var phi_1294_: bool;
    var local_7: f32;
    var local_8: f32;
    var phi_1307_: bool;
    var phi_2512_: f32;
    var phi_2510_: f32;
    var phi_2539_: f32;
    var phi_2533_: vec3<f32>;
    var phi_2527_: f32;
    var phi_2514_: i32;
    var phi_1619_: bool;
    var phi_2517_: f32;
    var phi_2518_: f32;
    var phi_2548_: f32;
    var phi_2520_: f32;
    var phi_2519_: i32;
    var local_9: f32;
    var phi_2551_: f32;
    var phi_2547_: f32;
    var phi_2546_: f32;
    var phi_2545_: f32;
    var phi_2523_: f32;
    var phi_2521_: i32;
    var local_10: f32;
    var local_11: f32;
    var local_12: f32;
    var local_13: f32;
    var phi_2587_: f32;
    var phi_2583_: vec3<f32>;
    var phi_2579_: f32;
    var phi_2544_: vec3<f32>;
    var phi_2543_: f32;
    var phi_2542_: f32;
    var local_14: f32;
    var local_15: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e99 = global_5;
            let _e100 = _e99.xy;
            let _e102 = global.member_24;
            let _e104 = (_e100 / _e102.zw);
            let _e106 = global.member;
            let _e114 = (_e106 * vec4<f32>(((_e104.x * 2f) - 1f), (1f - (_e104.y * 2f)), 1f, 1f));
            let _e119 = normalize((_e114.xyz / vec3(_e114.w)));
            let _e122 = global.member_3[0u];
            let _e125 = global.member_3[2u];
            let _e128 = vec3<f32>(0f, (_e122 + max(_e125, 0.001f)), 0f);
            let _e129 = length(_e128);
            let _e132 = global.member_16[0u];
            let _e133 = (_e122 + _e132);
            let _e136 = global.member_16[1u];
            let _e137 = (_e122 + _e136);
            switch bitcast<i32>(0u) {
                default: {
                    let _e139 = dot(_e128, _e119);
                    let _e140 = dot(_e128, _e128);
                    let _e143 = (_e139 * _e139);
                    let _e144 = (_e143 - (_e140 - (_e133 * _e133)));
                    local = _e140;
                    local_1 = _e143;
                    local_2 = _e139;
                    local_3 = _e139;
                    local_4 = _e140;
                    local_5 = _e139;
                    local_6 = _e143;
                    local_7 = _e139;
                    local_8 = _e143;
                    if (_e144 < 0f) {
                        phi_2504_ = f32();
                        phi_2502_ = f32();
                        phi_2501_ = false;
                        break;
                    }
                    let _e146 = sqrt(_e144);
                    phi_2504_ = (_e146 - _e139);
                    phi_2502_ = (-(_e139) - _e146);
                    phi_2501_ = true;
                    break;
                }
            }
            let _e151 = phi_2504_;
            let _e153 = phi_2502_;
            let _e155 = phi_2501_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e159 = local;
                    let _e162 = local_1;
                    let _e163 = (_e162 - (_e159 - (_e137 * _e137)));
                    if (_e163 < 0f) {
                        phi_2508_ = f32();
                        phi_2506_ = f32();
                        phi_2505_ = false;
                        break;
                    }
                    let _e165 = sqrt(_e163);
                    let _e167 = local_2;
                    let _e171 = local_3;
                    phi_2508_ = (_e165 - _e171);
                    phi_2506_ = (-(_e167) - _e165);
                    phi_2505_ = true;
                    break;
                }
            }
            let _e174 = phi_2508_;
            let _e176 = phi_2506_;
            let _e178 = phi_2505_;
            if (_e129 < _e133) {
                let _e190 = local_4;
                let _e191 = (_e190 - (_e122 * _e122));
                let _e193 = local_5;
                let _e194 = (_e193 < 0f);
                phi_1294_ = _e194;
                if _e194 {
                    let _e196 = local_6;
                    phi_1294_ = ((_e196 - _e191) >= 0f);
                }
                let _e200 = phi_1294_;
                phi_1307_ = _e200;
                if _e200 {
                    let _e202 = local_7;
                    let _e205 = local_8;
                    phi_1307_ = ((-(_e202) - sqrt((_e205 - _e191))) >= 0f);
                }
                let _e211 = phi_1307_;
                if (_e211 || !(_e155)) {
                    global_6 = vec4<f32>(0f, 0f, 0f, 1f);
                    break;
                }
                phi_2512_ = _e174;
                phi_2510_ = _e151;
            } else {
                let _e180 = (_e129 < _e137);
                if _e180 {
                } else {
                    if (!(_e178) || (_e176 < 0f)) {
                        global_6 = vec4<f32>(0f, 0f, 0f, 1f);
                        break;
                    }
                }
                phi_2512_ = select(_e174, _e153, (_e155 && (_e153 > 0f)));
                phi_2510_ = select(_e176, 0f, _e180);
            }
            let _e215 = phi_2512_;
            let _e217 = phi_2510_;
            let _e220 = global.member_28[3u];
            if (_e217 >= _e220) {
                global_6 = vec4<f32>(0f, 0f, 0f, 1f);
                break;
            }
            let _e223 = (_e137 - _e133);
            let _e226 = global.member_25[0u];
            let _e227 = (min(_e215, _e220) - _e217);
            let _e232 = i32((_e226 * clamp((_e227 / (_e223 * 2f)), 0.5f, 2f)));
            let _e235 = global.member_25[1u];
            let _e238 = (_e227 / f32(_e232));
            let _e241 = global.member_25[3u];
            let _e254 = global.member_20;
            let _e255 = _e254.xyz;
            let _e256 = dot(_e119, _e255);
            let _e259 = global.member_17[2u];
            phi_2539_ = 0f;
            phi_2533_ = vec3<f32>(0f, 0f, 0f);
            phi_2527_ = 1f;
            phi_2514_ = 0i;
            loop {
                let _e261 = phi_2539_;
                let _e263 = phi_2533_;
                let _e265 = phi_2527_;
                let _e267 = phi_2514_;
                phi_2544_ = _e263;
                phi_2543_ = _e261;
                phi_2542_ = _e265;
                if (_e267 < _e232) {
                    let _e272 = (_e217 + ((f32(_e267) + fract((52.982918f * fract(dot((_e100 + vec2((5.588238f * (_e241 - (floor((_e241 / 64f)) * 64f))))), vec2<f32>(0.06711056f, 0.00583715f)))))) * _e238));
                    let _e274 = (_e128 + (_e119 * _e272));
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e276 = length(_e274);
                            let _e278 = max(_e223, 0.001f);
                            let _e279 = ((_e276 - _e133) / _e278);
                            local_9 = _e278;
                            local_13 = _e279;
                            if ((_e279 <= 0f) || (_e279 >= 1f)) {
                                phi_2518_ = 0f;
                                break;
                            }
                            let _e285 = global.member_28;
                            let _e290 = global.member_18;
                            let _e292 = ((_e274.xz + (_e285.xz * 0.001f)) + _e290.xy);
                            let _e295 = global.member_17[3u];
                            let _e300 = global.member_18[2u];
                            let _e303 = textureSampleLevel(global_2, global_1, ((_e292 / vec2(_e295)) + vec2(_e300)), 0f);
                            let _e306 = global.member_16[2u];
                            let _e310 = smoothstep((0.7f - _e306), (1.3f - _e306), _e303.x);
                            if (_e310 <= 0f) {
                                phi_2518_ = 0f;
                                break;
                            }
                            let _e314 = global.member_16[3u];
                            let _e319 = clamp((_e314 + ((_e303.y - 0.5f) * 0.5f)), 0f, 1f);
                            let _e320 = mix(0.35f, 1f, _e310);
                            let _e325 = (1f - _e310);
                            let _e331 = (smoothstep(0f, (0.06f + (0.1f * _e325)), _e279) * (1f - smoothstep((mix(0.08f, 0.45f, _e319) * _e320), (mix(0.3f, 1f, _e319) * _e320), _e279)));
                            if (_e331 <= 0f) {
                                phi_2518_ = 0f;
                                break;
                            }
                            let _e339 = global.member_18[0u];
                            let _e342 = global.member_18[1u];
                            let _e346 = (vec3<f32>(_e292.x, (_e276 - _e122), _e292.y) + ((vec3<f32>(_e339, 0f, _e342) * _e279) * 0.1f));
                            let _e349 = (fract((_e346 * vec3<f32>(0.2f, 0.2f, 0.2f))) * 64f);
                            let _e351 = (_e349.z - 0.5f);
                            let _e352 = floor(_e351);
                            let _e354 = (_e352 + 64f);
                            let _e358 = (_e354 - (floor((_e354 / 64f)) * 64f));
                            let _e359 = (_e352 + 1f);
                            let _e363 = (_e359 - (floor((_e359 / 64f)) * 64f));
                            let _e373 = _e349.xy;
                            let _e386 = textureSampleLevel(global_3, global_1, ((((vec2<f32>((_e358 - (floor((_e358 / 8f)) * 8f)), floor((_e358 * 0.125f))) * 66f) + vec2<f32>(1f, 1f)) + _e373) * vec2<f32>(0.0018939395f, 0.0018939395f)), 0f);
                            let _e388 = textureSampleLevel(global_3, global_1, ((((vec2<f32>((_e363 - (floor((_e363 / 8f)) * 8f)), floor((_e363 * 0.125f))) * 66f) + vec2<f32>(1f, 1f)) + _e373) * vec2<f32>(0.0018939395f, 0.0018939395f)), 0f);
                            let _e390 = mix(_e386, _e388, vec4((_e351 - _e352)));
                            let _e398 = (((_e390.y * 0.625f) + (_e390.z * 0.25f)) + (_e390.w * 0.125f));
                            let _e410 = (clamp((((((_e390.x - (_e398 - 1f)) / max((2f - _e398), 0.0001f)) * _e331) - _e325) / max(_e310, 0.0001f)), 0f, 1f) * _e310);
                            let _e411 = (_e410 > 0f);
                            phi_1619_ = _e411;
                            if _e411 {
                                let _e414 = global.member_25[2u];
                                phi_1619_ = (_e414 > 0.5f);
                            }
                            let _e417 = phi_1619_;
                            phi_2517_ = _e410;
                            if _e417 {
                                let _e420 = (fract((_e346 * vec3<f32>(1.1111112f, 1.1111112f, 1.1111112f))) * 32f);
                                let _e422 = (_e420.z - 0.5f);
                                let _e423 = floor(_e422);
                                let _e425 = (_e423 + 32f);
                                let _e429 = (_e425 - (floor((_e425 / 32f)) * 32f));
                                let _e430 = (_e423 + 1f);
                                let _e434 = (_e430 - (floor((_e430 / 32f)) * 32f));
                                let _e444 = _e420.xy;
                                let _e457 = textureSampleLevel(global_4, global_1, ((((vec2<f32>((_e429 - (floor((_e429 / 8f)) * 8f)), floor((_e429 * 0.125f))) * 34f) + vec2<f32>(1f, 1f)) + _e444) * vec2<f32>(0.0036764706f, 0.007352941f)), 0f);
                                let _e459 = textureSampleLevel(global_4, global_1, ((((vec2<f32>((_e434 - (floor((_e434 / 8f)) * 8f)), floor((_e434 * 0.125f))) * 34f) + vec2<f32>(1f, 1f)) + _e444) * vec2<f32>(0.0036764706f, 0.007352941f)), 0f);
                                let _e461 = mix(_e457, _e459, vec4((_e422 - _e423)));
                                let _e469 = (((_e461.x * 0.625f) + (_e461.y * 0.25f)) + (_e461.z * 0.125f));
                                let _e477 = global.member_17[1u];
                                let _e478 = ((mix(_e469, (1f - _e469), clamp((_e279 * 4f), 0f, 1f)) * 0.4f) * _e477);
                                phi_2517_ = clamp(((_e410 - _e478) / max((1f - _e478), 0.0001f)), 0f, 1f);
                            }
                            let _e485 = phi_2517_;
                            let _e488 = global.member_17[0u];
                            phi_2518_ = (_e485 * _e488);
                            break;
                        }
                    }
                    let _e491 = phi_2518_;
                    if (_e491 <= 0f) {
                        phi_2587_ = _e261;
                        phi_2583_ = _e263;
                        phi_2579_ = _e265;
                        continue;
                    }
                    let _e493 = (_e491 * 40f);
                    phi_2548_ = 0f;
                    phi_2520_ = 0f;
                    phi_2519_ = 0i;
                    loop {
                        let _e496 = phi_2548_;
                        let _e498 = phi_2520_;
                        let _e500 = phi_2519_;
                        local_10 = _e498;
                        local_11 = _e498;
                        if (_e500 < i32(_e235)) {
                            let _e505 = ((_e223 * 0.04f) * (1f + (f32(_e500) * 0.8f)));
                            let _e506 = (_e505 * 0.5f);
                            let _e507 = (_e496 + _e506);
                            let _e509 = (_e274 + (_e255 * _e507));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e511 = length(_e509);
                                    let _e514 = local_9;
                                    let _e515 = ((_e511 - _e133) / _e514);
                                    if ((_e515 <= 0f) || (_e515 >= 1f)) {
                                        phi_2551_ = 0f;
                                        break;
                                    }
                                    let _e521 = global.member_28;
                                    let _e526 = global.member_18;
                                    let _e528 = ((_e509.xz + (_e521.xz * 0.001f)) + _e526.xy);
                                    let _e531 = global.member_17[3u];
                                    let _e536 = global.member_18[2u];
                                    let _e539 = textureSampleLevel(global_2, global_1, ((_e528 / vec2(_e531)) + vec2(_e536)), 0f);
                                    let _e542 = global.member_16[2u];
                                    let _e546 = smoothstep((0.7f - _e542), (1.3f - _e542), _e539.x);
                                    if (_e546 <= 0f) {
                                        phi_2551_ = 0f;
                                        break;
                                    }
                                    let _e550 = global.member_16[3u];
                                    let _e555 = clamp((_e550 + ((_e539.y - 0.5f) * 0.5f)), 0f, 1f);
                                    let _e556 = mix(0.35f, 1f, _e546);
                                    let _e561 = (1f - _e546);
                                    let _e567 = (smoothstep(0f, (0.06f + (0.1f * _e561)), _e515) * (1f - smoothstep((mix(0.08f, 0.45f, _e555) * _e556), (mix(0.3f, 1f, _e555) * _e556), _e515)));
                                    if (_e567 <= 0f) {
                                        phi_2551_ = 0f;
                                        break;
                                    }
                                    let _e575 = global.member_18[0u];
                                    let _e578 = global.member_18[1u];
                                    let _e585 = (fract(((vec3<f32>(_e528.x, (_e511 - _e122), _e528.y) + ((vec3<f32>(_e575, 0f, _e578) * _e515) * 0.1f)) * vec3<f32>(0.2f, 0.2f, 0.2f))) * 64f);
                                    let _e587 = (_e585.z - 0.5f);
                                    let _e588 = floor(_e587);
                                    let _e590 = (_e588 + 64f);
                                    let _e594 = (_e590 - (floor((_e590 / 64f)) * 64f));
                                    let _e595 = (_e588 + 1f);
                                    let _e599 = (_e595 - (floor((_e595 / 64f)) * 64f));
                                    let _e609 = _e585.xy;
                                    let _e622 = textureSampleLevel(global_3, global_1, ((((vec2<f32>((_e594 - (floor((_e594 / 8f)) * 8f)), floor((_e594 * 0.125f))) * 66f) + vec2<f32>(1f, 1f)) + _e609) * vec2<f32>(0.0018939395f, 0.0018939395f)), 0f);
                                    let _e624 = textureSampleLevel(global_3, global_1, ((((vec2<f32>((_e599 - (floor((_e599 / 8f)) * 8f)), floor((_e599 * 0.125f))) * 66f) + vec2<f32>(1f, 1f)) + _e609) * vec2<f32>(0.0018939395f, 0.0018939395f)), 0f);
                                    let _e626 = mix(_e622, _e624, vec4((_e587 - _e588)));
                                    let _e634 = (((_e626.y * 0.625f) + (_e626.z * 0.25f)) + (_e626.w * 0.125f));
                                    let _e649 = global.member_17[0u];
                                    phi_2551_ = ((clamp((((((_e626.x - (_e634 - 1f)) / max((2f - _e634), 0.0001f)) * _e567) - _e561) / max(_e546, 0.0001f)), 0f, 1f) * _e546) * _e649);
                                    break;
                                }
                            }
                            let _e652 = phi_2551_;
                            local_14 = (_e507 + _e506);
                            local_15 = (_e498 + (_e652 * _e505));
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e856 = local_14;
                            phi_2548_ = _e856;
                            let _e859 = local_15;
                            phi_2520_ = _e859;
                            phi_2519_ = (_e500 + 1i);
                        }
                    }
                    phi_2547_ = 1f;
                    phi_2546_ = 1f;
                    phi_2545_ = 1f;
                    phi_2523_ = 0f;
                    phi_2521_ = 0i;
                    loop {
                        let _e658 = phi_2547_;
                        let _e660 = phi_2546_;
                        let _e662 = phi_2545_;
                        let _e664 = phi_2523_;
                        let _e666 = phi_2521_;
                        local_12 = _e664;
                        if (_e666 < 3i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e669 = local_10;
                            let _e674 = (_e658 * _e658);
                            let _e675 = (0.64000005f * _e674);
                            let _e685 = (0.09f * _e674);
                            phi_2547_ = (_e658 * 0.5f);
                            phi_2546_ = (_e660 * 0.4f);
                            phi_2545_ = (_e662 * 0.5f);
                            phi_2523_ = (_e664 + ((_e662 * exp(((_e669 * -40f) * _e660))) * mix(((1f - _e675) / (12.566371f * pow(max(((1f + _e675) - ((_e658 * 1.6f) * _e256)), 0.0001f), 1.5f))), ((1f - _e685) / (12.566371f * pow(max(((1f + _e685) - ((_e658 * -0.6f) * _e256)), 0.0001f), 1.5f))), 0.5f)));
                            phi_2521_ = (_e666 + 1i);
                        }
                    }
                    let _e709 = local_11;
                    let _e714 = local_12;
                    let _e725 = global.member_22;
                    let _e726 = _e725.xyz;
                    let _e731 = global.member_21;
                    let _e732 = _e731.xyz;
                    let _e736 = global.member_20[1u];
                    let _e742 = local_13;
                    let _e749 = global.member_19;
                    let _e752 = (((((_e732 * ((_e714 + ((0.000705454f * (_e259 / pow(max((1.9409001f - (1.94f * _e256)), 0.0001f), 1.5f))) * exp((_e709 * -40f)))) * mix((1f - exp((_e491 * -6f))), 1f, (0.5f + (0.5f * _e256))))) * 3f) + ((mix(vec3(dot(_e726, vec3<f32>(0.2126f, 0.7152f, 0.0722f))), _e726, vec3<f32>(0.6f, 0.6f, 0.6f)) + ((_e732 * 0.05f) * max((_e736 + 0.2f), 0f))) * mix(0.4f, 1f, _e742))) * _e749.xyz) * _e493);
                    let _e754 = exp(((_e491 * -40f) * _e238));
                    let _e761 = (_e263 + (((_e752 - (_e752 * _e754)) * _e265) / vec3(max(_e493, 0.000001f))));
                    let _e765 = (_e261 + ((_e272 * _e265) * (1f - _e754)));
                    let _e766 = (_e265 * _e754);
                    if (_e766 < 0.01f) {
                        phi_2544_ = _e761;
                        phi_2543_ = _e765;
                        phi_2542_ = 0f;
                        break;
                    }
                    phi_2587_ = _e765;
                    phi_2583_ = _e761;
                    phi_2579_ = _e766;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e769 = phi_2587_;
                    let _e771 = phi_2583_;
                    let _e773 = phi_2579_;
                    phi_2539_ = _e769;
                    phi_2533_ = _e771;
                    phi_2527_ = _e773;
                    phi_2514_ = (_e267 + 1i);
                }
            }
            let _e776 = phi_2544_;
            let _e778 = phi_2543_;
            let _e780 = phi_2542_;
            let _e781 = (1f - _e780);
            if (_e781 <= 0f) {
                global_6 = vec4<f32>(0f, 0f, 0f, 1f);
                break;
            }
            let _e784 = (_e778 / max(_e781, 0.0001f));
            let _e793 = asin(clamp(_e119.y, -1f, 1f));
            let _e802 = textureSampleLevel(global_7, global_1, vec2<f32>(((atan2(_e119.x, -(_e119.z)) * 0.15915494f) + 0.5f), (0.5f - ((0.5f * sign(_e793)) * sqrt((abs(_e793) * 0.63661975f))))), 0f);
            let _e805 = global.member_14;
            let _e820 = (1f - smoothstep((_e220 * 0.7f), _e220, _e784));
            let _e821 = (mix(_e776, ((_e802.xyz * _e805.xyz) * _e781), vec3(((1f - exp((-(_e784) / max((_e220 * 0.45f), 1f)))) * 0.85f))) * _e820);
            global_6 = vec4<f32>(_e821.x, _e821.y, _e821.z, (1f - (_e781 * _e820)));
            break;
        }
    }
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_5 = param;
    function_();
    let _e3 = global_6;
    return _e3;
}
