// Generated from weather_screen.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 94142a678b10830b
// glsl-fnv1a64: caf5495c23e1a90a

diagnostic(off, derivative_uniformity);

struct type_14 {
    member: mat4x4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

var<private> global: vec4<f32>;
@group(2) @binding(9) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
@group(2) @binding(10) 
var global_3: texture_2d<f32>;
@group(2) @binding(2) 
var<uniform> global_4: type_14;
var<private> global_5: vec4<f32>;

fn function_() {
    var phi_2151_: bool;
    var phi_2152_: f32;
    var phi_2153_: f32;
    var phi_353_: bool;
    var phi_2155_: f32;
    var phi_2154_: i32;
    var phi_396_: bool;
    var phi_2172_: f32;
    var local: f32;
    var phi_2162_: vec3<f32>;
    var phi_2163_: vec3<f32>;
    var phi_2167_: vec3<f32>;
    var phi_2165_: f32;
    var phi_2164_: i32;
    var local_1: f32;
    var phi_2168_: vec3<f32>;

    let _e78 = global;
    let _e80 = vec2<i32>(_e78.xy);
    let _e81 = textureLoad(global_1, _e80, 0i);
    let _e82 = _e81.xyz;
    let _e83 = textureLoad(global_1, _e80, 0i);
    let _e85 = textureLoad(global_3, _e80, 0i);
    let _e89 = global_4.member_1[3u];
    let _e90 = (_e89 > 0.5f);
    if _e90 {
        phi_2151_ = (_e85.x <= 0f);
    } else {
        phi_2151_ = (_e85.x >= 1f);
    }
    let _e94 = phi_2151_;
    let _e98 = global_4.member_7;
    let _e100 = ((vec2<f32>(_e80) + vec2<f32>(0.5f, 0.5f)) * _e98.xy);
    let _e108 = global_4.member;
    if _e94 {
        phi_2152_ = select(0.999999f, 0.000001f, _e90);
    } else {
        phi_2152_ = _e85.x;
    }
    let _e111 = phi_2152_;
    let _e113 = (_e108 * vec4<f32>(((_e100.x * 2f) - 1f), (1f - (_e100.y * 2f)), _e111, 1f));
    let _e119 = global_4.member_1;
    let _e120 = _e119.xyz;
    let _e121 = ((_e113.xyz / vec3(_e113.w)) - _e120);
    if _e94 {
        let _e124 = global_4.member_7[2u];
        phi_2153_ = _e124;
    } else {
        phi_2153_ = length(_e121);
    }
    let _e127 = phi_2153_;
    let _e131 = (_e121 / vec3(max(length(_e121), 0.00001f)));
    let _e134 = global_4.member_2[1u];
    let _e136 = global_4.member_2;
    let _e140 = global_4.member_6[0u];
    phi_2162_ = _e82;
    if ((_e140 > 0f) && (_e127 > 600f)) {
        let _e144 = min(_e127, 8000f);
        let _e146 = (_e131.y < 0f);
        phi_353_ = _e146;
        if !(_e146) {
            let _e150 = global_4.member_1[1u];
            let _e155 = global_4.member_6[1u];
            phi_353_ = ((_e150 + (_e131.y * _e144)) < _e155);
        }
        let _e158 = phi_353_;
        phi_2155_ = 0f;
        phi_2154_ = 0i;
        loop {
            let _e160 = phi_2155_;
            let _e162 = phi_2154_;
            local = _e160;
            if ((_e162 < 6i) && _e158) {
                let _e170 = (_e120 + (_e131 * mix(600f, _e144, ((f32(_e162) + 0.5f) * 0.16666667f))));
                let _e174 = global_4.member_6[1u];
                let _e175 = (_e170.y > _e174);
                phi_396_ = _e175;
                if !(_e175) {
                    let _e179 = global_4.member_6[2u];
                    phi_396_ = (_e170.y < (_e179 - 50f));
                }
                let _e183 = phi_396_;
                if _e183 {
                    phi_2172_ = _e160;
                    continue;
                }
                let _e184 = _e170.xz;
                let _e188 = ((_e184 - ((_e136.zw * _e134) * 8f)) * vec2<f32>(0.00045454546f, 0.00045454546f));
                let _e191 = vec3<f32>(_e188.x, _e188.y, 0.5f);
                let _e192 = floor(_e191);
                let _e193 = (_e191 - _e192);
                let _e197 = ((_e193 * _e193) * (vec3<f32>(3f, 3f, 3f) - (_e193 * 2f)));
                let _e201 = bitcast<vec3<u32>>((vec3<i32>(floor(_e192)) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e210 = ((((_e201.x * 1597334677u) ^ (_e201.y * 3812015801u)) ^ (_e201.z * 2798796415u)) * 1597334677u);
                let _e221 = bitcast<vec3<u32>>((vec3<i32>(floor((_e192 + vec3<f32>(1f, 0f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e230 = ((((_e221.x * 1597334677u) ^ (_e221.y * 3812015801u)) ^ (_e221.z * 2798796415u)) * 1597334677u);
                let _e243 = bitcast<vec3<u32>>((vec3<i32>(floor((_e192 + vec3<f32>(0f, 1f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e252 = ((((_e243.x * 1597334677u) ^ (_e243.y * 3812015801u)) ^ (_e243.z * 2798796415u)) * 1597334677u);
                let _e263 = bitcast<vec3<u32>>((vec3<i32>(floor((_e192 + vec3<f32>(1f, 1f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e272 = ((((_e263.x * 1597334677u) ^ (_e263.y * 3812015801u)) ^ (_e263.z * 2798796415u)) * 1597334677u);
                let _e286 = bitcast<vec3<u32>>((vec3<i32>(floor((_e192 + vec3<f32>(0f, 0f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e295 = ((((_e286.x * 1597334677u) ^ (_e286.y * 3812015801u)) ^ (_e286.z * 2798796415u)) * 1597334677u);
                let _e306 = bitcast<vec3<u32>>((vec3<i32>(floor((_e192 + vec3<f32>(1f, 0f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e315 = ((((_e306.x * 1597334677u) ^ (_e306.y * 3812015801u)) ^ (_e306.z * 2798796415u)) * 1597334677u);
                let _e327 = bitcast<vec3<u32>>((vec3<i32>(floor((_e192 + vec3<f32>(0f, 1f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e336 = ((((_e327.x * 1597334677u) ^ (_e327.y * 3812015801u)) ^ (_e327.z * 2798796415u)) * 1597334677u);
                let _e347 = bitcast<vec3<u32>>((vec3<i32>(floor((_e192 + vec3<f32>(1f, 1f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e356 = ((((_e347.x * 1597334677u) ^ (_e347.y * 3812015801u)) ^ (_e347.z * 2798796415u)) * 1597334677u);
                let _e368 = (_e184 * vec2<f32>(0.0055555557f, 0.0055555557f));
                let _e371 = vec3<f32>(_e368.x, _e368.y, 0.5f);
                let _e372 = floor(_e371);
                let _e373 = (_e371 - _e372);
                let _e377 = ((_e373 * _e373) * (vec3<f32>(3f, 3f, 3f) - (_e373 * 2f)));
                let _e381 = bitcast<vec3<u32>>((vec3<i32>(floor(_e372)) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e390 = ((((_e381.x * 1597334677u) ^ (_e381.y * 3812015801u)) ^ (_e381.z * 2798796415u)) * 1597334677u);
                let _e401 = bitcast<vec3<u32>>((vec3<i32>(floor((_e372 + vec3<f32>(1f, 0f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e410 = ((((_e401.x * 1597334677u) ^ (_e401.y * 3812015801u)) ^ (_e401.z * 2798796415u)) * 1597334677u);
                let _e423 = bitcast<vec3<u32>>((vec3<i32>(floor((_e372 + vec3<f32>(0f, 1f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e432 = ((((_e423.x * 1597334677u) ^ (_e423.y * 3812015801u)) ^ (_e423.z * 2798796415u)) * 1597334677u);
                let _e443 = bitcast<vec3<u32>>((vec3<i32>(floor((_e372 + vec3<f32>(1f, 1f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e452 = ((((_e443.x * 1597334677u) ^ (_e443.y * 3812015801u)) ^ (_e443.z * 2798796415u)) * 1597334677u);
                let _e466 = bitcast<vec3<u32>>((vec3<i32>(floor((_e372 + vec3<f32>(0f, 0f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e475 = ((((_e466.x * 1597334677u) ^ (_e466.y * 3812015801u)) ^ (_e466.z * 2798796415u)) * 1597334677u);
                let _e486 = bitcast<vec3<u32>>((vec3<i32>(floor((_e372 + vec3<f32>(1f, 0f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e495 = ((((_e486.x * 1597334677u) ^ (_e486.y * 3812015801u)) ^ (_e486.z * 2798796415u)) * 1597334677u);
                let _e507 = bitcast<vec3<u32>>((vec3<i32>(floor((_e372 + vec3<f32>(0f, 1f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e516 = ((((_e507.x * 1597334677u) ^ (_e507.y * 3812015801u)) ^ (_e507.z * 2798796415u)) * 1597334677u);
                let _e527 = bitcast<vec3<u32>>((vec3<i32>(floor((_e372 + vec3<f32>(1f, 1f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e536 = ((((_e527.x * 1597334677u) ^ (_e527.y * 3812015801u)) ^ (_e527.z * 2798796415u)) * 1597334677u);
                phi_2172_ = (_e160 + (((smoothstep(0.42f, 0.72f, mix(mix(mix((f32(((_e210 ^ (_e210 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e230 ^ (_e230 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e197.x), mix((f32(((_e252 ^ (_e252 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e272 ^ (_e272 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e197.x), _e197.y), mix(mix((f32(((_e295 ^ (_e295 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e315 ^ (_e315 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e197.x), mix((f32(((_e336 ^ (_e336 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e356 ^ (_e356 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e197.x), _e197.y), _e197.z)) * (0.6f + (0.4f * mix(mix(mix((f32(((_e390 ^ (_e390 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e410 ^ (_e410 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e377.x), mix((f32(((_e432 ^ (_e432 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e452 ^ (_e452 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e377.x), _e377.y), mix(mix((f32(((_e475 ^ (_e475 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e495 ^ (_e495 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e377.x), mix((f32(((_e516 ^ (_e516 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e536 ^ (_e536 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e377.x), _e377.y), _e377.z)))) * (_e144 - 600f)) * 0.16666667f));
                continue;
            } else {
                break;
            }
            continuing {
                let _e555 = phi_2172_;
                phi_2155_ = _e555;
                phi_2154_ = (_e162 + 1i);
            }
        }
        let _e558 = local;
        let _e565 = global_4.member_4;
        phi_2162_ = mix(_e82, (_e565.xyz * 0.8f), vec3((1f - exp(((-(_e558) * _e140) * 0.00035f)))));
    }
    let _e571 = phi_2162_;
    phi_2163_ = _e571;
    if (_e94 || (_e127 > 1200f)) {
        let _e575 = global_4.member_4;
        let _e579 = global_4.member_4[3u];
        phi_2163_ = mix(_e571, _e575.xyz, vec3(_e579));
    }
    let _e583 = phi_2163_;
    phi_2167_ = _e583;
    if _e94 {
        let _e585 = global_4.member_5;
        phi_2167_ = (_e583 * (vec3<f32>(1f, 1f, 1f) + (_e585.xyz * (0.45f + (0.55f * clamp(((_e131.y * 2f) + 0.3f), 0f, 1f))))));
    }
    let _e597 = phi_2167_;
    let _e600 = global_4.member_2[0u];
    phi_2168_ = _e597;
    if (_e600 > 0f) {
        let _e602 = min(_e127, 300f);
        let _e608 = global_4.member_3[3u];
        phi_2165_ = 0f;
        phi_2164_ = 0i;
        loop {
            let _e612 = phi_2165_;
            let _e614 = phi_2164_;
            local_1 = _e612;
            if (_e614 < 3i) {
                continue;
            } else {
                break;
            }
            continuing {
                let _e622 = ((_e120 + (_e131 * ((_e602 * (f32(_e614) + 0.5f)) * 0.33333334f))) - ((vec3<f32>(_e136.z, 0f, _e136.w) * _e608) * _e134));
                let _e626 = (_e622 * select(vec3<f32>(0.045f, 0.09f, 0.045f), vec3<f32>(0.16f, 0.3f, 0.16f), vec3((_e614 == 0i))));
                let _e627 = floor(_e626);
                let _e628 = (_e626 - _e627);
                let _e632 = ((_e628 * _e628) * (vec3<f32>(3f, 3f, 3f) - (_e628 * 2f)));
                let _e636 = bitcast<vec3<u32>>((vec3<i32>(floor(_e627)) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e645 = ((((_e636.x * 1597334677u) ^ (_e636.y * 3812015801u)) ^ (_e636.z * 2798796415u)) * 1597334677u);
                let _e656 = bitcast<vec3<u32>>((vec3<i32>(floor((_e627 + vec3<f32>(1f, 0f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e665 = ((((_e656.x * 1597334677u) ^ (_e656.y * 3812015801u)) ^ (_e656.z * 2798796415u)) * 1597334677u);
                let _e678 = bitcast<vec3<u32>>((vec3<i32>(floor((_e627 + vec3<f32>(0f, 1f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e687 = ((((_e678.x * 1597334677u) ^ (_e678.y * 3812015801u)) ^ (_e678.z * 2798796415u)) * 1597334677u);
                let _e698 = bitcast<vec3<u32>>((vec3<i32>(floor((_e627 + vec3<f32>(1f, 1f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e707 = ((((_e698.x * 1597334677u) ^ (_e698.y * 3812015801u)) ^ (_e698.z * 2798796415u)) * 1597334677u);
                let _e721 = bitcast<vec3<u32>>((vec3<i32>(floor((_e627 + vec3<f32>(0f, 0f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e730 = ((((_e721.x * 1597334677u) ^ (_e721.y * 3812015801u)) ^ (_e721.z * 2798796415u)) * 1597334677u);
                let _e741 = bitcast<vec3<u32>>((vec3<i32>(floor((_e627 + vec3<f32>(1f, 0f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e750 = ((((_e741.x * 1597334677u) ^ (_e741.y * 3812015801u)) ^ (_e741.z * 2798796415u)) * 1597334677u);
                let _e762 = bitcast<vec3<u32>>((vec3<i32>(floor((_e627 + vec3<f32>(0f, 1f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e771 = ((((_e762.x * 1597334677u) ^ (_e762.y * 3812015801u)) ^ (_e762.z * 2798796415u)) * 1597334677u);
                let _e782 = bitcast<vec3<u32>>((vec3<i32>(floor((_e627 + vec3<f32>(1f, 1f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
                let _e791 = ((((_e782.x * 1597334677u) ^ (_e782.y * 3812015801u)) ^ (_e782.z * 2798796415u)) * 1597334677u);
                let _e805 = global_4.member_6[2u];
                phi_2165_ = (_e612 + ((((0.35f + (1.3f * mix(mix(mix((f32(((_e645 ^ (_e645 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e665 ^ (_e665 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e632.x), mix((f32(((_e687 ^ (_e687 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e707 ^ (_e707 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e632.x), _e632.y), mix(mix((f32(((_e730 ^ (_e730 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e750 ^ (_e750 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e632.x), mix((f32(((_e771 ^ (_e771 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e791 ^ (_e791 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e632.x), _e632.y), _e632.z))) * ((exp((max((_e622.y - _e805), 0f) * -0.04f)) * 0.6f) + 0.4f)) * _e602) * 0.33333334f));
                phi_2164_ = (_e614 + 1i);
            }
        }
        let _e820 = local_1;
        let _e824 = exp(((-(_e820) * _e600) * 0.03f));
        let _e827 = global_4.member_3;
        let _e828 = _e827.xyz;
        let _e835 = normalize((vec2<f32>(_e136.z, -(_e136.w)) + vec2<f32>(0.0001f, 0f)));
        let _e847 = vec3<f32>(((dot(_e100, _e835) * 60f) - ((_e134 * _e608) * 0.6f)), (dot(_e100, vec2<f32>(-(_e835.y), _e835.x)) * 900f), 0.5f);
        let _e848 = floor(_e847);
        let _e849 = (_e847 - _e848);
        let _e853 = ((_e849 * _e849) * (vec3<f32>(3f, 3f, 3f) - (_e849 * 2f)));
        let _e857 = bitcast<vec3<u32>>((vec3<i32>(floor(_e848)) + vec3<i32>(1048576i, 1048576i, 1048576i)));
        let _e866 = ((((_e857.x * 1597334677u) ^ (_e857.y * 3812015801u)) ^ (_e857.z * 2798796415u)) * 1597334677u);
        let _e877 = bitcast<vec3<u32>>((vec3<i32>(floor((_e848 + vec3<f32>(1f, 0f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
        let _e886 = ((((_e877.x * 1597334677u) ^ (_e877.y * 3812015801u)) ^ (_e877.z * 2798796415u)) * 1597334677u);
        let _e899 = bitcast<vec3<u32>>((vec3<i32>(floor((_e848 + vec3<f32>(0f, 1f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
        let _e908 = ((((_e899.x * 1597334677u) ^ (_e899.y * 3812015801u)) ^ (_e899.z * 2798796415u)) * 1597334677u);
        let _e919 = bitcast<vec3<u32>>((vec3<i32>(floor((_e848 + vec3<f32>(1f, 1f, 0f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
        let _e928 = ((((_e919.x * 1597334677u) ^ (_e919.y * 3812015801u)) ^ (_e919.z * 2798796415u)) * 1597334677u);
        let _e942 = bitcast<vec3<u32>>((vec3<i32>(floor((_e848 + vec3<f32>(0f, 0f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
        let _e951 = ((((_e942.x * 1597334677u) ^ (_e942.y * 3812015801u)) ^ (_e942.z * 2798796415u)) * 1597334677u);
        let _e962 = bitcast<vec3<u32>>((vec3<i32>(floor((_e848 + vec3<f32>(1f, 0f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
        let _e971 = ((((_e962.x * 1597334677u) ^ (_e962.y * 3812015801u)) ^ (_e962.z * 2798796415u)) * 1597334677u);
        let _e983 = bitcast<vec3<u32>>((vec3<i32>(floor((_e848 + vec3<f32>(0f, 1f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
        let _e992 = ((((_e983.x * 1597334677u) ^ (_e983.y * 3812015801u)) ^ (_e983.z * 2798796415u)) * 1597334677u);
        let _e1003 = bitcast<vec3<u32>>((vec3<i32>(floor((_e848 + vec3<f32>(1f, 1f, 1f)))) + vec3<i32>(1048576i, 1048576i, 1048576i)));
        let _e1012 = ((((_e1003.x * 1597334677u) ^ (_e1003.y * 3812015801u)) ^ (_e1003.z * 2798796415u)) * 1597334677u);
        phi_2168_ = (((_e597 * _e824) + (_e828 * (1f - _e824))) + (((_e828 * smoothstep(0.8f, 1f, mix(mix(mix((f32(((_e866 ^ (_e866 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e886 ^ (_e886 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e853.x), mix((f32(((_e908 ^ (_e908 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e928 ^ (_e928 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e853.x), _e853.y), mix(mix((f32(((_e951 ^ (_e951 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e971 ^ (_e971 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e853.x), mix((f32(((_e992 ^ (_e992 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1012 ^ (_e1012 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e853.x), _e853.y), _e853.z))) * _e600) * 0.25f));
    }
    let _e1029 = phi_2168_;
    global_5 = vec4<f32>(_e1029.x, _e1029.y, _e1029.z, _e83.w);
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>) -> @location(0) vec4<f32> {
    global = param;
    function_();
    let _e3 = global_5;
    return _e3;
}
