// Generated from sky_atmosphere.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 1cbcfbec6276a165
// glsl-fnv1a64: 6164ef85fd2d5330

diagnostic(off, derivative_uniformity);

struct type_6 {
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

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(2) @binding(2) 
var<uniform> global: type_6;
@group(2) @binding(10) 
var global_1: texture_2d<f32>;
@group(2) @binding(18) 
var global_2: sampler;
var<private> global_3: vec4<f32>;
@group(2) @binding(9) 
var global_4: texture_2d<f32>;
@group(2) @binding(17) 
var global_5: sampler;
@group(2) @binding(11) 
var global_6: texture_2d<f32>;
var<private> global_7: vec4<f32>;
var<private> global_8: vec4<f32>;
var<private> global_9: vec2<f32>;

fn function_() {
    var phi_1003_: bool;
    var phi_1016_: bool;
    var phi_1779_: vec3<f32>;
    var phi_1783_: vec3<f32>;
    var phi_1787_: vec3<f32>;
    var phi_766_: bool;
    var phi_1784_: vec3<f32>;
    var phi_1788_: vec3<f32>;
    var phi_1789_: vec3<f32>;
    var phi_1790_: vec3<f32>;
    var phi_877_: bool;
    var phi_1791_: vec2<f32>;

    let _e96 = global_3;
    let _e99 = global_3[3u];
    let _e102 = normalize((_e96.xyz / vec3(_e99)));
    let _e105 = global.member_3[0u];
    let _e108 = global.member_3[2u];
    let _e111 = vec3<f32>(0f, (_e105 + max(_e108, 0.001f)), 0f);
    let _e120 = asin(clamp(_e102.y, -1f, 1f));
    let _e129 = textureSampleLevel(global_4, global_5, vec2<f32>(((atan2(_e102.x, -(_e102.z)) * 0.15915494f) + 0.5f), (0.5f - ((0.5f * sign(_e120)) * sqrt((abs(_e120) * 0.63661975f))))), 0f);
    let _e132 = global.member_14;
    let _e136 = global.member_13;
    let _e138 = ((_e129.xyz * _e132.xyz) + _e136.xyz);
    switch bitcast<i32>(0u) {
        default: {
            let _e140 = dot(_e111, _e102);
            let _e142 = (_e105 * _e105);
            let _e143 = (dot(_e111, _e111) - _e142);
            let _e144 = (_e140 < 0f);
            phi_1003_ = _e144;
            if _e144 {
                phi_1003_ = (((_e140 * _e140) - _e143) >= 0f);
            }
            let _e149 = phi_1003_;
            phi_1016_ = _e149;
            if _e149 {
                phi_1016_ = ((-(_e140) - sqrt(((_e140 * _e140) - _e143))) >= 0f);
            }
            let _e157 = phi_1016_;
            if _e157 {
                phi_1779_ = vec3<f32>(0f, 0f, 0f);
                break;
            }
            let _e158 = length(_e111);
            let _e159 = (_e140 / _e158);
            let _e162 = global.member_3[1u];
            let _e163 = (_e162 * _e162);
            let _e166 = sqrt(max((_e163 - _e142), 0f));
            let _e167 = (_e158 * _e158);
            let _e170 = sqrt(max((_e167 - _e142), 0f));
            let _e181 = (_e162 - _e158);
            let _e190 = textureSampleLevel(global_1, global_2, vec2<f32>(((max(((-(_e158) * _e159) + sqrt(max(((_e167 * ((_e159 * _e159) - 1f)) + _e163), 0f))), 0f) - _e181) / max(((_e170 + _e166) - _e181), 0.00001f)), (_e170 / max(_e166, 0.00001f))), 0f);
            phi_1779_ = _e190.xyz;
            break;
        }
    }
    let _e193 = phi_1779_;
    let _e194 = fwidth(_e102);
    let _e195 = length(_e194);
    let _e197 = global.member_9;
    let _e198 = _e197.xyz;
    let _e199 = dot(_e102, _e198);
    let _e202 = global.member_9[3u];
    let _e212 = clamp((((_e199 - _e202) / max((_e195 * sqrt(max((1f - (_e202 * _e202)), 0.00000001f))), 0.000001f)) + 0.5f), 0f, 1f);
    phi_1783_ = _e138;
    if (_e212 > 0f) {
        let _e225 = global.member_10;
        let _e229 = global.member_10[3u];
        phi_1783_ = (_e138 + ((((_e225.xyz * _e229) * (1f - (0.6f * (1f - sqrt(clamp((1f - ((1f - _e199) / max((1f - _e202), 0.0000001f))), 0f, 1f)))))) * _e212) * _e193));
    }
    let _e236 = phi_1783_;
    let _e238 = global.member_11;
    let _e239 = _e238.xyz;
    let _e243 = global.member_11[3u];
    let _e247 = sqrt(max((1f - (_e243 * _e243)), 0.00000001f));
    phi_1787_ = _e236;
    if (dot(_e102, _e239) > (_e243 - (_e195 * _e247))) {
        let _e257 = normalize(cross(select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), vec3((abs(_e238.y) < 0.99f))), _e239));
        let _e258 = cross(_e239, _e257);
        let _e263 = (vec2<f32>(dot(_e102, _e257), dot(_e102, _e258)) / vec2(_e247));
        let _e264 = dot(_e263, _e263);
        let _e285 = ((_e263 * 3f) + vec2<f32>(4f, 4f));
        let _e286 = floor(_e285);
        let _e287 = fract(_e285);
        let _e291 = ((_e287 * _e287) * (vec2<f32>(3f, 3f) - (_e287 * 2f)));
        let _e298 = (fract(((vec3<f32>(_e286.x, _e286.y, 7f) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
        let _e308 = (_e286 + vec2<f32>(1f, 0f));
        let _e315 = (fract(((vec3<f32>(_e308.x, _e308.y, 7f) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
        let _e325 = (_e286 + vec2<f32>(0f, 1f));
        let _e332 = (fract(((vec3<f32>(_e325.x, _e325.y, 7f) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
        let _e342 = (_e286 + vec2<f32>(1f, 1f));
        let _e349 = (fract(((vec3<f32>(_e342.x, _e342.y, 7f) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
        let _e366 = ((_e263 * 9f) + vec2<f32>(1f, 1f));
        let _e367 = floor(_e366);
        let _e368 = fract(_e366);
        let _e372 = ((_e368 * _e368) * (vec2<f32>(3f, 3f) - (_e368 * 2f)));
        let _e379 = (fract(((vec3<f32>(_e367.x, _e367.y, 7f) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
        let _e389 = (_e367 + vec2<f32>(1f, 0f));
        let _e396 = (fract(((vec3<f32>(_e389.x, _e389.y, 7f) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
        let _e406 = (_e367 + vec2<f32>(0f, 1f));
        let _e413 = (fract(((vec3<f32>(_e406.x, _e406.y, 7f) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
        let _e423 = (_e367 + vec2<f32>(1f, 1f));
        let _e430 = (fract(((vec3<f32>(_e423.x, _e423.y, 7f) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
        let _e450 = global.member_12;
        let _e454 = global.member_12[3u];
        phi_1787_ = (_e236 + ((((_e450.xyz / vec3(max(_e454, 0.05f))) * (((max(dot((((_e257 * _e263.x) + (_e258 * _e263.y)) - (_e239 * sqrt(max((1f - _e264), 0f)))), _e198), 0f) * 14f) * (0.72f + ((0.28f * mix(mix(fract((((_e298.x * _e298.y) * _e298.z) * ((_e298.x + _e298.y) + _e298.z))), fract((((_e315.x * _e315.y) * _e315.z) * ((_e315.x + _e315.y) + _e315.z))), _e291.x), mix(fract((((_e332.x * _e332.y) * _e332.z) * ((_e332.x + _e332.y) + _e332.z))), fract((((_e349.x * _e349.y) * _e349.z) * ((_e349.x + _e349.y) + _e349.z))), _e291.x), _e291.y)) * (0.6f + (0.4f * mix(mix(fract((((_e379.x * _e379.y) * _e379.z) * ((_e379.x + _e379.y) + _e379.z))), fract((((_e396.x * _e396.y) * _e396.z) * ((_e396.x + _e396.y) + _e396.z))), _e372.x), mix(fract((((_e413.x * _e413.y) * _e413.z) * ((_e413.x + _e413.y) + _e413.z))), fract((((_e430.x * _e430.y) * _e430.z) * ((_e430.x + _e430.y) + _e430.z))), _e372.x), _e372.y)))))) + 0.06f)) * clamp(((((1f - sqrt(_e264)) * _e247) / max(_e195, 0.000001f)) + 0.5f), 0f, 1f)) * _e193));
    }
    let _e466 = phi_1787_;
    let _e469 = global.member_13[3u];
    let _e470 = (_e469 > 0f);
    phi_766_ = _e470;
    if _e470 {
        let _e473 = global.member_8[3u];
        phi_766_ = (_e473 > 0f);
    }
    let _e476 = phi_766_;
    phi_1788_ = _e466;
    if _e476 {
        switch bitcast<i32>(0u) {
            default: {
                let _e479 = global.member_15;
                let _e487 = (mat3x3<f32>(_e479[0].xyz, _e479[1].xyz, _e479[2].xyz) * _e102);
                let _e489 = floor((_e487 * 140f));
                let _e493 = (fract(((_e489 * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
                let _e502 = fract((((_e493.x * _e493.y) * _e493.z) * ((_e493.x + _e493.y) + _e493.z)));
                if (_e502 < 0.93f) {
                    phi_1784_ = vec3<f32>(0f, 0f, 0f);
                    break;
                }
                let _e509 = (fract((((_e489 + vec3<f32>(11f, 11f, 11f)) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
                let _e523 = (fract((((_e489 + vec3<f32>(23f, 23f, 23f)) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
                let _e537 = (fract((((_e489 + vec3<f32>(37f, 37f, 37f)) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
                let _e553 = length((normalize(((_e489 + vec3<f32>(0.5f, 0.5f, 0.5f)) + ((vec3<f32>(fract((((_e509.x * _e509.y) * _e509.z) * ((_e509.x + _e509.y) + _e509.z))), fract((((_e523.x * _e523.y) * _e523.z) * ((_e523.x + _e523.y) + _e523.z))), fract((((_e537.x * _e537.y) * _e537.z) * ((_e537.x + _e537.y) + _e537.z)))) - vec3<f32>(0.5f, 0.5f, 0.5f)) * 0.5f))) - _e487));
                let _e558 = max(0.0006f, (_e195 * 0.7f));
                let _e559 = (_e558 * _e558);
                let _e565 = (fract((((_e489 + vec3<f32>(5f, 5f, 5f)) * 0.3183099f) + vec3<f32>(0.1f, 0.17f, 0.13f))) * 17f);
                phi_1784_ = (((mix(vec3<f32>(1f, 0.78f, 0.6f), vec3<f32>(0.7f, 0.82f, 1f), vec3(fract((((_e565.x * _e565.y) * _e565.z) * ((_e565.x + _e565.y) + _e565.z))))) * (0.02f + (0.6f * pow(((_e502 - 0.93f) * 14.285714f), 6f)))) * (0.00000036000003f / _e559)) * exp(((-(_e553) * _e553) / _e559)));
                break;
            }
        }
        let _e587 = phi_1784_;
        let _e590 = global.member_8[3u];
        phi_1788_ = (_e466 + (((_e587 * _e590) * _e469) * _e193));
    }
    let _e596 = phi_1788_;
    let _e599 = global.member_2[3u];
    phi_1789_ = _e596;
    if (_e599 > 0.5f) {
        let _e601 = global_7;
        let _e604 = global.member_24;
        let _e607 = textureSampleLevel(global_6, global_2, (_e601.xy / _e604.xy), 0f);
        phi_1789_ = ((_e596 * _e607.w) + _e607.xyz);
    }
    let _e613 = phi_1789_;
    let _e616 = global.member_1[1u];
    let _e618 = global_7;
    let _e627 = ((_e613 * _e616) * (1f + ((fract((52.982918f * fract(dot(_e618.xy, vec2<f32>(0.06711056f, 0.00583715f))))) - 0.5f) * 0.005882353f)));
    let _e630 = global.member_2[1u];
    phi_1790_ = _e627;
    if (_e630 > 0.5f) {
        phi_1790_ = (_e627 / (vec3<f32>(1f, 1f, 1f) + _e627));
    }
    let _e635 = phi_1790_;
    let _e636 = max(_e635, vec3<f32>(0f, 0f, 0f));
    global_8 = vec4<f32>(_e636.x, _e636.y, _e636.z, 1f);
    let _e642 = global.member_26;
    let _e643 = vec4<f32>(_e102.x, _e102.y, _e102.z, 0f);
    let _e644 = (_e642 * _e643);
    let _e646 = global.member_27;
    let _e647 = (_e646 * _e643);
    let _e649 = (_e647.w <= 0f);
    phi_877_ = _e649;
    if !(_e649) {
        phi_877_ = (_e644.w <= 0f);
    }
    let _e654 = phi_877_;
    if _e654 {
        phi_1791_ = vec2<f32>(0f, 0f);
    } else {
        phi_1791_ = (((_e647.xy / vec2(_e647.w)) - (_e644.xy / vec2(_e644.w))) * vec2<f32>(0.5f, -0.5f));
    }
    let _e665 = phi_1791_;
    global_9 = _e665;
    return;
}

@fragment 
fn main(@location(0) param: vec4<f32>, @builtin(position) param_1: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_7 = param_1;
    function_();
    let _e6 = global_8;
    let _e7 = global_9;
    return FragmentOutput(_e6, _e7);
}
