// Generated from gpu_cull.comp by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 0140e9dc78460d7d
// glsl-fnv1a64: bcb0dee739650769

diagnostic(off, derivative_uniformity);

struct Params {
    viewProj: mat4x4<f32>,
    planes: array<vec4<f32>, 6>,
    screen: vec4<f32>,
    options: vec4<f32>,
    levels: array<vec4<i32>, 16>,
}

struct Pyramid {
    depth: array<f32>,
}

struct Batch {
    info: vec4<u32>,
    center: vec4<f32>,
    extent: vec4<f32>,
}

struct Batches {
    batches: array<Batch>,
}

struct InstancesIn {
    data: array<f32>,
}

struct InstancesOut {
    data: array<f32>,
}

struct Stats {
    counters: array<u32>,
}

struct Arguments {
    args: array<u32>,
}

struct Stats_1 {
    counters: array<atomic<u32>>,
}

@group(2) @binding(2) 
var<uniform> params: Params;
@group(2) @binding(29) 
var<storage> pyramid: Pyramid;
var<private> gl_LocalInvocationIndex_1: u32;
@group(2) @binding(25) 
var<storage> unnamed: Batches;
var<private> gl_WorkGroupID_1: vec3<u32>;
@group(2) @binding(24) 
var<storage> instancesIn: InstancesIn;
var<workgroup> sums: array<u32, 64>;
@group(2) @binding(26) 
var<storage, read_write> instancesOut: InstancesOut;
@group(2) @binding(28) 
var<storage, read_write> stats: Stats_1;
@group(2) @binding(27) 
var<storage, read_write> unnamed_1: Arguments;

fn occluded_u0028_vf3_u003b_vf3_u003b(c: ptr<function, vec3<f32>>, e: ptr<function, vec3<f32>>) -> bool {
    var lo: vec2<f32>;
    var hi: vec2<f32>;
    var reversed: bool;
    var nearest: f32;
    var crossesNear: bool;
    var k: i32;
    var corner: vec3<f32>;
    var clip: vec4<f32>;
    var ndc: vec3<f32>;
    var uv: vec2<f32>;
    var local: f32;
    var size: vec2<f32>;
    var span: f32;
    var levelCount: i32;
    var level: i32;
    var info: vec4<i32>;
    var texel: f32;
    var a: vec2<i32>;
    var b: vec2<i32>;
    var small: bool;
    var farthest: f32;
    var y: i32;
    var x: i32;
    var d: f32;
    var local_1: f32;
    var epsilon: f32;
    var hidden: bool;
    var local_2: bool;
    var phi_145_: bool;
    var phi_284_: bool;

    lo = vec2<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f);
    hi = vec2<f32>(-1000000000000000000000000000000f, -1000000000000000000000000000000f);
    let _e85 = params.screen[3u];
    reversed = (_e85 > 0.5f);
    let _e87 = reversed;
    nearest = select(1000000000000000000000000000000f, -1000000000000000000000000000000f, _e87);
    crossesNear = false;
    k = 0i;
    loop {
        let _e89 = k;
        if (_e89 < 8i) {
            let _e91 = (*c);
            let _e92 = (*e);
            let _e93 = k;
            let _e97 = k;
            let _e101 = k;
            corner = (_e91 + (_e92 * vec3<f32>(select(-1f, 1f, ((_e93 & 1i) != 0i)), select(-1f, 1f, ((_e97 & 2i) != 0i)), select(-1f, 1f, ((_e101 & 4i) != 0i)))));
            let _e109 = params.viewProj;
            let _e110 = corner;
            clip = (_e109 * vec4<f32>(_e110.x, _e110.y, _e110.z, 1f));
            let _e116 = crossesNear;
            phi_145_ = _e116;
            if !(_e116) {
                let _e119 = clip[3u];
                phi_145_ = (_e119 <= 0.0001f);
            }
            let _e122 = phi_145_;
            crossesNear = _e122;
            let _e123 = clip;
            let _e126 = clip[3u];
            ndc = (_e123.xyz / vec3(max(_e126, 0.0001f)));
            let _e131 = ndc[0u];
            let _e135 = ndc[1u];
            uv = vec2<f32>(((_e131 * 0.5f) + 0.5f), (0.5f - (_e135 * 0.5f)));
            let _e139 = lo;
            let _e140 = uv;
            lo = min(_e139, _e140);
            let _e142 = hi;
            let _e143 = uv;
            hi = max(_e142, _e143);
            let _e145 = reversed;
            if _e145 {
                let _e146 = nearest;
                let _e148 = ndc[2u];
                local = max(_e146, _e148);
            } else {
                let _e150 = nearest;
                let _e152 = ndc[2u];
                local = min(_e150, _e152);
            }
            let _e154 = local;
            nearest = _e154;
            continue;
        } else {
            break;
        }
        continuing {
            let _e155 = k;
            k = (_e155 + 1i);
        }
    }
    let _e158 = params.screen;
    size = _e158.xy;
    let _e160 = lo;
    let _e162 = size;
    lo = (clamp(_e160, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)) * _e162);
    let _e164 = hi;
    let _e166 = size;
    hi = (clamp(_e164, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)) * _e166);
    let _e169 = hi[0u];
    let _e171 = lo[0u];
    let _e174 = hi[1u];
    let _e176 = lo[1u];
    span = max(max((_e169 - _e171), (_e174 - _e176)), 1f);
    let _e182 = params.screen[2u];
    levelCount = i32(_e182);
    let _e184 = span;
    let _e189 = levelCount;
    level = clamp((i32(ceil(log2(_e184))) - 1i), 0i, (_e189 - 1i));
    let _e192 = level;
    let _e195 = params.levels[_e192];
    info = _e195;
    let _e196 = level;
    texel = f32((1i << bitcast<u32>((_e196 + 1i))));
    let _e201 = lo;
    let _e202 = texel;
    let _e207 = info;
    a = clamp(vec2<i32>(floor((_e201 / vec2(_e202)))), vec2<i32>(0i, 0i), (_e207.xy - vec2(1i)));
    let _e212 = hi;
    let _e213 = texel;
    let _e218 = info;
    b = clamp(vec2<i32>(floor((_e212 / vec2(_e213)))), vec2<i32>(0i, 0i), (_e218.xy - vec2(1i)));
    let _e224 = b[0u];
    let _e226 = a[0u];
    let _e228 = ((_e224 - _e226) <= 3i);
    phi_284_ = _e228;
    if _e228 {
        let _e230 = b[1u];
        let _e232 = a[1u];
        phi_284_ = ((_e230 - _e232) <= 3i);
    }
    let _e236 = phi_284_;
    small = _e236;
    let _e237 = b;
    let _e238 = a;
    b = min(_e237, (_e238 + vec2(3i)));
    let _e242 = reversed;
    farthest = select(-1000000000000000000000000000000f, 1000000000000000000000000000000f, _e242);
    let _e245 = a[1u];
    y = _e245;
    loop {
        let _e246 = y;
        let _e248 = b[1u];
        if (_e246 <= _e248) {
            let _e251 = a[0u];
            x = _e251;
            loop {
                let _e252 = x;
                let _e254 = b[0u];
                if (_e252 <= _e254) {
                    let _e257 = info[2u];
                    let _e258 = y;
                    let _e260 = info[0u];
                    let _e263 = x;
                    let _e267 = pyramid.depth[((_e257 + (_e258 * _e260)) + _e263)];
                    d = _e267;
                    let _e268 = reversed;
                    if _e268 {
                        let _e269 = farthest;
                        let _e270 = d;
                        local_1 = min(_e269, _e270);
                    } else {
                        let _e272 = farthest;
                        let _e273 = d;
                        local_1 = max(_e272, _e273);
                    }
                    let _e275 = local_1;
                    farthest = _e275;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e276 = x;
                    x = (_e276 + 1i);
                }
            }
            continue;
        } else {
            break;
        }
        continuing {
            let _e278 = y;
            y = (_e278 + 1i);
        }
    }
    let _e282 = params.options[1u];
    epsilon = _e282;
    let _e283 = reversed;
    if _e283 {
        let _e284 = nearest;
        let _e285 = farthest;
        let _e286 = epsilon;
        local_2 = (_e284 < (_e285 - _e286));
    } else {
        let _e289 = nearest;
        let _e290 = farthest;
        let _e291 = epsilon;
        local_2 = (_e289 > (_e290 + _e291));
    }
    let _e294 = local_2;
    hidden = _e294;
    let _e295 = crossesNear;
    let _e297 = small;
    let _e299 = hidden;
    return ((!(_e295) && _e297) && _e299);
}

fn insideFrustum_u0028_vf3_u003b_vf3_u003b(c_1: ptr<function, vec3<f32>>, e_1: ptr<function, vec3<f32>>) -> bool {
    var inside: bool;
    var k_1: i32;
    var p: vec4<f32>;
    var phi_71_: bool;

    inside = true;
    k_1 = 0i;
    loop {
        let _e58 = k_1;
        if (_e58 < 6i) {
            let _e60 = k_1;
            let _e63 = params.planes[_e60];
            p = _e63;
            let _e64 = inside;
            phi_71_ = _e64;
            if _e64 {
                let _e65 = p;
                let _e67 = (*c_1);
                let _e70 = p[3u];
                let _e72 = p;
                let _e75 = (*e_1);
                phi_71_ = ((dot(_e65.xyz, _e67) + _e70) >= -(dot(abs(_e72.xyz), _e75)));
            }
            let _e80 = phi_71_;
            inside = _e80;
            continue;
        } else {
            break;
        }
        continuing {
            let _e81 = k_1;
            k_1 = (_e81 + 1i);
        }
    }
    let _e83 = inside;
    return _e83;
}

fn main_1() {
    var local_3: u32;
    var batch: Batch;
    var first: u32;
    var count: u32;
    var written: u32;
    var frustumCulled: u32;
    var occludedCount: u32;
    var largest: u32;
    var start: u32;
    var i: u32;
    var visible: u32;
    var base: u32;
    var model: mat4x4<f32>;
    var localExtent: vec3<f32>;
    var c_2: vec3<f32>;
    var m: mat3x3<f32>;
    var e_2: vec3<f32>;
    var inside_1: bool;
    var param: vec3<f32>;
    var param_1: vec3<f32>;
    var hidden_1: bool;
    var param_2: vec3<f32>;
    var param_3: vec3<f32>;
    var stride: u32;
    var add: u32;
    var local_4: u32;
    var src: u32;
    var dst: u32;
    var k_2: u32;
    var a_1: u32;
    var phi_615_: bool;

    let _e83 = gl_LocalInvocationIndex_1;
    local_3 = _e83;
    let _e85 = gl_WorkGroupID_1[0u];
    let _e88 = unnamed.batches[_e85];
    batch.info = _e88.info;
    batch.center = _e88.center;
    batch.extent = _e88.extent;
    let _e97 = batch.info[0u];
    first = _e97;
    let _e100 = batch.info[1u];
    count = _e100;
    written = 0u;
    frustumCulled = 0u;
    occludedCount = 0u;
    let _e103 = params.options[2u];
    largest = u32(_e103);
    start = 0u;
    loop {
        let _e105 = start;
        let _e106 = largest;
        if (_e105 < _e106) {
            let _e108 = start;
            let _e109 = local_3;
            i = (_e108 + _e109);
            visible = 0u;
            let _e111 = i;
            let _e112 = count;
            if (_e111 < _e112) {
                let _e114 = first;
                let _e115 = i;
                base = ((_e114 + _e115) * 40u);
                let _e118 = base;
                let _e122 = instancesIn.data[(_e118 + 0u)];
                let _e123 = base;
                let _e127 = instancesIn.data[(_e123 + 1u)];
                let _e128 = base;
                let _e132 = instancesIn.data[(_e128 + 2u)];
                let _e133 = base;
                let _e137 = instancesIn.data[(_e133 + 3u)];
                let _e138 = vec4<f32>(_e122, _e127, _e132, _e137);
                let _e139 = base;
                let _e143 = instancesIn.data[(_e139 + 4u)];
                let _e144 = base;
                let _e148 = instancesIn.data[(_e144 + 5u)];
                let _e149 = base;
                let _e153 = instancesIn.data[(_e149 + 6u)];
                let _e154 = base;
                let _e158 = instancesIn.data[(_e154 + 7u)];
                let _e159 = vec4<f32>(_e143, _e148, _e153, _e158);
                let _e160 = base;
                let _e164 = instancesIn.data[(_e160 + 8u)];
                let _e165 = base;
                let _e169 = instancesIn.data[(_e165 + 9u)];
                let _e170 = base;
                let _e174 = instancesIn.data[(_e170 + 10u)];
                let _e175 = base;
                let _e179 = instancesIn.data[(_e175 + 11u)];
                let _e180 = vec4<f32>(_e164, _e169, _e174, _e179);
                let _e181 = base;
                let _e185 = instancesIn.data[(_e181 + 12u)];
                let _e186 = base;
                let _e190 = instancesIn.data[(_e186 + 13u)];
                let _e191 = base;
                let _e195 = instancesIn.data[(_e191 + 14u)];
                let _e196 = base;
                let _e200 = instancesIn.data[(_e196 + 15u)];
                let _e201 = vec4<f32>(_e185, _e190, _e195, _e200);
                model = mat4x4<f32>(vec4<f32>(_e138.x, _e138.y, _e138.z, _e138.w), vec4<f32>(_e159.x, _e159.y, _e159.z, _e159.w), vec4<f32>(_e180.x, _e180.y, _e180.z, _e180.w), vec4<f32>(_e201.x, _e201.y, _e201.z, _e201.w));
                let _e224 = batch.extent;
                let _e228 = batch.extent[3u];
                localExtent = (_e224.xyz + vec3(_e228));
                let _e231 = model;
                let _e233 = batch.center;
                let _e234 = _e233.xyz;
                c_2 = (_e231 * vec4<f32>(_e234.x, _e234.y, _e234.z, 1f)).xyz;
                let _e241 = model;
                m = mat3x3<f32>(_e241[0].xyz, _e241[1].xyz, _e241[2].xyz);
                let _e250 = m[0];
                let _e253 = localExtent[0u];
                let _e256 = m[1];
                let _e259 = localExtent[1u];
                let _e263 = m[2];
                let _e266 = localExtent[2u];
                e_2 = (((abs(_e250) * _e253) + (abs(_e256) * _e259)) + (abs(_e263) * _e266));
                let _e269 = c_2;
                param = _e269;
                let _e270 = e_2;
                param_1 = _e270;
                let _e271 = insideFrustum_u0028_vf3_u003b_vf3_u003b((&param), (&param_1));
                inside_1 = _e271;
                hidden_1 = false;
                let _e272 = inside_1;
                phi_615_ = _e272;
                if _e272 {
                    let _e275 = params.options[0u];
                    phi_615_ = (_e275 > 0.5f);
                }
                let _e278 = phi_615_;
                if _e278 {
                    let _e279 = c_2;
                    param_2 = _e279;
                    let _e280 = e_2;
                    param_3 = _e280;
                    let _e281 = occluded_u0028_vf3_u003b_vf3_u003b((&param_2), (&param_3));
                    hidden_1 = _e281;
                }
                let _e282 = inside_1;
                let _e284 = frustumCulled;
                frustumCulled = (_e284 + select(1u, 0u, _e282));
                let _e286 = hidden_1;
                let _e288 = occludedCount;
                occludedCount = (_e288 + select(0u, 1u, _e286));
                let _e290 = inside_1;
                let _e291 = hidden_1;
                visible = select(0u, 1u, (_e290 && !(_e291)));
            }
            let _e295 = local_3;
            let _e296 = visible;
            sums[_e295] = _e296;
            workgroupBarrier();
            stride = 1u;
            loop {
                let _e298 = stride;
                if (_e298 < 64u) {
                    let _e300 = local_3;
                    let _e301 = stride;
                    if (_e300 >= _e301) {
                        let _e303 = local_3;
                        let _e304 = stride;
                        let _e307 = sums[(_e303 - _e304)];
                        local_4 = _e307;
                    } else {
                        local_4 = 0u;
                    }
                    let _e308 = local_4;
                    add = _e308;
                    workgroupBarrier();
                    let _e309 = local_3;
                    let _e310 = add;
                    let _e312 = sums[_e309];
                    sums[_e309] = (_e312 + _e310);
                    workgroupBarrier();
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e315 = stride;
                    stride = (_e315 << bitcast<u32>(1i));
                }
            }
            let _e318 = visible;
            if (_e318 == 1u) {
                let _e320 = first;
                let _e321 = i;
                src = ((_e320 + _e321) * 40u);
                let _e324 = first;
                let _e325 = written;
                let _e327 = local_3;
                let _e329 = sums[_e327];
                dst = ((((_e324 + _e325) + _e329) - 1u) * 40u);
                k_2 = 0u;
                loop {
                    let _e333 = k_2;
                    if (_e333 < 40u) {
                        let _e335 = dst;
                        let _e336 = k_2;
                        let _e338 = src;
                        let _e339 = k_2;
                        let _e343 = instancesIn.data[(_e338 + _e339)];
                        instancesOut.data[(_e335 + _e336)] = _e343;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e346 = k_2;
                        k_2 = (_e346 + bitcast<u32>(1i));
                    }
                }
            }
            let _e350 = sums[63i];
            let _e351 = written;
            written = (_e351 + _e350);
            workgroupBarrier();
            continue;
        } else {
            break;
        }
        continuing {
            let _e353 = start;
            start = (_e353 + 64u);
        }
    }
    let _e355 = frustumCulled;
    if (_e355 > 0u) {
        let _e359 = frustumCulled;
        let _e360 = atomicAdd((&stats.counters[1i]), _e359);
    }
    let _e361 = occludedCount;
    if (_e361 > 0u) {
        let _e365 = occludedCount;
        let _e366 = atomicAdd((&stats.counters[2i]), _e365);
    }
    let _e367 = local_3;
    if (_e367 == 0u) {
        let _e370 = gl_WorkGroupID_1[0u];
        a_1 = (_e370 * 5u);
        let _e372 = a_1;
        let _e375 = batch.info[2u];
        unnamed_1.args[_e372] = _e375;
        let _e378 = a_1;
        let _e380 = written;
        unnamed_1.args[(_e378 + 1u)] = _e380;
        let _e383 = a_1;
        unnamed_1.args[(_e383 + 2u)] = 0u;
        let _e387 = a_1;
        unnamed_1.args[(_e387 + 3u)] = 0u;
        let _e391 = a_1;
        unnamed_1.args[(_e391 + 4u)] = 0u;
        let _e397 = written;
        let _e398 = atomicAdd((&stats.counters[0i]), _e397);
    }
    return;
}

@compute @workgroup_size(64, 1, 1) 
fn main(@builtin(local_invocation_index) gl_LocalInvocationIndex: u32, @builtin(workgroup_id) gl_WorkGroupID: vec3<u32>) {
    gl_LocalInvocationIndex_1 = gl_LocalInvocationIndex;
    gl_WorkGroupID_1 = gl_WorkGroupID;
    main_1();
}
