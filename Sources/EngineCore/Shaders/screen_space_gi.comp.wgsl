// Generated from screen_space_gi.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 897097d983e83bd1
// glsl-fnv1a64: 3c32125fc5027027

diagnostic(off, derivative_uniformity);

struct type_11 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: mat4x4<f32>,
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
}

struct type_18 {
    member: array<u32>,
}

@group(2) @binding(2) 
var<uniform> global: type_11;
@group(2) @binding(24) 
var<storage> global_1: type_18;
var<private> global_2: vec3<u32>;
@group(2) @binding(25) 
var<storage, read_write> global_3: type_18;
@group(2) @binding(9) 
var global_4: texture_2d<f32>;
@group(2) @binding(17) 
var global_5: sampler;

fn function_() {
    var phi_835_: bool;
    var phi_858_: bool;
    var phi_2197_: vec3<f32>;
    var phi_2198_: vec3<f32>;
    var phi_2238_: vec2<i32>;
    var phi_2204_: f32;
    var phi_2200_: vec3<f32>;
    var phi_2199_: i32;
    var phi_2205_: f32;
    var phi_2206_: f32;
    var phi_2207_: f32;
    var phi_2208_: f32;
    var phi_2209_: f32;
    var phi_2210_: i32;
    var phi_1595_: bool;
    var phi_2231_: vec2<i32>;
    var phi_2219_: bool;
    var phi_2230_: vec2<i32>;
    var phi_2246_: vec3<f32>;
    var phi_2247_: vec3<f32>;
    var phi_2295_: f32;
    var phi_2294_: vec3<f32>;
    var local: vec3<f32>;
    var phi_2202_: i32;
    var phi_2201_: f32;
    var local_1: f32;
    var local_2: vec2<i32>;

    switch bitcast<i32>(0u) {
        default: {
            let _e80 = global_2;
            let _e82 = bitcast<vec2<i32>>(_e80.xy);
            let _e84 = global.member_4;
            let _e86 = vec2<i32>(_e84.xy);
            let _e89 = (_e82.x >= _e86.x);
            phi_835_ = _e89;
            if !(_e89) {
                phi_835_ = (_e82.y >= _e86.y);
            }
            let _e95 = phi_835_;
            if _e95 {
                break;
            }
            let _e99 = global.member_4[0u];
            let _e100 = i32(_e99);
            let _e102 = ((_e82.y * _e100) + _e82.x);
            let _e105 = global.member_4[1u];
            let _e107 = (_e100 * i32(_e105));
            let _e110 = global_1.member[_e102];
            let _e111 = bitcast<f32>(_e110);
            let _e112 = (_e111 <= 0f);
            phi_858_ = _e112;
            if !(_e112) {
                let _e116 = global.member_10[3u];
                phi_858_ = (_e116 < 0.5f);
            }
            let _e119 = phi_858_;
            if _e119 {
                global_3.member[(_e107 + _e102)] = 0u;
                global_3.member[((2i * _e107) + _e102)] = 1065353216u;
                break;
            }
            let _e129 = global.member_4[2u];
            let _e130 = i32(_e129);
            let _e131 = vec2(_e130);
            let _e135 = (vec2<f32>((_e82 << bitcast<vec2<u32>>(_e131))) + vec2<f32>(0.5f, 0.5f));
            let _e139 = global.member_3[2u];
            let _e146 = global.member_3[3u];
            let _e152 = global.member_7[2u];
            let _e157 = global.member_7[0u];
            let _e161 = global.member_7[3u];
            let _e166 = global.member_7[1u];
            let _e170 = (_e107 + _e102);
            let _e173 = global_1.member[_e170];
            let _e174 = unpack2x16snorm(_e173);
            let _e180 = ((1f - abs(_e174.x)) - abs(_e174.y));
            let _e181 = vec3<f32>(_e174.x, _e174.y, _e180);
            phi_2197_ = _e181;
            if (_e180 < 0f) {
                let _e191 = ((vec2<f32>(1f, 1f) - abs(_e181.yx)) * vec2<f32>(select(-1f, 1f, (_e174.x >= 0f)), select(-1f, 1f, (_e174.y >= 0f))));
                let _e196 = vec3<f32>(_e191.x, _e181.y, _e181.z);
                phi_2197_ = vec3<f32>(_e196.x, _e191.y, _e196.z);
            }
            let _e203 = phi_2197_;
            let _e204 = normalize(_e203);
            let _e207 = (vec3<f32>(((_e111 * ((((_e135.x * _e139) * 2f) - 1f) + _e152)) * _e157), ((_e111 * ((1f - ((_e135.y * _e146) * 2f)) + _e161)) * _e166), -(_e111)) + (_e204 * (0.002f * _e111)));
            if (abs(_e204.y) < 0.99f) {
                phi_2198_ = cross(_e204, vec3<f32>(0f, 1f, 0f));
            } else {
                phi_2198_ = cross(_e204, vec3<f32>(1f, 0f, 0f));
            }
            let _e214 = phi_2198_;
            let _e215 = normalize(_e214);
            let _e219 = global.member_10[0u];
            let _e220 = i32(_e219);
            let _e223 = global.member_10[1u];
            let _e224 = i32(_e223);
            phi_2238_ = vec2<i32>();
            phi_2204_ = 0f;
            phi_2200_ = vec3<f32>(0f, 0f, 0f);
            phi_2199_ = 0i;
            loop {
                let _e226 = phi_2238_;
                let _e228 = phi_2204_;
                let _e230 = phi_2200_;
                let _e232 = phi_2199_;
                local = _e230;
                local_1 = _e228;
                if (_e232 < _e220) {
                    let _e234 = vec2<f32>(_e82);
                    let _e235 = f32(_e232);
                    let _e239 = global.member_4[3u];
                    let _e267 = fract((fract((52.982918f * fract(dot(((vec2<f32>(_e82.yx) + vec2<f32>(37f, 37f)) + vec2((5.588238f * (_e239 + ((5f + _e235) * 17f))))), vec2<f32>(0.06711056f, 0.00583715f))))) + (0.754878f * _e235)));
                    let _e268 = (6.2831855f * fract((fract((52.982918f * fract(dot((_e234 + vec2((5.588238f * (_e239 + ((2f + _e235) * 17f))))), vec2<f32>(0.06711056f, 0.00583715f))))) + (0.618034f * _e235))));
                    let _e269 = sqrt(_e267);
                    let _e281 = normalize((((_e215 * (cos(_e268) * _e269)) + (cross(_e204, _e215) * (sin(_e268) * _e269))) + (_e204 * sqrt((1f - _e267)))));
                    let _e294 = global.member_10[2u];
                    switch bitcast<i32>(0u) {
                        default: {
                            phi_2205_ = _e294;
                            if (_e281.z > 0.00001f) {
                                phi_2205_ = min(_e294, max(((-0.05f - _e207.z) / _e281.z), 0f));
                            }
                            let _e304 = phi_2205_;
                            if (_e304 <= 0.0001f) {
                                phi_2230_ = vec2<i32>(-1i, -1i);
                                break;
                            }
                            let _e307 = (_e207 + (_e281 * _e304));
                            let _e309 = global.member;
                            let _e314 = (_e309 * vec4<f32>(_e207.x, _e207.y, _e207.z, 1f));
                            let _e322 = global.member_3[0u];
                            let _e330 = global.member_3[1u];
                            let _e337 = (_e309 * vec4<f32>(_e307.x, _e307.y, _e307.z, 1f));
                            let _e353 = (1f / f32((1i << bitcast<u32>(_e130))));
                            let _e355 = (vec3<f32>(((((_e314.x / _e314.w) * 0.5f) + 0.5f) * _e322), ((0.5f - ((_e314.y / _e314.w) * 0.5f)) * _e330), _e314.w).xy * _e353);
                            let _e358 = ((vec3<f32>(((((_e337.x / _e337.w) * 0.5f) + 0.5f) * _e322), ((0.5f - ((_e337.y / _e337.w) * 0.5f)) * _e330), _e337.w).xy * _e353) - _e355);
                            phi_2206_ = 1f;
                            if (_e358.x > 0.000001f) {
                                phi_2206_ = min(1f, (((_e84.x - 0.5f) - _e355.x) / _e358.x));
                            }
                            let _e368 = phi_2206_;
                            phi_2207_ = _e368;
                            if (_e358.x < -0.000001f) {
                                phi_2207_ = min(_e368, ((0.5f - _e355.x) / _e358.x));
                            }
                            let _e375 = phi_2207_;
                            phi_2208_ = _e375;
                            if (_e358.y > 0.000001f) {
                                phi_2208_ = min(_e375, (((_e84.y - 0.5f) - _e355.y) / _e358.y));
                            }
                            let _e385 = phi_2208_;
                            phi_2209_ = _e385;
                            if (_e358.y < -0.000001f) {
                                phi_2209_ = min(_e385, ((0.5f - _e355.y) / _e358.y));
                            }
                            let _e392 = phi_2209_;
                            let _e393 = max(_e392, 0f);
                            let _e394 = length(_e358);
                            if ((_e394 * _e393) < 1f) {
                                phi_2230_ = vec2<i32>(-1i, -1i);
                                break;
                            }
                            phi_2210_ = 0i;
                            loop {
                                let _e400 = phi_2210_;
                                phi_2231_ = _e226;
                                phi_2219_ = false;
                                if (_e400 < _e224) {
                                    let _e407 = (pow(((f32(_e400) + fract((52.982918f * fract(dot((_e234 + vec2((5.588238f * (_e239 + ((9f + _e235) * 17f))))), vec2<f32>(0.06711056f, 0.00583715f)))))) / f32(_e224)), 1.6f) * _e393);
                                    if ((_e407 * _e394) < 1.5f) {
                                        continue;
                                    }
                                    let _e413 = vec2<i32>(floor((_e355 + (_e358 * _e407))));
                                    let _e420 = global_1.member[((_e413.y * _e100) + _e413.x)];
                                    let _e421 = bitcast<f32>(_e420);
                                    if (_e421 <= 0f) {
                                        continue;
                                    }
                                    let _e423 = mix((1f / _e314.w), (1f / _e337.w), _e407);
                                    let _e425 = ((1f / _e423) - _e421);
                                    let _e426 = (_e425 > 0f);
                                    phi_1595_ = _e426;
                                    if _e426 {
                                        phi_1595_ = (_e425 < (0.12f / _e423));
                                    }
                                    let _e430 = phi_1595_;
                                    if _e430 {
                                        phi_2231_ = _e413;
                                        phi_2219_ = true;
                                        break;
                                    }
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_2210_ = (_e400 + 1i);
                                }
                            }
                            let _e433 = phi_2231_;
                            let _e435 = phi_2219_;
                            phi_2230_ = _e433;
                            if _e435 {
                                break;
                            }
                            phi_2230_ = vec2<i32>(-1i, -1i);
                            break;
                        }
                    }
                    let _e437 = phi_2230_;
                    local_2 = _e437;
                    if (_e437.x < 0i) {
                        phi_2295_ = (_e228 + 1f);
                        phi_2294_ = _e230;
                        continue;
                    }
                    let _e443 = ((_e437.y * _e100) + _e437.x);
                    let _e447 = global_1.member[(_e107 + _e443)];
                    let _e448 = unpack2x16snorm(_e447);
                    let _e454 = ((1f - abs(_e448.x)) - abs(_e448.y));
                    let _e455 = vec3<f32>(_e448.x, _e448.y, _e454);
                    phi_2246_ = _e455;
                    if (_e454 < 0f) {
                        let _e465 = ((vec2<f32>(1f, 1f) - abs(_e455.yx)) * vec2<f32>(select(-1f, 1f, (_e448.x >= 0f)), select(-1f, 1f, (_e448.y >= 0f))));
                        let _e470 = vec3<f32>(_e465.x, _e455.y, _e455.z);
                        phi_2246_ = vec3<f32>(_e470.x, _e465.y, _e470.z);
                    }
                    let _e477 = phi_2246_;
                    if (dot(normalize(_e477), _e281) > 0.2f) {
                        phi_2295_ = (_e228 + 1f);
                        phi_2294_ = _e230;
                        continue;
                    }
                    let _e483 = global.member_1;
                    let _e487 = (vec2<f32>((_e437 << bitcast<vec2<u32>>(_e131))) + vec2<f32>(0.5f, 0.5f));
                    let _e498 = global_1.member[_e443];
                    let _e499 = bitcast<f32>(_e498);
                    let _e508 = (_e483 * vec4<f32>(((_e499 * ((((_e487.x * _e139) * 2f) - 1f) + _e152)) * _e157), ((_e499 * ((1f - ((_e487.y * _e146) * 2f)) + _e161)) * _e166), -(_e499), 1f));
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e511 = global.member_2;
                            let _e516 = (_e511 * vec4<f32>(_e508.x, _e508.y, _e508.z, 1f));
                            if (_e516.w <= 0.0001f) {
                                phi_2247_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_2247_ = vec3<f32>((((_e516.x / _e516.w) * 0.5f) + 0.5f), (0.5f - ((_e516.y / _e516.w) * 0.5f)), 1f);
                            break;
                        }
                    }
                    let _e529 = phi_2247_;
                    let _e530 = _e529.xy;
                    let _e532 = min(_e530, (vec2<f32>(1f, 1f) - _e530));
                    let _e538 = (_e529.z * smoothstep(0f, 0.03f, min(_e532.x, _e532.y)));
                    if (_e538 <= 0f) {
                        phi_2295_ = (_e228 + 1f);
                        phi_2294_ = _e230;
                        continue;
                    }
                    let _e542 = global.member_12;
                    let _e543 = _e542.xy;
                    let _e545 = ((_e530 * _e543) - vec2<f32>(0.5f, 0.5f));
                    let _e547 = vec2<i32>(floor(_e545));
                    let _e549 = (_e545 - vec2<f32>(_e547));
                    let _e551 = (vec2<i32>(_e543) - vec2<i32>(1i, 1i));
                    let _e553 = textureLoad(global_4, clamp(_e547, vec2<i32>(0i, 0i), _e551), 0i);
                    let _e557 = textureLoad(global_4, clamp((_e547 + vec2<i32>(1i, 0i)), vec2<i32>(0i, 0i), _e551), 0i);
                    let _e561 = textureLoad(global_4, clamp((_e547 + vec2<i32>(0i, 1i)), vec2<i32>(0i, 0i), _e551), 0i);
                    let _e565 = textureLoad(global_4, clamp((_e547 + vec2<i32>(1i, 1i)), vec2<i32>(0i, 0i), _e551), 0i);
                    let _e568 = vec3(_e549.x);
                    let _e574 = max(mix(mix(_e553.xyz, _e557.xyz, _e568), mix(_e561.xyz, _e565.xyz, _e568), vec3(_e549.y)), vec3<f32>(0f, 0f, 0f));
                    phi_2295_ = (_e228 + (1f - _e538));
                    phi_2294_ = (_e230 + (_e574 * (min(1f, (4f / max(max(_e574.x, max(_e574.y, _e574.z)), 0.0001f))) * _e538)));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e589 = phi_2295_;
                    let _e591 = phi_2294_;
                    let _e661 = local_2;
                    phi_2238_ = _e661;
                    phi_2204_ = _e589;
                    phi_2200_ = _e591;
                    phi_2199_ = (_e232 + 1i);
                }
            }
            let _e595 = (1f / f32(max(_e220, 1i)));
            let _e597 = local;
            let _e599 = clamp((_e597 * _e595), vec3<f32>(0f, 0f, 0f), vec3<f32>(65408f, 65408f, 65408f));
            let _e604 = max(_e599.x, max(_e599.y, _e599.z));
            let _e609 = max(-16i, i32(floor(log2(max(_e604, 0.000000000000000000000000000001f)))));
            let _e613 = exp2(f32((_e609 + -8i)));
            phi_2202_ = (_e609 + 1i);
            phi_2201_ = _e613;
            if (i32(floor(((_e604 / _e613) + 0.5f))) == 512i) {
                phi_2202_ = (_e609 + 2i);
                phi_2201_ = (_e613 * 2f);
            }
            let _e622 = phi_2202_;
            let _e624 = phi_2201_;
            let _e630 = vec3<u32>(clamp(floor(((_e599 / vec3(_e624)) + vec3<f32>(0.5f, 0.5f, 0.5f))), vec3<f32>(0f, 0f, 0f), vec3<f32>(511f, 511f, 511f)));
            global_3.member[_e170] = (((_e630.x | (_e630.y << bitcast<u32>(9i))) | (_e630.z << bitcast<u32>(18i))) | (bitcast<u32>((_e622 + 15i)) << bitcast<u32>(27i)));
            let _e650 = local_1;
            global_3.member[((2i * _e107) + _e102)] = bitcast<u32>((_e650 * _e595));
            break;
        }
    }
    return;
}

@compute @workgroup_size(8, 8, 1) 
fn main(@builtin(global_invocation_id) param: vec3<u32>) {
    global_2 = param;
    function_();
}
