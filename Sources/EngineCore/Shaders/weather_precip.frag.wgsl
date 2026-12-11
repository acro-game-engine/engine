// Generated from weather_precip.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: a898bd8c015bc570
// glsl-fnv1a64: 832c22ebc2da5ccf

diagnostic(off, derivative_uniformity);

var<private> global: f32;
var<private> global_1: vec2<f32>;
var<private> global_2: vec4<f32>;
var<private> global_3: vec4<f32>;

fn function_() {
    var phi_160_: f32;
    var phi_159_: f32;

    switch bitcast<i32>(0u) {
        default: {
            let _e25 = global;
            let _e27 = i32((_e25 + 0.5f));
            if (_e27 == 5i) {
                let _e30 = global_1[0u];
                let _e32 = (-(_e30) * _e30);
                let _e39 = global_3;
                let _e41 = (_e39.xyz * (exp((_e32 * 9f)) + (0.35f * exp((_e32 * 1.5f)))));
                global_2 = vec4<f32>(_e41.x, _e41.y, _e41.z, 0f);
                break;
            }
            if ((_e27 == 0i) || (_e27 == 2i)) {
                let _e50 = global_1[0u];
                let _e54 = global_1[1u];
                phi_159_ = (((1f - (_e50 * _e50)) * smoothstep(0f, 0.25f, _e54)) * smoothstep(1f, 0.6f, _e54));
            } else {
                if (_e27 == 4i) {
                    let _e60 = global_1;
                    phi_160_ = exp(-(pow(((length(_e60) - 0.7f) * 7.142857f), 2f)));
                } else {
                    let _e67 = global_1;
                    phi_160_ = (1f - smoothstep(0.35f, 1f, length(_e67)));
                }
                let _e72 = phi_160_;
                phi_159_ = _e72;
            }
            let _e74 = phi_159_;
            let _e76 = global_3[3u];
            let _e77 = (_e74 * _e76);
            if (_e77 <= 0.002f) {
                discard;
            }
            if (_e27 == 6i) {
                let _e80 = global_3;
                let _e82 = (_e80.xyz * _e77);
                global_2 = vec4<f32>(_e82.x, _e82.y, _e82.z, 0f);
                break;
            }
            let _e87 = global_3;
            let _e89 = (_e87.xyz * _e77);
            global_2 = vec4<f32>(_e89.x, _e89.y, _e89.z, _e77);
            break;
        }
    }
    return;
}

@fragment 
fn main(@location(2) param: f32, @location(0) param_1: vec2<f32>, @location(1) param_2: vec4<f32>) -> @location(0) vec4<f32> {
    global = param;
    global_1 = param_1;
    global_3 = param_2;
    function_();
    let _e7 = global_2;
    return _e7;
}
