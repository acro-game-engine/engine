// Generated from atmosphere_apply.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: ce7b1226cb4d2f9b
// glsl-fnv1a64: 9fd251a569a92566

diagnostic(off, derivative_uniformity);

struct type_11 {
    member: mat4x4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
}

@group(2) @binding(11) 
var global: texture_2d<f32>;
@group(2) @binding(18) 
var global_1: sampler;
var<private> global_2: vec4<f32>;
@group(2) @binding(9) 
var global_3: texture_2d<f32>;
@group(2) @binding(17) 
var global_4: sampler;
@group(2) @binding(10) 
var global_5: texture_2d<f32>;
@group(3) @binding(0) 
var<uniform> global_6: type_11;
var<private> global_7: vec4<f32>;

fn function_() {
    var phi_300_: bool;
    var phi_301_: vec4<f32>;

    switch bitcast<i32>(0u) {
        default: {
            let _e29 = global_2;
            let _e31 = vec2<i32>(_e29.xy);
            let _e32 = textureLoad(global_3, _e31, 0i);
            let _e33 = textureLoad(global_5, _e31, 0i);
            let _e37 = global_6.member_1[3u];
            if (_e37 > 0.5f) {
                phi_300_ = (_e33.x <= 0f);
            } else {
                phi_300_ = (_e33.x >= 1f);
            }
            let _e42 = phi_300_;
            if _e42 {
                global_7 = _e32;
                break;
            }
            let _e46 = global_6.member_2;
            let _e48 = ((vec2<f32>(_e31) + vec2<f32>(0.5f, 0.5f)) * _e46.zw);
            let _e50 = global_6.member;
            let _e58 = (_e50 * vec4<f32>(((_e48.x * 2f) - 1f), (1f - (_e48.y * 2f)), _e33.x, 1f));
            let _e64 = global_6.member_1;
            let _e70 = global_6.member_2[0u];
            let _e74 = global_6.member_2[1u];
            let _e79 = (sqrt(clamp(((length(((_e58.xyz / vec3(_e58.w)) - _e64.xyz)) * _e70) / max(_e74, 0.0001f)), 0f, 1f)) * 32f);
            let _e80 = (_e79 - 1f);
            if (_e80 < 0f) {
                let _e85 = textureSampleLevel(global, global_1, (clamp((_e48 * 32f), vec2<f32>(0.5f, 0.5f), vec2<f32>(31.5f, 31.5f)) * vec2<f32>(0.0009765625f, 0.03125f)), 0f);
                phi_301_ = mix(vec4<f32>(0f, 0f, 0f, 1f), _e85, vec4(_e79));
            } else {
                let _e88 = floor(_e80);
                let _e90 = clamp((_e48 * 32f), vec2<f32>(0.5f, 0.5f), vec2<f32>(31.5f, 31.5f));
                let _e97 = textureSampleLevel(global, global_1, (vec2<f32>(((_e88 * 32f) + _e90.x), _e90.y) * vec2<f32>(0.0009765625f, 0.03125f)), 0f);
                let _e104 = textureSampleLevel(global, global_1, (vec2<f32>(((min((_e88 + 1f), 31f) * 32f) + _e90.x), _e90.y) * vec2<f32>(0.0009765625f, 0.03125f)), 0f);
                phi_301_ = mix(_e97, _e104, vec4((_e80 - _e88)));
            }
            let _e109 = phi_301_;
            let _e114 = ((_e32.xyz * _e109.w) + _e109.xyz);
            global_7 = vec4<f32>(_e114.x, _e114.y, _e114.z, _e32.w);
            break;
        }
    }
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global_2 = param;
    function_();
    let _e3 = global_7;
    return _e3;
}
