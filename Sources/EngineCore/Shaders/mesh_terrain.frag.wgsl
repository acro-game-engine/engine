// Generated from mesh_terrain.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 8a01545364542ab2
// glsl-fnv1a64: 1ae9cada3c0054df

diagnostic(off, derivative_uniformity);

struct type_18 {
    member: array<vec4<f32>>,
}

struct type_27 {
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

struct type_42 {
    member: array<u32>,
}

struct type_48 {
    member: array<vec4<f32>, 1024>,
}

struct type_53 {
    member: array<vec4<u32>, 1024>,
}

struct type_57 {
    member: vec4<f32>,
}

struct type_60 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(2) @binding(24) 
var<storage> global: type_18;
@group(2) @binding(10) 
var global_1: texture_2d<f32>;
@group(2) @binding(17) 
var global_2: sampler;
@group(2) @binding(13) 
var global_3: texture_2d<f32>;
@group(2) @binding(9) 
var global_4: texture_2d<f32>;
@group(2) @binding(11) 
var global_5: texture_2d<f32>;
@group(0) @binding(0) 
var<uniform> global_6: type_27;
@group(1) @binding(1) 
var global_7: sampler_comparison;
@group(1) @binding(0) 
var global_8: texture_depth_2d;
var<private> global_9: vec4<f32>;
@group(2) @binding(26) 
var<storage> global_10: type_42;
@group(2) @binding(28) 
var<storage> global_11: type_42;
@group(2) @binding(14) 
var global_12: texture_2d<f32>;
@group(2) @binding(15) 
var global_13: texture_2d<f32>;
@group(2) @binding(23) 
var global_14: sampler;
@group(2) @binding(3) 
var<uniform> global_15: type_48;
var<private> global_16: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_17: type_48;
@group(2) @binding(5) 
var<uniform> global_18: type_48;
@group(2) @binding(6) 
var<uniform> global_19: type_53;
@group(2) @binding(7) 
var<uniform> global_20: type_53;
@group(2) @binding(12) 
var global_21: texture_2d<f32>;
var<private> global_22: vec2<f32>;
var<private> global_23: vec3<f32>;
var<private> global_24: vec4<f32>;
@group(3) @binding(0) 
var<uniform> global_25: type_57;
var<private> global_26: vec4<f32>;
@group(2) @binding(2) 
var<uniform> global_27: type_60;
var<private> global_28: bool;
var<private> global_29: vec4<f32>;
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
    var local_22: vec4<f32>;
    var local_23: vec4<f32>;
    var phi_10646_: vec4<f32>;
    var phi_10658_: f32;
    var phi_10655_: vec3<f32>;
    var phi_10651_: vec3<f32>;
    var phi_10647_: i32;
    var phi_10648_: f32;
    var phi_10652_: vec3<f32>;
    var phi_11852_: f32;
    var phi_11851_: vec3<f32>;
    var phi_11849_: vec3<f32>;
    var local_24: f32;
    var local_25: f32;
    var phi_10662_: f32;
    var local_26: vec3<f32>;
    var local_27: vec3<f32>;
    var phi_10668_: vec3<f32>;
    var phi_3263_: bool;
    var phi_10674_: vec3<f32>;
    var phi_10671_: f32;
    var phi_3320_: bool;
    var phi_10784_: vec3<f32>;
    var phi_10675_: i32;
    var phi_4501_: bool;
    var local_28: i32;
    var local_29: i32;
    var phi_10677_: f32;
    var local_30: i32;
    var local_31: i32;
    var phi_4691_: bool;
    var phi_4698_: bool;
    var phi_4705_: bool;
    var local_32: i32;
    var local_33: i32;
    var local_34: i32;
    var local_35: f32;
    var phi_10694_: vec2<f32>;
    var phi_10692_: f32;
    var phi_10691_: f32;
    var phi_10690_: i32;
    var local_36: f32;
    var local_37: f32;
    var phi_10682_: f32;
    var phi_10679_: i32;
    var phi_10688_: f32;
    var phi_10685_: i32;
    var local_38: f32;
    var phi_10689_: f32;
    var phi_10693_: f32;
    var phi_10695_: f32;
    var local_39: i32;
    var local_40: i32;
    var local_41: i32;
    var local_42: bool;
    var phi_10706_: f32;
    var phi_5177_: bool;
    var phi_5184_: bool;
    var phi_5191_: bool;
    var local_43: f32;
    var phi_10724_: vec2<f32>;
    var phi_10722_: f32;
    var phi_10721_: f32;
    var phi_10720_: i32;
    var local_44: f32;
    var local_45: f32;
    var phi_10712_: f32;
    var phi_10709_: i32;
    var phi_10718_: f32;
    var phi_10715_: i32;
    var local_46: f32;
    var phi_10719_: f32;
    var phi_10723_: f32;
    var phi_10725_: f32;
    var phi_10751_: f32;
    var phi_10748_: vec3<f32>;
    var phi_10750_: f32;
    var phi_10747_: vec3<f32>;
    var phi_10753_: vec3<f32>;
    var phi_10752_: f32;
    var local_47: f32;
    var local_48: f32;
    var phi_10813_: f32;
    var phi_10812_: f32;
    var phi_10811_: f32;
    var phi_10810_: i32;
    var phi_10820_: f32;
    var phi_10828_: f32;
    var phi_10824_: f32;
    var phi_10819_: f32;
    var phi_10815_: i32;
    var phi_11855_: f32;
    var phi_5680_: bool;
    var phi_5688_: bool;
    var local_49: f32;
    var phi_11859_: f32;
    var phi_11867_: f32;
    var phi_11866_: f32;
    var phi_11864_: f32;
    var phi_11856_: f32;
    var local_50: f32;
    var local_51: f32;
    var local_52: f32;
    var local_53: f32;
    var phi_10814_: f32;
    var phi_10833_: f32;
    var phi_10908_: f32;
    var phi_10907_: f32;
    var phi_10886_: vec3<f32>;
    var phi_10984_: f32;
    var phi_11352_: vec3<f32>;
    var phi_11351_: i32;
    var local_54: vec3<f32>;
    var phi_11353_: vec3<f32>;
    var phi_11368_: f32;
    var phi_11365_: vec3<f32>;
    var phi_11362_: f32;
    var phi_11361_: f32;
    var phi_11360_: i32;
    var phi_11915_: f32;
    var phi_11912_: vec3<f32>;
    var phi_11913_: f32;
    var phi_11910_: vec3<f32>;
    var phi_11901_: f32;
    var phi_11896_: f32;
    var local_55: f32;
    var local_56: f32;
    var local_57: f32;
    var local_58: f32;
    var local_59: f32;
    var local_60: f32;
    var local_61: vec3<f32>;
    var local_62: f32;
    var local_63: f32;
    var phi_11453_: f32;
    var phi_11434_: vec3<f32>;
    var phi_11425_: f32;
    var phi_11402_: bool;
    var phi_11473_: vec3<f32>;
    var phi_11474_: vec3<f32>;
    var phi_11502_: vec3<f32>;
    var phi_11503_: vec3<f32>;
    var phi_11499_: u32;
    var phi_6680_: bool;
    var phi_6687_: bool;
    var phi_6694_: bool;
    var phi_6701_: bool;
    var phi_11726_: vec2<f32>;
    var phi_11724_: f32;
    var phi_11723_: f32;
    var phi_11722_: i32;
    var local_64: f32;
    var local_65: f32;
    var phi_11714_: f32;
    var phi_11711_: i32;
    var phi_11720_: f32;
    var phi_11717_: i32;
    var local_66: f32;
    var phi_11721_: f32;
    var phi_11725_: f32;
    var phi_6773_: bool;
    var phi_11694_: i32;
    var phi_11693_: i32;
    var phi_11691_: f32;
    var phi_11710_: vec2<f32>;
    var phi_11708_: f32;
    var phi_11707_: f32;
    var phi_11706_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_11698_: f32;
    var phi_11695_: i32;
    var phi_11704_: f32;
    var phi_11701_: i32;
    var local_69: f32;
    var phi_11705_: f32;
    var phi_11709_: f32;
    var phi_11727_: f32;
    var phi_11806_: vec3<f32>;
    var phi_11501_: vec3<f32>;
    var phi_10899_: vec3<f32>;
    var phi_10898_: vec3<f32>;
    var phi_10903_: f32;
    var phi_10902_: f32;
    var phi_10998_: vec3<f32>;
    var phi_10916_: vec3<f32>;
    var phi_10915_: i32;
    var local_70: vec3<f32>;
    var phi_10918_: i32;
    var phi_10919_: i32;
    var phi_10925_: i32;
    var phi_10926_: i32;
    var phi_10961_: vec3<f32>;
    var phi_10949_: vec2<f32>;
    var phi_10933_: vec3<f32>;
    var phi_3788_: bool;
    var phi_10945_: f32;
    var phi_10944_: vec3<f32>;
    var phi_10943_: i32;
    var local_71: vec3<f32>;
    var local_72: f32;
    var phi_10946_: vec3<f32>;
    var phi_10970_: vec3<f32>;
    var phi_11018_: vec3<f32>;
    var phi_11013_: vec3<f32>;
    var phi_11011_: vec2<f32>;
    var phi_11009_: f32;
    var phi_11006_: vec3<f32>;
    var phi_11004_: vec3<f32>;
    var phi_11003_: f32;
    var phi_11002_: f32;
    var phi_11001_: i32;
    var phi_11023_: vec3<f32>;
    var phi_11881_: vec3<f32>;
    var phi_11887_: f32;
    var phi_11884_: vec3<f32>;
    var phi_11893_: vec3<f32>;
    var phi_11891_: vec3<f32>;
    var phi_11889_: vec2<f32>;
    var phi_11892_: vec3<f32>;
    var phi_11890_: vec3<f32>;
    var phi_11888_: vec2<f32>;
    var phi_11885_: f32;
    var phi_11882_: vec3<f32>;
    var phi_11878_: vec3<f32>;
    var phi_11873_: f32;
    var phi_11868_: f32;
    var local_73: f32;
    var local_74: f32;
    var local_75: f32;
    var local_76: vec3<f32>;
    var local_77: vec3<f32>;
    var local_78: vec3<f32>;
    var phi_11093_: vec3<f32>;
    var local_79: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: vec3<f32>;
    var local_83: f32;
    var local_84: f32;
    var local_85: vec2<f32>;
    var local_86: vec3<f32>;
    var phi_11014_: vec3<f32>;
    var local_87: vec2<f32>;
    var local_88: vec3<f32>;
    var phi_11019_: vec3<f32>;
    var local_89: f32;
    var local_90: f32;
    var local_91: vec2<f32>;
    var phi_11094_: f32;
    var phi_11084_: vec3<f32>;
    var phi_11075_: vec3<f32>;
    var phi_11066_: f32;
    var phi_11058_: vec3<f32>;
    var phi_11051_: vec3<f32>;
    var phi_11044_: vec2<f32>;
    var phi_11043_: bool;
    var phi_11104_: vec3<f32>;
    var phi_11105_: vec3<f32>;
    var local_92: bool;
    var phi_11129_: vec3<f32>;
    var local_93: i32;
    var phi_11130_: vec3<f32>;
    var phi_11309_: vec3<f32>;
    var phi_11308_: vec3<f32>;
    var phi_11159_: u32;
    var phi_9265_: bool;
    var phi_9272_: bool;
    var phi_9279_: bool;
    var phi_9286_: bool;
    var phi_11195_: vec2<f32>;
    var phi_11193_: f32;
    var phi_11192_: f32;
    var phi_11191_: i32;
    var local_94: f32;
    var local_95: f32;
    var phi_11183_: f32;
    var phi_11180_: i32;
    var phi_11189_: f32;
    var phi_11186_: i32;
    var local_96: f32;
    var phi_11190_: f32;
    var phi_11194_: f32;
    var phi_9358_: bool;
    var phi_11163_: i32;
    var phi_11162_: i32;
    var phi_11160_: f32;
    var phi_11179_: vec2<f32>;
    var phi_11177_: f32;
    var phi_11176_: f32;
    var phi_11175_: i32;
    var local_97: f32;
    var local_98: f32;
    var phi_11167_: f32;
    var phi_11164_: i32;
    var phi_11173_: f32;
    var phi_11170_: i32;
    var local_99: f32;
    var phi_11174_: f32;
    var phi_11178_: f32;
    var phi_11196_: f32;
    var phi_11306_: vec3<f32>;
    var phi_11504_: vec3<f32>;
    var phi_11500_: vec3<f32>;
    var phi_11565_: f32;
    var phi_11568_: f32;
    var phi_11569_: vec3<f32>;
    var phi_11690_: vec2<f32>;
    var local_100: f32;
    var local_101: f32;
    var local_102: f32;
    var local_103: f32;
    var local_104: f32;
    var local_105: f32;
    var local_106: vec3<f32>;
    var local_107: f32;
    var local_108: f32;
    var local_109: vec3<f32>;
    var local_110: vec3<f32>;
    var local_111: f32;
    var local_112: f32;
    var local_113: vec3<f32>;

    let _e236 = global_22;
    let _e239 = global.member[0i];
    let _e242 = global.member[1i];
    let _e245 = global.member[2i];
    let _e248 = i32((_e239.x + 0.5f));
    let _e256 = ((_e236 * _e239.z) + vec2(_e239.w));
    let _e257 = textureSampleLevel(global_1, global_2, _e256, 0f);
    local_22 = _e257;
    if (_e248 > 4i) {
        let _e259 = textureSampleLevel(global_3, global_2, _e256, 0f);
        phi_10646_ = _e259;
    } else {
        phi_10646_ = vec4<f32>(0f, 0f, 0f, 0f);
    }
    let _e261 = phi_10646_;
    local_23 = _e261;
    let _e264 = ((_e236 - vec2<f32>(0.5f, 0.5f)) * _e242.xy);
    let _e265 = dpdx(_e264);
    let _e266 = dpdy(_e264);
    phi_10658_ = 0f;
    phi_10655_ = vec3<f32>(0f, 0f, 0f);
    phi_10651_ = vec3<f32>(0f, 0f, 0f);
    phi_10647_ = 0i;
    loop {
        let _e268 = phi_10658_;
        let _e270 = phi_10655_;
        let _e272 = phi_10651_;
        let _e274 = phi_10647_;
        local_24 = _e268;
        local_25 = _e268;
        local_26 = _e272;
        local_27 = _e270;
        if (_e274 < 8i) {
            if (_e274 >= _e248) {
                break;
            }
            if (_e274 < 4i) {
                let _e279 = local_22[_e274];
                phi_10648_ = _e279;
            } else {
                let _e282 = local_23[(_e274 - 4i)];
                phi_10648_ = _e282;
            }
            let _e284 = phi_10648_;
            if (_e284 < 0.001953125f) {
                phi_11852_ = _e268;
                phi_11851_ = _e270;
                phi_11849_ = _e272;
                continue;
            }
            let _e298 = global.member[(3i + (_e274 / 4i))][(_e274 - (i32(floor((f32(_e274) / f32(4i)))) * 4i))];
            let _e300 = (_e265 * _e298);
            let _e301 = (_e266 * _e298);
            let _e314 = clamp((0.5f * log2(max(((max(dot(_e300, _e300), dot(_e301, _e301)) * _e245.w) * _e245.w), 0.00000001f))), 0f, max((log2(_e245.w) - 2f), 0f));
            let _e316 = f32(_e274);
            let _e327 = ((0.5f * exp2(ceil(_e314))) / _e245.w);
            let _e335 = ((vec2<f32>((_e316 - (floor((_e316 / _e245.y)) * _e245.y)), floor((_e316 / _e245.y))) + clamp(fract((_e264 * _e298)), vec2(_e327), vec2((1f - _e327)))) / _e245.yz);
            let _e336 = textureSampleLevel(global_4, global_2, _e335, _e314);
            phi_10652_ = vec3<f32>(0f, 0f, 1f);
            if (((i32((_e239.y + 0.5f)) >> bitcast<u32>(_e274)) & 1i) != 0i) {
                let _e344 = textureSampleLevel(global_5, global_2, _e335, _e314);
                let _e347 = ((_e344.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                let _e350 = (_e347.xy * _e242.z);
                let _e355 = vec3<f32>(_e350.x, _e347.y, _e347.z);
                phi_10652_ = vec3<f32>(_e355.x, _e350.y, _e355.z);
            }
            let _e362 = phi_10652_;
            phi_11852_ = (_e268 + _e284);
            phi_11851_ = (_e270 + (_e362 * _e284));
            phi_11849_ = (_e272 + (_e336.xyz * _e284));
            continue;
        } else {
            break;
        }
        continuing {
            let _e367 = phi_11852_;
            let _e369 = phi_11851_;
            let _e371 = phi_11849_;
            phi_10658_ = _e367;
            phi_10655_ = _e369;
            phi_10651_ = _e371;
            phi_10647_ = (_e274 + 1i);
        }
    }
    let _e374 = local_24;
    let _e375 = (_e374 > 0f);
    if _e375 {
        let _e377 = local_25;
        phi_10662_ = (1f / _e377);
    } else {
        phi_10662_ = 0f;
    }
    let _e380 = phi_10662_;
    let _e382 = local_26;
    if _e375 {
        let _e385 = local_27;
        phi_10668_ = (_e385 * _e380);
    } else {
        phi_10668_ = vec3<f32>(0f, 0f, 1f);
    }
    let _e388 = phi_10668_;
    let _e391 = global_24;
    let _e394 = (_e391.xyz * max((_e382 * _e380), vec3<f32>(0f, 0f, 0f)));
    let _e396 = global_24[3u];
    let _e399 = global_25.member[1u];
    if (_e399 > 0.5f) {
        let _e403 = global_25.member[2u];
        if (1f < _e403) {
            discard;
        }
    }
    let _e405 = global_23;
    let _e406 = normalize(_e405);
    let _e407 = global_26;
    let _e408 = _e407.xyz;
    let _e411 = (_e408 - (_e406 * dot(_e406, _e408)));
    let _e413 = (dot(_e411, _e411) > 0.000000000001f);
    phi_3263_ = _e413;
    if _e413 {
        phi_3263_ = (dot(_e388, _e388) > 0.000000000001f);
    }
    let _e417 = phi_3263_;
    phi_10674_ = _e406;
    if _e417 {
        let _e418 = normalize(_e411);
        let _e421 = global_26[3u];
        let _e425 = normalize(_e388);
        phi_10674_ = normalize((((_e418 * _e425.x) + ((cross(_e406, _e418) * select(1f, -1f, (_e421 < 0f))) * _e425.y)) + (_e406 * _e425.z)));
    }
    let _e436 = phi_10674_;
    let _e439 = global_27.member_5[3u];
    let _e440 = (_e439 > 0.5f);
    if _e440 {
        let _e443 = global_27.member_1[2u];
        phi_10671_ = clamp(_e443, 0f, 1f);
    } else {
        phi_10671_ = 0f;
    }
    let _e446 = phi_10671_;
    phi_3320_ = _e440;
    if _e440 {
        let _e447 = global_28;
        phi_3320_ = !(_e447);
    }
    let _e450 = phi_3320_;
    phi_10784_ = _e436;
    if (_e450 && (_e446 <= 0f)) {
        phi_10784_ = -(_e436);
    }
    let _e455 = phi_10784_;
    let _e457 = global_6.member_4;
    let _e459 = normalize(_e457.xyz);
    let _e461 = global_6.member_6;
    let _e462 = _e461.xyz;
    let _e463 = global_16;
    let _e464 = (_e462 - _e463);
    let _e465 = normalize(_e464);
    let _e467 = normalize((_e459 + _e465));
    let _e468 = global_28;
    let _e470 = (_e406 * select(-1f, 1f, _e468));
    let _e472 = global_29[0u];
    let _e473 = (_e472 > 0.5f);
    let _e476 = global_6.member_5[3u];
    phi_10907_ = 1f;
    phi_10886_ = _e394;
    if ((_e476 > 0.5f) && _e473) {
        switch bitcast<i32>(0u) {
            default: {
                let _e482 = global_6.member_21[0u];
                let _e483 = i32(_e482);
                let _e485 = global_6.member_20;
                let _e490 = global_6.member_20[3u];
                let _e491 = (dot(_e485.xyz, _e463) + _e490);
                phi_10675_ = 0i;
                local_47 = _e491;
                local_48 = _e491;
                local_49 = _e491;
                loop {
                    let _e493 = phi_10675_;
                    local_28 = _e493;
                    local_29 = _e493;
                    local_30 = _e493;
                    local_31 = _e493;
                    local_32 = _e493;
                    local_33 = _e493;
                    local_34 = _e493;
                    local_39 = _e493;
                    local_40 = _e493;
                    local_41 = _e493;
                    let _e495 = (_e493 < (_e483 - 1i));
                    phi_4501_ = _e495;
                    if _e495 {
                        let _e498 = global_6.member_16[_e493];
                        phi_4501_ = (_e491 > _e498);
                    }
                    let _e501 = phi_4501_;
                    if _e501 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_10675_ = (_e493 + 1i);
                    }
                }
                let _e505 = local_28;
                let _e507 = global_6.member_16[_e505];
                if (_e491 > _e507) {
                    phi_10753_ = vec3<f32>(1f, 1f, 1f);
                    phi_10752_ = 1f;
                    break;
                }
                let _e509 = dot(_e470, _e459);
                let _e513 = sqrt(max((1f - (_e509 * _e509)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e517 = global_6.member_25[2u];
                        let _e518 = (_e517 <= 0f);
                        local_35 = _e517;
                        local_42 = _e518;
                        local_43 = _e517;
                        if _e518 {
                            let _e521 = global_6.member_22[2u];
                            phi_10677_ = _e521;
                            break;
                        }
                        let _e524 = global_6.member_14[0i];
                        let _e527 = local_29;
                        let _e529 = global_6.member_14[_e527];
                        let _e549 = global_6.member_25[3u];
                        phi_10677_ = max((_e549 * (length(vec3<f32>(_e529[0].x, _e529[1].x, _e529[2].x)) / length(vec3<f32>(_e524[0].x, _e524[1].x, _e524[2].x)))), min(_e549, 1f));
                        break;
                    }
                }
                let _e554 = phi_10677_;
                let _e557 = local_30;
                let _e559 = global_6.member_18[_e557];
                let _e564 = (_e463 + (_e470 * (_e559 * (1f + (_e554 * _e513)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e568 = local_31;
                        let _e570 = global_6.member_14[_e568];
                        let _e575 = (_e570 * vec4<f32>(_e564.x, _e564.y, _e564.z, 1f));
                        let _e577 = (_e575.x < 0f);
                        phi_4691_ = _e577;
                        if !(_e577) {
                            phi_4691_ = (_e575.x > 1f);
                        }
                        let _e581 = phi_4691_;
                        phi_4698_ = _e581;
                        if !(_e581) {
                            phi_4698_ = (_e575.y < 0f);
                        }
                        let _e586 = phi_4698_;
                        phi_4705_ = _e586;
                        if !(_e586) {
                            phi_4705_ = (_e575.y > 1f);
                        }
                        let _e591 = phi_4705_;
                        if _e591 {
                            phi_10695_ = 1f;
                            break;
                        }
                        let _e593 = local_32;
                        let _e597 = local_33;
                        let _e603 = global_6.member_23;
                        let _e604 = _e603.xy;
                        let _e605 = (vec2<f32>(f32((_e593 & 1i)), f32((_e597 >> bitcast<u32>(1i)))) * _e604);
                        let _e610 = local_34;
                        let _e612 = global_6.member_19[_e610];
                        let _e613 = (min(_e575.z, 1f) - _e612);
                        let _e616 = (_e605 + (_e575.xy * _e604));
                        let _e618 = global_6.member_22;
                        let _e619 = _e618.xy;
                        let _e620 = (_e619 * 0.5f);
                        let _e621 = (_e605 + _e620);
                        let _e623 = ((_e605 + _e604) - _e620);
                        let _e628 = vec4<f32>(_e621.x, _e621.y, _e623.x, _e623.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e631 = local_35;
                                let _e632 = i32(_e631);
                                if (_e632 > 0i) {
                                    let _e635 = global_9;
                                    let _e639 = global_6.member_10[3u];
                                    let _e647 = (fract((52.982918f * fract(dot((_e635.xy + vec2((5.588238f * _e639))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_10694_ = vec2<f32>(cos(_e647), sin(_e647));
                                    phi_10692_ = 0f;
                                    phi_10691_ = 0f;
                                    phi_10690_ = 0i;
                                    loop {
                                        let _e654 = phi_10694_;
                                        let _e656 = phi_10692_;
                                        let _e658 = phi_10691_;
                                        let _e660 = phi_10690_;
                                        local_36 = _e658;
                                        local_37 = _e656;
                                        if (_e660 < _e632) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e664 = ((f32(_e660) + 0.5f) * (1f / f32(_e632)));
                                            let _e668 = (1f - (0.5f * _e664));
                                            let _e673 = clamp((_e616 + ((_e654 * sqrt(_e664)) * (_e619 * _e554))), _e628.xy, _e628.zw);
                                            let _e678 = textureSampleCompare(global_8, global_7, vec3<f32>(_e673.x, _e673.y, _e613).xy, _e613);
                                            phi_10694_ = vec2<f32>(((_e654.x * -0.7373688f) - (_e654.y * 0.6754903f)), ((_e654.x * 0.6754903f) + (_e654.y * -0.7373688f)));
                                            phi_10692_ = (_e656 + _e668);
                                            phi_10691_ = (_e658 + (_e668 * _e678));
                                            phi_10690_ = (_e660 + 1i);
                                        }
                                    }
                                    let _e693 = local_36;
                                    let _e695 = local_37;
                                    phi_10693_ = (_e693 / _e695);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e700 = global_6.member_22[2u];
                                        let _e701 = i32(_e700);
                                        if (_e701 <= 0i) {
                                            let _e705 = clamp(_e616, _e628.xy, _e628.zw);
                                            let _e710 = textureSampleCompare(global_8, global_7, vec3<f32>(_e705.x, _e705.y, _e613).xy, _e613);
                                            phi_10689_ = _e710;
                                            break;
                                        }
                                        let _e712 = ((_e616 / _e619) + vec2<f32>(0.5f, 0.5f));
                                        let _e713 = floor(_e712);
                                        let _e714 = (_e712 - _e713);
                                        let _e716 = (_e701 == 1i);
                                        if _e716 {
                                            let _e717 = (_e714 * 2f);
                                            local_18[0i] = (vec2<f32>(3f, 3f) - _e717);
                                            local_18[1i] = (vec2<f32>(1f, 1f) + _e717);
                                            let _e723 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(2f, 2f) - _e714) / _e723) - vec2<f32>(1f, 1f));
                                            let _e727 = local_18[1i];
                                            local_19[1i] = ((_e714 / _e727) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e731 = (_e714 * 3f);
                                            local_18[0i] = (vec2<f32>(4f, 4f) - _e731);
                                            local_18[1i] = vec2<f32>(7f, 7f);
                                            local_18[2i] = (vec2<f32>(1f, 1f) + _e731);
                                            let _e739 = local_18[0i];
                                            local_19[0i] = (((vec2<f32>(3f, 3f) - (_e714 * 2f)) / _e739) - vec2<f32>(2f, 2f));
                                            let _e744 = local_18[1i];
                                            local_19[1i] = ((vec2<f32>(3f, 3f) + _e714) / _e744);
                                            let _e747 = local_18[2i];
                                            local_19[2i] = ((_e714 / _e747) + vec2<f32>(2f, 2f));
                                        }
                                        let _e752 = select(3i, 2i, _e716);
                                        phi_10682_ = 0f;
                                        phi_10679_ = 0i;
                                        loop {
                                            let _e754 = phi_10682_;
                                            let _e756 = phi_10679_;
                                            local_38 = _e754;
                                            if (_e756 < _e752) {
                                                phi_10688_ = _e754;
                                                phi_10685_ = 0i;
                                                loop {
                                                    let _e759 = phi_10688_;
                                                    let _e761 = phi_10685_;
                                                    local_100 = _e759;
                                                    if (_e761 < _e752) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e765 = local_19[_e761][0u];
                                                        let _e768 = local_19[_e756][1u];
                                                        let _e774 = clamp((_e619 * ((_e713 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e765, _e768))), _e628.xy, _e628.zw);
                                                        let _e777 = local_18[_e761][0u];
                                                        let _e780 = local_18[_e756][1u];
                                                        let _e786 = textureSampleCompare(global_8, global_7, vec3<f32>(_e774.x, _e774.y, _e613).xy, _e613);
                                                        phi_10688_ = (_e759 + ((_e777 * _e780) * _e786));
                                                        phi_10685_ = (_e761 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e3972 = local_100;
                                                phi_10682_ = _e3972;
                                                phi_10679_ = (_e756 + 1i);
                                            }
                                        }
                                        let _e792 = local_38;
                                        phi_10689_ = (_e792 * select(0.0069444445f, 0.0625f, _e716));
                                        break;
                                    }
                                }
                                let _e795 = phi_10689_;
                                phi_10693_ = _e795;
                                break;
                            }
                        }
                        let _e797 = phi_10693_;
                        phi_10695_ = _e797;
                        break;
                    }
                }
                let _e799 = phi_10695_;
                local_20 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e801 = local_39;
                let _e803 = local_20[_e801];
                let _e806 = local_40;
                let _e808 = global_6.member_17[_e806];
                phi_10750_ = _e799;
                phi_10747_ = _e803;
                if (_e491 > _e808) {
                    let _e812 = ((_e491 - _e808) / (_e507 - _e808));
                    let _e814 = local_41;
                    let _e815 = (_e814 + 1i);
                    if (_e815 < _e483) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e819 = local_42;
                                if _e819 {
                                    let _e822 = global_6.member_22[2u];
                                    phi_10706_ = _e822;
                                    break;
                                }
                                let _e825 = global_6.member_14[0i];
                                let _e828 = global_6.member_14[_e815];
                                let _e848 = global_6.member_25[3u];
                                phi_10706_ = max((_e848 * (length(vec3<f32>(_e828[0].x, _e828[1].x, _e828[2].x)) / length(vec3<f32>(_e825[0].x, _e825[1].x, _e825[2].x)))), min(_e848, 1f));
                                break;
                            }
                        }
                        let _e853 = phi_10706_;
                        let _e856 = global_6.member_18[_e815];
                        let _e861 = (_e463 + (_e470 * (_e856 * (1f + (_e853 * _e513)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e865 = global_6.member_14[_e815];
                                let _e870 = (_e865 * vec4<f32>(_e861.x, _e861.y, _e861.z, 1f));
                                let _e872 = (_e870.x < 0f);
                                phi_5177_ = _e872;
                                if !(_e872) {
                                    phi_5177_ = (_e870.x > 1f);
                                }
                                let _e876 = phi_5177_;
                                phi_5184_ = _e876;
                                if !(_e876) {
                                    phi_5184_ = (_e870.y < 0f);
                                }
                                let _e881 = phi_5184_;
                                phi_5191_ = _e881;
                                if !(_e881) {
                                    phi_5191_ = (_e870.y > 1f);
                                }
                                let _e886 = phi_5191_;
                                if _e886 {
                                    phi_10725_ = 1f;
                                    break;
                                }
                                let _e894 = global_6.member_23;
                                let _e895 = _e894.xy;
                                let _e896 = (vec2<f32>(f32((_e815 & 1i)), f32((_e815 >> bitcast<u32>(1i)))) * _e895);
                                let _e901 = global_6.member_19[_e815];
                                let _e902 = (min(_e870.z, 1f) - _e901);
                                let _e905 = (_e896 + (_e870.xy * _e895));
                                let _e907 = global_6.member_22;
                                let _e908 = _e907.xy;
                                let _e909 = (_e908 * 0.5f);
                                let _e910 = (_e896 + _e909);
                                let _e912 = ((_e896 + _e895) - _e909);
                                let _e917 = vec4<f32>(_e910.x, _e910.y, _e912.x, _e912.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e920 = local_43;
                                        let _e921 = i32(_e920);
                                        if (_e921 > 0i) {
                                            let _e924 = global_9;
                                            let _e928 = global_6.member_10[3u];
                                            let _e936 = (fract((52.982918f * fract(dot((_e924.xy + vec2((5.588238f * _e928))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_10724_ = vec2<f32>(cos(_e936), sin(_e936));
                                            phi_10722_ = 0f;
                                            phi_10721_ = 0f;
                                            phi_10720_ = 0i;
                                            loop {
                                                let _e943 = phi_10724_;
                                                let _e945 = phi_10722_;
                                                let _e947 = phi_10721_;
                                                let _e949 = phi_10720_;
                                                local_44 = _e947;
                                                local_45 = _e945;
                                                if (_e949 < _e921) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e953 = ((f32(_e949) + 0.5f) * (1f / f32(_e921)));
                                                    let _e957 = (1f - (0.5f * _e953));
                                                    let _e962 = clamp((_e905 + ((_e943 * sqrt(_e953)) * (_e908 * _e853))), _e917.xy, _e917.zw);
                                                    let _e967 = textureSampleCompare(global_8, global_7, vec3<f32>(_e962.x, _e962.y, _e902).xy, _e902);
                                                    phi_10724_ = vec2<f32>(((_e943.x * -0.7373688f) - (_e943.y * 0.6754903f)), ((_e943.x * 0.6754903f) + (_e943.y * -0.7373688f)));
                                                    phi_10722_ = (_e945 + _e957);
                                                    phi_10721_ = (_e947 + (_e957 * _e967));
                                                    phi_10720_ = (_e949 + 1i);
                                                }
                                            }
                                            let _e982 = local_44;
                                            let _e984 = local_45;
                                            phi_10723_ = (_e982 / _e984);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e989 = global_6.member_22[2u];
                                                let _e990 = i32(_e989);
                                                if (_e990 <= 0i) {
                                                    let _e994 = clamp(_e905, _e917.xy, _e917.zw);
                                                    let _e999 = textureSampleCompare(global_8, global_7, vec3<f32>(_e994.x, _e994.y, _e902).xy, _e902);
                                                    phi_10719_ = _e999;
                                                    break;
                                                }
                                                let _e1001 = ((_e905 / _e908) + vec2<f32>(0.5f, 0.5f));
                                                let _e1002 = floor(_e1001);
                                                let _e1003 = (_e1001 - _e1002);
                                                let _e1005 = (_e990 == 1i);
                                                if _e1005 {
                                                    let _e1006 = (_e1003 * 2f);
                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e1006);
                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e1006);
                                                    let _e1012 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e1003) / _e1012) - vec2<f32>(1f, 1f));
                                                    let _e1016 = local_16[1i];
                                                    local_17[1i] = ((_e1003 / _e1016) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e1020 = (_e1003 * 3f);
                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e1020);
                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e1020);
                                                    let _e1028 = local_16[0i];
                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e1003 * 2f)) / _e1028) - vec2<f32>(2f, 2f));
                                                    let _e1033 = local_16[1i];
                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e1003) / _e1033);
                                                    let _e1036 = local_16[2i];
                                                    local_17[2i] = ((_e1003 / _e1036) + vec2<f32>(2f, 2f));
                                                }
                                                let _e1041 = select(3i, 2i, _e1005);
                                                phi_10712_ = 0f;
                                                phi_10709_ = 0i;
                                                loop {
                                                    let _e1043 = phi_10712_;
                                                    let _e1045 = phi_10709_;
                                                    local_46 = _e1043;
                                                    if (_e1045 < _e1041) {
                                                        phi_10718_ = _e1043;
                                                        phi_10715_ = 0i;
                                                        loop {
                                                            let _e1048 = phi_10718_;
                                                            let _e1050 = phi_10715_;
                                                            local_101 = _e1048;
                                                            if (_e1050 < _e1041) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e1054 = local_17[_e1050][0u];
                                                                let _e1057 = local_17[_e1045][1u];
                                                                let _e1063 = clamp((_e908 * ((_e1002 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1054, _e1057))), _e917.xy, _e917.zw);
                                                                let _e1066 = local_16[_e1050][0u];
                                                                let _e1069 = local_16[_e1045][1u];
                                                                let _e1075 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1063.x, _e1063.y, _e902).xy, _e902);
                                                                phi_10718_ = (_e1048 + ((_e1066 * _e1069) * _e1075));
                                                                phi_10715_ = (_e1050 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3997 = local_101;
                                                        phi_10712_ = _e3997;
                                                        phi_10709_ = (_e1045 + 1i);
                                                    }
                                                }
                                                let _e1081 = local_46;
                                                phi_10719_ = (_e1081 * select(0.0069444445f, 0.0625f, _e1005));
                                                break;
                                            }
                                        }
                                        let _e1084 = phi_10719_;
                                        phi_10723_ = _e1084;
                                        break;
                                    }
                                }
                                let _e1086 = phi_10723_;
                                phi_10725_ = _e1086;
                                break;
                            }
                        }
                        let _e1088 = phi_10725_;
                        local_21 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e1091 = local_21[_e815];
                        phi_10751_ = mix(_e799, _e1088, _e812);
                        phi_10748_ = mix(_e803, _e1091, vec3(_e812));
                    } else {
                        phi_10751_ = mix(_e799, 1f, _e812);
                        phi_10748_ = _e803;
                    }
                    let _e1096 = phi_10751_;
                    let _e1098 = phi_10748_;
                    phi_10750_ = _e1096;
                    phi_10747_ = _e1098;
                }
                let _e1100 = phi_10750_;
                let _e1102 = phi_10747_;
                let _e1105 = global_6.member_22[3u];
                phi_10753_ = select(vec3<f32>(1f, 1f, 1f), _e1102, vec3((_e1105 > 0.5f)));
                phi_10752_ = _e1100;
                break;
            }
        }
        let _e1110 = phi_10753_;
        let _e1112 = phi_10752_;
        phi_10908_ = _e1112;
        if (_e1112 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1116 = smoothstep(0f, 0.05f, dot(_e455, _e459));
                    let _e1119 = global_6.member_21[1u];
                    if ((_e1119 < 0.5f) || (_e1116 <= 0f)) {
                        phi_10833_ = 1f;
                        break;
                    }
                    let _e1125 = global_6.member_24[3u];
                    let _e1126 = i32(_e1125);
                    let _e1127 = global_9;
                    let _e1129 = vec2<i32>(_e1127.xy);
                    let _e1139 = i32(_e1119);
                    let _e1141 = local_47;
                    let _e1145 = local_48;
                    phi_10813_ = 0f;
                    phi_10812_ = 255f;
                    phi_10811_ = 0f;
                    phi_10810_ = -1i;
                    phi_10820_ = (0.1f * _e1145);
                    loop {
                        let _e1148 = phi_10813_;
                        let _e1150 = phi_10812_;
                        let _e1152 = phi_10811_;
                        let _e1154 = phi_10810_;
                        let _e1156 = phi_10820_;
                        local_50 = _e1152;
                        local_51 = _e1152;
                        local_52 = _e1148;
                        local_53 = _e1150;
                        if (_e1154 <= 1i) {
                            phi_10828_ = _e1152;
                            phi_10824_ = _e1148;
                            phi_10819_ = _e1156;
                            phi_10815_ = -1i;
                            phi_11855_ = _e1150;
                            loop {
                                let _e1159 = phi_10828_;
                                let _e1161 = phi_10824_;
                                let _e1163 = phi_10819_;
                                let _e1165 = phi_10815_;
                                let _e1167 = phi_11855_;
                                local_102 = _e1161;
                                local_103 = _e1167;
                                local_104 = _e1159;
                                local_105 = _e1163;
                                if (_e1165 <= 1i) {
                                    let _e1170 = ((_e1129 >> bitcast<vec2<u32>>(vec2(_e1126))) + vec2<i32>(_e1165, _e1154));
                                    let _e1172 = (_e1170.x < 0i);
                                    phi_5680_ = _e1172;
                                    if !(_e1172) {
                                        phi_5680_ = (_e1170.y < 0i);
                                    }
                                    let _e1177 = phi_5680_;
                                    phi_5688_ = _e1177;
                                    if !(_e1177) {
                                        phi_5688_ = (_e1170.x >= _e1139);
                                    }
                                    let _e1181 = phi_5688_;
                                    if _e1181 {
                                        phi_11867_ = _e1159;
                                        phi_11866_ = _e1161;
                                        phi_11864_ = _e1163;
                                        phi_11856_ = _e1167;
                                        continue;
                                    }
                                    let _e1186 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e1129) / vec2(f32((1i << bitcast<u32>(_e1126))))) - vec2<f32>(_e1170)))), vec2<f32>(0f, 0f));
                                    let _e1189 = (_e1186.x * _e1186.y);
                                    let _e1195 = global_10.member[((_e1170.y * _e1139) + _e1170.x)];
                                    let _e1199 = local_49;
                                    let _e1201 = abs((bitcast<f32>((_e1195 & 4294967040u)) - _e1199));
                                    let _e1202 = (_e1201 < _e1163);
                                    phi_11859_ = _e1167;
                                    if _e1202 {
                                        phi_11859_ = f32((_e1195 & 255u));
                                    }
                                    let _e1206 = phi_11859_;
                                    let _e1207 = select(_e1163, _e1201, _e1202);
                                    if ((_e1189 <= 0f) || (_e1201 > ((0.005f * _e1141) + 0.001f))) {
                                        phi_11867_ = _e1159;
                                        phi_11866_ = _e1161;
                                        phi_11864_ = _e1207;
                                        phi_11856_ = _e1206;
                                        continue;
                                    }
                                    phi_11867_ = (_e1159 + _e1189);
                                    phi_11866_ = (_e1161 + (_e1189 * f32((_e1195 & 255u))));
                                    phi_11864_ = _e1207;
                                    phi_11856_ = _e1206;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e1217 = phi_11867_;
                                    let _e1219 = phi_11866_;
                                    let _e1221 = phi_11864_;
                                    let _e1223 = phi_11856_;
                                    phi_10828_ = _e1217;
                                    phi_10824_ = _e1219;
                                    phi_10819_ = _e1221;
                                    phi_10815_ = (_e1165 + 1i);
                                    phi_11855_ = _e1223;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e4015 = local_102;
                            phi_10813_ = _e4015;
                            let _e4018 = local_103;
                            phi_10812_ = _e4018;
                            let _e4021 = local_104;
                            phi_10811_ = _e4021;
                            phi_10810_ = (_e1154 + 1i);
                            let _e4025 = local_105;
                            phi_10820_ = _e4025;
                        }
                    }
                    let _e1227 = local_50;
                    if (_e1227 > 0f) {
                        let _e1230 = local_51;
                        let _e1233 = local_52;
                        phi_10814_ = (_e1233 / (255f * _e1230));
                    } else {
                        let _e1236 = local_53;
                        phi_10814_ = (_e1236 * 0.003921569f);
                    }
                    let _e1239 = phi_10814_;
                    phi_10833_ = mix(1f, _e1239, _e1116);
                    break;
                }
            }
            let _e1242 = phi_10833_;
            phi_10908_ = (_e1112 * _e1242);
        }
        let _e1245 = phi_10908_;
        phi_10907_ = _e1245;
        phi_10886_ = (_e394 * _e1110);
    }
    let _e1248 = phi_10907_;
    let _e1250 = phi_10886_;
    let _e1252 = global_6.member_5;
    let _e1256 = global_6.member_4[3u];
    let _e1257 = (_e1252.xyz * _e1256);
    let _e1259 = global_26[3u];
    let _e1260 = abs(_e1259);
    phi_10984_ = 1f;
    if (_e1260 > 0f) {
        phi_10984_ = min(_e1260, 1f);
    }
    let _e1264 = phi_10984_;
    if !(_e440) {
        let _e1266 = dot(_e455, _e459);
        let _e1273 = global_27.member_1[3u];
        let _e1277 = global_27.member_1[2u];
        let _e1284 = global_6.member_29[0u];
        if (_e1284 > 0.5f) {
            let _e1287 = global_6.member_29;
            let _e1294 = ((_e1287.z * _e455.x) - (_e1287.w * _e455.z));
            let _e1298 = ((_e1287.w * _e455.x) + (_e1287.z * _e455.z));
            let _e1302 = (1.092548f * _e1294);
            local_15 = array<f32, 9>(0.282095f, (0.488603f * _e455.y), (0.488603f * _e1298), (0.488603f * _e1294), (_e1302 * _e455.y), ((1.092548f * _e455.y) * _e1298), (0.315392f * (((3f * _e1298) * _e1298) - 1f)), (_e1302 * _e1298), (0.546274f * ((_e1294 * _e1294) - (_e455.y * _e455.y))));
            phi_11352_ = vec3<f32>(0f, 0f, 0f);
            phi_11351_ = 0i;
            loop {
                let _e1317 = phi_11352_;
                let _e1319 = phi_11351_;
                local_54 = _e1317;
                if (_e1319 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e1323 = textureLoad(global_12, (vec2<i32>(496i, 256i) + vec2<i32>(_e1319, 0i)), 0i);
                    let _e1326 = local_15[_e1319];
                    phi_11352_ = (_e1317 + (_e1323.xyz * _e1326));
                    phi_11351_ = (_e1319 + 1i);
                }
            }
            let _e1331 = local_54;
            let _e1335 = global_6.member_29[1u];
            phi_11353_ = (max(_e1331, vec3<f32>(0f, 0f, 0f)) * _e1335);
        } else {
            let _e1338 = global_6.member_9;
            let _e1341 = global_6.member_8;
            let _e1350 = global_6.member_8[3u];
            phi_11353_ = (mix(_e1338.xyz, _e1341.xyz, vec3(((_e455.y * 0.5f) + 0.5f))) * _e1350);
        }
        let _e1353 = phi_11353_;
        let _e1359 = ((_e1250 * ((_e1353 * _e1264) + ((_e1257 * max(_e1266, 0f)) * _e1248))) + ((_e1257 * ((pow(max(dot(_e455, _e467), 0f), _e1273) * _e1277) * step(0f, _e1266))) * _e1248));
        switch bitcast<i32>(0u) {
            default: {
                let _e1363 = global_6.member_35[0u];
                if (_e1363 < 0.5f) {
                    phi_11453_ = 1f;
                    phi_11434_ = vec3<f32>(0f, 0f, 0f);
                    phi_11425_ = 1f;
                    phi_11402_ = false;
                    break;
                }
                let _e1365 = i32(_e1363);
                let _e1368 = global_6.member_35[1u];
                let _e1369 = i32(_e1368);
                let _e1370 = (_e1365 * _e1369);
                let _e1373 = global_6.member_35[3u];
                let _e1376 = global_9;
                let _e1382 = global_6.member_35[2u];
                let _e1386 = f32((1i << bitcast<u32>(i32(_e1382))));
                let _e1388 = (vec2<f32>(vec2<i32>(_e1376.xy)) / vec2(_e1386));
                let _e1390 = vec2<i32>(floor(_e1388));
                let _e1392 = (_e1388 - vec2<f32>(_e1390));
                let _e1393 = length(_e464);
                let _e1396 = fwidth(_e1393);
                phi_11368_ = 0f;
                phi_11365_ = vec3<f32>(0f, 0f, 0f);
                phi_11362_ = 0f;
                phi_11361_ = 0f;
                phi_11360_ = 0i;
                loop {
                    let _e1401 = phi_11368_;
                    let _e1403 = phi_11365_;
                    let _e1405 = phi_11362_;
                    let _e1407 = phi_11361_;
                    let _e1409 = phi_11360_;
                    local_55 = _e1407;
                    local_56 = _e1407;
                    local_57 = _e1405;
                    local_58 = _e1407;
                    local_59 = _e1407;
                    local_60 = _e1407;
                    local_61 = _e1403;
                    local_62 = _e1401;
                    local_63 = _e1407;
                    if (_e1409 < 4i) {
                        let _e1414 = vec2<i32>((_e1409 & 1i), (_e1409 >> bitcast<u32>(1i)));
                        let _e1419 = min((_e1390 + _e1414), vec2<i32>((_e1365 - 1i), (_e1369 - 1i)));
                        let _e1423 = ((_e1419.y * _e1365) + _e1419.x);
                        let _e1426 = global_11.member[_e1423];
                        if (abs((bitcast<f32>((_e1426 & 4294967040u)) - _e1393)) > (((0.01f * _e1393) + 0.01f) + ((1.5f * _e1396) * _e1386))) {
                            phi_11913_ = _e1401;
                            phi_11910_ = _e1403;
                            phi_11901_ = _e1405;
                            phi_11896_ = _e1407;
                            continue;
                        }
                        let _e1434 = mix((vec2<f32>(1f, 1f) - _e1392), _e1392, vec2<f32>(_e1414));
                        let _e1438 = max((_e1434.x * _e1434.y), 0.01f);
                        phi_11915_ = _e1401;
                        phi_11912_ = _e1403;
                        if ((i32((_e1373 + 0.5f)) & 2i) != 0i) {
                            let _e1450 = global_11.member[((2i * _e1370) + _e1423)];
                            let _e1475 = global_11.member[((3i * _e1370) + _e1423)];
                            phi_11915_ = (_e1401 + (_e1438 * bitcast<f32>(_e1475)));
                            phi_11912_ = (_e1403 + ((vec3<f32>(f32((_e1450 & 511u)), f32(((_e1450 >> bitcast<u32>(9i)) & 511u)), f32(((_e1450 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e1450 >> bitcast<u32>(27i))) - 24i)))) * _e1438));
                        }
                        let _e1480 = phi_11915_;
                        let _e1482 = phi_11912_;
                        phi_11913_ = _e1480;
                        phi_11910_ = _e1482;
                        phi_11901_ = (_e1405 + (_e1438 * f32((_e1426 & 255u))));
                        phi_11896_ = (_e1407 + _e1438);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e1484 = phi_11913_;
                        let _e1486 = phi_11910_;
                        let _e1488 = phi_11901_;
                        let _e1490 = phi_11896_;
                        phi_11368_ = _e1484;
                        phi_11365_ = _e1486;
                        phi_11362_ = _e1488;
                        phi_11361_ = _e1490;
                        phi_11360_ = (_e1409 + 1i);
                    }
                }
                let _e1493 = local_55;
                if (_e1493 < 0.0001f) {
                    phi_11453_ = 1f;
                    phi_11434_ = vec3<f32>(0f, 0f, 0f);
                    phi_11425_ = 1f;
                    phi_11402_ = false;
                    break;
                }
                let _e1496 = local_56;
                let _e1499 = local_57;
                let _e1502 = local_58;
                let _e1504 = local_59;
                let _e1506 = local_60;
                let _e1509 = local_61;
                let _e1512 = local_62;
                let _e1514 = local_63;
                phi_11453_ = (_e1499 / (255f * _e1496));
                phi_11434_ = (_e1509 / vec3<f32>(_e1502, _e1504, _e1506));
                phi_11425_ = (_e1512 / _e1514);
                phi_11402_ = true;
                break;
            }
        }
        let _e1517 = phi_11453_;
        let _e1519 = phi_11434_;
        let _e1521 = phi_11425_;
        let _e1523 = phi_11402_;
        phi_11502_ = _e1359;
        if _e1523 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e1527 = global_6.member_35[3u];
                    let _e1529 = i32((_e1527 + 0.5f));
                    if ((_e1529 & 1i) != 0i) {
                        phi_11473_ = max(vec3(_e1517), (((((((_e1250 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e1517) + ((_e1250 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e1517) + ((_e1250 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e1517));
                    } else {
                        phi_11473_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e1546 = phi_11473_;
                    let _e1547 = (_e1353 * _e1546);
                    if ((_e1529 & 2i) == 0i) {
                        phi_11474_ = _e1547;
                        break;
                    }
                    let _e1554 = global_6.member_36[1u];
                    phi_11474_ = mix(_e1547, (_e1519 + (_e1547 * _e1521)), vec3(_e1554));
                    break;
                }
            }
            let _e1558 = phi_11474_;
            phi_11502_ = (_e1359 + ((_e1250 * (_e1558 - _e1353)) * _e1264));
        }
        let _e1564 = phi_11502_;
        let _e1567 = global_6.member_13[3u];
        phi_11501_ = _e1564;
        if (_e1567 > 0.5f) {
            let _e1570 = global_6.member_11;
            let _e1575 = global_6.member_11[3u];
            let _e1577 = global_9;
            let _e1578 = _e1577.xy;
            let _e1580 = global_6.member_12;
            let _e1585 = global_6.member_13;
            let _e1588 = clamp(floor((_e1578 * _e1580.xy)), vec2<f32>(0f, 0f), (_e1585.xy - vec2<f32>(1f, 1f)));
            let _e1593 = global_6.member_12[2u];
            let _e1597 = global_6.member_12[3u];
            let _e1602 = global_6.member_13[2u];
            let _e1607 = global_6.member_13[1u];
            let _e1613 = global_6.member_13[0u];
            let _e1617 = u32(((((clamp(floor(((log2(max((dot(_e1570.xyz, _e463) + _e1575), 0.000001f)) * _e1593) + _e1597)), 0f, (_e1602 - 1f)) * _e1607) + _e1588.y) * _e1613) + _e1588.x));
            let _e1624 = global_19.member[(_e1617 >> bitcast<u32>(2i))][(_e1617 & 3u)];
            let _e1625 = (_e1624 & 65535u);
            phi_11503_ = _e1564;
            phi_11499_ = _e1625;
            loop {
                let _e1629 = phi_11503_;
                let _e1631 = phi_11499_;
                local_109 = _e1629;
                if (_e1631 < (_e1625 + (_e1624 >> bitcast<u32>(16i)))) {
                    let _e1634 = (_e1631 / 3u);
                    let _e1641 = global_20.member[(_e1634 >> bitcast<u32>(2i))][(_e1634 & 3u)];
                    let _e1647 = ((_e1641 >> bitcast<u32>(((_e1631 - (_e1634 * 3u)) * 10u))) & 1023u);
                    let _e1650 = global_15.member[_e1647];
                    let _e1652 = (_e1650.xyz - _e463);
                    let _e1653 = dot(_e1652, _e1652);
                    let _e1655 = (_e1653 * _e1650.w);
                    let _e1658 = clamp((1f - (_e1655 * _e1655)), 0f, 1f);
                    let _e1661 = (_e1652 * inverseSqrt(max(_e1653, 0.00000001f)));
                    let _e1664 = global_17.member[_e1647];
                    let _e1667 = global_18.member[_e1647];
                    let _e1675 = clamp(((dot(-(_e1661), _e1667.xyz) * _e1664.w) + _e1667.w), 0f, 1f);
                    let _e1682 = (_e1664.xyz * ((((_e1658 * _e1658) * _e1675) * _e1675) / max(_e1653, 0.0001f)));
                    phi_11806_ = _e1682;
                    if _e473 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1686 = global_6.member_21[2u];
                                let _e1687 = u32(_e1686);
                                if (_e1647 < _e1687) {
                                    let _e1691 = global_6.member_26[_e1647];
                                    let _e1694 = global_6.member_15[_e1647];
                                    let _e1703 = (_e1691.z * max((_e1694 * vec4<f32>(_e463.x, _e463.y, _e463.z, 1f)).w, 0f));
                                    let _e1706 = global_6.member_25[0u];
                                    let _e1712 = global_6.member_25[1u];
                                    let _e1715 = ((_e463 + (_e470 * (_e1703 * _e1706))) + (_e1661 * (_e1703 * _e1712)));
                                    let _e1720 = (_e1694 * vec4<f32>(_e1715.x, _e1715.y, _e1715.z, 1f));
                                    if (_e1720.w <= 0f) {
                                        phi_11727_ = 1f;
                                        break;
                                    }
                                    let _e1725 = (_e1720.xyz / vec3(_e1720.w));
                                    let _e1727 = (_e1725.x < 0f);
                                    phi_6680_ = _e1727;
                                    if !(_e1727) {
                                        phi_6680_ = (_e1725.x > 1f);
                                    }
                                    let _e1731 = phi_6680_;
                                    phi_6687_ = _e1731;
                                    if !(_e1731) {
                                        phi_6687_ = (_e1725.y < 0f);
                                    }
                                    let _e1736 = phi_6687_;
                                    phi_6694_ = _e1736;
                                    if !(_e1736) {
                                        phi_6694_ = (_e1725.y > 1f);
                                    }
                                    let _e1741 = phi_6694_;
                                    phi_6701_ = _e1741;
                                    if !(_e1741) {
                                        phi_6701_ = (_e1725.z > 1f);
                                    }
                                    let _e1746 = phi_6701_;
                                    if _e1746 {
                                        phi_11727_ = 1f;
                                        break;
                                    }
                                    let _e1749 = _e1691.xy;
                                    let _e1751 = global_6.member_23;
                                    let _e1752 = _e1751.zw;
                                    let _e1755 = global_6.member_25[3u];
                                    let _e1757 = (_e1749 + (_e1725.xy * _e1752));
                                    let _e1759 = global_6.member_22;
                                    let _e1760 = _e1759.xy;
                                    let _e1761 = (_e1760 * 0.5f);
                                    let _e1762 = (_e1749 + _e1761);
                                    let _e1764 = ((_e1749 + _e1752) - _e1761);
                                    let _e1769 = vec4<f32>(_e1762.x, _e1762.y, _e1764.x, _e1764.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e1773 = global_6.member_25[2u];
                                            let _e1774 = i32(_e1773);
                                            if (_e1774 > 0i) {
                                                let _e1779 = global_6.member_10[3u];
                                                let _e1787 = (fract((52.982918f * fract(dot((_e1578 + vec2((5.588238f * _e1779))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_11726_ = vec2<f32>(cos(_e1787), sin(_e1787));
                                                phi_11724_ = 0f;
                                                phi_11723_ = 0f;
                                                phi_11722_ = 0i;
                                                loop {
                                                    let _e1794 = phi_11726_;
                                                    let _e1796 = phi_11724_;
                                                    let _e1798 = phi_11723_;
                                                    let _e1800 = phi_11722_;
                                                    local_64 = _e1798;
                                                    local_65 = _e1796;
                                                    if (_e1800 < _e1774) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1804 = ((f32(_e1800) + 0.5f) * (1f / f32(_e1774)));
                                                        let _e1808 = (1f - (0.5f * _e1804));
                                                        let _e1813 = clamp((_e1757 + ((_e1794 * sqrt(_e1804)) * (_e1760 * _e1755))), _e1769.xy, _e1769.zw);
                                                        let _e1818 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1813.x, _e1813.y, _e1725.z).xy, _e1725.z);
                                                        phi_11726_ = vec2<f32>(((_e1794.x * -0.7373688f) - (_e1794.y * 0.6754903f)), ((_e1794.x * 0.6754903f) + (_e1794.y * -0.7373688f)));
                                                        phi_11724_ = (_e1796 + _e1808);
                                                        phi_11723_ = (_e1798 + (_e1808 * _e1818));
                                                        phi_11722_ = (_e1800 + 1i);
                                                    }
                                                }
                                                let _e1833 = local_64;
                                                let _e1835 = local_65;
                                                phi_11725_ = (_e1833 / _e1835);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e1840 = global_6.member_22[2u];
                                                    let _e1841 = i32(_e1840);
                                                    if (_e1841 <= 0i) {
                                                        let _e1845 = clamp(_e1757, _e1769.xy, _e1769.zw);
                                                        let _e1850 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1845.x, _e1845.y, _e1725.z).xy, _e1725.z);
                                                        phi_11721_ = _e1850;
                                                        break;
                                                    }
                                                    let _e1852 = ((_e1757 / _e1760) + vec2<f32>(0.5f, 0.5f));
                                                    let _e1853 = floor(_e1852);
                                                    let _e1854 = (_e1852 - _e1853);
                                                    let _e1856 = (_e1841 == 1i);
                                                    if _e1856 {
                                                        let _e1857 = (_e1854 * 2f);
                                                        local_11[0i] = (vec2<f32>(3f, 3f) - _e1857);
                                                        local_11[1i] = (vec2<f32>(1f, 1f) + _e1857);
                                                        let _e1863 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(2f, 2f) - _e1854) / _e1863) - vec2<f32>(1f, 1f));
                                                        let _e1867 = local_11[1i];
                                                        local_12[1i] = ((_e1854 / _e1867) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e1871 = (_e1854 * 3f);
                                                        local_11[0i] = (vec2<f32>(4f, 4f) - _e1871);
                                                        local_11[1i] = vec2<f32>(7f, 7f);
                                                        local_11[2i] = (vec2<f32>(1f, 1f) + _e1871);
                                                        let _e1879 = local_11[0i];
                                                        local_12[0i] = (((vec2<f32>(3f, 3f) - (_e1854 * 2f)) / _e1879) - vec2<f32>(2f, 2f));
                                                        let _e1884 = local_11[1i];
                                                        local_12[1i] = ((vec2<f32>(3f, 3f) + _e1854) / _e1884);
                                                        let _e1887 = local_11[2i];
                                                        local_12[2i] = ((_e1854 / _e1887) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e1892 = select(3i, 2i, _e1856);
                                                    phi_11714_ = 0f;
                                                    phi_11711_ = 0i;
                                                    loop {
                                                        let _e1894 = phi_11714_;
                                                        let _e1896 = phi_11711_;
                                                        local_66 = _e1894;
                                                        if (_e1896 < _e1892) {
                                                            phi_11720_ = _e1894;
                                                            phi_11717_ = 0i;
                                                            loop {
                                                                let _e1899 = phi_11720_;
                                                                let _e1901 = phi_11717_;
                                                                local_107 = _e1899;
                                                                if (_e1901 < _e1892) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e1905 = local_12[_e1901][0u];
                                                                    let _e1908 = local_12[_e1896][1u];
                                                                    let _e1914 = clamp((_e1760 * ((_e1853 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1905, _e1908))), _e1769.xy, _e1769.zw);
                                                                    let _e1917 = local_11[_e1901][0u];
                                                                    let _e1920 = local_11[_e1896][1u];
                                                                    let _e1926 = textureSampleCompare(global_8, global_7, vec3<f32>(_e1914.x, _e1914.y, _e1725.z).xy, _e1725.z);
                                                                    phi_11720_ = (_e1899 + ((_e1917 * _e1920) * _e1926));
                                                                    phi_11717_ = (_e1901 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4096 = local_107;
                                                            phi_11714_ = _e4096;
                                                            phi_11711_ = (_e1896 + 1i);
                                                        }
                                                    }
                                                    let _e1932 = local_66;
                                                    phi_11721_ = (_e1932 * select(0.0069444445f, 0.0625f, _e1856));
                                                    break;
                                                }
                                            }
                                            let _e1935 = phi_11721_;
                                            phi_11725_ = _e1935;
                                            break;
                                        }
                                    }
                                    let _e1937 = phi_11725_;
                                    phi_11727_ = _e1937;
                                    break;
                                }
                                let _e1938 = (_e1647 - _e1687);
                                let _e1941 = global_6.member_21[3u];
                                if (_e1938 >= u32(_e1941)) {
                                    phi_11727_ = 1f;
                                    break;
                                }
                                let _e1946 = global_6.member_27[_e1938];
                                let _e1949 = global_6.member_28[_e1938];
                                let _e1951 = _e1946.xyz;
                                let _e1954 = (_e1946.w * length((_e463 - _e1951)));
                                let _e1957 = global_6.member_25[0u];
                                let _e1963 = global_6.member_25[1u];
                                let _e1967 = (((_e463 + (_e470 * (_e1954 * _e1957))) + (_e1661 * (_e1954 * _e1963))) - _e1951);
                                let _e1968 = abs(_e1967);
                                let _e1971 = (_e1968.x >= _e1968.y);
                                phi_6773_ = _e1971;
                                if _e1971 {
                                    phi_6773_ = (_e1968.x >= _e1968.z);
                                }
                                let _e1975 = phi_6773_;
                                if _e1975 {
                                    phi_11693_ = select(1i, 0i, (_e1967.x > 0f));
                                    phi_11691_ = _e1968.x;
                                } else {
                                    let _e1980 = (_e1968.y >= _e1968.z);
                                    if _e1980 {
                                        phi_11694_ = select(3i, 2i, (_e1967.y > 0f));
                                    } else {
                                        phi_11694_ = select(5i, 4i, (_e1967.z > 0f));
                                    }
                                    let _e1988 = phi_11694_;
                                    phi_11693_ = _e1988;
                                    phi_11691_ = select(_e1968.z, _e1968.y, _e1980);
                                }
                                let _e1991 = phi_11693_;
                                let _e1993 = phi_11691_;
                                if (_e1993 <= 0f) {
                                    phi_11727_ = 1f;
                                    break;
                                }
                                local_13 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e1996 = local_13[_e1991];
                                local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e1999 = local_14[_e1991];
                                let _e2004 = global_6.member_24[2u];
                                let _e2007 = (vec2<f32>(dot(_e1967, _e1996), dot(_e1967, _e1999)) / vec2((_e1993 * _e2004)));
                                let _e2011 = (_e1949.z + (_e1949.w / _e1993));
                                if (_e2011 > 1f) {
                                    phi_11727_ = 1f;
                                    break;
                                }
                                let _e2026 = global_6.member_24;
                                let _e2027 = _e2026.xy;
                                let _e2029 = (_e1949.xy + (vec2<f32>(f32((_e1991 - (i32(floor((f32(_e1991) / f32(3i)))) * 3i))), f32((_e1991 / 3i))) * _e2027));
                                let _e2039 = global_6.member_25[3u];
                                let _e2041 = (_e2029 + (vec2<f32>((0.5f + (0.5f * _e2007.x)), (0.5f - (0.5f * _e2007.y))) * _e2027));
                                let _e2043 = global_6.member_22;
                                let _e2044 = _e2043.xy;
                                let _e2045 = (_e2044 * 0.5f);
                                let _e2046 = (_e2029 + _e2045);
                                let _e2048 = ((_e2029 + _e2027) - _e2045);
                                let _e2053 = vec4<f32>(_e2046.x, _e2046.y, _e2048.x, _e2048.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e2057 = global_6.member_25[2u];
                                        let _e2058 = i32(_e2057);
                                        if (_e2058 > 0i) {
                                            let _e2063 = global_6.member_10[3u];
                                            let _e2071 = (fract((52.982918f * fract(dot((_e1578 + vec2((5.588238f * _e2063))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11710_ = vec2<f32>(cos(_e2071), sin(_e2071));
                                            phi_11708_ = 0f;
                                            phi_11707_ = 0f;
                                            phi_11706_ = 0i;
                                            loop {
                                                let _e2078 = phi_11710_;
                                                let _e2080 = phi_11708_;
                                                let _e2082 = phi_11707_;
                                                let _e2084 = phi_11706_;
                                                local_67 = _e2082;
                                                local_68 = _e2080;
                                                if (_e2084 < _e2058) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e2088 = ((f32(_e2084) + 0.5f) * (1f / f32(_e2058)));
                                                    let _e2092 = (1f - (0.5f * _e2088));
                                                    let _e2097 = clamp((_e2041 + ((_e2078 * sqrt(_e2088)) * (_e2044 * _e2039))), _e2053.xy, _e2053.zw);
                                                    let _e2102 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2097.x, _e2097.y, _e2011).xy, _e2011);
                                                    phi_11710_ = vec2<f32>(((_e2078.x * -0.7373688f) - (_e2078.y * 0.6754903f)), ((_e2078.x * 0.6754903f) + (_e2078.y * -0.7373688f)));
                                                    phi_11708_ = (_e2080 + _e2092);
                                                    phi_11707_ = (_e2082 + (_e2092 * _e2102));
                                                    phi_11706_ = (_e2084 + 1i);
                                                }
                                            }
                                            let _e2117 = local_67;
                                            let _e2119 = local_68;
                                            phi_11709_ = (_e2117 / _e2119);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e2124 = global_6.member_22[2u];
                                                let _e2125 = i32(_e2124);
                                                if (_e2125 <= 0i) {
                                                    let _e2129 = clamp(_e2041, _e2053.xy, _e2053.zw);
                                                    let _e2134 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2129.x, _e2129.y, _e2011).xy, _e2011);
                                                    phi_11705_ = _e2134;
                                                    break;
                                                }
                                                let _e2136 = ((_e2041 / _e2044) + vec2<f32>(0.5f, 0.5f));
                                                let _e2137 = floor(_e2136);
                                                let _e2138 = (_e2136 - _e2137);
                                                let _e2140 = (_e2125 == 1i);
                                                if _e2140 {
                                                    let _e2141 = (_e2138 * 2f);
                                                    local_9[0i] = (vec2<f32>(3f, 3f) - _e2141);
                                                    local_9[1i] = (vec2<f32>(1f, 1f) + _e2141);
                                                    let _e2147 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(2f, 2f) - _e2138) / _e2147) - vec2<f32>(1f, 1f));
                                                    let _e2151 = local_9[1i];
                                                    local_10[1i] = ((_e2138 / _e2151) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2155 = (_e2138 * 3f);
                                                    local_9[0i] = (vec2<f32>(4f, 4f) - _e2155);
                                                    local_9[1i] = vec2<f32>(7f, 7f);
                                                    local_9[2i] = (vec2<f32>(1f, 1f) + _e2155);
                                                    let _e2163 = local_9[0i];
                                                    local_10[0i] = (((vec2<f32>(3f, 3f) - (_e2138 * 2f)) / _e2163) - vec2<f32>(2f, 2f));
                                                    let _e2168 = local_9[1i];
                                                    local_10[1i] = ((vec2<f32>(3f, 3f) + _e2138) / _e2168);
                                                    let _e2171 = local_9[2i];
                                                    local_10[2i] = ((_e2138 / _e2171) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2176 = select(3i, 2i, _e2140);
                                                phi_11698_ = 0f;
                                                phi_11695_ = 0i;
                                                loop {
                                                    let _e2178 = phi_11698_;
                                                    let _e2180 = phi_11695_;
                                                    local_69 = _e2178;
                                                    if (_e2180 < _e2176) {
                                                        phi_11704_ = _e2178;
                                                        phi_11701_ = 0i;
                                                        loop {
                                                            let _e2183 = phi_11704_;
                                                            let _e2185 = phi_11701_;
                                                            local_108 = _e2183;
                                                            if (_e2185 < _e2176) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2189 = local_10[_e2185][0u];
                                                                let _e2192 = local_10[_e2180][1u];
                                                                let _e2198 = clamp((_e2044 * ((_e2137 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2189, _e2192))), _e2053.xy, _e2053.zw);
                                                                let _e2201 = local_9[_e2185][0u];
                                                                let _e2204 = local_9[_e2180][1u];
                                                                let _e2210 = textureSampleCompare(global_8, global_7, vec3<f32>(_e2198.x, _e2198.y, _e2011).xy, _e2011);
                                                                phi_11704_ = (_e2183 + ((_e2201 * _e2204) * _e2210));
                                                                phi_11701_ = (_e2185 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4115 = local_108;
                                                        phi_11698_ = _e4115;
                                                        phi_11695_ = (_e2180 + 1i);
                                                    }
                                                }
                                                let _e2216 = local_69;
                                                phi_11705_ = (_e2216 * select(0.0069444445f, 0.0625f, _e2140));
                                                break;
                                            }
                                        }
                                        let _e2219 = phi_11705_;
                                        phi_11709_ = _e2219;
                                        break;
                                    }
                                }
                                let _e2221 = phi_11709_;
                                phi_11727_ = _e2221;
                                break;
                            }
                        }
                        let _e2223 = phi_11727_;
                        phi_11806_ = (_e1682 * _e2223);
                    }
                    let _e2226 = phi_11806_;
                    let _e2227 = dot(_e455, _e1661);
                    local_106 = (_e1629 + (((_e1250 * max(_e2227, 0f)) * _e2226) + (_e2226 * ((pow(max(dot(_e455, normalize((_e1661 + _e465))), 0f), _e1273) * _e1277) * step(0f, _e2227)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4082 = local_106;
                    phi_11503_ = _e4082;
                    phi_11499_ = (_e1631 + bitcast<u32>(1i));
                }
            }
            let _e4126 = local_109;
            phi_11501_ = _e4126;
        }
        let _e2245 = phi_11501_;
        phi_11500_ = _e2245;
    } else {
        let _e2246 = clamp(_e245.x, 0f, 1f);
        let _e2247 = clamp(_e242.w, 0.045f, 1f);
        let _e2248 = (_e2247 * _e2247);
        let _e2250 = (_e1250 * (1f - _e2246));
        let _e2252 = mix(vec3<f32>(0.04f, 0.04f, 0.04f), _e1250, vec3(_e2246));
        let _e2253 = (_e446 > 0f);
        phi_10898_ = _e455;
        if _e2253 {
            let _e2254 = dpdx(_e463);
            let _e2255 = dpdy(_e463);
            let _e2256 = cross(_e2254, _e2255);
            phi_10899_ = _e455;
            if (dot(_e2256, _e2256) > 0.00000000000000000001f) {
                phi_10899_ = normalize(((normalize(_e2256) * select(1f, -1f, (dot(_e2256, _e465) < 0f))) + (_e455 - _e406)));
            }
            let _e2268 = phi_10899_;
            phi_10898_ = _e2268;
        }
        let _e2270 = phi_10898_;
        let _e2272 = max(dot(_e2270, _e465), 0.0001f);
        let _e2275 = dot(_e2270, _e459);
        let _e2276 = clamp(_e2275, 0f, 1f);
        let _e2278 = clamp(dot(_e2270, _e467), 0f, 1f);
        let _e2280 = clamp(dot(_e465, _e467), 0f, 1f);
        phi_10903_ = _e2272;
        phi_10902_ = _e2280;
        if _e2253 {
            phi_10903_ = max(_e2272, 0.5f);
            phi_10902_ = max(_e2280, 0.5f);
        }
        let _e2284 = phi_10903_;
        let _e2286 = phi_10902_;
        let _e2289 = (vec3<f32>(1f, 1f, 1f) - _e2252);
        let _e2291 = (_e2252 + (_e2289 * pow((1f - _e2286), 5f)));
        let _e2292 = (_e2248 * _e2248);
        let _e2294 = (_e2292 - 1f);
        let _e2296 = (((_e2278 * _e2278) * _e2294) + 1f);
        let _e2301 = (1f - _e2292);
        let _e2304 = sqrt((((_e2284 * _e2284) * _e2301) + _e2292));
        let _e2323 = ((((((vec3<f32>(1f, 1f, 1f) - _e2291) * _e2250) * clamp(dot(_e455, _e459), 0f, 1f)) + (((_e2291 * ((_e2292 / ((3.1415927f * _e2296) * _e2296)) * (0.5f / max(((_e2276 * _e2304) + (_e2284 * sqrt((((_e2276 * _e2276) * _e2301) + _e2292)))), 0.00001f)))) * 3.1415927f) * _e2276)) * _e1257) * _e1248);
        phi_10998_ = _e2323;
        if _e2253 {
            phi_10998_ = (_e2323 + (((((_e2250 * _e1257) * _e1248) * _e446) * clamp(-(_e2275), 0f, 1f)) * (0.35f + (0.65f * pow(clamp(dot(-(_e465), _e459), 0f, 1f), 3f)))));
        }
        let _e2339 = phi_10998_;
        let _e2342 = global_6.member_29[0u];
        if (_e2342 > 0.5f) {
            let _e2348 = textureSample(global_13, global_14, (((vec2<f32>(_e2284, _e2247) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
            let _e2351 = global_6.member_29;
            let _e2358 = ((_e2351.z * _e455.x) - (_e2351.w * _e455.z));
            let _e2362 = ((_e2351.w * _e455.x) + (_e2351.z * _e455.z));
            let _e2366 = (1.092548f * _e2358);
            local_8 = array<f32, 9>(0.282095f, (0.488603f * _e455.y), (0.488603f * _e2362), (0.488603f * _e2358), (_e2366 * _e455.y), ((1.092548f * _e455.y) * _e2362), (0.315392f * (((3f * _e2362) * _e2362) - 1f)), (_e2366 * _e2362), (0.546274f * ((_e2358 * _e2358) - (_e455.y * _e455.y))));
            phi_10916_ = vec3<f32>(0f, 0f, 0f);
            phi_10915_ = 0i;
            loop {
                let _e2381 = phi_10916_;
                let _e2383 = phi_10915_;
                local_70 = _e2381;
                if (_e2383 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2387 = textureLoad(global_12, (vec2<i32>(496i, 256i) + vec2<i32>(_e2383, 0i)), 0i);
                    let _e2390 = local_8[_e2383];
                    phi_10916_ = (_e2381 + (_e2387.xyz * _e2390));
                    phi_10915_ = (_e2383 + 1i);
                }
            }
            let _e2395 = local_70;
            let _e2399 = global_6.member_29[1u];
            let _e2402 = reflect(-(_e465), _e2270);
            let _e2419 = vec2<f32>(((atan2(((_e2351.z * _e2402.x) - (_e2351.w * _e2402.z)), -(((_e2351.w * _e2402.x) + (_e2351.z * _e2402.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e2402.y, -1f, 1f)) * 0.31830987f));
            let _e2420 = (_e2247 * 5f);
            let _e2422 = min(i32(_e2420), 4i);
            local_6 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2424 = local_6[_e2422];
            let _e2428 = ((_e2419 * vec2<f32>(_e2424.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2429 = floor(_e2428);
            let _e2430 = (_e2428 - _e2429);
            let _e2432 = i32(_e2429.x);
            let _e2434 = i32(_e2429.y);
            phi_10918_ = _e2432;
            if (_e2432 < 0i) {
                phi_10918_ = (_e2432 + _e2424.z);
            }
            let _e2439 = phi_10918_;
            phi_10919_ = _e2439;
            if (_e2439 >= _e2424.z) {
                phi_10919_ = (_e2439 - _e2424.z);
            }
            let _e2444 = phi_10919_;
            let _e2445 = (_e2444 + 1i);
            let _e2447 = select(_e2445, 0i, (_e2445 == _e2424.z));
            let _e2451 = min((_e2434 + 1i), (_e2424.w - 1i));
            let _e2452 = max(_e2434, 0i);
            let _e2453 = _e2424.xy;
            let _e2456 = textureLoad(global_12, (_e2453 + vec2<i32>(_e2444, _e2452)), 0i);
            let _e2460 = textureLoad(global_12, (_e2453 + vec2<i32>(_e2447, _e2452)), 0i);
            let _e2464 = textureLoad(global_12, (_e2453 + vec2<i32>(_e2444, _e2451)), 0i);
            let _e2468 = textureLoad(global_12, (_e2453 + vec2<i32>(_e2447, _e2451)), 0i);
            let _e2471 = vec3(_e2430.x);
            local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
            let _e2479 = local_7[(_e2422 + 1i)];
            let _e2483 = ((_e2419 * vec2<f32>(_e2479.zw)) - vec2<f32>(0.5f, 0.5f));
            let _e2484 = floor(_e2483);
            let _e2485 = (_e2483 - _e2484);
            let _e2487 = i32(_e2484.x);
            let _e2489 = i32(_e2484.y);
            phi_10925_ = _e2487;
            if (_e2487 < 0i) {
                phi_10925_ = (_e2487 + _e2479.z);
            }
            let _e2494 = phi_10925_;
            phi_10926_ = _e2494;
            if (_e2494 >= _e2479.z) {
                phi_10926_ = (_e2494 - _e2479.z);
            }
            let _e2499 = phi_10926_;
            let _e2500 = (_e2499 + 1i);
            let _e2502 = select(_e2500, 0i, (_e2500 == _e2479.z));
            let _e2506 = min((_e2489 + 1i), (_e2479.w - 1i));
            let _e2507 = max(_e2489, 0i);
            let _e2508 = _e2479.xy;
            let _e2511 = textureLoad(global_12, (_e2508 + vec2<i32>(_e2499, _e2507)), 0i);
            let _e2515 = textureLoad(global_12, (_e2508 + vec2<i32>(_e2502, _e2507)), 0i);
            let _e2519 = textureLoad(global_12, (_e2508 + vec2<i32>(_e2499, _e2506)), 0i);
            let _e2523 = textureLoad(global_12, (_e2508 + vec2<i32>(_e2502, _e2506)), 0i);
            let _e2526 = vec3(_e2485.x);
            phi_10961_ = (max(_e2395, vec3<f32>(0f, 0f, 0f)) * _e2399);
            phi_10949_ = _e2348.xy;
            phi_10933_ = (mix(mix(mix(_e2456.xyz, _e2460.xyz, _e2471), mix(_e2464.xyz, _e2468.xyz, _e2471), vec3(_e2430.y)), mix(mix(_e2511.xyz, _e2515.xyz, _e2526), mix(_e2519.xyz, _e2523.xyz, _e2526), vec3(_e2485.y)), vec3((_e2420 - f32(_e2422)))) * _e2399);
        } else {
            let _e2538 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e2247) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
            let _e2551 = global_6.member_9;
            let _e2552 = _e2551.xyz;
            let _e2554 = global_6.member_8;
            let _e2555 = _e2554.xyz;
            let _e2563 = global_6.member_8[3u];
            let _e2564 = (mix(_e2552, _e2555, vec3(((_e455.y * 0.5f) + 0.5f))) * _e2563);
            phi_10961_ = _e2564;
            phi_10949_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e2538.x * _e2538.x), exp2((-9.28f * _e2284))) * _e2538.x) + _e2538.y)) + _e2538.zw);
            phi_10933_ = mix((mix(_e2552, _e2555, vec3(((reflect(-(_e465), _e2270).y * 0.5f) + 0.5f))) * _e2563), _e2564, vec3(_e2247));
        }
        let _e2576 = phi_10961_;
        let _e2578 = phi_10949_;
        let _e2580 = phi_10933_;
        let _e2583 = global_27.member_6[3u];
        let _e2584 = (_e2583 > 0.5f);
        phi_3788_ = _e2584;
        if _e2584 {
            let _e2587 = global_6.member_33[2u];
            phi_3788_ = (_e2587 > 0.5f);
        }
        let _e2590 = phi_3788_;
        phi_10970_ = _e2580;
        if _e2590 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2593 = global_6.member_31;
                    let _e2594 = _e2593.xyz;
                    let _e2597 = global_6.member_33[0u];
                    let _e2602 = global_6.member_31[3u];
                    let _e2611 = global_6.member_32[1u];
                    let _e2617 = global_6.member_32[0u];
                    let _e2620 = (((_e2617 * (1f - smoothstep((_e2597 * 0.5f), _e2597, abs((dot(_e2594, _e463) - _e2602))))) * smoothstep(0.5f, 0.9f, dot(_e470, _e2594))) * (1f - smoothstep((_e2611 * 0.5f), _e2611, _e2247)));
                    if (_e2620 <= 0f) {
                        phi_10946_ = _e2580;
                        break;
                    }
                    let _e2627 = global_6.member_32[3u];
                    let _e2629 = (_e463 + ((_e455 - (_e2594 * dot(_e455, _e2594))) * _e2627));
                    let _e2631 = global_6.member_30;
                    let _e2636 = (_e2631 * vec4<f32>(_e2629.x, _e2629.y, _e2629.z, 1f));
                    let _e2648 = global_6.member_32[2u];
                    phi_10945_ = 0f;
                    phi_10944_ = vec3<f32>(0f, 0f, 0f);
                    phi_10943_ = 0i;
                    loop {
                        let _e2651 = phi_10945_;
                        let _e2653 = phi_10944_;
                        let _e2655 = phi_10943_;
                        local_71 = _e2653;
                        local_72 = _e2651;
                        if (_e2655 < 12i) {
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e2657 = f32(_e2655);
                            let _e2662 = (_e2657 * 2.3999631f);
                            let _e2666 = global_6.member_33[1u];
                            let _e2671 = ((((vec2<f32>(_e2636.x, -(_e2636.y)) / vec2(_e2636.w)) * 0.5f) + vec2<f32>(0.5f, 0.5f)) + (vec2<f32>((cos(_e2662) * _e2666), sin(_e2662)) * (sqrt(((_e2657 + 0.5f) * 0.083333336f)) * (_e2648 * _e2247))));
                            let _e2673 = min(_e2671, (vec2<f32>(1f, 1f) - _e2671));
                            let _e2677 = smoothstep(0f, 0.04f, min(_e2673.x, _e2673.y));
                            let _e2679 = textureSampleLevel(global_21, global_2, clamp(_e2671, vec2<f32>(0f, 0f), vec2<f32>(1f, 1f)), 0f);
                            let _e2680 = _e2679.xyz;
                            phi_10945_ = (_e2651 + (_e2679.w * _e2677));
                            phi_10944_ = (_e2653 + ((_e2680 / (vec3<f32>(1f, 1f, 1f) - min(_e2680, vec3<f32>(0.995f, 0.995f, 0.995f)))) * _e2677));
                            phi_10943_ = (_e2655 + 1i);
                        }
                    }
                    let _e2691 = local_71;
                    let _e2694 = local_72;
                    phi_10946_ = mix(_e2580, ((_e2691 * vec3<f32>(0.083333336f, 0.083333336f, 0.083333336f)) + (_e2580 * (1f - (_e2694 * 0.083333336f)))), vec3(_e2620));
                    break;
                }
            }
            let _e2702 = phi_10946_;
            phi_10970_ = _e2702;
        }
        let _e2704 = phi_10970_;
        let _e2709 = ((_e2252 * _e2578.x) + vec3(_e2578.y));
        let _e2711 = ((vec3<f32>(1f, 1f, 1f) - _e2709) * _e2250);
        let _e2716 = (_e2339 + (((_e2711 * _e2576) + (_e2709 * _e2704)) * _e1264));
        switch bitcast<i32>(0u) {
            default: {
                let _e2720 = global_6.member_35[0u];
                if (_e2720 < 0.5f) {
                    phi_11094_ = 1f;
                    phi_11084_ = vec3<f32>(0f, 1f, 0f);
                    phi_11075_ = vec3<f32>(0f, 0f, 0f);
                    phi_11066_ = 1f;
                    phi_11058_ = vec3<f32>(0f, 0f, 0f);
                    phi_11051_ = vec3<f32>(0f, 0f, 0f);
                    phi_11044_ = vec2<f32>(0f, 0f);
                    phi_11043_ = false;
                    break;
                }
                let _e2722 = i32(_e2720);
                let _e2725 = global_6.member_35[1u];
                let _e2726 = i32(_e2725);
                let _e2727 = (_e2722 * _e2726);
                let _e2730 = global_6.member_35[3u];
                let _e2732 = i32((_e2730 + 0.5f));
                let _e2733 = global_9;
                let _e2739 = global_6.member_35[2u];
                let _e2743 = f32((1i << bitcast<u32>(i32(_e2739))));
                let _e2745 = (vec2<f32>(vec2<i32>(_e2733.xy)) / vec2(_e2743));
                let _e2747 = vec2<i32>(floor(_e2745));
                let _e2749 = (_e2745 - vec2<f32>(_e2747));
                let _e2750 = length(_e464);
                let _e2753 = fwidth(_e2750);
                phi_11018_ = vec3<f32>(0f, 0f, 0f);
                phi_11013_ = vec3<f32>(0f, 0f, 0f);
                phi_11011_ = vec2<f32>(0f, 0f);
                phi_11009_ = 0f;
                phi_11006_ = vec3<f32>(0f, 0f, 0f);
                phi_11004_ = vec3<f32>(0f, 0f, 0f);
                phi_11003_ = 0f;
                phi_11002_ = 0f;
                phi_11001_ = 0i;
                loop {
                    let _e2758 = phi_11018_;
                    let _e2760 = phi_11013_;
                    let _e2762 = phi_11011_;
                    let _e2764 = phi_11009_;
                    let _e2766 = phi_11006_;
                    let _e2768 = phi_11004_;
                    let _e2770 = phi_11003_;
                    let _e2772 = phi_11002_;
                    let _e2774 = phi_11001_;
                    local_73 = _e2772;
                    local_74 = _e2772;
                    local_75 = _e2770;
                    local_76 = _e2768;
                    local_77 = _e2768;
                    local_78 = _e2768;
                    local_79 = _e2772;
                    local_80 = _e2772;
                    local_81 = _e2772;
                    local_82 = _e2766;
                    local_83 = _e2764;
                    local_84 = _e2772;
                    local_85 = _e2762;
                    local_86 = _e2760;
                    local_87 = _e2762;
                    local_88 = _e2758;
                    local_89 = _e2772;
                    local_90 = _e2772;
                    local_91 = _e2762;
                    if (_e2774 < 4i) {
                        let _e2779 = vec2<i32>((_e2774 & 1i), (_e2774 >> bitcast<u32>(1i)));
                        let _e2784 = min((_e2747 + _e2779), vec2<i32>((_e2722 - 1i), (_e2726 - 1i)));
                        let _e2788 = ((_e2784.y * _e2722) + _e2784.x);
                        let _e2791 = global_11.member[_e2788];
                        if (abs((bitcast<f32>((_e2791 & 4294967040u)) - _e2750)) > (((0.01f * _e2750) + 0.01f) + ((1.5f * _e2753) * _e2743))) {
                            phi_11892_ = _e2758;
                            phi_11890_ = _e2760;
                            phi_11888_ = _e2762;
                            phi_11885_ = _e2764;
                            phi_11882_ = _e2766;
                            phi_11878_ = _e2768;
                            phi_11873_ = _e2770;
                            phi_11868_ = _e2772;
                            continue;
                        }
                        let _e2799 = mix((vec2<f32>(1f, 1f) - _e2749), _e2749, vec2<f32>(_e2779));
                        let _e2803 = max((_e2799.x * _e2799.y), 0.01f);
                        phi_11881_ = _e2768;
                        if ((_e2732 & 1i) != 0i) {
                            let _e2814 = global_11.member[(_e2727 + _e2788)];
                            let _e2815 = unpack2x16snorm(_e2814);
                            let _e2821 = ((1f - abs(_e2815.x)) - abs(_e2815.y));
                            let _e2822 = vec3<f32>(_e2815.x, _e2815.y, _e2821);
                            phi_11023_ = _e2822;
                            if (_e2821 < 0f) {
                                let _e2832 = ((vec2<f32>(1f, 1f) - abs(_e2822.yx)) * vec2<f32>(select(-1f, 1f, (_e2815.x >= 0f)), select(-1f, 1f, (_e2815.y >= 0f))));
                                let _e2837 = vec3<f32>(_e2832.x, _e2822.y, _e2822.z);
                                phi_11023_ = vec3<f32>(_e2837.x, _e2832.y, _e2837.z);
                            }
                            let _e2844 = phi_11023_;
                            phi_11881_ = (_e2768 + (normalize(_e2844) * _e2803));
                        }
                        let _e2849 = phi_11881_;
                        phi_11887_ = _e2764;
                        phi_11884_ = _e2766;
                        if ((_e2732 & 2i) != 0i) {
                            let _e2856 = global_11.member[((2i * _e2727) + _e2788)];
                            let _e2881 = global_11.member[((3i * _e2727) + _e2788)];
                            phi_11887_ = (_e2764 + (_e2803 * bitcast<f32>(_e2881)));
                            phi_11884_ = (_e2766 + ((vec3<f32>(f32((_e2856 & 511u)), f32(((_e2856 >> bitcast<u32>(9i)) & 511u)), f32(((_e2856 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2856 >> bitcast<u32>(27i))) - 24i)))) * _e2803));
                        }
                        let _e2886 = phi_11887_;
                        let _e2888 = phi_11884_;
                        phi_11893_ = _e2758;
                        phi_11891_ = _e2760;
                        phi_11889_ = _e2762;
                        if ((_e2732 & 4i) != 0i) {
                            let _e2895 = global_11.member[((5i * _e2727) + _e2788)];
                            let _e2896 = unpack2x16float(_e2895);
                            let _e2903 = global_11.member[((4i * _e2727) + _e2788)];
                            let _e2930 = global_11.member[((6i * _e2727) + _e2788)];
                            phi_11893_ = (_e2758 + ((vec3<f32>(f32((_e2930 & 511u)), f32(((_e2930 >> bitcast<u32>(9i)) & 511u)), f32(((_e2930 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2930 >> bitcast<u32>(27i))) - 24i)))) * (_e2803 * _e2896.y)));
                            phi_11891_ = (_e2760 + ((vec3<f32>(f32((_e2903 & 511u)), f32(((_e2903 >> bitcast<u32>(9i)) & 511u)), f32(((_e2903 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e2903 >> bitcast<u32>(27i))) - 24i)))) * (_e2803 * _e2896.x)));
                            phi_11889_ = (_e2762 + (_e2896 * _e2803));
                        }
                        let _e2954 = phi_11893_;
                        let _e2956 = phi_11891_;
                        let _e2958 = phi_11889_;
                        phi_11892_ = _e2954;
                        phi_11890_ = _e2956;
                        phi_11888_ = _e2958;
                        phi_11885_ = _e2886;
                        phi_11882_ = _e2888;
                        phi_11878_ = _e2849;
                        phi_11873_ = (_e2770 + (_e2803 * f32((_e2791 & 255u))));
                        phi_11868_ = (_e2772 + _e2803);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e2960 = phi_11892_;
                        let _e2962 = phi_11890_;
                        let _e2964 = phi_11888_;
                        let _e2966 = phi_11885_;
                        let _e2968 = phi_11882_;
                        let _e2970 = phi_11878_;
                        let _e2972 = phi_11873_;
                        let _e2974 = phi_11868_;
                        phi_11018_ = _e2960;
                        phi_11013_ = _e2962;
                        phi_11011_ = _e2964;
                        phi_11009_ = _e2966;
                        phi_11006_ = _e2968;
                        phi_11004_ = _e2970;
                        phi_11003_ = _e2972;
                        phi_11002_ = _e2974;
                        phi_11001_ = (_e2774 + 1i);
                    }
                }
                let _e2977 = local_73;
                if (_e2977 < 0.0001f) {
                    phi_11094_ = 1f;
                    phi_11084_ = vec3<f32>(0f, 1f, 0f);
                    phi_11075_ = vec3<f32>(0f, 0f, 0f);
                    phi_11066_ = 1f;
                    phi_11058_ = vec3<f32>(0f, 0f, 0f);
                    phi_11051_ = vec3<f32>(0f, 0f, 0f);
                    phi_11044_ = vec2<f32>(0f, 0f);
                    phi_11043_ = false;
                    break;
                }
                let _e2980 = local_74;
                let _e2983 = local_75;
                let _e2986 = local_76;
                let _e2988 = local_77;
                phi_11093_ = vec3<f32>(0f, 1f, 0f);
                if (dot(_e2986, _e2988) > 0.00000001f) {
                    let _e2992 = local_78;
                    phi_11093_ = normalize(_e2992);
                }
                let _e2995 = phi_11093_;
                let _e2997 = local_79;
                let _e2999 = local_80;
                let _e3001 = local_81;
                let _e3004 = local_82;
                let _e3007 = local_83;
                let _e3009 = local_84;
                let _e3012 = local_85;
                if (_e3012.x > 0.00001f) {
                    let _e3017 = local_86;
                    phi_11014_ = (_e3017 / vec3(_e3012.x));
                } else {
                    phi_11014_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3020 = phi_11014_;
                let _e3022 = local_87;
                if (_e3022.y > 0.00001f) {
                    let _e3027 = local_88;
                    phi_11019_ = (_e3027 / vec3(_e3022.y));
                } else {
                    phi_11019_ = vec3<f32>(0f, 0f, 0f);
                }
                let _e3030 = phi_11019_;
                let _e3032 = local_89;
                let _e3034 = local_90;
                let _e3037 = local_91;
                phi_11094_ = (_e2983 / (255f * _e2980));
                phi_11084_ = _e2995;
                phi_11075_ = (_e3004 / vec3<f32>(_e2997, _e2999, _e3001));
                phi_11066_ = (_e3007 / _e3009);
                phi_11058_ = _e3020;
                phi_11051_ = _e3030;
                phi_11044_ = (_e3037 / vec2<f32>(_e3032, _e3034));
                phi_11043_ = true;
                break;
            }
        }
        let _e3040 = phi_11094_;
        let _e3042 = phi_11084_;
        let _e3044 = phi_11075_;
        let _e3046 = phi_11066_;
        let _e3048 = phi_11058_;
        let _e3050 = phi_11051_;
        let _e3052 = phi_11044_;
        let _e3054 = phi_11043_;
        phi_11309_ = _e2716;
        if _e3054 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3058 = global_6.member_35[3u];
                    let _e3060 = i32((_e3058 + 0.5f));
                    let _e3062 = ((_e3060 & 1i) != 0i);
                    local_92 = _e3062;
                    local_93 = _e3060;
                    if _e3062 {
                        phi_11104_ = max(vec3(_e3040), (((((((_e2250 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3040) + ((_e2250 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3040) + ((_e2250 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3040));
                    } else {
                        phi_11104_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e3077 = phi_11104_;
                    let _e3078 = (_e2576 * _e3077);
                    if ((_e3060 & 2i) == 0i) {
                        phi_11105_ = _e3078;
                        break;
                    }
                    let _e3085 = global_6.member_36[1u];
                    phi_11105_ = mix(_e3078, (_e3044 + (_e3078 * _e3046)), vec3(_e3085));
                    break;
                }
            }
            let _e3089 = phi_11105_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e3094 = local_92;
                    phi_11129_ = _e2704;
                    if _e3094 {
                        let _e3097 = sqrt(clamp((1f - _e3040), 0f, 1f));
                        phi_11129_ = (_e2704 * smoothstep(((_e3097 - 0.2f) - _e2247), _e3097, dot(_e3042, reflect(-(_e465), _e2270))));
                    }
                    let _e3104 = phi_11129_;
                    let _e3106 = local_93;
                    if ((_e3106 & 4i) == 0i) {
                        phi_11130_ = _e3104;
                        break;
                    }
                    let _e3111 = global_6.member_36[3u];
                    let _e3112 = max(_e3111, 0.01f);
                    let _e3115 = clamp((_e2247 / (0.5f * _e3112)), 0f, 1f);
                    let _e3127 = global_6.member_36[2u];
                    phi_11130_ = mix(_e3104, mix(_e3048, _e3050, vec3(_e3115)), vec3(clamp(((mix(_e3052.x, _e3052.y, _e3115) * (1f - smoothstep((0.6f * _e3112), _e3112, _e2247))) * _e3127), 0f, 1f)));
                    break;
                }
            }
            let _e3133 = phi_11130_;
            phi_11309_ = (_e2716 + (((_e2711 * (_e3089 - _e2576)) + (_e2709 * (_e3133 - _e2704))) * _e1264));
        }
        let _e3142 = phi_11309_;
        let _e3145 = global_6.member_13[3u];
        phi_11504_ = _e3142;
        if (_e3145 > 0.5f) {
            let _e3148 = global_6.member_11;
            let _e3153 = global_6.member_11[3u];
            let _e3155 = global_9;
            let _e3156 = _e3155.xy;
            let _e3158 = global_6.member_12;
            let _e3163 = global_6.member_13;
            let _e3166 = clamp(floor((_e3156 * _e3158.xy)), vec2<f32>(0f, 0f), (_e3163.xy - vec2<f32>(1f, 1f)));
            let _e3171 = global_6.member_12[2u];
            let _e3175 = global_6.member_12[3u];
            let _e3180 = global_6.member_13[2u];
            let _e3185 = global_6.member_13[1u];
            let _e3191 = global_6.member_13[0u];
            let _e3195 = u32(((((clamp(floor(((log2(max((dot(_e3148.xyz, _e463) + _e3153), 0.000001f)) * _e3171) + _e3175)), 0f, (_e3180 - 1f)) * _e3185) + _e3166.y) * _e3191) + _e3166.x));
            let _e3202 = global_19.member[(_e3195 >> bitcast<u32>(2i))][(_e3195 & 3u)];
            let _e3203 = (_e3202 & 65535u);
            phi_11308_ = _e3142;
            phi_11159_ = _e3203;
            loop {
                let _e3207 = phi_11308_;
                let _e3209 = phi_11159_;
                local_113 = _e3207;
                if (_e3209 < (_e3203 + (_e3202 >> bitcast<u32>(16i)))) {
                    let _e3212 = (_e3209 / 3u);
                    let _e3219 = global_20.member[(_e3212 >> bitcast<u32>(2i))][(_e3212 & 3u)];
                    let _e3225 = ((_e3219 >> bitcast<u32>(((_e3209 - (_e3212 * 3u)) * 10u))) & 1023u);
                    let _e3228 = global_15.member[_e3225];
                    let _e3230 = (_e3228.xyz - _e463);
                    let _e3231 = dot(_e3230, _e3230);
                    let _e3233 = (_e3231 * _e3228.w);
                    let _e3236 = clamp((1f - (_e3233 * _e3233)), 0f, 1f);
                    let _e3239 = (_e3230 * inverseSqrt(max(_e3231, 0.00000001f)));
                    let _e3242 = global_17.member[_e3225];
                    let _e3245 = global_18.member[_e3225];
                    let _e3253 = clamp(((dot(-(_e3239), _e3245.xyz) * _e3242.w) + _e3245.w), 0f, 1f);
                    let _e3260 = (_e3242.xyz * ((((_e3236 * _e3236) * _e3253) * _e3253) / max(_e3231, 0.0001f)));
                    phi_11306_ = _e3260;
                    if _e473 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e3264 = global_6.member_21[2u];
                                let _e3265 = u32(_e3264);
                                if (_e3225 < _e3265) {
                                    let _e3269 = global_6.member_26[_e3225];
                                    let _e3272 = global_6.member_15[_e3225];
                                    let _e3281 = (_e3269.z * max((_e3272 * vec4<f32>(_e463.x, _e463.y, _e463.z, 1f)).w, 0f));
                                    let _e3284 = global_6.member_25[0u];
                                    let _e3290 = global_6.member_25[1u];
                                    let _e3293 = ((_e463 + (_e470 * (_e3281 * _e3284))) + (_e3239 * (_e3281 * _e3290)));
                                    let _e3298 = (_e3272 * vec4<f32>(_e3293.x, _e3293.y, _e3293.z, 1f));
                                    if (_e3298.w <= 0f) {
                                        phi_11196_ = 1f;
                                        break;
                                    }
                                    let _e3303 = (_e3298.xyz / vec3(_e3298.w));
                                    let _e3305 = (_e3303.x < 0f);
                                    phi_9265_ = _e3305;
                                    if !(_e3305) {
                                        phi_9265_ = (_e3303.x > 1f);
                                    }
                                    let _e3309 = phi_9265_;
                                    phi_9272_ = _e3309;
                                    if !(_e3309) {
                                        phi_9272_ = (_e3303.y < 0f);
                                    }
                                    let _e3314 = phi_9272_;
                                    phi_9279_ = _e3314;
                                    if !(_e3314) {
                                        phi_9279_ = (_e3303.y > 1f);
                                    }
                                    let _e3319 = phi_9279_;
                                    phi_9286_ = _e3319;
                                    if !(_e3319) {
                                        phi_9286_ = (_e3303.z > 1f);
                                    }
                                    let _e3324 = phi_9286_;
                                    if _e3324 {
                                        phi_11196_ = 1f;
                                        break;
                                    }
                                    let _e3327 = _e3269.xy;
                                    let _e3329 = global_6.member_23;
                                    let _e3330 = _e3329.zw;
                                    let _e3333 = global_6.member_25[3u];
                                    let _e3335 = (_e3327 + (_e3303.xy * _e3330));
                                    let _e3337 = global_6.member_22;
                                    let _e3338 = _e3337.xy;
                                    let _e3339 = (_e3338 * 0.5f);
                                    let _e3340 = (_e3327 + _e3339);
                                    let _e3342 = ((_e3327 + _e3330) - _e3339);
                                    let _e3347 = vec4<f32>(_e3340.x, _e3340.y, _e3342.x, _e3342.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e3351 = global_6.member_25[2u];
                                            let _e3352 = i32(_e3351);
                                            if (_e3352 > 0i) {
                                                let _e3357 = global_6.member_10[3u];
                                                let _e3365 = (fract((52.982918f * fract(dot((_e3156 + vec2((5.588238f * _e3357))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_11195_ = vec2<f32>(cos(_e3365), sin(_e3365));
                                                phi_11193_ = 0f;
                                                phi_11192_ = 0f;
                                                phi_11191_ = 0i;
                                                loop {
                                                    let _e3372 = phi_11195_;
                                                    let _e3374 = phi_11193_;
                                                    let _e3376 = phi_11192_;
                                                    let _e3378 = phi_11191_;
                                                    local_94 = _e3376;
                                                    local_95 = _e3374;
                                                    if (_e3378 < _e3352) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e3382 = ((f32(_e3378) + 0.5f) * (1f / f32(_e3352)));
                                                        let _e3386 = (1f - (0.5f * _e3382));
                                                        let _e3391 = clamp((_e3335 + ((_e3372 * sqrt(_e3382)) * (_e3338 * _e3333))), _e3347.xy, _e3347.zw);
                                                        let _e3396 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3391.x, _e3391.y, _e3303.z).xy, _e3303.z);
                                                        phi_11195_ = vec2<f32>(((_e3372.x * -0.7373688f) - (_e3372.y * 0.6754903f)), ((_e3372.x * 0.6754903f) + (_e3372.y * -0.7373688f)));
                                                        phi_11193_ = (_e3374 + _e3386);
                                                        phi_11192_ = (_e3376 + (_e3386 * _e3396));
                                                        phi_11191_ = (_e3378 + 1i);
                                                    }
                                                }
                                                let _e3411 = local_94;
                                                let _e3413 = local_95;
                                                phi_11194_ = (_e3411 / _e3413);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e3418 = global_6.member_22[2u];
                                                    let _e3419 = i32(_e3418);
                                                    if (_e3419 <= 0i) {
                                                        let _e3423 = clamp(_e3335, _e3347.xy, _e3347.zw);
                                                        let _e3428 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3423.x, _e3423.y, _e3303.z).xy, _e3303.z);
                                                        phi_11190_ = _e3428;
                                                        break;
                                                    }
                                                    let _e3430 = ((_e3335 / _e3338) + vec2<f32>(0.5f, 0.5f));
                                                    let _e3431 = floor(_e3430);
                                                    let _e3432 = (_e3430 - _e3431);
                                                    let _e3434 = (_e3419 == 1i);
                                                    if _e3434 {
                                                        let _e3435 = (_e3432 * 2f);
                                                        local_2[0i] = (vec2<f32>(3f, 3f) - _e3435);
                                                        local_2[1i] = (vec2<f32>(1f, 1f) + _e3435);
                                                        let _e3441 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(2f, 2f) - _e3432) / _e3441) - vec2<f32>(1f, 1f));
                                                        let _e3445 = local_2[1i];
                                                        local_3[1i] = ((_e3432 / _e3445) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e3449 = (_e3432 * 3f);
                                                        local_2[0i] = (vec2<f32>(4f, 4f) - _e3449);
                                                        local_2[1i] = vec2<f32>(7f, 7f);
                                                        local_2[2i] = (vec2<f32>(1f, 1f) + _e3449);
                                                        let _e3457 = local_2[0i];
                                                        local_3[0i] = (((vec2<f32>(3f, 3f) - (_e3432 * 2f)) / _e3457) - vec2<f32>(2f, 2f));
                                                        let _e3462 = local_2[1i];
                                                        local_3[1i] = ((vec2<f32>(3f, 3f) + _e3432) / _e3462);
                                                        let _e3465 = local_2[2i];
                                                        local_3[2i] = ((_e3432 / _e3465) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e3470 = select(3i, 2i, _e3434);
                                                    phi_11183_ = 0f;
                                                    phi_11180_ = 0i;
                                                    loop {
                                                        let _e3472 = phi_11183_;
                                                        let _e3474 = phi_11180_;
                                                        local_96 = _e3472;
                                                        if (_e3474 < _e3470) {
                                                            phi_11189_ = _e3472;
                                                            phi_11186_ = 0i;
                                                            loop {
                                                                let _e3477 = phi_11189_;
                                                                let _e3479 = phi_11186_;
                                                                local_111 = _e3477;
                                                                if (_e3479 < _e3470) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e3483 = local_3[_e3479][0u];
                                                                    let _e3486 = local_3[_e3474][1u];
                                                                    let _e3492 = clamp((_e3338 * ((_e3431 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3483, _e3486))), _e3347.xy, _e3347.zw);
                                                                    let _e3495 = local_2[_e3479][0u];
                                                                    let _e3498 = local_2[_e3474][1u];
                                                                    let _e3504 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3492.x, _e3492.y, _e3303.z).xy, _e3303.z);
                                                                    phi_11189_ = (_e3477 + ((_e3495 * _e3498) * _e3504));
                                                                    phi_11186_ = (_e3479 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e4227 = local_111;
                                                            phi_11183_ = _e4227;
                                                            phi_11180_ = (_e3474 + 1i);
                                                        }
                                                    }
                                                    let _e3510 = local_96;
                                                    phi_11190_ = (_e3510 * select(0.0069444445f, 0.0625f, _e3434));
                                                    break;
                                                }
                                            }
                                            let _e3513 = phi_11190_;
                                            phi_11194_ = _e3513;
                                            break;
                                        }
                                    }
                                    let _e3515 = phi_11194_;
                                    phi_11196_ = _e3515;
                                    break;
                                }
                                let _e3516 = (_e3225 - _e3265);
                                let _e3519 = global_6.member_21[3u];
                                if (_e3516 >= u32(_e3519)) {
                                    phi_11196_ = 1f;
                                    break;
                                }
                                let _e3524 = global_6.member_27[_e3516];
                                let _e3527 = global_6.member_28[_e3516];
                                let _e3529 = _e3524.xyz;
                                let _e3532 = (_e3524.w * length((_e463 - _e3529)));
                                let _e3535 = global_6.member_25[0u];
                                let _e3541 = global_6.member_25[1u];
                                let _e3545 = (((_e463 + (_e470 * (_e3532 * _e3535))) + (_e3239 * (_e3532 * _e3541))) - _e3529);
                                let _e3546 = abs(_e3545);
                                let _e3549 = (_e3546.x >= _e3546.y);
                                phi_9358_ = _e3549;
                                if _e3549 {
                                    phi_9358_ = (_e3546.x >= _e3546.z);
                                }
                                let _e3553 = phi_9358_;
                                if _e3553 {
                                    phi_11162_ = select(1i, 0i, (_e3545.x > 0f));
                                    phi_11160_ = _e3546.x;
                                } else {
                                    let _e3558 = (_e3546.y >= _e3546.z);
                                    if _e3558 {
                                        phi_11163_ = select(3i, 2i, (_e3545.y > 0f));
                                    } else {
                                        phi_11163_ = select(5i, 4i, (_e3545.z > 0f));
                                    }
                                    let _e3566 = phi_11163_;
                                    phi_11162_ = _e3566;
                                    phi_11160_ = select(_e3546.z, _e3546.y, _e3558);
                                }
                                let _e3569 = phi_11162_;
                                let _e3571 = phi_11160_;
                                if (_e3571 <= 0f) {
                                    phi_11196_ = 1f;
                                    break;
                                }
                                local_4 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e3574 = local_4[_e3569];
                                local_5 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e3577 = local_5[_e3569];
                                let _e3582 = global_6.member_24[2u];
                                let _e3585 = (vec2<f32>(dot(_e3545, _e3574), dot(_e3545, _e3577)) / vec2((_e3571 * _e3582)));
                                let _e3589 = (_e3527.z + (_e3527.w / _e3571));
                                if (_e3589 > 1f) {
                                    phi_11196_ = 1f;
                                    break;
                                }
                                let _e3604 = global_6.member_24;
                                let _e3605 = _e3604.xy;
                                let _e3607 = (_e3527.xy + (vec2<f32>(f32((_e3569 - (i32(floor((f32(_e3569) / f32(3i)))) * 3i))), f32((_e3569 / 3i))) * _e3605));
                                let _e3617 = global_6.member_25[3u];
                                let _e3619 = (_e3607 + (vec2<f32>((0.5f + (0.5f * _e3585.x)), (0.5f - (0.5f * _e3585.y))) * _e3605));
                                let _e3621 = global_6.member_22;
                                let _e3622 = _e3621.xy;
                                let _e3623 = (_e3622 * 0.5f);
                                let _e3624 = (_e3607 + _e3623);
                                let _e3626 = ((_e3607 + _e3605) - _e3623);
                                let _e3631 = vec4<f32>(_e3624.x, _e3624.y, _e3626.x, _e3626.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e3635 = global_6.member_25[2u];
                                        let _e3636 = i32(_e3635);
                                        if (_e3636 > 0i) {
                                            let _e3641 = global_6.member_10[3u];
                                            let _e3649 = (fract((52.982918f * fract(dot((_e3156 + vec2((5.588238f * _e3641))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_11179_ = vec2<f32>(cos(_e3649), sin(_e3649));
                                            phi_11177_ = 0f;
                                            phi_11176_ = 0f;
                                            phi_11175_ = 0i;
                                            loop {
                                                let _e3656 = phi_11179_;
                                                let _e3658 = phi_11177_;
                                                let _e3660 = phi_11176_;
                                                let _e3662 = phi_11175_;
                                                local_97 = _e3660;
                                                local_98 = _e3658;
                                                if (_e3662 < _e3636) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e3666 = ((f32(_e3662) + 0.5f) * (1f / f32(_e3636)));
                                                    let _e3670 = (1f - (0.5f * _e3666));
                                                    let _e3675 = clamp((_e3619 + ((_e3656 * sqrt(_e3666)) * (_e3622 * _e3617))), _e3631.xy, _e3631.zw);
                                                    let _e3680 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3675.x, _e3675.y, _e3589).xy, _e3589);
                                                    phi_11179_ = vec2<f32>(((_e3656.x * -0.7373688f) - (_e3656.y * 0.6754903f)), ((_e3656.x * 0.6754903f) + (_e3656.y * -0.7373688f)));
                                                    phi_11177_ = (_e3658 + _e3670);
                                                    phi_11176_ = (_e3660 + (_e3670 * _e3680));
                                                    phi_11175_ = (_e3662 + 1i);
                                                }
                                            }
                                            let _e3695 = local_97;
                                            let _e3697 = local_98;
                                            phi_11178_ = (_e3695 / _e3697);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e3702 = global_6.member_22[2u];
                                                let _e3703 = i32(_e3702);
                                                if (_e3703 <= 0i) {
                                                    let _e3707 = clamp(_e3619, _e3631.xy, _e3631.zw);
                                                    let _e3712 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3707.x, _e3707.y, _e3589).xy, _e3589);
                                                    phi_11174_ = _e3712;
                                                    break;
                                                }
                                                let _e3714 = ((_e3619 / _e3622) + vec2<f32>(0.5f, 0.5f));
                                                let _e3715 = floor(_e3714);
                                                let _e3716 = (_e3714 - _e3715);
                                                let _e3718 = (_e3703 == 1i);
                                                if _e3718 {
                                                    let _e3719 = (_e3716 * 2f);
                                                    local[0i] = (vec2<f32>(3f, 3f) - _e3719);
                                                    local[1i] = (vec2<f32>(1f, 1f) + _e3719);
                                                    let _e3725 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(2f, 2f) - _e3716) / _e3725) - vec2<f32>(1f, 1f));
                                                    let _e3729 = local[1i];
                                                    local_1[1i] = ((_e3716 / _e3729) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e3733 = (_e3716 * 3f);
                                                    local[0i] = (vec2<f32>(4f, 4f) - _e3733);
                                                    local[1i] = vec2<f32>(7f, 7f);
                                                    local[2i] = (vec2<f32>(1f, 1f) + _e3733);
                                                    let _e3741 = local[0i];
                                                    local_1[0i] = (((vec2<f32>(3f, 3f) - (_e3716 * 2f)) / _e3741) - vec2<f32>(2f, 2f));
                                                    let _e3746 = local[1i];
                                                    local_1[1i] = ((vec2<f32>(3f, 3f) + _e3716) / _e3746);
                                                    let _e3749 = local[2i];
                                                    local_1[2i] = ((_e3716 / _e3749) + vec2<f32>(2f, 2f));
                                                }
                                                let _e3754 = select(3i, 2i, _e3718);
                                                phi_11167_ = 0f;
                                                phi_11164_ = 0i;
                                                loop {
                                                    let _e3756 = phi_11167_;
                                                    let _e3758 = phi_11164_;
                                                    local_99 = _e3756;
                                                    if (_e3758 < _e3754) {
                                                        phi_11173_ = _e3756;
                                                        phi_11170_ = 0i;
                                                        loop {
                                                            let _e3761 = phi_11173_;
                                                            let _e3763 = phi_11170_;
                                                            local_112 = _e3761;
                                                            if (_e3763 < _e3754) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e3767 = local_1[_e3763][0u];
                                                                let _e3770 = local_1[_e3758][1u];
                                                                let _e3776 = clamp((_e3622 * ((_e3715 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e3767, _e3770))), _e3631.xy, _e3631.zw);
                                                                let _e3779 = local[_e3763][0u];
                                                                let _e3782 = local[_e3758][1u];
                                                                let _e3788 = textureSampleCompare(global_8, global_7, vec3<f32>(_e3776.x, _e3776.y, _e3589).xy, _e3589);
                                                                phi_11173_ = (_e3761 + ((_e3779 * _e3782) * _e3788));
                                                                phi_11170_ = (_e3763 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4246 = local_112;
                                                        phi_11167_ = _e4246;
                                                        phi_11164_ = (_e3758 + 1i);
                                                    }
                                                }
                                                let _e3794 = local_99;
                                                phi_11174_ = (_e3794 * select(0.0069444445f, 0.0625f, _e3718));
                                                break;
                                            }
                                        }
                                        let _e3797 = phi_11174_;
                                        phi_11178_ = _e3797;
                                        break;
                                    }
                                }
                                let _e3799 = phi_11178_;
                                phi_11196_ = _e3799;
                                break;
                            }
                        }
                        let _e3801 = phi_11196_;
                        phi_11306_ = (_e3260 * _e3801);
                    }
                    let _e3804 = phi_11306_;
                    let _e3806 = normalize((_e3239 + _e465));
                    let _e3808 = clamp(dot(_e455, _e3239), 0f, 1f);
                    let _e3810 = clamp(dot(_e455, _e3806), 0f, 1f);
                    let _e3816 = (_e2252 + (_e2289 * pow((1f - clamp(dot(_e465, _e3806), 0f, 1f)), 5f)));
                    let _e3819 = (((_e3810 * _e3810) * _e2294) + 1f);
                    local_110 = (_e3207 + (((((vec3<f32>(1f, 1f, 1f) - _e3816) * _e2250) + ((_e3816 * ((_e2292 / ((3.1415927f * _e3819) * _e3819)) * (0.5f / max(((_e3808 * _e2304) + (_e2284 * sqrt((((_e3808 * _e3808) * _e2301) + _e2292)))), 0.00001f)))) * 3.1415927f)) * _e3808) * _e3804));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e4213 = local_110;
                    phi_11308_ = _e4213;
                    phi_11159_ = (_e3209 + bitcast<u32>(1i));
                }
            }
            let _e4257 = local_113;
            phi_11504_ = _e4257;
        }
        let _e3844 = phi_11504_;
        phi_11500_ = _e3844;
    }
    let _e3846 = phi_11500_;
    let _e3849 = global_27.member_1[1u];
    let _e3853 = -(length(_e464));
    let _e3856 = global_6.member_7[3u];
    let _e3862 = global_6.member_9[3u];
    phi_11568_ = (1f - exp((_e3853 * _e3856)));
    if (_e3862 != 0f) {
        let _e3866 = (_e3862 * (_e463 - _e462).y);
        if (abs(_e3866) < 0.0001f) {
            phi_11565_ = (1f - (0.5f * _e3866));
        } else {
            phi_11565_ = ((1f - exp(min(-(_e3866), 60f))) / _e3866);
        }
        let _e3877 = phi_11565_;
        let _e3881 = global_6.member_6[1u];
        let _e3884 = global_6.member_6[3u];
        phi_11568_ = (1f - exp(((_e3853 * (_e3856 * exp(min((-(_e3862) * (_e3881 - _e3884)), 30f)))) * _e3877)));
    }
    let _e3895 = phi_11568_;
    let _e3897 = global_6.member_7;
    let _e3900 = mix(mix(_e3846, _e1250, vec3(_e3849)), _e3897.xyz, vec3(_e3895));
    let _e3903 = global_6.member_33[3u];
    phi_11569_ = _e3900;
    if (_e3903 > 0.5f) {
        phi_11569_ = (_e3900 / (vec3<f32>(1f, 1f, 1f) + _e3900));
    }
    let _e3908 = phi_11569_;
    global_30 = vec4<f32>(_e3908.x, _e3908.y, _e3908.z, _e396);
    let _e3913 = global_32;
    let _e3914 = global_33;
    switch bitcast<i32>(0u) {
        default: {
            if (_e3914.w <= 0f) {
                phi_11690_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_11690_ = (((_e3914.xy / vec2(_e3914.w)) - (_e3913.xy / vec2(_e3913.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e3928 = phi_11690_;
    global_31 = _e3928;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(0) param_1: vec3<f32>, @location(2) param_2: vec2<f32>, @location(1) param_3: vec3<f32>, @location(3) param_4: vec4<f32>, @location(8) param_5: vec4<f32>, @builtin(front_facing) param_6: bool, @location(5) param_7: vec4<f32>, @location(6) param_8: vec4<f32>, @location(7) param_9: vec4<f32>) -> FragmentOutput {
    global_9 = param;
    global_16 = param_1;
    global_22 = param_2;
    global_23 = param_3;
    global_24 = param_4;
    global_26 = param_5;
    global_28 = param_6;
    global_29 = param_7;
    global_32 = param_8;
    global_33 = param_9;
    function_();
    let _e22 = global_30;
    let _e23 = global_31;
    return FragmentOutput(_e22, _e23);
}
