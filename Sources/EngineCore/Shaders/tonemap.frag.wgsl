// Generated from tonemap.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: a7c972dc5b1672ae
// glsl-fnv1a64: 44bfe7e4e14bdb7d

diagnostic(off, derivative_uniformity);

struct type_10 {
    member: f32,
    member_1: f32,
    member_2: i32,
    member_3: f32,
    member_4: vec2<i32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
    member_8: vec4<f32>,
    member_9: vec4<f32>,
    member_10: vec4<f32>,
}

@group(2) @binding(17) 
var global: sampler;
@group(2) @binding(12) 
var global_1: texture_2d<f32>;
@group(3) @binding(0) 
var<uniform> global_2: type_10;
var<private> global_3: vec4<f32>;
@group(2) @binding(9) 
var global_4: texture_2d<f32>;
@group(2) @binding(13) 
var global_5: texture_2d<f32>;
var<private> global_6: vec4<f32>;
@group(2) @binding(10) 
var global_7: texture_2d<f32>;
@group(2) @binding(11) 
var global_8: texture_2d<f32>;

fn function_() {
    var phi_2008_: f32;
    var phi_2010_: vec3<f32>;
    var phi_1990_: vec3<f32>;
    var phi_1992_: vec3<f32>;
    var phi_1993_: f32;
    var phi_1994_: f32;
    var phi_1996_: vec3<f32>;
    var phi_1999_: vec3<f32>;
    var phi_1998_: vec3<f32>;
    var phi_1997_: vec3<f32>;
    var phi_2000_: vec3<f32>;
    var phi_2001_: vec3<f32>;
    var phi_2002_: vec3<f32>;
    var phi_2003_: vec3<f32>;
    var phi_2005_: vec3<f32>;
    var phi_2004_: vec3<f32>;
    var phi_2006_: vec3<f32>;
    var phi_2007_: vec3<f32>;

    switch bitcast<i32>(0u) {
        default: {
            let _e147 = global_3;
            let _e148 = _e147.xy;
            let _e149 = vec2<i32>(_e148);
            let _e150 = textureDimensions(global_4, 0i);
            let _e151 = vec2<i32>(_e150);
            let _e154 = global_2.member_9[3u];
            if (_e154 > 0f) {
                let _e158 = (_e154 * f32(_e151.x));
                let _e160 = f32(_e149.x);
                if (_e160 < (_e158 - 1f)) {
                    let _e163 = textureLoad(global_5, _e149, 0i);
                    let _e165 = max(_e163.xyz, vec3<f32>(0f, 0f, 0f));
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e171 = min(_e165.x, min(_e165.y, _e165.z));
                            if (_e171 < 0.08f) {
                                phi_2008_ = (_e171 - ((6.25f * _e171) * _e171));
                            } else {
                                phi_2008_ = 0.04f;
                            }
                            let _e177 = phi_2008_;
                            let _e179 = (_e165 - vec3(_e177));
                            let _e184 = max(_e179.x, max(_e179.y, _e179.z));
                            if (_e184 < 0.76f) {
                                phi_2010_ = _e179;
                                break;
                            }
                            let _e188 = (1f - (0.0576f / (_e184 + -0.52f)));
                            phi_2010_ = mix((_e179 * (_e188 / _e184)), vec3(_e188), vec3((1f - (1f / ((0.15f * (_e184 - _e188)) + 1f)))));
                            break;
                        }
                    }
                    let _e200 = phi_2010_;
                    let _e201 = clamp(_e200, vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
                    global_6 = vec4<f32>(_e201.x, _e201.y, _e201.z, 1f);
                    break;
                }
                if (_e160 < (_e158 + 1f)) {
                    global_6 = vec4<f32>(1f, 1f, 1f, 1f);
                    break;
                }
            }
            let _e208 = textureLoad(global_4, _e149, 0i);
            let _e209 = _e208.xyz;
            let _e212 = vec2<f32>(_e151);
            let _e213 = ((vec2<f32>(_e149) + vec2<f32>(0.5f, 0.5f)) / _e212);
            let _e215 = ((_e213 * 2f) - vec2<f32>(1f, 1f));
            let _e228 = global_2.member_9[0u];
            phi_1990_ = _e209;
            if (_e228 > 0f) {
                let _e234 = (_e151 - vec2<i32>(1i, 1i));
                let _e236 = vec2<i32>(round(((((_e213 - vec2<f32>(0.5f, 0.5f)) * _e212) * _e228) * 0.02f)));
                let _e239 = textureLoad(global_4, clamp((_e149 + _e236), vec2<i32>(0i, 0i), _e234), 0i);
                let _e244 = vec3<f32>(_e239.x, _e209.y, _e209.z);
                let _e247 = textureLoad(global_4, clamp((_e149 - _e236), vec2<i32>(0i, 0i), _e234), 0i);
                phi_1990_ = vec3<f32>(_e244.x, _e244.y, _e247.z);
            }
            let _e254 = phi_1990_;
            let _e256 = global_2.member_1;
            phi_1992_ = _e254;
            if (_e256 > 0f) {
                let _e259 = global_2.member_4;
                let _e263 = (_e149 & vec2<i32>(1i, 1i));
                let _e264 = (((_e149 >> bitcast<vec2<u32>>(vec2<i32>(1i, 1i))) - vec2<i32>(1i, 1i)) + _e263);
                let _e267 = ((vec2<f32>(_e263) * 0.5f) + vec2<f32>(0.25f, 0.25f));
                let _e269 = textureLoad(global_7, clamp(_e264, vec2<i32>(0i, 0i), _e259), 0i);
                let _e273 = textureLoad(global_7, clamp((_e264 + vec2<i32>(1i, 0i)), vec2<i32>(0i, 0i), _e259), 0i);
                let _e277 = textureLoad(global_7, clamp((_e264 + vec2<i32>(0i, 1i)), vec2<i32>(0i, 0i), _e259), 0i);
                let _e281 = textureLoad(global_7, clamp((_e264 + vec2<i32>(1i, 1i)), vec2<i32>(0i, 0i), _e259), 0i);
                let _e284 = vec3(_e267.x);
                phi_1992_ = mix(_e254, mix(mix(_e273.xyz, _e269.xyz, _e284), mix(_e281.xyz, _e277.xyz, _e284), vec3((1f - _e267.y))), vec3(_e256));
            }
            let _e294 = phi_1992_;
            let _e296 = global_2.member;
            let _e298 = global_2.member_3;
            phi_1993_ = _e296;
            if (_e298 > 0.5f) {
                let _e300 = textureLoad(global_8, vec2<i32>(0i, 0i), 0i);
                phi_1993_ = (_e296 * exp2(_e300.x));
            }
            let _e305 = phi_1993_;
            let _e307 = max((_e294 * _e305), vec3<f32>(0f, 0f, 0f));
            let _e309 = global_2.member_2;
            if (_e309 == 1i) {
                phi_1997_ = (_e307 / (vec3<f32>(1f, 1f, 1f) + _e307));
            } else {
                if (_e309 == 2i) {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e319 = min(_e307.x, min(_e307.y, _e307.z));
                            if (_e319 < 0.08f) {
                                phi_1994_ = (_e319 - ((6.25f * _e319) * _e319));
                            } else {
                                phi_1994_ = 0.04f;
                            }
                            let _e325 = phi_1994_;
                            let _e327 = (_e307 - vec3(_e325));
                            let _e332 = max(_e327.x, max(_e327.y, _e327.z));
                            if (_e332 < 0.76f) {
                                phi_1996_ = _e327;
                                break;
                            }
                            let _e336 = (1f - (0.0576f / (_e332 + -0.52f)));
                            phi_1996_ = mix((_e327 * (_e336 / _e332)), vec3(_e336), vec3((1f - (1f / ((0.15f * (_e332 - _e336)) + 1f)))));
                            break;
                        }
                    }
                    let _e348 = phi_1996_;
                    phi_1998_ = _e348;
                } else {
                    phi_1999_ = _e307;
                    if (_e309 == 3i) {
                        let _e353 = vec3<f32>(dot(vec3<f32>(0.59719f, 0.35458f, 0.04823f), _e307), dot(vec3<f32>(0.076f, 0.90834f, 0.01566f), _e307), dot(vec3<f32>(0.0284f, 0.13383f, 0.83777f), _e307));
                        let _e361 = (((_e353 * (_e353 + vec3<f32>(0.0245786f, 0.0245786f, 0.0245786f))) - vec3<f32>(0.000090537f, 0.000090537f, 0.000090537f)) / ((_e353 * ((_e353 * 0.983729f) + vec3<f32>(0.432951f, 0.432951f, 0.432951f))) + vec3<f32>(0.238081f, 0.238081f, 0.238081f)));
                        phi_1999_ = vec3<f32>(dot(vec3<f32>(1.60475f, -0.53108f, -0.07367f), _e361), dot(vec3<f32>(-0.10208f, 1.10813f, -0.00605f), _e361), dot(vec3<f32>(-0.00327f, -0.07276f, 1.07602f), _e361));
                    }
                    let _e367 = phi_1999_;
                    phi_1998_ = _e367;
                }
                let _e369 = phi_1998_;
                phi_1997_ = _e369;
            }
            let _e371 = phi_1997_;
            let _e372 = clamp(_e371, vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e375 = global_2.member_10[1u];
            phi_2000_ = _e372;
            if (_e375 > 1.5f) {
                let _e377 = i32(_e375);
                let _e378 = clamp(_e372, vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
                let _e388 = (clamp(mix((_e378 * 12.92f), ((pow(_e378, vec3<f32>(0.41666666f, 0.41666666f, 0.41666666f)) * 1.055f) - vec3<f32>(0.055f, 0.055f, 0.055f)), step(vec3<f32>(0.0031308f, 0.0031308f, 0.0031308f), _e378)), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f)) * f32((_e377 - 1i)));
                let _e393 = min(vec3<i32>(floor(_e388)), vec3((_e377 - 2i)));
                let _e395 = (_e388 - vec3<f32>(_e393));
                let _e399 = (_e393.z * _e377);
                let _e400 = (_e393.x + _e399);
                let _e402 = textureLoad(global_1, vec2<i32>(_e400, _e393.y), 0i);
                let _e404 = (_e393.x + 1i);
                let _e405 = (_e404 + _e399);
                let _e407 = textureLoad(global_1, vec2<i32>(_e405, _e393.y), 0i);
                let _e410 = vec3(_e395.x);
                let _e412 = (_e393.y + 1i);
                let _e414 = textureLoad(global_1, vec2<i32>(_e400, _e412), 0i);
                let _e417 = textureLoad(global_1, vec2<i32>(_e405, _e412), 0i);
                let _e421 = ((_e393.z + 1i) * _e377);
                let _e422 = (_e393.x + _e421);
                let _e424 = textureLoad(global_1, vec2<i32>(_e422, _e393.y), 0i);
                let _e426 = (_e404 + _e421);
                let _e428 = textureLoad(global_1, vec2<i32>(_e426, _e393.y), 0i);
                let _e432 = textureLoad(global_1, vec2<i32>(_e422, _e412), 0i);
                let _e435 = textureLoad(global_1, vec2<i32>(_e426, _e412), 0i);
                let _e439 = vec3(_e395.y);
                let _e445 = clamp(mix(mix(mix(_e402.xyz, _e407.xyz, _e410), mix(_e414.xyz, _e417.xyz, _e410), _e439), mix(mix(_e424.xyz, _e428.xyz, _e410), mix(_e432.xyz, _e435.xyz, _e410), _e439), vec3(_e395.z)), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
                let _e454 = global_2.member_10[0u];
                phi_2000_ = mix(_e372, mix((_e445 * vec3<f32>(0.07739938f, 0.07739938f, 0.07739938f)), pow(((_e445 + vec3<f32>(0.055f, 0.055f, 0.055f)) * vec3<f32>(0.94786733f, 0.94786733f, 0.94786733f)), vec3<f32>(2.4f, 2.4f, 2.4f)), step(vec3<f32>(0.04045f, 0.04045f, 0.04045f), _e445)), vec3(_e454));
            }
            let _e458 = phi_2000_;
            let _e461 = global_2.member_5[3u];
            phi_2001_ = _e458;
            if (_e461 > 0.5f) {
                let _e466 = global_2.member_8[1u];
                let _e469 = max((((_e458 - vec3<f32>(0.18f, 0.18f, 0.18f)) * _e466) + vec3<f32>(0.18f, 0.18f, 0.18f)), vec3<f32>(0f, 0f, 0f));
                let _e471 = global_2.member_7;
                let _e475 = global_2.member_5;
                let _e482 = global_2.member_6;
                let _e484 = pow(max(((_e469 * _e471.xyz) + (_e475.xyz * (vec3<f32>(1f, 1f, 1f) - _e469))), vec3<f32>(0f, 0f, 0f)), _e482.xyz);
                let _e489 = global_2.member_8[0u];
                phi_2001_ = mix(vec3(dot(_e484, vec3<f32>(0.2126f, 0.7152f, 0.0722f))), _e484, vec3(_e489));
            }
            let _e493 = phi_2001_;
            let _e496 = global_2.member_8[2u];
            phi_2002_ = _e493;
            if (_e496 > 0f) {
                let _e502 = global_2.member_8[3u];
                phi_2002_ = (_e493 * mix(1f, smoothstep(1f, (1f - max(_e502, 0.01f)), (length(vec2<f32>((_e215.x * (f32(_e151.x) / f32(_e151.y))), _e215.y)) * 0.7071f)), _e496));
            }
            let _e509 = phi_2002_;
            let _e512 = global_2.member_9[1u];
            phi_2003_ = _e509;
            if (_e512 > 0f) {
                let _e516 = global_2.member_9[2u];
                let _e523 = fract(((_e148 + vec2((fract(_e516) * 1000f))).xyx * 0.1031f));
                let _e528 = (_e523 + vec3(dot(_e523, (_e523.yzx + vec3<f32>(33.33f, 33.33f, 33.33f)))));
                phi_2003_ = (_e509 + vec3(((((fract(((_e528.x + _e528.y) * _e528.z)) - 0.5f) * _e512) * 0.25f) * (1f - (0.5f * dot(_e509, vec3<f32>(0.2126f, 0.7152f, 0.0722f)))))));
            }
            let _e545 = phi_2003_;
            let _e548 = global_2.member_10[2u];
            let _e550 = i32((_e548 + 0.5f));
            phi_2007_ = _e545;
            if (_e550 > 0i) {
                let _e552 = clamp(_e545, vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
                switch bitcast<i32>(0u) {
                    default: {
                        if (_e550 >= 4i) {
                            let _e555 = (_e550 - 3i);
                            switch bitcast<i32>(0u) {
                                default: {
                                    if (_e555 == 1i) {
                                        phi_2005_ = vec3<f32>(dot(vec3<f32>(0.152286f, 1.052583f, -0.204868f), _e552), dot(vec3<f32>(0.114503f, 0.786281f, 0.099216f), _e552), dot(vec3<f32>(-0.003882f, -0.048116f, 1.051998f), _e552));
                                        break;
                                    }
                                    if (_e555 == 2i) {
                                        phi_2005_ = vec3<f32>(dot(vec3<f32>(0.367322f, 0.860646f, -0.227968f), _e552), dot(vec3<f32>(0.280085f, 0.672501f, 0.047413f), _e552), dot(vec3<f32>(-0.01182f, 0.04294f, 0.968881f), _e552));
                                        break;
                                    }
                                    phi_2005_ = vec3<f32>(dot(vec3<f32>(1.255528f, -0.076749f, -0.178779f), _e552), dot(vec3<f32>(-0.078411f, 0.930809f, 0.147602f), _e552), dot(vec3<f32>(0.004733f, 0.691367f, 0.3039f), _e552));
                                    break;
                                }
                            }
                            let _e572 = phi_2005_;
                            phi_2006_ = _e572;
                            break;
                        }
                        switch bitcast<i32>(0u) {
                            default: {
                                if (_e550 == 1i) {
                                    phi_2004_ = vec3<f32>(dot(vec3<f32>(0.152286f, 1.052583f, -0.204868f), _e552), dot(vec3<f32>(0.114503f, 0.786281f, 0.099216f), _e552), dot(vec3<f32>(-0.003882f, -0.048116f, 1.051998f), _e552));
                                    break;
                                }
                                if (_e550 == 2i) {
                                    phi_2004_ = vec3<f32>(dot(vec3<f32>(0.367322f, 0.860646f, -0.227968f), _e552), dot(vec3<f32>(0.280085f, 0.672501f, 0.047413f), _e552), dot(vec3<f32>(-0.01182f, 0.04294f, 0.968881f), _e552));
                                    break;
                                }
                                phi_2004_ = vec3<f32>(dot(vec3<f32>(1.255528f, -0.076749f, -0.178779f), _e552), dot(vec3<f32>(-0.078411f, 0.930809f, 0.147602f), _e552), dot(vec3<f32>(0.004733f, 0.691367f, 0.3039f), _e552));
                                break;
                            }
                        }
                        let _e589 = phi_2004_;
                        let _e590 = (_e552 - _e589);
                        if (_e550 == 3i) {
                            let _e594 = (0.7f * _e590.z);
                            phi_2006_ = (_e552 + vec3<f32>((_e590.x + _e594), (_e590.y + _e594), 0f));
                            break;
                        }
                        let _e601 = (0.7f * _e590.x);
                        phi_2006_ = (_e552 + vec3<f32>(0f, (_e601 + _e590.y), (_e601 + _e590.z)));
                        break;
                    }
                }
                let _e609 = phi_2006_;
                let _e612 = global_2.member_10[3u];
                phi_2007_ = mix(_e552, _e609, vec3(clamp(_e612, 0f, 1f)));
            }
            let _e617 = phi_2007_;
            let _e618 = clamp(_e617, vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            global_6 = vec4<f32>(_e618.x, _e618.y, _e618.z, 1f);
            break;
        }
    }
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_3 = param;
    function_();
    let _e3 = global_6;
    return _e3;
}
