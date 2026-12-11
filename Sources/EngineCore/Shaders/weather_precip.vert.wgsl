// Generated from weather_precip.vert by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 5eeef102529b96a2
// glsl-fnv1a64: 08c7cf86d2f3ebd3

diagnostic(off, derivative_uniformity);

struct type_9 {
    member: mat4x4<f32>,
    member_1: mat4x4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
    member_8: vec4<f32>,
    member_9: vec4<f32>,
    member_10: array<vec4<f32>, 24>,
}

struct type_19 {
    @builtin(position) member: vec4<f32>,
    member_1: f32,
    member_2: array<f32, 1>,
    member_3: array<f32, 1>,
}

struct VertexOutput {
    @builtin(position) member: vec4<f32>,
    @location(1) member_1: vec4<f32>,
    @location(0) member_2: vec2<f32>,
    @location(2) member_3: f32,
}

@group(2) @binding(2) 
var<uniform> global: type_9;
@group(2) @binding(9) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
var<private> global_3: type_19 = type_19(vec4<f32>(0f, 0f, 0f, 1f), 1f, array<f32, 1>(), array<f32, 1>());
var<private> global_4: vec4<f32>;
var<private> global_5: vec2<f32>;
var<private> global_6: f32;
var<private> global_7: i32;
var<private> global_8: i32;

fn function_() {
    var local: array<vec2<f32>, 6>;
    var phi_1020_: bool;
    var phi_1027_: bool;
    var phi_1034_: bool;
    var phi_1041_: bool;
    var phi_1217_: f32;
    var phi_1093_: bool;
    var phi_1100_: bool;
    var phi_1107_: bool;
    var phi_1114_: bool;
    var phi_1197_: f32;
    var local_1: vec4<f32>;
    var phi_634_: bool;
    var phi_1204_: f32;
    var phi_844_: bool;
    var phi_1213_: f32;
    var phi_1209_: vec3<f32>;
    var phi_1214_: vec3<f32>;
    var phi_1212_: f32;
    var phi_1208_: vec3<f32>;

    switch bitcast<i32>(0u) {
        default: {
            let _e93 = global.member_3[3u];
            let _e95 = i32((_e93 + 0.5f));
            global_6 = f32(_e95);
            let _e97 = global_7;
            local = array<vec2<f32>, 6>(vec2<f32>(-1f, 0f), vec2<f32>(1f, 0f), vec2<f32>(1f, 1f), vec2<f32>(-1f, 0f), vec2<f32>(1f, 1f), vec2<f32>(-1f, 1f));
            let _e106 = local[(_e97 - (i32(floor((f32(_e97) / f32(6i)))) * 6i))];
            let _e107 = global_8;
            let _e108 = bitcast<u32>(_e107);
            let _e110 = global.member_2;
            let _e111 = _e110.xyz;
            let _e114 = global.member_2[3u];
            if (_e95 == 5i) {
                let _e116 = (_e107 + 1i);
                let _e119 = global.member_8[3u];
                if (_e116 >= i32(_e119)) {
                    global_3.member = vec4<f32>(0f, 0f, -2f, 1f);
                    global_4 = vec4<f32>(0f, 0f, 0f, 0f);
                    global_5 = vec2<f32>(0f, 0f);
                    break;
                }
                let _e125 = global.member_10[_e107];
                let _e128 = global.member_10[_e116];
                let _e129 = _e128.xyz;
                let _e130 = _e125.xyz;
                let _e134 = mix(_e130, _e129, vec3(_e106.y));
                let _e144 = (_e134 + ((normalize(cross((_e129 - _e130), (_e134 - _e111))) * _e106.x) * mix(_e125.w, _e128.w, _e106.y)));
                global_5 = _e106;
                let _e146 = global.member_6;
                global_4 = vec4<f32>(_e146.x, _e146.y, _e146.z, 1f);
                let _e152 = global.member;
                global_3.member = (_e152 * vec4<f32>(_e144.x, _e144.y, _e144.z, 1f));
                let _e161 = global_3.member[1u];
                global_3.member[1u] = -(_e161);
                break;
            }
            let _e165 = ((vec4(_e108) * vec4<u32>(1597334677u, 3812015801u, 2798796415u, 1979697957u)) + vec4<u32>(0u, 7u, 13u, 23u));
            let _e169 = ((_e165 ^ (_e165 >> bitcast<vec4<u32>>(vec4<i32>(16i, 16i, 16i, 16i)))) * vec4<u32>(2246822519u, 2246822519u, 2246822519u, 2246822519u));
            let _e173 = ((_e169 ^ (_e169 >> bitcast<vec4<u32>>(vec4<i32>(13i, 13i, 13i, 13i)))) * vec4<u32>(3266489917u, 3266489917u, 3266489917u, 3266489917u));
            let _e179 = (vec4<f32>(((_e173 ^ (_e173 >> bitcast<vec4<u32>>(vec4<i32>(16i, 16i, 16i, 16i)))) & vec4<u32>(65535u, 65535u, 65535u, 65535u))) * vec4<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f, 0.000015259022f));
            let _e183 = ((vec4((_e108 ^ 2654435769u)) * vec4<u32>(1597334677u, 3812015801u, 2798796415u, 1979697957u)) + vec4<u32>(0u, 7u, 13u, 23u));
            let _e187 = ((_e183 ^ (_e183 >> bitcast<vec4<u32>>(vec4<i32>(16i, 16i, 16i, 16i)))) * vec4<u32>(2246822519u, 2246822519u, 2246822519u, 2246822519u));
            let _e191 = ((_e187 ^ (_e187 >> bitcast<vec4<u32>>(vec4<i32>(13i, 13i, 13i, 13i)))) * vec4<u32>(3266489917u, 3266489917u, 3266489917u, 3266489917u));
            let _e197 = (vec4<f32>(((_e191 ^ (_e191 >> bitcast<vec4<u32>>(vec4<i32>(16i, 16i, 16i, 16i)))) & vec4<u32>(65535u, 65535u, 65535u, 65535u))) * vec4<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f, 0.000015259022f));
            if (_e95 == 4i) {
                let _e204 = ((_e114 * (2.2f + (_e179.w * 1.4f))) + _e179.z);
                let _e205 = floor(_e204);
                let _e206 = (_e204 - _e205);
                let _e214 = ((vec4(((_e108 * 7919u) + bitcast<u32>((i32(_e205) & 16777215i)))) * vec4<u32>(1597334677u, 3812015801u, 2798796415u, 1979697957u)) + vec4<u32>(0u, 7u, 13u, 23u));
                let _e218 = ((_e214 ^ (_e214 >> bitcast<vec4<u32>>(vec4<i32>(16i, 16i, 16i, 16i)))) * vec4<u32>(2246822519u, 2246822519u, 2246822519u, 2246822519u));
                let _e222 = ((_e218 ^ (_e218 >> bitcast<vec4<u32>>(vec4<i32>(13i, 13i, 13i, 13i)))) * vec4<u32>(3266489917u, 3266489917u, 3266489917u, 3266489917u));
                let _e228 = (vec4<f32>(((_e222 ^ (_e222 >> bitcast<vec4<u32>>(vec4<i32>(16i, 16i, 16i, 16i)))) & vec4<u32>(65535u, 65535u, 65535u, 65535u))) * vec4<f32>(0.000015259022f, 0.000015259022f, 0.000015259022f, 0.000015259022f));
                let _e235 = global.member_8[2u];
                let _e237 = (_e110.xz + (((_e228.xy * 2f) - vec2<f32>(1f, 1f)) * _e235));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e243 = global.member_1;
                        let _e245 = (_e243 * vec4<f32>(_e237.x, _e110.y, _e237.y, 1f));
                        let _e248 = global.member_6[3u];
                        let _e249 = (_e248 < 0.5f);
                        phi_1020_ = _e249;
                        if !(_e249) {
                            phi_1020_ = (_e245.x <= 0f);
                        }
                        let _e254 = phi_1020_;
                        phi_1027_ = _e254;
                        if !(_e254) {
                            phi_1027_ = (_e245.y <= 0f);
                        }
                        let _e259 = phi_1027_;
                        phi_1034_ = _e259;
                        if !(_e259) {
                            phi_1034_ = (_e245.x >= 1f);
                        }
                        let _e264 = phi_1034_;
                        phi_1041_ = _e264;
                        if !(_e264) {
                            phi_1041_ = (_e245.y >= 1f);
                        }
                        let _e269 = phi_1041_;
                        if _e269 {
                            phi_1217_ = -1f;
                            break;
                        }
                        let _e272 = global.member_7[0u];
                        let _e280 = textureLoad(global_1, clamp(vec2<i32>((_e245.xy * _e272)), vec2<i32>(0i, 0i), vec2((i32(_e272) - 1i))), 0i);
                        phi_1217_ = _e280.x;
                        break;
                    }
                }
                let _e283 = phi_1217_;
                if ((_e283 < 0f) || (_e283 >= 1f)) {
                    global_3.member = vec4<f32>(0f, 0f, -2f, 1f);
                    global_4 = vec4<f32>(0f, 0f, 0f, 0f);
                    global_5 = vec2<f32>(0f, 0f);
                    break;
                }
                let _e290 = global.member_7[3u];
                let _e294 = global.member_7[2u];
                let _e297 = vec3<f32>(_e237.x, (((_e283 - _e290) / _e294) + 0.01f), _e237.y);
                let _e298 = (_e111 - _e297);
                let _e301 = global.member_5[1u];
                let _e308 = ((_e301 * (0.4f + (_e206 * 1.4f))) * (0.7f + (_e228.z * 0.6f)));
                let _e320 = ((_e297 + ((normalize(cross(vec3<f32>(0f, 1f, 0f), _e298)) * _e106.x) * _e308)) + (((vec3<f32>(0f, 1f, 0f) * (_e106.y - 0.15f)) * _e308) * 0.45f));
                global_5 = vec2<f32>(_e106.x, ((_e106.y * 2f) - 1f));
                let _e331 = global.member_6;
                let _e334 = global.member_9;
                let _e336 = (_e331.xyz * _e334.xyz);
                let _e339 = global.member_5[3u];
                global_4 = vec4<f32>(_e336.x, _e336.y, _e336.z, (_e339 * ((1f - _e206) * (1f - smoothstep((_e235 * 0.6f), _e235, length(_e298))))));
                let _e346 = global.member;
                global_3.member = (_e346 * vec4<f32>(_e320.x, _e320.y, _e320.z, 1f));
                let _e355 = global_3.member[1u];
                global_3.member[1u] = -(_e355);
                break;
            }
            let _e361 = global.member_8[0u];
            let _e365 = global.member_4;
            let _e367 = (_e365.xyz * (1f + ((_e179.w - 0.5f) * _e361)));
            let _e385 = global.member_5[2u];
            let _e388 = global.member_3;
            let _e389 = _e388.xyz;
            let _e391 = (_e111 - (_e389 * 0.5f));
            let _e397 = ((((_e179.xyz * _e389) + (_e367 * _e114)) + (vec3<f32>(sin(((_e114 * (1.1f + _e197.x)) + (_e197.y * 6.283f))), 0f, cos(((_e114 * (0.9f + _e197.z)) + (_e197.w * 6.283f)))) * _e385)) - _e391);
            let _e402 = (_e391 + (_e397 - (floor((_e397 / _e389)) * _e389)));
            let _e403 = (_e111 - _e402);
            let _e404 = length(_e403);
            let _e424 = global.member_9[3u];
            let _e427 = (((1f - smoothstep(0.65f, 1f, (length(_e403.xz) / (min(_e388.x, _e388.z) * 0.5f)))) * (1f - smoothstep(0.7f, 1f, (abs(_e403.y) / (_e388.y * 0.5f))))) * smoothstep((_e424 * 0.5f), _e424, _e404));
            switch bitcast<i32>(0u) {
                default: {
                    let _e430 = global.member_1;
                    let _e435 = (_e430 * vec4<f32>(_e402.x, _e402.y, _e402.z, 1f));
                    let _e438 = global.member_6[3u];
                    let _e439 = (_e438 < 0.5f);
                    phi_1093_ = _e439;
                    local_1 = _e435;
                    if !(_e439) {
                        phi_1093_ = (_e435.x <= 0f);
                    }
                    let _e444 = phi_1093_;
                    phi_1100_ = _e444;
                    if !(_e444) {
                        phi_1100_ = (_e435.y <= 0f);
                    }
                    let _e449 = phi_1100_;
                    phi_1107_ = _e449;
                    if !(_e449) {
                        phi_1107_ = (_e435.x >= 1f);
                    }
                    let _e454 = phi_1107_;
                    phi_1114_ = _e454;
                    if !(_e454) {
                        phi_1114_ = (_e435.y >= 1f);
                    }
                    let _e459 = phi_1114_;
                    if _e459 {
                        phi_1197_ = -1f;
                        break;
                    }
                    let _e462 = global.member_7[0u];
                    let _e470 = textureLoad(global_1, clamp(vec2<i32>((_e435.xy * _e462)), vec2<i32>(0i, 0i), vec2((i32(_e462) - 1i))), 0i);
                    phi_1197_ = _e470.x;
                    break;
                }
            }
            let _e473 = phi_1197_;
            let _e474 = (_e473 >= 0f);
            phi_634_ = _e474;
            if _e474 {
                let _e476 = local_1;
                let _e480 = global.member_7[1u];
                phi_634_ = (_e476.z > (_e473 + _e480));
            }
            let _e484 = phi_634_;
            if _e484 {
                global_3.member = vec4<f32>(0f, 0f, -2f, 1f);
                global_4 = vec4<f32>(0f, 0f, 0f, 0f);
                global_5 = vec2<f32>(0f, 0f);
                break;
            }
            if (_e427 <= 0f) {
                global_3.member = vec4<f32>(0f, 0f, -2f, 1f);
                global_4 = vec4<f32>(0f, 0f, 0f, 0f);
                global_5 = vec2<f32>(0f, 0f);
                break;
            }
            let _e489 = global.member_6;
            let _e492 = global.member_9;
            let _e494 = (_e489.xyz * _e492.xyz);
            let _e497 = global.member_5[3u];
            let _e498 = (_e497 * _e427);
            if ((_e95 == 0i) || (_e95 == 2i)) {
                let _e504 = global.member_4[3u];
                let _e505 = (_e367 * _e504);
                let _e513 = global.member_5[0u];
                let _e516 = (_e513 * (0.8f + (_e197.x * 0.4f)));
                let _e517 = (_e404 * 0.0012f);
                global_5 = _e106;
                phi_1214_ = ((_e402 - (_e505 * _e106.y)) + ((normalize(cross(_e505, _e403)) * _e106.x) * max(_e516, _e517)));
                phi_1212_ = (_e498 * min((_e516 / _e517), 1f));
                phi_1208_ = _e494;
            } else {
                let _e528 = (_e403 / vec3(max(_e404, 0.0001f)));
                let _e530 = normalize(cross(vec3<f32>(0f, 1f, 0f), _e528));
                let _e534 = global.member_5[1u];
                let _e537 = (_e534 * (0.55f + (_e197.x * 0.9f)));
                let _e542 = ((_e114 * (1f + (_e197.y * 2f))) + (_e197.z * 6.283f));
                let _e546 = ((_e106.y * 2f) - 1f);
                let _e548 = cos(_e542);
                let _e550 = sin(_e542);
                let _e556 = (_e95 == 3i);
                if _e556 {
                    phi_1204_ = (0.55f + (0.45f * abs(sin((_e542 * 0.7f)))));
                } else {
                    phi_1204_ = 1f;
                }
                let _e563 = phi_1204_;
                let _e565 = (_e404 * 0.0012f);
                let _e568 = (_e498 * min((_e537 / _e565), 1f));
                global_5 = vec2<f32>(_e106.x, _e546);
                phi_844_ = _e556;
                if _e556 {
                    let _e577 = global.member_8[1u];
                    phi_844_ = (_e197.w < _e577);
                }
                let _e580 = phi_844_;
                phi_1213_ = _e568;
                phi_1209_ = _e494;
                if _e580 {
                    global_6 = 6f;
                    phi_1213_ = max(_e568, (0.9f * _e427));
                    phi_1209_ = (vec3<f32>(4f, 1.2f, 0.25f) * (0.6f + (0.4f * sin(((_e114 * 6f) + (_e179.x * 40f))))));
                }
                let _e592 = phi_1213_;
                let _e594 = phi_1209_;
                phi_1214_ = (_e402 + (((_e530 * ((_e106.x * _e548) - (_e546 * _e550))) + (cross(_e528, _e530) * (((_e106.x * _e550) + (_e546 * _e548)) * _e563))) * max(_e537, _e565)));
                phi_1212_ = _e592;
                phi_1208_ = _e594;
            }
            let _e596 = phi_1214_;
            let _e598 = phi_1212_;
            let _e600 = phi_1208_;
            global_4 = vec4<f32>(_e600.x, _e600.y, _e600.z, _e598);
            let _e606 = global.member;
            global_3.member = (_e606 * vec4<f32>(_e596.x, _e596.y, _e596.z, 1f));
            let _e615 = global_3.member[1u];
            global_3.member[1u] = -(_e615);
            break;
        }
    }
    return;
}

@vertex 
fn main(@builtin(vertex_index) param: u32, @builtin(instance_index) param_1: u32) -> VertexOutput {
    global_7 = i32(param);
    global_8 = i32(param_1);
    function_();
    let _e12 = global_3.member.y;
    global_3.member.y = -(_e12);
    let _e14 = global_3.member;
    let _e15 = global_4;
    let _e16 = global_5;
    let _e17 = global_6;
    return VertexOutput(_e14, _e15, _e16, _e17);
}
