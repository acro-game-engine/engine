// Generated from mesh_skin_probes.frag by Scripts/compile-shaders.sh — do not edit.
// Edit the GLSL and rerun the script (needs glslc, spirv-cross, spirv-opt and naga-cli).
// spirv-fnv1a64: 89168fe6e2b29d0c
// glsl-fnv1a64: 85dc6b26f875615b

diagnostic(off, derivative_uniformity);

struct type_24 {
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

struct type_39 {
    member: array<u32>,
}

struct type_44 {
    member: array<vec4<u32>>,
}

struct type_52 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
    member_7: vec4<f32>,
}

struct type_58 {
    member: array<vec4<f32>, 1024>,
}

struct type_61 {
    member: array<vec4<u32>, 1024>,
}

struct type_64 {
    member: vec4<f32>,
    member_1: vec4<f32>,
    member_2: vec4<f32>,
    member_3: vec4<f32>,
    member_4: vec4<f32>,
    member_5: vec4<f32>,
    member_6: vec4<f32>,
}

struct FragmentOutput {
    @location(0) member: vec4<f32>,
    @location(1) member_1: vec2<f32>,
}

@group(0) @binding(0) 
var<uniform> global: type_24;
@group(1) @binding(1) 
var global_1: sampler_comparison;
@group(1) @binding(0) 
var global_2: texture_depth_2d;
var<private> global_3: vec4<f32>;
@group(2) @binding(26) 
var<storage> global_4: type_39;
@group(2) @binding(28) 
var<storage> global_5: type_39;
@group(2) @binding(25) 
var<storage> global_6: type_44;
@group(2) @binding(14) 
var global_7: texture_2d<f32>;
@group(2) @binding(17) 
var global_8: sampler;
@group(2) @binding(15) 
var global_9: texture_2d<f32>;
@group(2) @binding(23) 
var global_10: sampler;
@group(2) @binding(2) 
var<uniform> global_11: type_52;
var<private> global_12: vec3<f32>;
var<private> global_13: vec4<f32>;
var<private> global_14: vec3<f32>;
var<private> global_15: vec3<f32>;
var<private> global_16: vec3<f32>;
var<private> global_17: vec3<f32>;
@group(2) @binding(11) 
var global_18: texture_2d<f32>;
@group(2) @binding(3) 
var<uniform> global_19: type_58;
var<private> global_20: vec3<f32>;
@group(2) @binding(4) 
var<uniform> global_21: type_58;
@group(2) @binding(5) 
var<uniform> global_22: type_58;
@group(2) @binding(6) 
var<uniform> global_23: type_61;
@group(2) @binding(7) 
var<uniform> global_24: type_61;
@group(3) @binding(0) 
var<uniform> global_25: type_64;
var<private> global_26: bool;
var<private> global_27: vec2<f32>;
@group(2) @binding(9) 
var global_28: texture_2d<f32>;
var<private> global_29: vec4<f32>;
@group(2) @binding(12) 
var global_30: texture_2d<f32>;
var<private> global_31: vec4<f32>;
@group(2) @binding(10) 
var global_32: texture_2d<f32>;
@group(2) @binding(13) 
var global_33: texture_2d<f32>;
var<private> global_34: vec4<f32>;
var<private> global_35: vec2<f32>;
var<private> global_36: vec4<f32>;
var<private> global_37: vec4<f32>;

fn function_() {
    var local: array<vec3<f32>, 2>;
    var local_1: array<vec3<f32>, 2>;
    var local_2: array<vec3<f32>, 2>;
    var local_3: array<vec3<f32>, 2>;
    var local_4: array<f32, 9>;
    var local_5: array<vec3<i32>, 6>;
    var local_6: array<vec3<i32>, 6>;
    var local_7: array<vec4<i32>, 6>;
    var local_8: array<vec4<i32>, 6>;
    var local_9: array<f32, 9>;
    var local_10: array<vec2<f32>, 3>;
    var local_11: array<vec2<f32>, 3>;
    var local_12: array<vec2<f32>, 3>;
    var local_13: array<vec2<f32>, 3>;
    var local_14: array<vec3<f32>, 6>;
    var local_15: array<vec3<f32>, 6>;
    var local_16: array<vec2<f32>, 3>;
    var local_17: array<vec2<f32>, 3>;
    var local_18: array<vec2<f32>, 3>;
    var local_19: array<vec2<f32>, 3>;
    var local_20: array<vec3<f32>, 6>;
    var local_21: array<vec3<f32>, 6>;
    var local_22: array<f32, 4>;
    var local_23: array<f32, 4>;
    var local_24: array<vec2<f32>, 3>;
    var local_25: array<vec2<f32>, 3>;
    var local_26: array<vec2<f32>, 3>;
    var local_27: array<vec2<f32>, 3>;
    var local_28: array<vec3<f32>, 6>;
    var local_29: array<vec3<f32>, 6>;
    var local_30: array<vec2<f32>, 3>;
    var local_31: array<vec2<f32>, 3>;
    var local_32: array<vec2<f32>, 3>;
    var local_33: array<vec2<f32>, 3>;
    var local_34: array<f32, 4>;
    var local_35: array<f32, 4>;
    var local_36: array<f32, 9>;
    var local_37: array<vec2<f32>, 3>;
    var local_38: array<vec2<f32>, 3>;
    var local_39: array<vec2<f32>, 3>;
    var local_40: array<vec2<f32>, 3>;
    var local_41: array<vec3<f32>, 6>;
    var local_42: array<vec3<f32>, 6>;
    var local_43: array<f32, 9>;
    var local_44: array<vec2<f32>, 3>;
    var local_45: array<vec2<f32>, 3>;
    var local_46: array<vec2<f32>, 3>;
    var local_47: array<vec2<f32>, 3>;
    var local_48: array<vec3<f32>, 4>;
    var local_49: array<vec3<f32>, 4>;
    var phi_40939_: vec2<f32>;
    var phi_40940_: vec2<f32>;
    var phi_40941_: vec2<f32>;
    var phi_40942_: vec2<f32>;
    var phi_40943_: vec2<f32>;
    var phi_40944_: vec2<f32>;
    var phi_40945_: vec2<f32>;
    var phi_40946_: vec2<f32>;
    var phi_40947_: vec2<f32>;
    var phi_40948_: vec4<f32>;
    var phi_40949_: vec4<f32>;
    var phi_40950_: vec4<f32>;
    var phi_41121_: vec4<f32>;
    var phi_41099_: vec2<f32>;
    var phi_41072_: vec4<f32>;
    var phi_41052_: vec2<f32>;
    var phi_41027_: vec4<f32>;
    var phi_41008_: vec2<f32>;
    var phi_40989_: vec3<f32>;
    var phi_40969_: vec3<f32>;
    var phi_40951_: vec4<f32>;
    var phi_40954_: vec3<f32>;
    var phi_40952_: f32;
    var local_50: vec3<f32>;
    var phi_41989_: vec2<f32>;
    var phi_41915_: f32;
    var phi_41326_: vec3<f32>;
    var phi_40957_: vec3<f32>;
    var phi_40984_: vec3<f32>;
    var phi_41798_: vec4<f32>;
    var phi_40966_: vec3<f32>;
    var phi_40958_: vec3<f32>;
    var phi_41039_: vec2<f32>;
    var phi_41040_: vec3<f32>;
    var phi_41090_: vec3<f32>;
    var phi_41083_: vec2<f32>;
    var phi_41084_: vec3<f32>;
    var phi_41139_: vec3<f32>;
    var phi_41132_: vec2<f32>;
    var phi_41133_: vec3<f32>;
    var phi_41140_: vec3<f32>;
    var phi_40960_: vec2<f32>;
    var phi_40961_: vec3<f32>;
    var phi_41146_: vec3<f32>;
    var phi_41145_: vec3<f32>;
    var phi_41144_: vec3<f32>;
    var phi_41141_: f32;
    var phi_7597_: bool;
    var phi_41256_: vec3<f32>;
    var phi_41147_: i32;
    var phi_9932_: bool;
    var local_51: i32;
    var local_52: i32;
    var phi_41149_: f32;
    var local_53: i32;
    var local_54: i32;
    var phi_10122_: bool;
    var phi_10129_: bool;
    var phi_10136_: bool;
    var local_55: i32;
    var local_56: i32;
    var local_57: i32;
    var local_58: f32;
    var phi_41166_: vec2<f32>;
    var phi_41164_: f32;
    var phi_41163_: f32;
    var phi_41162_: i32;
    var local_59: f32;
    var local_60: f32;
    var phi_41154_: f32;
    var phi_41151_: i32;
    var phi_41160_: f32;
    var phi_41157_: i32;
    var local_61: f32;
    var phi_41161_: f32;
    var phi_41165_: f32;
    var phi_41167_: f32;
    var local_62: i32;
    var local_63: i32;
    var local_64: i32;
    var local_65: bool;
    var phi_41178_: f32;
    var phi_10608_: bool;
    var phi_10615_: bool;
    var phi_10622_: bool;
    var local_66: f32;
    var phi_41196_: vec2<f32>;
    var phi_41194_: f32;
    var phi_41193_: f32;
    var phi_41192_: i32;
    var local_67: f32;
    var local_68: f32;
    var phi_41184_: f32;
    var phi_41181_: i32;
    var phi_41190_: f32;
    var phi_41187_: i32;
    var local_69: f32;
    var phi_41191_: f32;
    var phi_41195_: f32;
    var phi_41197_: f32;
    var phi_41223_: f32;
    var phi_41220_: vec3<f32>;
    var phi_41222_: f32;
    var phi_41219_: vec3<f32>;
    var phi_41225_: vec3<f32>;
    var phi_41224_: f32;
    var local_70: f32;
    var local_71: f32;
    var phi_41285_: f32;
    var phi_41284_: f32;
    var phi_41283_: f32;
    var phi_41282_: i32;
    var phi_41292_: f32;
    var phi_41300_: f32;
    var phi_41296_: f32;
    var phi_41291_: f32;
    var phi_41287_: i32;
    var phi_44525_: f32;
    var phi_11111_: bool;
    var phi_11119_: bool;
    var local_72: f32;
    var phi_44529_: f32;
    var phi_44537_: f32;
    var phi_44536_: f32;
    var phi_44534_: f32;
    var phi_44526_: f32;
    var local_73: f32;
    var local_74: f32;
    var local_75: f32;
    var local_76: f32;
    var phi_41286_: f32;
    var phi_41305_: f32;
    var phi_42099_: f32;
    var phi_42098_: f32;
    var phi_42055_: vec3<f32>;
    var phi_41638_: vec4<f32>;
    var phi_41742_: vec4<f32>;
    var phi_41743_: vec4<f32>;
    var phi_41744_: vec4<f32>;
    var phi_41745_: f32;
    var phi_41770_: vec4<f32>;
    var phi_41782_: vec4<f32>;
    var phi_41783_: vec4<f32>;
    var phi_41784_: vec4<f32>;
    var phi_41852_: f32;
    var phi_42113_: f32;
    var phi_43214_: vec3<f32>;
    var phi_43213_: i32;
    var local_77: vec3<f32>;
    var phi_43215_: vec3<f32>;
    var phi_43225_: vec3<f32>;
    var phi_43224_: i32;
    var phi_44518_: f32;
    var phi_44686_: vec3<f32>;
    var phi_44685_: vec3<f32>;
    var local_78: vec3<f32>;
    var phi_43374_: vec3<f32>;
    var phi_43344_: vec3<f32>;
    var phi_43237_: f32;
    var phi_43234_: vec3<f32>;
    var phi_43231_: f32;
    var phi_43230_: f32;
    var phi_43229_: i32;
    var phi_44715_: f32;
    var phi_44712_: vec3<f32>;
    var phi_44713_: f32;
    var phi_44710_: vec3<f32>;
    var phi_44701_: f32;
    var phi_44696_: f32;
    var local_79: f32;
    var local_80: f32;
    var local_81: f32;
    var local_82: f32;
    var local_83: f32;
    var local_84: f32;
    var local_85: vec3<f32>;
    var local_86: f32;
    var local_87: f32;
    var phi_43322_: f32;
    var phi_43303_: vec3<f32>;
    var phi_43294_: f32;
    var phi_43271_: bool;
    var phi_43354_: vec3<f32>;
    var phi_43355_: vec3<f32>;
    var phi_43387_: vec3<f32>;
    var phi_43388_: vec3<f32>;
    var phi_43384_: u32;
    var phi_14997_: bool;
    var phi_15004_: bool;
    var phi_15011_: bool;
    var phi_15018_: bool;
    var phi_44411_: vec2<f32>;
    var phi_44409_: f32;
    var phi_44408_: f32;
    var phi_44407_: i32;
    var local_88: f32;
    var local_89: f32;
    var phi_44399_: f32;
    var phi_44396_: i32;
    var phi_44405_: f32;
    var phi_44402_: i32;
    var local_90: f32;
    var phi_44406_: f32;
    var phi_44410_: f32;
    var phi_15090_: bool;
    var phi_44379_: i32;
    var phi_44378_: i32;
    var phi_44376_: f32;
    var phi_44395_: vec2<f32>;
    var phi_44393_: f32;
    var phi_44392_: f32;
    var phi_44391_: i32;
    var local_91: f32;
    var local_92: f32;
    var phi_44383_: f32;
    var phi_44380_: i32;
    var phi_44389_: f32;
    var phi_44386_: i32;
    var local_93: f32;
    var phi_44390_: f32;
    var phi_44394_: f32;
    var phi_44412_: f32;
    var phi_44475_: vec3<f32>;
    var phi_43386_: vec3<f32>;
    var phi_41882_: vec4<f32>;
    var phi_41896_: vec4<f32>;
    var phi_41897_: vec4<f32>;
    var phi_41898_: vec4<f32>;
    var phi_42115_: f32;
    var phi_42114_: f32;
    var phi_42880_: vec2<f32>;
    var phi_42881_: vec3<f32>;
    var phi_42882_: vec3<f32>;
    var phi_42883_: vec3<f32>;
    var phi_42887_: vec3<f32>;
    var phi_42886_: vec3<f32>;
    var phi_42885_: vec3<f32>;
    var local_94: vec3<f32>;
    var phi_16202_: bool;
    var local_95: vec3<f32>;
    var local_96: vec3<f32>;
    var local_97: vec3<f32>;
    var phi_42891_: vec2<f32>;
    var phi_42898_: f32;
    var phi_42896_: f32;
    var phi_42892_: vec3<f32>;
    var phi_42901_: vec3<f32>;
    var phi_42900_: i32;
    var local_98: vec3<f32>;
    var phi_42902_: i32;
    var phi_42903_: i32;
    var phi_42909_: i32;
    var phi_42910_: i32;
    var phi_42926_: vec3<f32>;
    var phi_42916_: vec3<f32>;
    var phi_42924_: vec3<f32>;
    var phi_42923_: i32;
    var phi_43208_: f32;
    var phi_44664_: vec3<f32>;
    var phi_44663_: vec3<f32>;
    var phi_43017_: vec3<f32>;
    var phi_42995_: vec3<f32>;
    var phi_42929_: f32;
    var phi_42928_: i32;
    var phi_42930_: f32;
    var phi_42931_: vec3<f32>;
    var phi_42932_: vec3<f32>;
    var phi_42933_: i32;
    var phi_42934_: i32;
    var phi_42940_: vec2<u32>;
    var phi_42942_: vec2<u32>;
    var phi_42945_: vec2<u32>;
    var phi_42946_: vec2<u32>;
    var phi_42947_: i32;
    var phi_42948_: i32;
    var phi_42954_: vec2<u32>;
    var phi_42956_: vec2<u32>;
    var phi_42959_: vec2<u32>;
    var phi_42960_: vec2<u32>;
    var phi_44669_: vec3<f32>;
    var phi_44668_: f32;
    var local_99: f32;
    var local_100: vec3<f32>;
    var phi_43038_: vec3<f32>;
    var phi_43111_: vec3<f32>;
    var phi_43074_: vec3<f32>;
    var phi_43070_: u32;
    var phi_43110_: vec3<f32>;
    var phi_43073_: vec3<f32>;
    var phi_43071_: vec2<f32>;
    var phi_42116_: vec3<f32>;
    var phi_23849_: bool;
    var phi_42117_: f32;
    var phi_42118_: f32;
    var phi_42119_: i32;
    var phi_42125_: vec3<f32>;
    var phi_42127_: vec3<f32>;
    var phi_42129_: vec3<f32>;
    var phi_42131_: vec3<f32>;
    var phi_42130_: i32;
    var local_101: vec3<f32>;
    var phi_42132_: vec3<f32>;
    var phi_42138_: f32;
    var phi_42139_: vec3<f32>;
    var phi_23978_: bool;
    var phi_23984_: bool;
    var phi_42144_: i32;
    var phi_25669_: bool;
    var local_102: i32;
    var local_103: i32;
    var local_104: i32;
    var phi_25858_: bool;
    var phi_25865_: bool;
    var phi_25872_: bool;
    var local_105: i32;
    var local_106: i32;
    var phi_42146_: f32;
    var local_107: f32;
    var phi_42162_: vec2<f32>;
    var phi_42160_: f32;
    var phi_42159_: f32;
    var phi_42158_: i32;
    var local_108: f32;
    var local_109: f32;
    var phi_42150_: f32;
    var phi_42147_: i32;
    var phi_42156_: f32;
    var phi_42153_: i32;
    var local_110: f32;
    var phi_42157_: f32;
    var phi_42161_: f32;
    var phi_42163_: f32;
    var phi_42166_: vec3<f32>;
    var phi_42165_: vec3<f32>;
    var phi_42164_: i32;
    var local_111: mat4x4<f32>;
    var phi_26387_: bool;
    var phi_26394_: bool;
    var phi_26401_: bool;
    var local_112: i32;
    var local_113: i32;
    var local_114: mat4x4<f32>;
    var local_115: mat4x4<f32>;
    var local_116: mat4x4<f32>;
    var phi_42179_: f32;
    var local_117: f32;
    var phi_42195_: vec2<f32>;
    var phi_42193_: f32;
    var phi_42192_: f32;
    var phi_42191_: i32;
    var local_118: f32;
    var local_119: f32;
    var phi_42183_: f32;
    var phi_42180_: i32;
    var phi_42189_: f32;
    var phi_42186_: i32;
    var local_120: f32;
    var phi_42190_: f32;
    var phi_42194_: f32;
    var phi_42196_: f32;
    var phi_42219_: vec3<f32>;
    var phi_42220_: vec3<f32>;
    var phi_42439_: vec3<f32>;
    var phi_42504_: vec3<f32>;
    var phi_42440_: vec3<f32>;
    var phi_42252_: u32;
    var phi_27146_: bool;
    var phi_27153_: bool;
    var phi_27160_: bool;
    var phi_27167_: bool;
    var phi_42566_: vec2<f32>;
    var phi_42564_: f32;
    var phi_42563_: f32;
    var phi_42562_: i32;
    var local_121: f32;
    var local_122: f32;
    var phi_42554_: f32;
    var phi_42551_: i32;
    var phi_42560_: f32;
    var phi_42557_: i32;
    var local_123: f32;
    var phi_42561_: f32;
    var phi_42565_: f32;
    var phi_27239_: bool;
    var phi_42534_: i32;
    var phi_42533_: i32;
    var phi_42531_: f32;
    var phi_42550_: vec2<f32>;
    var phi_42548_: f32;
    var phi_42547_: f32;
    var phi_42546_: i32;
    var local_124: f32;
    var local_125: f32;
    var phi_42538_: f32;
    var phi_42535_: i32;
    var phi_42544_: f32;
    var phi_42541_: i32;
    var local_126: f32;
    var phi_42545_: f32;
    var phi_42549_: f32;
    var phi_42567_: f32;
    var phi_42568_: f32;
    var phi_42570_: vec3<f32>;
    var phi_42569_: i32;
    var local_127: vec3<f32>;
    var phi_42571_: vec3<f32>;
    var phi_42618_: f32;
    var phi_42619_: vec3<f32>;
    var phi_24096_: bool;
    var phi_28613_: bool;
    var phi_28620_: bool;
    var phi_28627_: bool;
    var phi_28634_: bool;
    var phi_42680_: vec2<f32>;
    var phi_42678_: f32;
    var phi_42677_: f32;
    var phi_42676_: i32;
    var local_128: f32;
    var local_129: f32;
    var phi_42668_: f32;
    var phi_42665_: i32;
    var phi_42674_: f32;
    var phi_42671_: i32;
    var local_130: f32;
    var phi_42675_: f32;
    var phi_42679_: f32;
    var phi_28706_: bool;
    var phi_42648_: i32;
    var phi_42647_: i32;
    var phi_42645_: f32;
    var phi_42664_: vec2<f32>;
    var phi_42662_: f32;
    var phi_42661_: f32;
    var phi_42660_: i32;
    var local_131: f32;
    var local_132: f32;
    var phi_42652_: f32;
    var phi_42649_: i32;
    var phi_42658_: f32;
    var phi_42655_: i32;
    var local_133: f32;
    var phi_42659_: f32;
    var phi_42663_: f32;
    var phi_42681_: f32;
    var phi_42684_: vec3<f32>;
    var phi_42683_: vec3<f32>;
    var phi_42682_: i32;
    var local_134: bool;
    var phi_29676_: bool;
    var phi_29683_: bool;
    var phi_29690_: bool;
    var phi_29697_: bool;
    var phi_42720_: vec2<f32>;
    var phi_42718_: f32;
    var phi_42717_: f32;
    var phi_42716_: i32;
    var local_135: f32;
    var local_136: f32;
    var phi_42708_: f32;
    var phi_42705_: i32;
    var phi_42714_: f32;
    var phi_42711_: i32;
    var local_137: f32;
    var phi_42715_: f32;
    var phi_42719_: f32;
    var local_138: u32;
    var phi_29769_: bool;
    var phi_42688_: i32;
    var phi_42687_: i32;
    var phi_42685_: f32;
    var phi_42704_: vec2<f32>;
    var phi_42702_: f32;
    var phi_42701_: f32;
    var phi_42700_: i32;
    var local_139: f32;
    var local_140: f32;
    var phi_42692_: f32;
    var phi_42689_: i32;
    var phi_42698_: f32;
    var phi_42695_: i32;
    var local_141: f32;
    var phi_42699_: f32;
    var phi_42703_: f32;
    var phi_42721_: f32;
    var phi_42762_: vec3<f32>;
    var phi_42763_: vec3<f32>;
    var phi_44605_: vec3<f32>;
    var phi_42473_: vec3<f32>;
    var phi_42438_: vec3<f32>;
    var phi_42288_: vec3<f32>;
    var phi_42287_: i32;
    var local_142: vec3<f32>;
    var phi_42289_: i32;
    var phi_42290_: i32;
    var phi_42296_: i32;
    var phi_42297_: i32;
    var phi_42313_: vec3<f32>;
    var phi_42303_: vec3<f32>;
    var phi_42311_: vec3<f32>;
    var phi_42310_: i32;
    var phi_42526_: f32;
    var phi_44599_: vec3<f32>;
    var phi_44598_: vec3<f32>;
    var phi_42404_: vec3<f32>;
    var phi_42382_: vec3<f32>;
    var phi_42316_: f32;
    var phi_42315_: i32;
    var phi_42317_: f32;
    var phi_42318_: vec3<f32>;
    var phi_42319_: vec3<f32>;
    var phi_42320_: i32;
    var phi_42321_: i32;
    var phi_42327_: vec2<u32>;
    var phi_42329_: vec2<u32>;
    var phi_42332_: vec2<u32>;
    var phi_42333_: vec2<u32>;
    var phi_42334_: i32;
    var phi_42335_: i32;
    var phi_42341_: vec2<u32>;
    var phi_42343_: vec2<u32>;
    var phi_42346_: vec2<u32>;
    var phi_42347_: vec2<u32>;
    var phi_44604_: vec3<f32>;
    var phi_44603_: f32;
    var local_143: f32;
    var local_144: vec3<f32>;
    var phi_42425_: vec3<f32>;
    var phi_42426_: vec2<f32>;
    var phi_44051_: vec3<f32>;
    var phi_43389_: vec3<f32>;
    var phi_44031_: vec3<f32>;
    var phi_43385_: vec3<f32>;
    var phi_43592_: f32;
    var phi_43595_: f32;
    var phi_43813_: vec3<f32>;
    var phi_43812_: i32;
    var local_145: vec3<f32>;
    var phi_43814_: vec3<f32>;
    var phi_43818_: vec3<f32>;
    var phi_43817_: i32;
    var phi_44371_: f32;
    var phi_44726_: vec3<f32>;
    var phi_44725_: vec3<f32>;
    var phi_43819_: vec3<f32>;
    var phi_44026_: vec3<f32>;
    var phi_44066_: vec3<f32>;
    var phi_8177_: bool;
    var phi_44067_: f32;
    var phi_44370_: vec2<f32>;
    var local_146: vec2<f32>;
    var local_147: f32;
    var local_148: f32;
    var local_149: f32;
    var local_150: f32;
    var local_151: f32;
    var local_152: f32;
    var local_153: vec3<f32>;
    var local_154: vec3<f32>;
    var local_155: f32;
    var local_156: f32;
    var local_157: vec3<f32>;
    var local_158: vec3<f32>;
    var local_159: vec3<f32>;
    var local_160: vec3<f32>;
    var local_161: f32;
    var local_162: vec3<f32>;
    var local_163: vec3<f32>;
    var local_164: f32;
    var local_165: vec3<f32>;
    var local_166: vec3<f32>;
    var local_167: vec3<f32>;
    var local_168: f32;
    var local_169: f32;
    var local_170: f32;
    var local_171: f32;
    var local_172: vec3<f32>;
    var local_173: vec3<f32>;
    var local_174: f32;
    var local_175: f32;
    var local_176: vec3<f32>;
    var local_177: vec3<f32>;
    var local_178: vec3<f32>;
    var local_179: vec3<f32>;
    var local_180: vec3<f32>;

    let _e451 = global_11.member_2;
    let _e453 = global_27;
    let _e457 = global_11.member_2[2u];
    let _e460 = global_11.member_3;
    let _e465 = global_11.member_3[2u];
    let _e467 = vec2<f32>((dot(_e451.xy, _e453) + _e457), (dot(_e460.xy, _e453) + _e465));
    let _e470 = global_11.member_7[0u];
    let _e471 = (_e470 > 0f);
    if _e471 {
        let _e474 = global_11.member_7[1u];
        let _e475 = global_15;
        let _e476 = global_16;
        let _e477 = global_17;
        let _e480 = global_12;
        let _e483 = normalize((transpose(mat3x3<f32>(_e475, _e476, _e477)) * normalize(_e480)));
        let _e486 = max((abs(_e483) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f));
        let _e487 = (_e486 * _e486);
        let _e495 = (_e487 / vec3(max(((_e487.x + _e487.y) + _e487.z), 0.00000001f)));
        let _e496 = global_14;
        let _e497 = (_e496 * _e470);
        let _e498 = dpdx(_e496);
        let _e499 = (_e498 * _e470);
        let _e500 = dpdy(_e496);
        let _e501 = (_e500 * _e470);
        let _e503 = global_11.member_7;
        let _e504 = _e503.zw;
        let _e507 = ((_e474 > 0.5f) && (_e474 < 1.5f));
        if _e507 {
            phi_40939_ = _e497.yz;
        } else {
            phi_40939_ = vec2<f32>(_e497.z, -(_e497.y));
        }
        let _e514 = phi_40939_;
        let _e515 = (_e514 + _e504);
        let _e516 = (_e474 > 1.5f);
        if _e516 {
            phi_40940_ = _e497.zx;
        } else {
            phi_40940_ = _e497.xz;
        }
        let _e520 = phi_40940_;
        let _e521 = (_e520 + _e504);
        if _e507 {
            phi_40941_ = _e497.yx;
        } else {
            phi_40941_ = vec2<f32>(_e497.x, -(_e497.y));
        }
        let _e528 = phi_40941_;
        let _e529 = (_e528 + _e504);
        if _e507 {
            phi_40942_ = _e499.yz;
        } else {
            phi_40942_ = vec2<f32>(_e499.z, -(_e499.y));
        }
        let _e536 = phi_40942_;
        if _e507 {
            phi_40943_ = _e501.yz;
        } else {
            phi_40943_ = vec2<f32>(_e501.z, -(_e501.y));
        }
        let _e543 = phi_40943_;
        let _e548 = vec4<f32>(_e536.x, _e536.y, _e543.x, _e543.y);
        if _e516 {
            phi_40944_ = _e499.zx;
        } else {
            phi_40944_ = _e499.xz;
        }
        let _e552 = phi_40944_;
        if _e516 {
            phi_40945_ = _e501.zx;
        } else {
            phi_40945_ = _e501.xz;
        }
        let _e556 = phi_40945_;
        let _e561 = vec4<f32>(_e552.x, _e552.y, _e556.x, _e556.y);
        if _e507 {
            phi_40946_ = _e499.yx;
        } else {
            phi_40946_ = vec2<f32>(_e499.x, -(_e499.y));
        }
        let _e568 = phi_40946_;
        if _e507 {
            phi_40947_ = _e501.yx;
        } else {
            phi_40947_ = vec2<f32>(_e501.x, -(_e501.y));
        }
        let _e575 = phi_40947_;
        let _e580 = vec4<f32>(_e568.x, _e568.y, _e575.x, _e575.y);
        phi_40948_ = vec4<f32>(0f, 0f, 0f, 0f);
        if (_e495.x > 0f) {
            let _e585 = textureSampleGrad(global_28, global_8, _e515, _e548.xy, _e548.zw);
            phi_40948_ = (_e585 * _e495.x);
        }
        let _e588 = phi_40948_;
        phi_40949_ = _e588;
        if (_e495.y > 0f) {
            let _e593 = textureSampleGrad(global_28, global_8, _e521, _e561.xy, _e561.zw);
            phi_40949_ = (_e588 + (_e593 * _e495.y));
        }
        let _e597 = phi_40949_;
        phi_40950_ = _e597;
        if (_e495.z > 0f) {
            let _e602 = textureSampleGrad(global_28, global_8, _e529, _e580.xy, _e580.zw);
            phi_40950_ = (_e597 + (_e602 * _e495.z));
        }
        let _e606 = phi_40950_;
        phi_41121_ = _e580;
        phi_41099_ = _e529;
        phi_41072_ = _e561;
        phi_41052_ = _e521;
        phi_41027_ = _e548;
        phi_41008_ = _e515;
        phi_40989_ = _e495;
        phi_40969_ = _e483;
        phi_40951_ = _e606;
    } else {
        let _e607 = textureSample(global_28, global_8, _e467);
        phi_41121_ = vec4<f32>();
        phi_41099_ = vec2<f32>();
        phi_41072_ = vec4<f32>();
        phi_41052_ = vec2<f32>();
        phi_41027_ = vec4<f32>();
        phi_41008_ = vec2<f32>();
        phi_40989_ = vec3<f32>();
        phi_40969_ = vec3<f32>();
        phi_40951_ = _e607;
    }
    let _e609 = phi_41121_;
    let _e611 = phi_41099_;
    let _e613 = phi_41072_;
    let _e615 = phi_41052_;
    let _e617 = phi_41027_;
    let _e619 = phi_41008_;
    let _e621 = phi_40989_;
    let _e623 = phi_40969_;
    let _e625 = phi_40951_;
    let _e626 = global_29;
    let _e627 = _e626.xyz;
    let _e629 = global_11.member;
    let _e632 = _e625.xyz;
    let _e633 = ((_e627 * _e629.xyz) * _e632);
    let _e635 = global_29[3u];
    let _e638 = global_11.member[3u];
    let _e644 = global_11.member_1[0u];
    phi_40954_ = _e633;
    if (_e644 > 0.5f) {
        let _e646 = global_20;
        let _e649 = floor((_e646.xz * vec2<f32>(0.5f, 0.5f)));
        let _e653 = abs((_e649.x + _e649.y));
        phi_40954_ = (_e633 * select(0.75f, 1f, ((_e653 - (floor((_e653 / 2f)) * 2f)) < 0.5f)));
    }
    let _e662 = phi_40954_;
    let _e665 = global_11.member_3[3u];
    phi_41989_ = vec2<f32>(0f, 0f);
    phi_41915_ = 0f;
    phi_41326_ = _e662;
    if (_e665 > 0.5f) {
        switch bitcast<i32>(0u) {
            default: {
                let _e670 = global_11.member_2[3u];
                let _e672 = vec4<f32>(_e670, _e665, 0f, 0f).xyy;
                let _e674 = floor((_e672 * vec3<f32>(0.000015258789f, 0.000015258789f, 0.000015258789f)));
                let _e676 = (_e672 - (_e674 * 65536f));
                let _e678 = floor((_e676 * vec3<f32>(0.00390625f, 0.00390625f, 0.00390625f)));
                let _e680 = (_e676 - (_e678 * 256f));
                let _e692 = (_e674.y - 128f);
                let _e699 = (floor((_e692 * 0.03125f)) * 0.33333334f);
                let _e703 = global_12;
                let _e704 = normalize(_e703);
                let _e705 = global_13;
                let _e706 = _e705.xyz;
                let _e707 = dot(_e704, _e706);
                let _e713 = ((_e707 / max(length((_e706 - (_e704 * _e707))), 0.000001f)) * 25.5f);
                local_50 = ((vec3<f32>(_e680.x, _e678.x, _e674.x) * vec3<f32>(0.003921569f, 0.003921569f, 0.003921569f)) * 2f);
                local_146 = (vec2<f32>(_e680.y, _e678.y) * vec2<f32>(0.003921569f, 0.003921569f));
                if ((-24f + _e713) < -2f) {
                    phi_40952_ = 0f;
                    break;
                }
                let _e716 = global_14;
                let _e717 = (_e716 * (4f * exp2(((_e692 - (floor((_e692 / 32f)) * 32f)) * 0.33333334f))));
                let _e718 = floor(_e717);
                let _e719 = (_e717 - _e718);
                let _e723 = ((_e719 * _e719) * (vec3<f32>(3f, 3f, 3f) - (_e719 * 2f)));
                let _e725 = bitcast<vec3<u32>>(vec3<i32>(_e718));
                let _e734 = ((((_e725.x * 1597334677u) ^ (_e725.y * 3812015801u)) ^ (_e725.z * 2798796415u)) * 1597334677u);
                let _e743 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(1f, 0f, 0f))));
                let _e752 = ((((_e743.x * 1597334677u) ^ (_e743.y * 3812015801u)) ^ (_e743.z * 2798796415u)) * 1597334677u);
                let _e763 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(0f, 1f, 0f))));
                let _e772 = ((((_e763.x * 1597334677u) ^ (_e763.y * 3812015801u)) ^ (_e763.z * 2798796415u)) * 1597334677u);
                let _e781 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(1f, 1f, 0f))));
                let _e790 = ((((_e781.x * 1597334677u) ^ (_e781.y * 3812015801u)) ^ (_e781.z * 2798796415u)) * 1597334677u);
                let _e802 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(0f, 0f, 1f))));
                let _e811 = ((((_e802.x * 1597334677u) ^ (_e802.y * 3812015801u)) ^ (_e802.z * 2798796415u)) * 1597334677u);
                let _e820 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(1f, 0f, 1f))));
                let _e829 = ((((_e820.x * 1597334677u) ^ (_e820.y * 3812015801u)) ^ (_e820.z * 2798796415u)) * 1597334677u);
                let _e839 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(0f, 1f, 1f))));
                let _e848 = ((((_e839.x * 1597334677u) ^ (_e839.y * 3812015801u)) ^ (_e839.z * 2798796415u)) * 1597334677u);
                let _e857 = bitcast<vec3<u32>>(vec3<i32>((_e718 + vec3<f32>(1f, 1f, 1f))));
                let _e866 = ((((_e857.x * 1597334677u) ^ (_e857.y * 3812015801u)) ^ (_e857.z * 2798796415u)) * 1597334677u);
                let _e879 = ((_e717 * 2.7f) + vec3<f32>(17.3f, 5.1f, 9.7f));
                let _e880 = floor(_e879);
                let _e881 = (_e879 - _e880);
                let _e885 = ((_e881 * _e881) * (vec3<f32>(3f, 3f, 3f) - (_e881 * 2f)));
                let _e887 = bitcast<vec3<u32>>(vec3<i32>(_e880));
                let _e896 = ((((_e887.x * 1597334677u) ^ (_e887.y * 3812015801u)) ^ (_e887.z * 2798796415u)) * 1597334677u);
                let _e905 = bitcast<vec3<u32>>(vec3<i32>((_e880 + vec3<f32>(1f, 0f, 0f))));
                let _e914 = ((((_e905.x * 1597334677u) ^ (_e905.y * 3812015801u)) ^ (_e905.z * 2798796415u)) * 1597334677u);
                let _e925 = bitcast<vec3<u32>>(vec3<i32>((_e880 + vec3<f32>(0f, 1f, 0f))));
                let _e934 = ((((_e925.x * 1597334677u) ^ (_e925.y * 3812015801u)) ^ (_e925.z * 2798796415u)) * 1597334677u);
                let _e943 = bitcast<vec3<u32>>(vec3<i32>((_e880 + vec3<f32>(1f, 1f, 0f))));
                let _e952 = ((((_e943.x * 1597334677u) ^ (_e943.y * 3812015801u)) ^ (_e943.z * 2798796415u)) * 1597334677u);
                let _e964 = bitcast<vec3<u32>>(vec3<i32>((_e880 + vec3<f32>(0f, 0f, 1f))));
                let _e973 = ((((_e964.x * 1597334677u) ^ (_e964.y * 3812015801u)) ^ (_e964.z * 2798796415u)) * 1597334677u);
                let _e982 = bitcast<vec3<u32>>(vec3<i32>((_e880 + vec3<f32>(1f, 0f, 1f))));
                let _e991 = ((((_e982.x * 1597334677u) ^ (_e982.y * 3812015801u)) ^ (_e982.z * 2798796415u)) * 1597334677u);
                let _e1001 = bitcast<vec3<u32>>(vec3<i32>((_e880 + vec3<f32>(0f, 1f, 1f))));
                let _e1010 = ((((_e1001.x * 1597334677u) ^ (_e1001.y * 3812015801u)) ^ (_e1001.z * 2798796415u)) * 1597334677u);
                let _e1019 = bitcast<vec3<u32>>(vec3<i32>((_e880 + vec3<f32>(1f, 1f, 1f))));
                let _e1028 = ((((_e1019.x * 1597334677u) ^ (_e1019.y * 3812015801u)) ^ (_e1019.z * 2798796415u)) * 1597334677u);
                let _e1041 = mix(0.45f, 0.05f, _e699);
                phi_40952_ = smoothstep(-(_e1041), _e1041, ((_e713 + -24.45f) + ((((mix(mix(mix((f32(((_e734 ^ (_e734 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e752 ^ (_e752 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e723.x), mix((f32(((_e772 ^ (_e772 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e790 ^ (_e790 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e723.x), _e723.y), mix(mix((f32(((_e811 ^ (_e811 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e829 ^ (_e829 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e723.x), mix((f32(((_e848 ^ (_e848 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e866 ^ (_e866 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e723.x), _e723.y), _e723.z) * 0.65f) + (mix(mix(mix((f32(((_e896 ^ (_e896 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e914 ^ (_e914 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e885.x), mix((f32(((_e934 ^ (_e934 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e952 ^ (_e952 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e885.x), _e885.y), mix(mix((f32(((_e973 ^ (_e973 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e991 ^ (_e991 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e885.x), mix((f32(((_e1010 ^ (_e1010 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e1028 ^ (_e1028 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e885.x), _e885.y), _e885.z) * 0.35f)) - 0.5f) * mix(0.8f, 2.2f, _e699))));
                break;
            }
        }
        let _e1050 = phi_40952_;
        let _e1052 = local_50;
        let _e15159 = local_146;
        phi_41989_ = _e15159;
        phi_41915_ = _e1050;
        phi_41326_ = mix(_e662, ((_e627 * _e1052) * mix(vec3<f32>(1f, 1f, 1f), (_e632 * 2f), vec3<f32>(0.5f, 0.5f, 0.5f))), vec3(_e1050));
    }
    let _e1060 = phi_41989_;
    let _e1062 = phi_41915_;
    let _e1064 = phi_41326_;
    let _e1065 = global_12;
    let _e1066 = normalize(_e1065);
    let _e1069 = global_11.member_6[3u];
    let _e1070 = (_e1069 < -0.5f);
    phi_41798_ = vec4<f32>(0.5f, 0.5f, 1f, 1f);
    phi_40966_ = _e623;
    phi_40958_ = _e1066;
    if _e1070 {
        let _e1071 = textureSample(global_30, global_8, _e453);
        let _e1072 = global_13;
        let _e1073 = _e1072.xyz;
        let _e1076 = (_e1073 - (_e1066 * dot(_e1066, _e1073)));
        phi_40957_ = _e1066;
        if (dot(_e1076, _e1076) > 0.000000000001f) {
            let _e1079 = normalize(_e1076);
            let _e1082 = global_13[3u];
            phi_40957_ = normalize((((_e1079 * ((_e1071.x * 2f) - 1f)) + ((cross(_e1066, _e1079) * select(1f, -1f, (_e1082 < 0f))) * ((_e1071.y * 2f) - 1f))) + (_e1066 * ((_e1071.z * 2f) - 1f))));
        }
        let _e1102 = phi_40957_;
        phi_40984_ = _e623;
        if _e471 {
            let _e1103 = global_15;
            let _e1104 = global_16;
            let _e1105 = global_17;
            phi_40984_ = normalize((transpose(mat3x3<f32>(_e1103, _e1104, _e1105)) * _e1102));
        }
        let _e1111 = phi_40984_;
        phi_41798_ = _e1071;
        phi_40966_ = _e1111;
        phi_40958_ = _e1102;
    }
    let _e1113 = phi_41798_;
    let _e1115 = phi_40966_;
    let _e1117 = phi_40958_;
    let _e1120 = global_11.member_6[1u];
    let _e1121 = (_e1120 > 0.5f);
    if (_e1121 && _e471) {
        let _e1125 = global_11.member_7[1u];
        let _e1128 = ((_e1125 > 0.5f) && (_e1125 < 1.5f));
        let _e1130 = sign((_e1115 + vec3<f32>(0.000001f, 0.000001f, 0.000001f)));
        phi_41090_ = vec3<f32>(0f, 0f, 0f);
        if (_e621.x > 0f) {
            let _e1133 = vec3(_e1128);
            let _e1134 = select(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), _e1133);
            let _e1135 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), _e1133);
            let _e1137 = vec3<f32>(_e1130.x, 0f, 0f);
            let _e1140 = textureSampleGrad(global_18, global_8, _e619, _e617.xy, _e617.zw);
            let _e1143 = global_11.member_6[2u];
            if (_e1143 > 0.5f) {
                if (_e1143 > 1.5f) {
                    phi_41039_ = _e1140.xw;
                } else {
                    phi_41039_ = _e1140.xy;
                }
                let _e1149 = phi_41039_;
                let _e1151 = ((_e1149 * 2f) - vec2<f32>(1f, 1f));
                phi_41040_ = vec3<f32>(_e1151.x, _e1151.y, sqrt(clamp((1f - dot(_e1151, _e1151)), 0f, 1f)));
            } else {
                phi_41040_ = ((_e1140.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1163 = phi_41040_;
            let _e1166 = global_11.member_4[2u];
            let _e1168 = (_e1163.xy * _e1166);
            let _e1173 = vec3<f32>(_e1168.x, _e1163.y, _e1163.z);
            let _e1183 = (vec3<f32>(dot(_e1115, _e1134), dot(_e1115, _e1135), dot(_e1115, _e1137)) + vec3<f32>(0f, 0f, 1f));
            let _e1184 = (vec3<f32>(_e1173.x, _e1168.y, _e1173.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1190 = (((_e1183 * dot(_e1183, _e1184)) / vec3(_e1183.z)) - _e1184);
            phi_41090_ = ((((_e1134 * _e1190.x) + (_e1135 * _e1190.y)) + (_e1137 * _e1190.z)) * _e621.x);
        }
        let _e1201 = phi_41090_;
        phi_41139_ = _e1201;
        if (_e621.y > 0f) {
            let _e1205 = vec3((_e1125 > 1.5f));
            let _e1206 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 0f, 1f), _e1205);
            let _e1207 = select(vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), _e1205);
            let _e1209 = vec3<f32>(0f, _e1130.y, 0f);
            let _e1212 = textureSampleGrad(global_18, global_8, _e615, _e613.xy, _e613.zw);
            let _e1215 = global_11.member_6[2u];
            if (_e1215 > 0.5f) {
                if (_e1215 > 1.5f) {
                    phi_41083_ = _e1212.xw;
                } else {
                    phi_41083_ = _e1212.xy;
                }
                let _e1221 = phi_41083_;
                let _e1223 = ((_e1221 * 2f) - vec2<f32>(1f, 1f));
                phi_41084_ = vec3<f32>(_e1223.x, _e1223.y, sqrt(clamp((1f - dot(_e1223, _e1223)), 0f, 1f)));
            } else {
                phi_41084_ = ((_e1212.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1235 = phi_41084_;
            let _e1238 = global_11.member_4[2u];
            let _e1240 = (_e1235.xy * _e1238);
            let _e1245 = vec3<f32>(_e1240.x, _e1235.y, _e1235.z);
            let _e1255 = (vec3<f32>(dot(_e1115, _e1206), dot(_e1115, _e1207), dot(_e1115, _e1209)) + vec3<f32>(0f, 0f, 1f));
            let _e1256 = (vec3<f32>(_e1245.x, _e1240.y, _e1245.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1262 = (((_e1255 * dot(_e1255, _e1256)) / vec3(_e1255.z)) - _e1256);
            phi_41139_ = (_e1201 + ((((_e1206 * _e1262.x) + (_e1207 * _e1262.y)) + (_e1209 * _e1262.z)) * _e621.y));
        }
        let _e1274 = phi_41139_;
        phi_41140_ = _e1274;
        if (_e621.z > 0f) {
            let _e1277 = vec3(_e1128);
            let _e1278 = select(vec3<f32>(1f, 0f, 0f), vec3<f32>(0f, 1f, 0f), _e1277);
            let _e1279 = select(vec3<f32>(0f, 1f, 0f), vec3<f32>(-1f, 0f, 0f), _e1277);
            let _e1281 = vec3<f32>(0f, 0f, _e1130.z);
            let _e1284 = textureSampleGrad(global_18, global_8, _e611, _e609.xy, _e609.zw);
            let _e1287 = global_11.member_6[2u];
            if (_e1287 > 0.5f) {
                if (_e1287 > 1.5f) {
                    phi_41132_ = _e1284.xw;
                } else {
                    phi_41132_ = _e1284.xy;
                }
                let _e1293 = phi_41132_;
                let _e1295 = ((_e1293 * 2f) - vec2<f32>(1f, 1f));
                phi_41133_ = vec3<f32>(_e1295.x, _e1295.y, sqrt(clamp((1f - dot(_e1295, _e1295)), 0f, 1f)));
            } else {
                phi_41133_ = ((_e1284.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
            }
            let _e1307 = phi_41133_;
            let _e1310 = global_11.member_4[2u];
            let _e1312 = (_e1307.xy * _e1310);
            let _e1317 = vec3<f32>(_e1312.x, _e1307.y, _e1307.z);
            let _e1327 = (vec3<f32>(dot(_e1115, _e1278), dot(_e1115, _e1279), dot(_e1115, _e1281)) + vec3<f32>(0f, 0f, 1f));
            let _e1328 = (vec3<f32>(_e1317.x, _e1312.y, _e1317.z) * vec3<f32>(-1f, -1f, 1f));
            let _e1334 = (((_e1327 * dot(_e1327, _e1328)) / vec3(_e1327.z)) - _e1328);
            phi_41140_ = (_e1274 + ((((_e1278 * _e1334.x) + (_e1279 * _e1334.y)) + (_e1281 * _e1334.z)) * _e621.z));
        }
        let _e1346 = phi_41140_;
        let _e1347 = global_15;
        let _e1348 = global_16;
        let _e1349 = global_17;
        let _e1352 = cross(_e1347, _e1348);
        phi_41144_ = normalize(((mat3x3<f32>(cross(_e1348, _e1349), cross(_e1349, _e1347), _e1352) * _e1346) * select(1f, -1f, (dot(_e1352, _e1349) < 0f))));
    } else {
        phi_41145_ = _e1117;
        if _e1121 {
            let _e1360 = global_13;
            let _e1361 = _e1360.xyz;
            let _e1364 = (_e1361 - (_e1117 * dot(_e1117, _e1361)));
            phi_41146_ = _e1117;
            if (dot(_e1364, _e1364) > 0.000000000001f) {
                let _e1367 = normalize(_e1364);
                let _e1370 = global_13[3u];
                let _e1374 = textureSample(global_18, global_8, _e467);
                let _e1377 = global_11.member_6[2u];
                if (_e1377 > 0.5f) {
                    if (_e1377 > 1.5f) {
                        phi_40960_ = _e1374.xw;
                    } else {
                        phi_40960_ = _e1374.xy;
                    }
                    let _e1383 = phi_40960_;
                    let _e1385 = ((_e1383 * 2f) - vec2<f32>(1f, 1f));
                    phi_40961_ = vec3<f32>(_e1385.x, _e1385.y, sqrt(clamp((1f - dot(_e1385, _e1385)), 0f, 1f)));
                } else {
                    phi_40961_ = ((_e1374.xyz * 2f) - vec3<f32>(1f, 1f, 1f));
                }
                let _e1397 = phi_40961_;
                let _e1400 = global_11.member_4[2u];
                let _e1402 = (_e1397.xy * _e1400);
                phi_41146_ = normalize((((_e1367 * _e1402.x) + ((cross(_e1117, _e1367) * select(1f, -1f, (_e1370 < 0f))) * _e1402.y)) + (_e1117 * _e1397.z)));
            }
            let _e1413 = phi_41146_;
            phi_41145_ = _e1413;
        }
        let _e1415 = phi_41145_;
        phi_41144_ = _e1415;
    }
    let _e1417 = phi_41144_;
    let _e1420 = global_11.member_5[3u];
    let _e1421 = (_e1420 > 0.5f);
    if _e1421 {
        let _e1424 = global_11.member_1[2u];
        phi_41141_ = clamp(_e1424, 0f, 1f);
    } else {
        phi_41141_ = 0f;
    }
    let _e1427 = phi_41141_;
    phi_7597_ = _e1421;
    if _e1421 {
        let _e1428 = global_26;
        phi_7597_ = !(_e1428);
    }
    let _e1431 = phi_7597_;
    phi_41256_ = _e1417;
    if (_e1431 && (_e1427 <= 0f)) {
        phi_41256_ = -(_e1417);
    }
    let _e1436 = phi_41256_;
    let _e1438 = global.member_4;
    let _e1440 = normalize(_e1438.xyz);
    let _e1442 = global.member_6;
    let _e1443 = _e1442.xyz;
    let _e1444 = global_20;
    let _e1445 = (_e1443 - _e1444);
    let _e1446 = normalize(_e1445);
    let _e1448 = normalize((_e1440 + _e1446));
    let _e1449 = global_26;
    let _e1451 = (_e1066 * select(-1f, 1f, _e1449));
    let _e1453 = global_31[0u];
    let _e1454 = (_e1453 > 0.5f);
    let _e1457 = global.member_5[3u];
    phi_42098_ = 1f;
    phi_42055_ = _e1064;
    if ((_e1457 > 0.5f) && _e1454) {
        switch bitcast<i32>(0u) {
            default: {
                let _e1463 = global.member_21[0u];
                let _e1464 = i32(_e1463);
                let _e1466 = global.member_20;
                let _e1471 = global.member_20[3u];
                let _e1472 = (dot(_e1466.xyz, _e1444) + _e1471);
                phi_41147_ = 0i;
                local_70 = _e1472;
                local_71 = _e1472;
                local_72 = _e1472;
                loop {
                    let _e1474 = phi_41147_;
                    local_51 = _e1474;
                    local_52 = _e1474;
                    local_53 = _e1474;
                    local_54 = _e1474;
                    local_55 = _e1474;
                    local_56 = _e1474;
                    local_57 = _e1474;
                    local_62 = _e1474;
                    local_63 = _e1474;
                    local_64 = _e1474;
                    let _e1476 = (_e1474 < (_e1464 - 1i));
                    phi_9932_ = _e1476;
                    if _e1476 {
                        let _e1479 = global.member_16[_e1474];
                        phi_9932_ = (_e1472 > _e1479);
                    }
                    let _e1482 = phi_9932_;
                    if _e1482 {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        phi_41147_ = (_e1474 + 1i);
                    }
                }
                let _e1486 = local_51;
                let _e1488 = global.member_16[_e1486];
                if (_e1472 > _e1488) {
                    phi_41225_ = vec3<f32>(1f, 1f, 1f);
                    phi_41224_ = 1f;
                    break;
                }
                let _e1490 = dot(_e1451, _e1440);
                let _e1494 = sqrt(max((1f - (_e1490 * _e1490)), 0f));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1498 = global.member_25[2u];
                        let _e1499 = (_e1498 <= 0f);
                        local_58 = _e1498;
                        local_65 = _e1499;
                        local_66 = _e1498;
                        if _e1499 {
                            let _e1502 = global.member_22[2u];
                            phi_41149_ = _e1502;
                            break;
                        }
                        let _e1505 = global.member_14[0i];
                        let _e1508 = local_52;
                        let _e1510 = global.member_14[_e1508];
                        let _e1530 = global.member_25[3u];
                        phi_41149_ = max((_e1530 * (length(vec3<f32>(_e1510[0].x, _e1510[1].x, _e1510[2].x)) / length(vec3<f32>(_e1505[0].x, _e1505[1].x, _e1505[2].x)))), min(_e1530, 1f));
                        break;
                    }
                }
                let _e1535 = phi_41149_;
                let _e1538 = local_53;
                let _e1540 = global.member_18[_e1538];
                let _e1545 = (_e1444 + (_e1451 * (_e1540 * (1f + (_e1535 * _e1494)))));
                switch bitcast<i32>(0u) {
                    default: {
                        let _e1549 = local_54;
                        let _e1551 = global.member_14[_e1549];
                        let _e1556 = (_e1551 * vec4<f32>(_e1545.x, _e1545.y, _e1545.z, 1f));
                        let _e1558 = (_e1556.x < 0f);
                        phi_10122_ = _e1558;
                        if !(_e1558) {
                            phi_10122_ = (_e1556.x > 1f);
                        }
                        let _e1562 = phi_10122_;
                        phi_10129_ = _e1562;
                        if !(_e1562) {
                            phi_10129_ = (_e1556.y < 0f);
                        }
                        let _e1567 = phi_10129_;
                        phi_10136_ = _e1567;
                        if !(_e1567) {
                            phi_10136_ = (_e1556.y > 1f);
                        }
                        let _e1572 = phi_10136_;
                        if _e1572 {
                            phi_41167_ = 1f;
                            break;
                        }
                        let _e1574 = local_55;
                        let _e1578 = local_56;
                        let _e1584 = global.member_23;
                        let _e1585 = _e1584.xy;
                        let _e1586 = (vec2<f32>(f32((_e1574 & 1i)), f32((_e1578 >> bitcast<u32>(1i)))) * _e1585);
                        let _e1591 = local_57;
                        let _e1593 = global.member_19[_e1591];
                        let _e1594 = (min(_e1556.z, 1f) - _e1593);
                        let _e1597 = (_e1586 + (_e1556.xy * _e1585));
                        let _e1599 = global.member_22;
                        let _e1600 = _e1599.xy;
                        let _e1601 = (_e1600 * 0.5f);
                        let _e1602 = (_e1586 + _e1601);
                        let _e1604 = ((_e1586 + _e1585) - _e1601);
                        let _e1609 = vec4<f32>(_e1602.x, _e1602.y, _e1604.x, _e1604.y);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1612 = local_58;
                                let _e1613 = i32(_e1612);
                                if (_e1613 > 0i) {
                                    let _e1616 = global_3;
                                    let _e1620 = global.member_10[3u];
                                    let _e1628 = (fract((52.982918f * fract(dot((_e1616.xy + vec2((5.588238f * _e1620))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                    phi_41166_ = vec2<f32>(cos(_e1628), sin(_e1628));
                                    phi_41164_ = 0f;
                                    phi_41163_ = 0f;
                                    phi_41162_ = 0i;
                                    loop {
                                        let _e1635 = phi_41166_;
                                        let _e1637 = phi_41164_;
                                        let _e1639 = phi_41163_;
                                        let _e1641 = phi_41162_;
                                        local_59 = _e1639;
                                        local_60 = _e1637;
                                        if (_e1641 < _e1613) {
                                            continue;
                                        } else {
                                            break;
                                        }
                                        continuing {
                                            let _e1645 = ((f32(_e1641) + 0.5f) * (1f / f32(_e1613)));
                                            let _e1649 = (1f - (0.5f * _e1645));
                                            let _e1654 = clamp((_e1597 + ((_e1635 * sqrt(_e1645)) * (_e1600 * _e1535))), _e1609.xy, _e1609.zw);
                                            let _e1659 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1654.x, _e1654.y, _e1594).xy, _e1594);
                                            phi_41166_ = vec2<f32>(((_e1635.x * -0.7373688f) - (_e1635.y * 0.6754903f)), ((_e1635.x * 0.6754903f) + (_e1635.y * -0.7373688f)));
                                            phi_41164_ = (_e1637 + _e1649);
                                            phi_41163_ = (_e1639 + (_e1649 * _e1659));
                                            phi_41162_ = (_e1641 + 1i);
                                        }
                                    }
                                    let _e1674 = local_59;
                                    let _e1676 = local_60;
                                    phi_41165_ = (_e1674 / _e1676);
                                    break;
                                }
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1681 = global.member_22[2u];
                                        let _e1682 = i32(_e1681);
                                        if (_e1682 <= 0i) {
                                            let _e1686 = clamp(_e1597, _e1609.xy, _e1609.zw);
                                            let _e1691 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1686.x, _e1686.y, _e1594).xy, _e1594);
                                            phi_41161_ = _e1691;
                                            break;
                                        }
                                        let _e1693 = ((_e1597 / _e1600) + vec2<f32>(0.5f, 0.5f));
                                        let _e1694 = floor(_e1693);
                                        let _e1695 = (_e1693 - _e1694);
                                        let _e1697 = (_e1682 == 1i);
                                        if _e1697 {
                                            let _e1698 = (_e1695 * 2f);
                                            local_46[0i] = (vec2<f32>(3f, 3f) - _e1698);
                                            local_46[1i] = (vec2<f32>(1f, 1f) + _e1698);
                                            let _e1704 = local_46[0i];
                                            local_47[0i] = (((vec2<f32>(2f, 2f) - _e1695) / _e1704) - vec2<f32>(1f, 1f));
                                            let _e1708 = local_46[1i];
                                            local_47[1i] = ((_e1695 / _e1708) + vec2<f32>(1f, 1f));
                                        } else {
                                            let _e1712 = (_e1695 * 3f);
                                            local_46[0i] = (vec2<f32>(4f, 4f) - _e1712);
                                            local_46[1i] = vec2<f32>(7f, 7f);
                                            local_46[2i] = (vec2<f32>(1f, 1f) + _e1712);
                                            let _e1720 = local_46[0i];
                                            local_47[0i] = (((vec2<f32>(3f, 3f) - (_e1695 * 2f)) / _e1720) - vec2<f32>(2f, 2f));
                                            let _e1725 = local_46[1i];
                                            local_47[1i] = ((vec2<f32>(3f, 3f) + _e1695) / _e1725);
                                            let _e1728 = local_46[2i];
                                            local_47[2i] = ((_e1695 / _e1728) + vec2<f32>(2f, 2f));
                                        }
                                        let _e1733 = select(3i, 2i, _e1697);
                                        phi_41154_ = 0f;
                                        phi_41151_ = 0i;
                                        loop {
                                            let _e1735 = phi_41154_;
                                            let _e1737 = phi_41151_;
                                            local_61 = _e1735;
                                            if (_e1737 < _e1733) {
                                                phi_41160_ = _e1735;
                                                phi_41157_ = 0i;
                                                loop {
                                                    let _e1740 = phi_41160_;
                                                    let _e1742 = phi_41157_;
                                                    local_147 = _e1740;
                                                    if (_e1742 < _e1733) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e1746 = local_47[_e1742][0u];
                                                        let _e1749 = local_47[_e1737][1u];
                                                        let _e1755 = clamp((_e1600 * ((_e1694 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e1746, _e1749))), _e1609.xy, _e1609.zw);
                                                        let _e1758 = local_46[_e1742][0u];
                                                        let _e1761 = local_46[_e1737][1u];
                                                        let _e1767 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1755.x, _e1755.y, _e1594).xy, _e1594);
                                                        phi_41160_ = (_e1740 + ((_e1758 * _e1761) * _e1767));
                                                        phi_41157_ = (_e1742 + 1i);
                                                    }
                                                }
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15206 = local_147;
                                                phi_41154_ = _e15206;
                                                phi_41151_ = (_e1737 + 1i);
                                            }
                                        }
                                        let _e1773 = local_61;
                                        phi_41161_ = (_e1773 * select(0.0069444445f, 0.0625f, _e1697));
                                        break;
                                    }
                                }
                                let _e1776 = phi_41161_;
                                phi_41165_ = _e1776;
                                break;
                            }
                        }
                        let _e1778 = phi_41165_;
                        phi_41167_ = _e1778;
                        break;
                    }
                }
                let _e1780 = phi_41167_;
                local_48 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                let _e1782 = local_62;
                let _e1784 = local_48[_e1782];
                let _e1787 = local_63;
                let _e1789 = global.member_17[_e1787];
                phi_41222_ = _e1780;
                phi_41219_ = _e1784;
                if (_e1472 > _e1789) {
                    let _e1793 = ((_e1472 - _e1789) / (_e1488 - _e1789));
                    let _e1795 = local_64;
                    let _e1796 = (_e1795 + 1i);
                    if (_e1796 < _e1464) {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1800 = local_65;
                                if _e1800 {
                                    let _e1803 = global.member_22[2u];
                                    phi_41178_ = _e1803;
                                    break;
                                }
                                let _e1806 = global.member_14[0i];
                                let _e1809 = global.member_14[_e1796];
                                let _e1829 = global.member_25[3u];
                                phi_41178_ = max((_e1829 * (length(vec3<f32>(_e1809[0].x, _e1809[1].x, _e1809[2].x)) / length(vec3<f32>(_e1806[0].x, _e1806[1].x, _e1806[2].x)))), min(_e1829, 1f));
                                break;
                            }
                        }
                        let _e1834 = phi_41178_;
                        let _e1837 = global.member_18[_e1796];
                        let _e1842 = (_e1444 + (_e1451 * (_e1837 * (1f + (_e1834 * _e1494)))));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e1846 = global.member_14[_e1796];
                                let _e1851 = (_e1846 * vec4<f32>(_e1842.x, _e1842.y, _e1842.z, 1f));
                                let _e1853 = (_e1851.x < 0f);
                                phi_10608_ = _e1853;
                                if !(_e1853) {
                                    phi_10608_ = (_e1851.x > 1f);
                                }
                                let _e1857 = phi_10608_;
                                phi_10615_ = _e1857;
                                if !(_e1857) {
                                    phi_10615_ = (_e1851.y < 0f);
                                }
                                let _e1862 = phi_10615_;
                                phi_10622_ = _e1862;
                                if !(_e1862) {
                                    phi_10622_ = (_e1851.y > 1f);
                                }
                                let _e1867 = phi_10622_;
                                if _e1867 {
                                    phi_41197_ = 1f;
                                    break;
                                }
                                let _e1875 = global.member_23;
                                let _e1876 = _e1875.xy;
                                let _e1877 = (vec2<f32>(f32((_e1796 & 1i)), f32((_e1796 >> bitcast<u32>(1i)))) * _e1876);
                                let _e1882 = global.member_19[_e1796];
                                let _e1883 = (min(_e1851.z, 1f) - _e1882);
                                let _e1886 = (_e1877 + (_e1851.xy * _e1876));
                                let _e1888 = global.member_22;
                                let _e1889 = _e1888.xy;
                                let _e1890 = (_e1889 * 0.5f);
                                let _e1891 = (_e1877 + _e1890);
                                let _e1893 = ((_e1877 + _e1876) - _e1890);
                                let _e1898 = vec4<f32>(_e1891.x, _e1891.y, _e1893.x, _e1893.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e1901 = local_66;
                                        let _e1902 = i32(_e1901);
                                        if (_e1902 > 0i) {
                                            let _e1905 = global_3;
                                            let _e1909 = global.member_10[3u];
                                            let _e1917 = (fract((52.982918f * fract(dot((_e1905.xy + vec2((5.588238f * _e1909))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_41196_ = vec2<f32>(cos(_e1917), sin(_e1917));
                                            phi_41194_ = 0f;
                                            phi_41193_ = 0f;
                                            phi_41192_ = 0i;
                                            loop {
                                                let _e1924 = phi_41196_;
                                                let _e1926 = phi_41194_;
                                                let _e1928 = phi_41193_;
                                                let _e1930 = phi_41192_;
                                                local_67 = _e1928;
                                                local_68 = _e1926;
                                                if (_e1930 < _e1902) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e1934 = ((f32(_e1930) + 0.5f) * (1f / f32(_e1902)));
                                                    let _e1938 = (1f - (0.5f * _e1934));
                                                    let _e1943 = clamp((_e1886 + ((_e1924 * sqrt(_e1934)) * (_e1889 * _e1834))), _e1898.xy, _e1898.zw);
                                                    let _e1948 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1943.x, _e1943.y, _e1883).xy, _e1883);
                                                    phi_41196_ = vec2<f32>(((_e1924.x * -0.7373688f) - (_e1924.y * 0.6754903f)), ((_e1924.x * 0.6754903f) + (_e1924.y * -0.7373688f)));
                                                    phi_41194_ = (_e1926 + _e1938);
                                                    phi_41193_ = (_e1928 + (_e1938 * _e1948));
                                                    phi_41192_ = (_e1930 + 1i);
                                                }
                                            }
                                            let _e1963 = local_67;
                                            let _e1965 = local_68;
                                            phi_41195_ = (_e1963 / _e1965);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e1970 = global.member_22[2u];
                                                let _e1971 = i32(_e1970);
                                                if (_e1971 <= 0i) {
                                                    let _e1975 = clamp(_e1886, _e1898.xy, _e1898.zw);
                                                    let _e1980 = textureSampleCompare(global_2, global_1, vec3<f32>(_e1975.x, _e1975.y, _e1883).xy, _e1883);
                                                    phi_41191_ = _e1980;
                                                    break;
                                                }
                                                let _e1982 = ((_e1886 / _e1889) + vec2<f32>(0.5f, 0.5f));
                                                let _e1983 = floor(_e1982);
                                                let _e1984 = (_e1982 - _e1983);
                                                let _e1986 = (_e1971 == 1i);
                                                if _e1986 {
                                                    let _e1987 = (_e1984 * 2f);
                                                    local_44[0i] = (vec2<f32>(3f, 3f) - _e1987);
                                                    local_44[1i] = (vec2<f32>(1f, 1f) + _e1987);
                                                    let _e1993 = local_44[0i];
                                                    local_45[0i] = (((vec2<f32>(2f, 2f) - _e1984) / _e1993) - vec2<f32>(1f, 1f));
                                                    let _e1997 = local_44[1i];
                                                    local_45[1i] = ((_e1984 / _e1997) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e2001 = (_e1984 * 3f);
                                                    local_44[0i] = (vec2<f32>(4f, 4f) - _e2001);
                                                    local_44[1i] = vec2<f32>(7f, 7f);
                                                    local_44[2i] = (vec2<f32>(1f, 1f) + _e2001);
                                                    let _e2009 = local_44[0i];
                                                    local_45[0i] = (((vec2<f32>(3f, 3f) - (_e1984 * 2f)) / _e2009) - vec2<f32>(2f, 2f));
                                                    let _e2014 = local_44[1i];
                                                    local_45[1i] = ((vec2<f32>(3f, 3f) + _e1984) / _e2014);
                                                    let _e2017 = local_44[2i];
                                                    local_45[2i] = ((_e1984 / _e2017) + vec2<f32>(2f, 2f));
                                                }
                                                let _e2022 = select(3i, 2i, _e1986);
                                                phi_41184_ = 0f;
                                                phi_41181_ = 0i;
                                                loop {
                                                    let _e2024 = phi_41184_;
                                                    let _e2026 = phi_41181_;
                                                    local_69 = _e2024;
                                                    if (_e2026 < _e2022) {
                                                        phi_41190_ = _e2024;
                                                        phi_41187_ = 0i;
                                                        loop {
                                                            let _e2029 = phi_41190_;
                                                            let _e2031 = phi_41187_;
                                                            local_148 = _e2029;
                                                            if (_e2031 < _e2022) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e2035 = local_45[_e2031][0u];
                                                                let _e2038 = local_45[_e2026][1u];
                                                                let _e2044 = clamp((_e1889 * ((_e1983 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e2035, _e2038))), _e1898.xy, _e1898.zw);
                                                                let _e2047 = local_44[_e2031][0u];
                                                                let _e2050 = local_44[_e2026][1u];
                                                                let _e2056 = textureSampleCompare(global_2, global_1, vec3<f32>(_e2044.x, _e2044.y, _e1883).xy, _e1883);
                                                                phi_41190_ = (_e2029 + ((_e2047 * _e2050) * _e2056));
                                                                phi_41187_ = (_e2031 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15231 = local_148;
                                                        phi_41184_ = _e15231;
                                                        phi_41181_ = (_e2026 + 1i);
                                                    }
                                                }
                                                let _e2062 = local_69;
                                                phi_41191_ = (_e2062 * select(0.0069444445f, 0.0625f, _e1986));
                                                break;
                                            }
                                        }
                                        let _e2065 = phi_41191_;
                                        phi_41195_ = _e2065;
                                        break;
                                    }
                                }
                                let _e2067 = phi_41195_;
                                phi_41197_ = _e2067;
                                break;
                            }
                        }
                        let _e2069 = phi_41197_;
                        local_49 = array<vec3<f32>, 4>(vec3<f32>(1f, 0.45f, 0.45f), vec3<f32>(0.45f, 1f, 0.45f), vec3<f32>(0.5f, 0.6f, 1f), vec3<f32>(1f, 1f, 0.4f));
                        let _e2072 = local_49[_e1796];
                        phi_41223_ = mix(_e1780, _e2069, _e1793);
                        phi_41220_ = mix(_e1784, _e2072, vec3(_e1793));
                    } else {
                        phi_41223_ = mix(_e1780, 1f, _e1793);
                        phi_41220_ = _e1784;
                    }
                    let _e2077 = phi_41223_;
                    let _e2079 = phi_41220_;
                    phi_41222_ = _e2077;
                    phi_41219_ = _e2079;
                }
                let _e2081 = phi_41222_;
                let _e2083 = phi_41219_;
                let _e2086 = global.member_22[3u];
                phi_41225_ = select(vec3<f32>(1f, 1f, 1f), _e2083, vec3((_e2086 > 0.5f)));
                phi_41224_ = _e2081;
                break;
            }
        }
        let _e2091 = phi_41225_;
        let _e2093 = phi_41224_;
        phi_42099_ = _e2093;
        if (_e2093 > 0f) {
            switch bitcast<i32>(0u) {
                default: {
                    let _e2097 = smoothstep(0f, 0.05f, dot(_e1436, _e1440));
                    let _e2100 = global.member_21[1u];
                    if ((_e2100 < 0.5f) || (_e2097 <= 0f)) {
                        phi_41305_ = 1f;
                        break;
                    }
                    let _e2106 = global.member_24[3u];
                    let _e2107 = i32(_e2106);
                    let _e2108 = global_3;
                    let _e2110 = vec2<i32>(_e2108.xy);
                    let _e2120 = i32(_e2100);
                    let _e2122 = local_70;
                    let _e2126 = local_71;
                    phi_41285_ = 0f;
                    phi_41284_ = 255f;
                    phi_41283_ = 0f;
                    phi_41282_ = -1i;
                    phi_41292_ = (0.1f * _e2126);
                    loop {
                        let _e2129 = phi_41285_;
                        let _e2131 = phi_41284_;
                        let _e2133 = phi_41283_;
                        let _e2135 = phi_41282_;
                        let _e2137 = phi_41292_;
                        local_73 = _e2133;
                        local_74 = _e2133;
                        local_75 = _e2129;
                        local_76 = _e2131;
                        if (_e2135 <= 1i) {
                            phi_41300_ = _e2133;
                            phi_41296_ = _e2129;
                            phi_41291_ = _e2137;
                            phi_41287_ = -1i;
                            phi_44525_ = _e2131;
                            loop {
                                let _e2140 = phi_41300_;
                                let _e2142 = phi_41296_;
                                let _e2144 = phi_41291_;
                                let _e2146 = phi_41287_;
                                let _e2148 = phi_44525_;
                                local_149 = _e2142;
                                local_150 = _e2148;
                                local_151 = _e2140;
                                local_152 = _e2144;
                                if (_e2146 <= 1i) {
                                    let _e2151 = ((_e2110 >> bitcast<vec2<u32>>(vec2(_e2107))) + vec2<i32>(_e2146, _e2135));
                                    let _e2153 = (_e2151.x < 0i);
                                    phi_11111_ = _e2153;
                                    if !(_e2153) {
                                        phi_11111_ = (_e2151.y < 0i);
                                    }
                                    let _e2158 = phi_11111_;
                                    phi_11119_ = _e2158;
                                    if !(_e2158) {
                                        phi_11119_ = (_e2151.x >= _e2120);
                                    }
                                    let _e2162 = phi_11119_;
                                    if _e2162 {
                                        phi_44537_ = _e2140;
                                        phi_44536_ = _e2142;
                                        phi_44534_ = _e2144;
                                        phi_44526_ = _e2148;
                                        continue;
                                    }
                                    let _e2167 = max((vec2<f32>(1.5f, 1.5f) - abs(((vec2<f32>(_e2110) / vec2(f32((1i << bitcast<u32>(_e2107))))) - vec2<f32>(_e2151)))), vec2<f32>(0f, 0f));
                                    let _e2170 = (_e2167.x * _e2167.y);
                                    let _e2176 = global_4.member[((_e2151.y * _e2120) + _e2151.x)];
                                    let _e2180 = local_72;
                                    let _e2182 = abs((bitcast<f32>((_e2176 & 4294967040u)) - _e2180));
                                    let _e2183 = (_e2182 < _e2144);
                                    phi_44529_ = _e2148;
                                    if _e2183 {
                                        phi_44529_ = f32((_e2176 & 255u));
                                    }
                                    let _e2187 = phi_44529_;
                                    let _e2188 = select(_e2144, _e2182, _e2183);
                                    if ((_e2170 <= 0f) || (_e2182 > ((0.005f * _e2122) + 0.001f))) {
                                        phi_44537_ = _e2140;
                                        phi_44536_ = _e2142;
                                        phi_44534_ = _e2188;
                                        phi_44526_ = _e2187;
                                        continue;
                                    }
                                    phi_44537_ = (_e2140 + _e2170);
                                    phi_44536_ = (_e2142 + (_e2170 * f32((_e2176 & 255u))));
                                    phi_44534_ = _e2188;
                                    phi_44526_ = _e2187;
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e2198 = phi_44537_;
                                    let _e2200 = phi_44536_;
                                    let _e2202 = phi_44534_;
                                    let _e2204 = phi_44526_;
                                    phi_41300_ = _e2198;
                                    phi_41296_ = _e2200;
                                    phi_41291_ = _e2202;
                                    phi_41287_ = (_e2146 + 1i);
                                    phi_44525_ = _e2204;
                                }
                            }
                            continue;
                        } else {
                            break;
                        }
                        continuing {
                            let _e15249 = local_149;
                            phi_41285_ = _e15249;
                            let _e15252 = local_150;
                            phi_41284_ = _e15252;
                            let _e15255 = local_151;
                            phi_41283_ = _e15255;
                            phi_41282_ = (_e2135 + 1i);
                            let _e15259 = local_152;
                            phi_41292_ = _e15259;
                        }
                    }
                    let _e2208 = local_73;
                    if (_e2208 > 0f) {
                        let _e2211 = local_74;
                        let _e2214 = local_75;
                        phi_41286_ = (_e2214 / (255f * _e2211));
                    } else {
                        let _e2217 = local_76;
                        phi_41286_ = (_e2217 * 0.003921569f);
                    }
                    let _e2220 = phi_41286_;
                    phi_41305_ = mix(1f, _e2220, _e2097);
                    break;
                }
            }
            let _e2223 = phi_41305_;
            phi_42099_ = (_e2093 * _e2223);
        }
        let _e2226 = phi_42099_;
        phi_42098_ = _e2226;
        phi_42055_ = (_e1064 * _e2091);
    }
    let _e2229 = phi_42098_;
    let _e2231 = phi_42055_;
    let _e2233 = global.member_5;
    let _e2237 = global.member_4[3u];
    let _e2238 = (_e2233.xyz * _e2237);
    if (_e1069 > 0.5f) {
        phi_41745_ = 1f;
    } else {
        let _e2242 = global_11.member_4[3u];
        if _e471 {
            phi_41638_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e621.x > 0f) {
                let _e2247 = textureSampleGrad(global_30, global_8, _e619, _e617.xy, _e617.zw);
                phi_41638_ = (_e2247 * _e621.x);
            }
            let _e2250 = phi_41638_;
            phi_41742_ = _e2250;
            if (_e621.y > 0f) {
                let _e2255 = textureSampleGrad(global_30, global_8, _e615, _e613.xy, _e613.zw);
                phi_41742_ = (_e2250 + (_e2255 * _e621.y));
            }
            let _e2259 = phi_41742_;
            phi_41743_ = _e2259;
            if (_e621.z > 0f) {
                let _e2264 = textureSampleGrad(global_30, global_8, _e611, _e609.xy, _e609.zw);
                phi_41743_ = (_e2259 + (_e2264 * _e621.z));
            }
            let _e2268 = phi_41743_;
            phi_41744_ = _e2268;
        } else {
            let _e2269 = textureSample(global_30, global_8, _e467);
            phi_41744_ = _e2269;
        }
        let _e2271 = phi_41744_;
        phi_41745_ = (1f + (_e2242 * (_e2271.x - 1f)));
    }
    let _e2277 = phi_41745_;
    phi_41852_ = _e2277;
    if _e1070 {
        let _e2280 = global_11.member_4[3u];
        if _e471 {
            phi_41770_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e621.x > 0f) {
                let _e2285 = textureSampleGrad(global_32, global_8, _e619, _e617.xy, _e617.zw);
                phi_41770_ = (_e2285 * _e621.x);
            }
            let _e2288 = phi_41770_;
            phi_41782_ = _e2288;
            if (_e621.y > 0f) {
                let _e2293 = textureSampleGrad(global_32, global_8, _e615, _e613.xy, _e613.zw);
                phi_41782_ = (_e2288 + (_e2293 * _e621.y));
            }
            let _e2297 = phi_41782_;
            phi_41783_ = _e2297;
            if (_e621.z > 0f) {
                let _e2302 = textureSampleGrad(global_32, global_8, _e611, _e609.xy, _e609.zw);
                phi_41783_ = (_e2297 + (_e2302 * _e621.z));
            }
            let _e2306 = phi_41783_;
            phi_41784_ = _e2306;
        } else {
            let _e2307 = textureSample(global_32, global_8, _e467);
            phi_41784_ = _e2307;
        }
        let _e2309 = phi_41784_;
        phi_41852_ = ((1f + (_e2280 * (_e2309.x - 1f))) * _e1113.w);
    }
    let _e2317 = phi_41852_;
    let _e2319 = global_13[3u];
    let _e2320 = abs(_e2319);
    phi_42113_ = _e2317;
    if (_e2320 > 0f) {
        phi_42113_ = (_e2317 * min(_e2320, 1f));
    }
    let _e2325 = phi_42113_;
    if !(_e1421) {
        let _e2327 = dot(_e1436, _e1440);
        let _e2334 = global_11.member_1[3u];
        let _e2338 = global_11.member_1[2u];
        let _e2345 = global.member_29[0u];
        if (_e2345 > 0.5f) {
            let _e2348 = global.member_29;
            let _e2355 = ((_e2348.z * _e1436.x) - (_e2348.w * _e1436.z));
            let _e2359 = ((_e2348.w * _e1436.x) + (_e2348.z * _e1436.z));
            let _e2363 = (1.092548f * _e2355);
            local_43 = array<f32, 9>(0.282095f, (0.488603f * _e1436.y), (0.488603f * _e2359), (0.488603f * _e2355), (_e2363 * _e1436.y), ((1.092548f * _e1436.y) * _e2359), (0.315392f * (((3f * _e2359) * _e2359) - 1f)), (_e2363 * _e2359), (0.546274f * ((_e2355 * _e2355) - (_e1436.y * _e1436.y))));
            phi_43214_ = vec3<f32>(0f, 0f, 0f);
            phi_43213_ = 0i;
            loop {
                let _e2378 = phi_43214_;
                let _e2380 = phi_43213_;
                local_77 = _e2378;
                if (_e2380 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e2384 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e2380, 0i)), 0i);
                    let _e2387 = local_43[_e2380];
                    phi_43214_ = (_e2378 + (_e2384.xyz * _e2387));
                    phi_43213_ = (_e2380 + 1i);
                }
            }
            let _e2392 = local_77;
            let _e2396 = global.member_29[1u];
            phi_43215_ = (max(_e2392, vec3<f32>(0f, 0f, 0f)) * _e2396);
        } else {
            let _e2399 = global.member_9;
            let _e2402 = global.member_8;
            let _e2411 = global.member_8[3u];
            phi_43215_ = (mix(_e2399.xyz, _e2402.xyz, vec3(((_e1436.y * 0.5f) + 0.5f))) * _e2411);
        }
        let _e2414 = phi_43215_;
        let _e2420 = ((_e2231 * ((_e2414 * _e2325) + ((_e2238 * max(_e2327, 0f)) * _e2229))) + ((_e2238 * ((pow(max(dot(_e1436, _e1448), 0f), _e2334) * _e2338) * step(0f, _e2327))) * _e2229));
        let _e2423 = global.member_34[1u];
        phi_43374_ = _e2420;
        phi_43344_ = _e2414;
        if (_e2423 > 0.5f) {
            let _e2428 = global.member_34[0u];
            phi_43225_ = _e2414;
            phi_43224_ = 0i;
            loop {
                let _e2431 = phi_43225_;
                let _e2433 = phi_43224_;
                local_78 = _e2431;
                local_153 = _e2431;
                if (_e2433 < i32(_e2423)) {
                    let _e2436 = (8i * (i32(_e2428) + _e2433));
                    let _e2440 = global_6.member[(_e2436 + 3i)];
                    let _e2441 = bitcast<vec4<f32>>(_e2440);
                    let _e2444 = global_6.member[_e2436];
                    let _e2445 = bitcast<vec4<f32>>(_e2444);
                    let _e2449 = global_6.member[(_e2436 + 1i)];
                    let _e2450 = bitcast<vec4<f32>>(_e2449);
                    let _e2454 = global_6.member[(_e2436 + 2i)];
                    let _e2455 = bitcast<vec4<f32>>(_e2454);
                    let _e2456 = _e2445.xyz;
                    let _e2460 = _e2450.xyz;
                    let _e2464 = _e2455.xyz;
                    let _e2468 = vec3<f32>((dot(_e2456, _e1444) + _e2445.w), (dot(_e2460, _e1444) + _e2450.w), (dot(_e2464, _e1444) + _e2455.w));
                    let _e2469 = _e2441.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e2473 = (_e2469 - abs(_e2468));
                            let _e2478 = min(_e2473.x, min(_e2473.y, _e2473.z));
                            if (_e2478 <= 0f) {
                                phi_44518_ = 0f;
                                break;
                            }
                            if (_e2441.w <= 0f) {
                                phi_44518_ = 1f;
                                break;
                            }
                            let _e2482 = min((_e2478 / _e2441.w), 1f);
                            phi_44518_ = ((_e2482 * _e2482) * (3f - (2f * _e2482)));
                            break;
                        }
                    }
                    let _e2488 = phi_44518_;
                    if (_e2488 <= 0f) {
                        phi_44685_ = _e2431;
                        continue;
                    }
                    let _e2493 = global_6.member[(_e2436 + 4i)];
                    let _e2495 = bitcast<vec4<f32>>(_e2493).xyz;
                    let _e2499 = global_6.member[(_e2436 + 5i)];
                    let _e2500 = bitcast<vec4<f32>>(_e2499);
                    let _e2505 = global_6.member[(_e2436 + 6i)][0u];
                    let _e2506 = bitcast<i32>(_e2505);
                    let _e2507 = dot(_e2456, _e1436);
                    let _e2508 = dot(_e2460, _e1436);
                    let _e2509 = dot(_e2464, _e1436);
                    let _e2510 = vec3<f32>(_e2507, _e2508, _e2509);
                    let _e2516 = ((_e1444 + (_e1436 * _e2500.x)) + (_e1446 * _e2500.y));
                    let _e2531 = clamp(((((vec3<f32>((dot(_e2456, _e2516) + _e2445.w), (dot(_e2460, _e2516) + _e2450.w), (dot(_e2464, _e2516) + _e2455.w)) + _e2469) / max((_e2469 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e2495) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e2495 - vec3<f32>(1f, 1f, 1f)));
                    let _e2532 = vec3<i32>(_e2495);
                    let _e2536 = min(vec3<i32>(_e2531), max((_e2532 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e2538 = (_e2531 - vec3<f32>(_e2536));
                    let _e2539 = (0.488603f * _e2508);
                    let _e2540 = (0.488603f * _e2509);
                    let _e2541 = (0.488603f * _e2507);
                    let _e2542 = (1.092548f * _e2507);
                    let _e2543 = (_e2542 * _e2508);
                    let _e2545 = ((1.092548f * _e2508) * _e2509);
                    let _e2549 = (0.315392f * (((3f * _e2509) * _e2509) - 1f));
                    let _e2550 = (_e2542 * _e2509);
                    let _e2554 = (0.546274f * ((_e2507 * _e2507) - (_e2508 * _e2508)));
                    let _e2555 = (_e2532 - vec3<i32>(1i, 1i, 1i));
                    let _e2556 = min(_e2536, _e2555);
                    let _e2567 = (_e2506 + ((_e2556.x + (_e2532.x * (_e2556.y + (_e2532.y * _e2556.z)))) * 4i));
                    let _e2568 = (vec3<f32>(1f, 1f, 1f) - _e2538);
                    let _e2575 = ((((((vec3<f32>(_e2556) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2495) * _e2469) * 2f) - _e2469) - _e2468);
                    let _e2581 = (dot((_e2575 * inverseSqrt(max(dot(_e2575, _e2575), 0.0000000001f))), _e2510) + 1f);
                    let _e2584 = (_e2568.x * _e2568.y);
                    let _e2591 = (_e2567 + 3i);
                    let _e2595 = global_6.member[_e2591][1u];
                    let _e2600 = (((_e2584 * _e2568.z) * ((0.25f * (_e2581 * _e2581)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2595).y > 0.5f)));
                    let _e2603 = global_6.member[_e2567];
                    let _e2607 = global_6.member[(_e2567 + 1i)];
                    let _e2611 = global_6.member[(_e2567 + 2i)];
                    let _e2614 = global_6.member[_e2591];
                    let _e2616 = unpack2x16float(_e2603.x);
                    let _e2618 = unpack2x16float(_e2603.y);
                    let _e2620 = unpack2x16float(_e2603.z);
                    let _e2622 = unpack2x16float(_e2603.w);
                    let _e2624 = unpack2x16float(_e2607.x);
                    let _e2626 = unpack2x16float(_e2607.y);
                    let _e2628 = unpack2x16float(_e2607.z);
                    let _e2630 = unpack2x16float(_e2607.w);
                    let _e2632 = unpack2x16float(_e2611.x);
                    let _e2634 = unpack2x16float(_e2611.y);
                    let _e2636 = unpack2x16float(_e2611.z);
                    let _e2638 = unpack2x16float(_e2611.w);
                    let _e2640 = unpack2x16float(_e2614.x);
                    let _e2696 = ((((((((((vec3<f32>(_e2616.x, _e2616.y, _e2618.x) * 0.282095f) + (vec3<f32>(_e2618.y, _e2620.x, _e2620.y) * _e2539)) + (vec3<f32>(_e2622.x, _e2622.y, _e2624.x) * _e2540)) + (vec3<f32>(_e2624.y, _e2626.x, _e2626.y) * _e2541)) + (vec3<f32>(_e2628.x, _e2628.y, _e2630.x) * _e2543)) + (vec3<f32>(_e2630.y, _e2632.x, _e2632.y) * _e2545)) + (vec3<f32>(_e2634.x, _e2634.y, _e2636.x) * _e2549)) + (vec3<f32>(_e2636.y, _e2638.x, _e2638.y) * _e2550)) + (vec3<f32>(_e2640.x, _e2640.y, unpack2x16float(_e2614.y).x) * _e2554)) * _e2600);
                    let _e2702 = min((_e2536 + vec3<i32>(1i, 0i, 0i)), _e2555);
                    let _e2711 = (_e2506 + ((_e2702.x + (_e2532.x * (_e2702.y + (_e2532.y * _e2702.z)))) * 4i));
                    let _e2718 = ((((((vec3<f32>(_e2702) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2495) * _e2469) * 2f) - _e2469) - _e2468);
                    let _e2724 = (dot((_e2718 * inverseSqrt(max(dot(_e2718, _e2718), 0.0000000001f))), _e2510) + 1f);
                    let _e2726 = (_e2538.x * _e2568.y);
                    let _e2732 = (_e2711 + 3i);
                    let _e2736 = global_6.member[_e2732][1u];
                    let _e2741 = (((_e2726 * _e2568.z) * ((0.25f * (_e2724 * _e2724)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2736).y > 0.5f)));
                    let _e2744 = global_6.member[_e2711];
                    let _e2748 = global_6.member[(_e2711 + 1i)];
                    let _e2752 = global_6.member[(_e2711 + 2i)];
                    let _e2755 = global_6.member[_e2732];
                    let _e2757 = unpack2x16float(_e2744.x);
                    let _e2759 = unpack2x16float(_e2744.y);
                    let _e2761 = unpack2x16float(_e2744.z);
                    let _e2763 = unpack2x16float(_e2744.w);
                    let _e2765 = unpack2x16float(_e2748.x);
                    let _e2767 = unpack2x16float(_e2748.y);
                    let _e2769 = unpack2x16float(_e2748.z);
                    let _e2771 = unpack2x16float(_e2748.w);
                    let _e2773 = unpack2x16float(_e2752.x);
                    let _e2775 = unpack2x16float(_e2752.y);
                    let _e2777 = unpack2x16float(_e2752.z);
                    let _e2779 = unpack2x16float(_e2752.w);
                    let _e2781 = unpack2x16float(_e2755.x);
                    let _e2837 = ((((((((((vec3<f32>(_e2757.x, _e2757.y, _e2759.x) * 0.282095f) + (vec3<f32>(_e2759.y, _e2761.x, _e2761.y) * _e2539)) + (vec3<f32>(_e2763.x, _e2763.y, _e2765.x) * _e2540)) + (vec3<f32>(_e2765.y, _e2767.x, _e2767.y) * _e2541)) + (vec3<f32>(_e2769.x, _e2769.y, _e2771.x) * _e2543)) + (vec3<f32>(_e2771.y, _e2773.x, _e2773.y) * _e2545)) + (vec3<f32>(_e2775.x, _e2775.y, _e2777.x) * _e2549)) + (vec3<f32>(_e2777.y, _e2779.x, _e2779.y) * _e2550)) + (vec3<f32>(_e2781.x, _e2781.y, unpack2x16float(_e2755.y).x) * _e2554)) * _e2741);
                    let _e2844 = min((_e2536 + vec3<i32>(0i, 1i, 0i)), _e2555);
                    let _e2853 = (_e2506 + ((_e2844.x + (_e2532.x * (_e2844.y + (_e2532.y * _e2844.z)))) * 4i));
                    let _e2860 = ((((((vec3<f32>(_e2844) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2495) * _e2469) * 2f) - _e2469) - _e2468);
                    let _e2866 = (dot((_e2860 * inverseSqrt(max(dot(_e2860, _e2860), 0.0000000001f))), _e2510) + 1f);
                    let _e2868 = (_e2568.x * _e2538.y);
                    let _e2874 = (_e2853 + 3i);
                    let _e2878 = global_6.member[_e2874][1u];
                    let _e2883 = (((_e2868 * _e2568.z) * ((0.25f * (_e2866 * _e2866)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e2878).y > 0.5f)));
                    let _e2886 = global_6.member[_e2853];
                    let _e2890 = global_6.member[(_e2853 + 1i)];
                    let _e2894 = global_6.member[(_e2853 + 2i)];
                    let _e2897 = global_6.member[_e2874];
                    let _e2899 = unpack2x16float(_e2886.x);
                    let _e2901 = unpack2x16float(_e2886.y);
                    let _e2903 = unpack2x16float(_e2886.z);
                    let _e2905 = unpack2x16float(_e2886.w);
                    let _e2907 = unpack2x16float(_e2890.x);
                    let _e2909 = unpack2x16float(_e2890.y);
                    let _e2911 = unpack2x16float(_e2890.z);
                    let _e2913 = unpack2x16float(_e2890.w);
                    let _e2915 = unpack2x16float(_e2894.x);
                    let _e2917 = unpack2x16float(_e2894.y);
                    let _e2919 = unpack2x16float(_e2894.z);
                    let _e2921 = unpack2x16float(_e2894.w);
                    let _e2923 = unpack2x16float(_e2897.x);
                    let _e2979 = ((((((((((vec3<f32>(_e2899.x, _e2899.y, _e2901.x) * 0.282095f) + (vec3<f32>(_e2901.y, _e2903.x, _e2903.y) * _e2539)) + (vec3<f32>(_e2905.x, _e2905.y, _e2907.x) * _e2540)) + (vec3<f32>(_e2907.y, _e2909.x, _e2909.y) * _e2541)) + (vec3<f32>(_e2911.x, _e2911.y, _e2913.x) * _e2543)) + (vec3<f32>(_e2913.y, _e2915.x, _e2915.y) * _e2545)) + (vec3<f32>(_e2917.x, _e2917.y, _e2919.x) * _e2549)) + (vec3<f32>(_e2919.y, _e2921.x, _e2921.y) * _e2550)) + (vec3<f32>(_e2923.x, _e2923.y, unpack2x16float(_e2897.y).x) * _e2554)) * _e2883);
                    let _e2986 = min((_e2536 + vec3<i32>(1i, 1i, 0i)), _e2555);
                    let _e2995 = (_e2506 + ((_e2986.x + (_e2532.x * (_e2986.y + (_e2532.y * _e2986.z)))) * 4i));
                    let _e3002 = ((((((vec3<f32>(_e2986) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2495) * _e2469) * 2f) - _e2469) - _e2468);
                    let _e3008 = (dot((_e3002 * inverseSqrt(max(dot(_e3002, _e3002), 0.0000000001f))), _e2510) + 1f);
                    let _e3009 = (_e2538.x * _e2538.y);
                    let _e3015 = (_e2995 + 3i);
                    let _e3019 = global_6.member[_e3015][1u];
                    let _e3024 = (((_e3009 * _e2568.z) * ((0.25f * (_e3008 * _e3008)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3019).y > 0.5f)));
                    let _e3027 = global_6.member[_e2995];
                    let _e3031 = global_6.member[(_e2995 + 1i)];
                    let _e3035 = global_6.member[(_e2995 + 2i)];
                    let _e3038 = global_6.member[_e3015];
                    let _e3040 = unpack2x16float(_e3027.x);
                    let _e3042 = unpack2x16float(_e3027.y);
                    let _e3044 = unpack2x16float(_e3027.z);
                    let _e3046 = unpack2x16float(_e3027.w);
                    let _e3048 = unpack2x16float(_e3031.x);
                    let _e3050 = unpack2x16float(_e3031.y);
                    let _e3052 = unpack2x16float(_e3031.z);
                    let _e3054 = unpack2x16float(_e3031.w);
                    let _e3056 = unpack2x16float(_e3035.x);
                    let _e3058 = unpack2x16float(_e3035.y);
                    let _e3060 = unpack2x16float(_e3035.z);
                    let _e3062 = unpack2x16float(_e3035.w);
                    let _e3064 = unpack2x16float(_e3038.x);
                    let _e3120 = ((((((((((vec3<f32>(_e3040.x, _e3040.y, _e3042.x) * 0.282095f) + (vec3<f32>(_e3042.y, _e3044.x, _e3044.y) * _e2539)) + (vec3<f32>(_e3046.x, _e3046.y, _e3048.x) * _e2540)) + (vec3<f32>(_e3048.y, _e3050.x, _e3050.y) * _e2541)) + (vec3<f32>(_e3052.x, _e3052.y, _e3054.x) * _e2543)) + (vec3<f32>(_e3054.y, _e3056.x, _e3056.y) * _e2545)) + (vec3<f32>(_e3058.x, _e3058.y, _e3060.x) * _e2549)) + (vec3<f32>(_e3060.y, _e3062.x, _e3062.y) * _e2550)) + (vec3<f32>(_e3064.x, _e3064.y, unpack2x16float(_e3038.y).x) * _e2554)) * _e3024);
                    let _e3127 = min((_e2536 + vec3<i32>(0i, 0i, 1i)), _e2555);
                    let _e3136 = (_e2506 + ((_e3127.x + (_e2532.x * (_e3127.y + (_e2532.y * _e3127.z)))) * 4i));
                    let _e3143 = ((((((vec3<f32>(_e3127) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2495) * _e2469) * 2f) - _e2469) - _e2468);
                    let _e3149 = (dot((_e3143 * inverseSqrt(max(dot(_e3143, _e3143), 0.0000000001f))), _e2510) + 1f);
                    let _e3156 = (_e3136 + 3i);
                    let _e3160 = global_6.member[_e3156][1u];
                    let _e3165 = (((_e2584 * _e2538.z) * ((0.25f * (_e3149 * _e3149)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3160).y > 0.5f)));
                    let _e3168 = global_6.member[_e3136];
                    let _e3172 = global_6.member[(_e3136 + 1i)];
                    let _e3176 = global_6.member[(_e3136 + 2i)];
                    let _e3179 = global_6.member[_e3156];
                    let _e3181 = unpack2x16float(_e3168.x);
                    let _e3183 = unpack2x16float(_e3168.y);
                    let _e3185 = unpack2x16float(_e3168.z);
                    let _e3187 = unpack2x16float(_e3168.w);
                    let _e3189 = unpack2x16float(_e3172.x);
                    let _e3191 = unpack2x16float(_e3172.y);
                    let _e3193 = unpack2x16float(_e3172.z);
                    let _e3195 = unpack2x16float(_e3172.w);
                    let _e3197 = unpack2x16float(_e3176.x);
                    let _e3199 = unpack2x16float(_e3176.y);
                    let _e3201 = unpack2x16float(_e3176.z);
                    let _e3203 = unpack2x16float(_e3176.w);
                    let _e3205 = unpack2x16float(_e3179.x);
                    let _e3261 = ((((((((((vec3<f32>(_e3181.x, _e3181.y, _e3183.x) * 0.282095f) + (vec3<f32>(_e3183.y, _e3185.x, _e3185.y) * _e2539)) + (vec3<f32>(_e3187.x, _e3187.y, _e3189.x) * _e2540)) + (vec3<f32>(_e3189.y, _e3191.x, _e3191.y) * _e2541)) + (vec3<f32>(_e3193.x, _e3193.y, _e3195.x) * _e2543)) + (vec3<f32>(_e3195.y, _e3197.x, _e3197.y) * _e2545)) + (vec3<f32>(_e3199.x, _e3199.y, _e3201.x) * _e2549)) + (vec3<f32>(_e3201.y, _e3203.x, _e3203.y) * _e2550)) + (vec3<f32>(_e3205.x, _e3205.y, unpack2x16float(_e3179.y).x) * _e2554)) * _e3165);
                    let _e3268 = min((_e2536 + vec3<i32>(1i, 0i, 1i)), _e2555);
                    let _e3277 = (_e2506 + ((_e3268.x + (_e2532.x * (_e3268.y + (_e2532.y * _e3268.z)))) * 4i));
                    let _e3284 = ((((((vec3<f32>(_e3268) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2495) * _e2469) * 2f) - _e2469) - _e2468);
                    let _e3290 = (dot((_e3284 * inverseSqrt(max(dot(_e3284, _e3284), 0.0000000001f))), _e2510) + 1f);
                    let _e3296 = (_e3277 + 3i);
                    let _e3300 = global_6.member[_e3296][1u];
                    let _e3305 = (((_e2726 * _e2538.z) * ((0.25f * (_e3290 * _e3290)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3300).y > 0.5f)));
                    let _e3308 = global_6.member[_e3277];
                    let _e3312 = global_6.member[(_e3277 + 1i)];
                    let _e3316 = global_6.member[(_e3277 + 2i)];
                    let _e3319 = global_6.member[_e3296];
                    let _e3321 = unpack2x16float(_e3308.x);
                    let _e3323 = unpack2x16float(_e3308.y);
                    let _e3325 = unpack2x16float(_e3308.z);
                    let _e3327 = unpack2x16float(_e3308.w);
                    let _e3329 = unpack2x16float(_e3312.x);
                    let _e3331 = unpack2x16float(_e3312.y);
                    let _e3333 = unpack2x16float(_e3312.z);
                    let _e3335 = unpack2x16float(_e3312.w);
                    let _e3337 = unpack2x16float(_e3316.x);
                    let _e3339 = unpack2x16float(_e3316.y);
                    let _e3341 = unpack2x16float(_e3316.z);
                    let _e3343 = unpack2x16float(_e3316.w);
                    let _e3345 = unpack2x16float(_e3319.x);
                    let _e3401 = ((((((((((vec3<f32>(_e3321.x, _e3321.y, _e3323.x) * 0.282095f) + (vec3<f32>(_e3323.y, _e3325.x, _e3325.y) * _e2539)) + (vec3<f32>(_e3327.x, _e3327.y, _e3329.x) * _e2540)) + (vec3<f32>(_e3329.y, _e3331.x, _e3331.y) * _e2541)) + (vec3<f32>(_e3333.x, _e3333.y, _e3335.x) * _e2543)) + (vec3<f32>(_e3335.y, _e3337.x, _e3337.y) * _e2545)) + (vec3<f32>(_e3339.x, _e3339.y, _e3341.x) * _e2549)) + (vec3<f32>(_e3341.y, _e3343.x, _e3343.y) * _e2550)) + (vec3<f32>(_e3345.x, _e3345.y, unpack2x16float(_e3319.y).x) * _e2554)) * _e3305);
                    let _e3408 = min((_e2536 + vec3<i32>(0i, 1i, 1i)), _e2555);
                    let _e3417 = (_e2506 + ((_e3408.x + (_e2532.x * (_e3408.y + (_e2532.y * _e3408.z)))) * 4i));
                    let _e3424 = ((((((vec3<f32>(_e3408) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2495) * _e2469) * 2f) - _e2469) - _e2468);
                    let _e3430 = (dot((_e3424 * inverseSqrt(max(dot(_e3424, _e3424), 0.0000000001f))), _e2510) + 1f);
                    let _e3436 = (_e3417 + 3i);
                    let _e3440 = global_6.member[_e3436][1u];
                    let _e3445 = (((_e2868 * _e2538.z) * ((0.25f * (_e3430 * _e3430)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3440).y > 0.5f)));
                    let _e3448 = global_6.member[_e3417];
                    let _e3452 = global_6.member[(_e3417 + 1i)];
                    let _e3456 = global_6.member[(_e3417 + 2i)];
                    let _e3459 = global_6.member[_e3436];
                    let _e3461 = unpack2x16float(_e3448.x);
                    let _e3463 = unpack2x16float(_e3448.y);
                    let _e3465 = unpack2x16float(_e3448.z);
                    let _e3467 = unpack2x16float(_e3448.w);
                    let _e3469 = unpack2x16float(_e3452.x);
                    let _e3471 = unpack2x16float(_e3452.y);
                    let _e3473 = unpack2x16float(_e3452.z);
                    let _e3475 = unpack2x16float(_e3452.w);
                    let _e3477 = unpack2x16float(_e3456.x);
                    let _e3479 = unpack2x16float(_e3456.y);
                    let _e3481 = unpack2x16float(_e3456.z);
                    let _e3483 = unpack2x16float(_e3456.w);
                    let _e3485 = unpack2x16float(_e3459.x);
                    let _e3541 = ((((((((((vec3<f32>(_e3461.x, _e3461.y, _e3463.x) * 0.282095f) + (vec3<f32>(_e3463.y, _e3465.x, _e3465.y) * _e2539)) + (vec3<f32>(_e3467.x, _e3467.y, _e3469.x) * _e2540)) + (vec3<f32>(_e3469.y, _e3471.x, _e3471.y) * _e2541)) + (vec3<f32>(_e3473.x, _e3473.y, _e3475.x) * _e2543)) + (vec3<f32>(_e3475.y, _e3477.x, _e3477.y) * _e2545)) + (vec3<f32>(_e3479.x, _e3479.y, _e3481.x) * _e2549)) + (vec3<f32>(_e3481.y, _e3483.x, _e3483.y) * _e2550)) + (vec3<f32>(_e3485.x, _e3485.y, unpack2x16float(_e3459.y).x) * _e2554)) * _e3445);
                    let _e3548 = min((_e2536 + vec3<i32>(1i, 1i, 1i)), _e2555);
                    let _e3557 = (_e2506 + ((_e3548.x + (_e2532.x * (_e3548.y + (_e2532.y * _e3548.z)))) * 4i));
                    let _e3564 = ((((((vec3<f32>(_e3548) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e2495) * _e2469) * 2f) - _e2469) - _e2468);
                    let _e3570 = (dot((_e3564 * inverseSqrt(max(dot(_e3564, _e3564), 0.0000000001f))), _e2510) + 1f);
                    let _e3576 = (_e3557 + 3i);
                    let _e3580 = global_6.member[_e3576][1u];
                    let _e3585 = (((_e3009 * _e2538.z) * ((0.25f * (_e3570 * _e3570)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e3580).y > 0.5f)));
                    let _e3588 = global_6.member[_e3557];
                    let _e3592 = global_6.member[(_e3557 + 1i)];
                    let _e3596 = global_6.member[(_e3557 + 2i)];
                    let _e3599 = global_6.member[_e3576];
                    let _e3601 = unpack2x16float(_e3588.x);
                    let _e3603 = unpack2x16float(_e3588.y);
                    let _e3605 = unpack2x16float(_e3588.z);
                    let _e3607 = unpack2x16float(_e3588.w);
                    let _e3609 = unpack2x16float(_e3592.x);
                    let _e3611 = unpack2x16float(_e3592.y);
                    let _e3613 = unpack2x16float(_e3592.z);
                    let _e3615 = unpack2x16float(_e3592.w);
                    let _e3617 = unpack2x16float(_e3596.x);
                    let _e3619 = unpack2x16float(_e3596.y);
                    let _e3621 = unpack2x16float(_e3596.z);
                    let _e3623 = unpack2x16float(_e3596.w);
                    let _e3625 = unpack2x16float(_e3599.x);
                    let _e3681 = ((((((((((vec3<f32>(_e3601.x, _e3601.y, _e3603.x) * 0.282095f) + (vec3<f32>(_e3603.y, _e3605.x, _e3605.y) * _e2539)) + (vec3<f32>(_e3607.x, _e3607.y, _e3609.x) * _e2540)) + (vec3<f32>(_e3609.y, _e3611.x, _e3611.y) * _e2541)) + (vec3<f32>(_e3613.x, _e3613.y, _e3615.x) * _e2543)) + (vec3<f32>(_e3615.y, _e3617.x, _e3617.y) * _e2545)) + (vec3<f32>(_e3619.x, _e3619.y, _e3621.x) * _e2549)) + (vec3<f32>(_e3621.y, _e3623.x, _e3623.y) * _e2550)) + (vec3<f32>(_e3625.x, _e3625.y, unpack2x16float(_e3599.y).x) * _e2554)) * _e3585);
                    let _e3686 = (((((((vec4<f32>(_e2696.x, _e2696.y, _e2696.z, _e2600) + vec4<f32>(_e2837.x, _e2837.y, _e2837.z, _e2741)) + vec4<f32>(_e2979.x, _e2979.y, _e2979.z, _e2883)) + vec4<f32>(_e3120.x, _e3120.y, _e3120.z, _e3024)) + vec4<f32>(_e3261.x, _e3261.y, _e3261.z, _e3165)) + vec4<f32>(_e3401.x, _e3401.y, _e3401.z, _e3305)) + vec4<f32>(_e3541.x, _e3541.y, _e3541.z, _e3445)) + vec4<f32>(_e3681.x, _e3681.y, _e3681.z, _e3585));
                    phi_44686_ = _e2431;
                    if (_e3686.w > 0.00001f) {
                        phi_44686_ = mix(_e2431, ((max(_e3686.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e3686.w)) * _e2500.z), vec3(_e2488));
                    }
                    let _e3698 = phi_44686_;
                    phi_44685_ = _e3698;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e3700 = phi_44685_;
                    phi_43225_ = _e3700;
                    phi_43224_ = (_e2433 + 1i);
                }
            }
            let _e3703 = local_78;
            phi_43374_ = (_e2420 + ((_e2231 * (_e3703 - _e2414)) * _e2325));
            let _e15306 = local_153;
            phi_43344_ = _e15306;
        }
        let _e3709 = phi_43374_;
        let _e3711 = phi_43344_;
        switch bitcast<i32>(0u) {
            default: {
                let _e3715 = global.member_35[0u];
                if (_e3715 < 0.5f) {
                    phi_43322_ = 1f;
                    phi_43303_ = vec3<f32>(0f, 0f, 0f);
                    phi_43294_ = 1f;
                    phi_43271_ = false;
                    break;
                }
                let _e3717 = i32(_e3715);
                let _e3720 = global.member_35[1u];
                let _e3721 = i32(_e3720);
                let _e3722 = (_e3717 * _e3721);
                let _e3725 = global.member_35[3u];
                let _e3728 = global_3;
                let _e3734 = global.member_35[2u];
                let _e3738 = f32((1i << bitcast<u32>(i32(_e3734))));
                let _e3740 = (vec2<f32>(vec2<i32>(_e3728.xy)) / vec2(_e3738));
                let _e3742 = vec2<i32>(floor(_e3740));
                let _e3744 = (_e3740 - vec2<f32>(_e3742));
                let _e3745 = length(_e1445);
                let _e3748 = fwidth(_e3745);
                phi_43237_ = 0f;
                phi_43234_ = vec3<f32>(0f, 0f, 0f);
                phi_43231_ = 0f;
                phi_43230_ = 0f;
                phi_43229_ = 0i;
                loop {
                    let _e3753 = phi_43237_;
                    let _e3755 = phi_43234_;
                    let _e3757 = phi_43231_;
                    let _e3759 = phi_43230_;
                    let _e3761 = phi_43229_;
                    local_79 = _e3759;
                    local_80 = _e3759;
                    local_81 = _e3757;
                    local_82 = _e3759;
                    local_83 = _e3759;
                    local_84 = _e3759;
                    local_85 = _e3755;
                    local_86 = _e3753;
                    local_87 = _e3759;
                    if (_e3761 < 4i) {
                        let _e3766 = vec2<i32>((_e3761 & 1i), (_e3761 >> bitcast<u32>(1i)));
                        let _e3771 = min((_e3742 + _e3766), vec2<i32>((_e3717 - 1i), (_e3721 - 1i)));
                        let _e3775 = ((_e3771.y * _e3717) + _e3771.x);
                        let _e3778 = global_5.member[_e3775];
                        if (abs((bitcast<f32>((_e3778 & 4294967040u)) - _e3745)) > (((0.01f * _e3745) + 0.01f) + ((1.5f * _e3748) * _e3738))) {
                            phi_44713_ = _e3753;
                            phi_44710_ = _e3755;
                            phi_44701_ = _e3757;
                            phi_44696_ = _e3759;
                            continue;
                        }
                        let _e3786 = mix((vec2<f32>(1f, 1f) - _e3744), _e3744, vec2<f32>(_e3766));
                        let _e3790 = max((_e3786.x * _e3786.y), 0.01f);
                        phi_44715_ = _e3753;
                        phi_44712_ = _e3755;
                        if ((i32((_e3725 + 0.5f)) & 2i) != 0i) {
                            let _e3802 = global_5.member[((2i * _e3722) + _e3775)];
                            let _e3827 = global_5.member[((3i * _e3722) + _e3775)];
                            phi_44715_ = (_e3753 + (_e3790 * bitcast<f32>(_e3827)));
                            phi_44712_ = (_e3755 + ((vec3<f32>(f32((_e3802 & 511u)), f32(((_e3802 >> bitcast<u32>(9i)) & 511u)), f32(((_e3802 >> bitcast<u32>(18i)) & 511u))) * exp2(f32((bitcast<i32>((_e3802 >> bitcast<u32>(27i))) - 24i)))) * _e3790));
                        }
                        let _e3832 = phi_44715_;
                        let _e3834 = phi_44712_;
                        phi_44713_ = _e3832;
                        phi_44710_ = _e3834;
                        phi_44701_ = (_e3757 + (_e3790 * f32((_e3778 & 255u))));
                        phi_44696_ = (_e3759 + _e3790);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e3836 = phi_44713_;
                        let _e3838 = phi_44710_;
                        let _e3840 = phi_44701_;
                        let _e3842 = phi_44696_;
                        phi_43237_ = _e3836;
                        phi_43234_ = _e3838;
                        phi_43231_ = _e3840;
                        phi_43230_ = _e3842;
                        phi_43229_ = (_e3761 + 1i);
                    }
                }
                let _e3845 = local_79;
                if (_e3845 < 0.0001f) {
                    phi_43322_ = 1f;
                    phi_43303_ = vec3<f32>(0f, 0f, 0f);
                    phi_43294_ = 1f;
                    phi_43271_ = false;
                    break;
                }
                let _e3848 = local_80;
                let _e3851 = local_81;
                let _e3854 = local_82;
                let _e3856 = local_83;
                let _e3858 = local_84;
                let _e3861 = local_85;
                let _e3864 = local_86;
                let _e3866 = local_87;
                phi_43322_ = (_e3851 / (255f * _e3848));
                phi_43303_ = (_e3861 / vec3<f32>(_e3854, _e3856, _e3858));
                phi_43294_ = (_e3864 / _e3866);
                phi_43271_ = true;
                break;
            }
        }
        let _e3869 = phi_43322_;
        let _e3871 = phi_43303_;
        let _e3873 = phi_43294_;
        let _e3875 = phi_43271_;
        phi_43387_ = _e3709;
        if _e3875 {
            switch bitcast<i32>(0u) {
                default: {
                    let _e3879 = global.member_35[3u];
                    let _e3881 = i32((_e3879 + 0.5f));
                    if ((_e3881 & 1i) != 0i) {
                        phi_43354_ = max(vec3(_e3869), (((((((_e2231 * 2.0404f) - vec3<f32>(0.3324f, 0.3324f, 0.3324f)) * _e3869) + ((_e2231 * -4.7951f) + vec3<f32>(0.6417f, 0.6417f, 0.6417f))) * _e3869) + ((_e2231 * 2.7552f) + vec3<f32>(0.6903f, 0.6903f, 0.6903f))) * _e3869));
                    } else {
                        phi_43354_ = vec3<f32>(1f, 1f, 1f);
                    }
                    let _e3898 = phi_43354_;
                    let _e3899 = (_e3711 * _e3898);
                    if ((_e3881 & 2i) == 0i) {
                        phi_43355_ = _e3899;
                        break;
                    }
                    let _e3906 = global.member_36[1u];
                    phi_43355_ = mix(_e3899, (_e3871 + (_e3899 * _e3873)), vec3(_e3906));
                    break;
                }
            }
            let _e3910 = phi_43355_;
            phi_43387_ = (_e3709 + ((_e2231 * (_e3910 - _e3711)) * _e2325));
        }
        let _e3916 = phi_43387_;
        let _e3919 = global.member_13[3u];
        phi_43386_ = _e3916;
        if (_e3919 > 0.5f) {
            let _e3922 = global.member_11;
            let _e3927 = global.member_11[3u];
            let _e3929 = global_3;
            let _e3930 = _e3929.xy;
            let _e3932 = global.member_12;
            let _e3937 = global.member_13;
            let _e3940 = clamp(floor((_e3930 * _e3932.xy)), vec2<f32>(0f, 0f), (_e3937.xy - vec2<f32>(1f, 1f)));
            let _e3945 = global.member_12[2u];
            let _e3949 = global.member_12[3u];
            let _e3954 = global.member_13[2u];
            let _e3959 = global.member_13[1u];
            let _e3965 = global.member_13[0u];
            let _e3969 = u32(((((clamp(floor(((log2(max((dot(_e3922.xyz, _e1444) + _e3927), 0.000001f)) * _e3945) + _e3949)), 0f, (_e3954 - 1f)) * _e3959) + _e3940.y) * _e3965) + _e3940.x));
            let _e3976 = global_23.member[(_e3969 >> bitcast<u32>(2i))][(_e3969 & 3u)];
            let _e3977 = (_e3976 & 65535u);
            phi_43388_ = _e3916;
            phi_43384_ = _e3977;
            loop {
                let _e3981 = phi_43388_;
                let _e3983 = phi_43384_;
                local_157 = _e3981;
                if (_e3983 < (_e3977 + (_e3976 >> bitcast<u32>(16i)))) {
                    let _e3986 = (_e3983 / 3u);
                    let _e3993 = global_24.member[(_e3986 >> bitcast<u32>(2i))][(_e3986 & 3u)];
                    let _e3999 = ((_e3993 >> bitcast<u32>(((_e3983 - (_e3986 * 3u)) * 10u))) & 1023u);
                    let _e4002 = global_19.member[_e3999];
                    let _e4004 = (_e4002.xyz - _e1444);
                    let _e4005 = dot(_e4004, _e4004);
                    let _e4007 = (_e4005 * _e4002.w);
                    let _e4010 = clamp((1f - (_e4007 * _e4007)), 0f, 1f);
                    let _e4013 = (_e4004 * inverseSqrt(max(_e4005, 0.00000001f)));
                    let _e4016 = global_21.member[_e3999];
                    let _e4019 = global_22.member[_e3999];
                    let _e4027 = clamp(((dot(-(_e4013), _e4019.xyz) * _e4016.w) + _e4019.w), 0f, 1f);
                    let _e4034 = (_e4016.xyz * ((((_e4010 * _e4010) * _e4027) * _e4027) / max(_e4005, 0.0001f)));
                    phi_44475_ = _e4034;
                    if _e1454 {
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e4038 = global.member_21[2u];
                                let _e4039 = u32(_e4038);
                                if (_e3999 < _e4039) {
                                    let _e4043 = global.member_26[_e3999];
                                    let _e4046 = global.member_15[_e3999];
                                    let _e4055 = (_e4043.z * max((_e4046 * vec4<f32>(_e1444.x, _e1444.y, _e1444.z, 1f)).w, 0f));
                                    let _e4058 = global.member_25[0u];
                                    let _e4064 = global.member_25[1u];
                                    let _e4067 = ((_e1444 + (_e1451 * (_e4055 * _e4058))) + (_e4013 * (_e4055 * _e4064)));
                                    let _e4072 = (_e4046 * vec4<f32>(_e4067.x, _e4067.y, _e4067.z, 1f));
                                    if (_e4072.w <= 0f) {
                                        phi_44412_ = 1f;
                                        break;
                                    }
                                    let _e4077 = (_e4072.xyz / vec3(_e4072.w));
                                    let _e4079 = (_e4077.x < 0f);
                                    phi_14997_ = _e4079;
                                    if !(_e4079) {
                                        phi_14997_ = (_e4077.x > 1f);
                                    }
                                    let _e4083 = phi_14997_;
                                    phi_15004_ = _e4083;
                                    if !(_e4083) {
                                        phi_15004_ = (_e4077.y < 0f);
                                    }
                                    let _e4088 = phi_15004_;
                                    phi_15011_ = _e4088;
                                    if !(_e4088) {
                                        phi_15011_ = (_e4077.y > 1f);
                                    }
                                    let _e4093 = phi_15011_;
                                    phi_15018_ = _e4093;
                                    if !(_e4093) {
                                        phi_15018_ = (_e4077.z > 1f);
                                    }
                                    let _e4098 = phi_15018_;
                                    if _e4098 {
                                        phi_44412_ = 1f;
                                        break;
                                    }
                                    let _e4101 = _e4043.xy;
                                    let _e4103 = global.member_23;
                                    let _e4104 = _e4103.zw;
                                    let _e4107 = global.member_25[3u];
                                    let _e4109 = (_e4101 + (_e4077.xy * _e4104));
                                    let _e4111 = global.member_22;
                                    let _e4112 = _e4111.xy;
                                    let _e4113 = (_e4112 * 0.5f);
                                    let _e4114 = (_e4101 + _e4113);
                                    let _e4116 = ((_e4101 + _e4104) - _e4113);
                                    let _e4121 = vec4<f32>(_e4114.x, _e4114.y, _e4116.x, _e4116.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e4125 = global.member_25[2u];
                                            let _e4126 = i32(_e4125);
                                            if (_e4126 > 0i) {
                                                let _e4131 = global.member_10[3u];
                                                let _e4139 = (fract((52.982918f * fract(dot((_e3930 + vec2((5.588238f * _e4131))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_44411_ = vec2<f32>(cos(_e4139), sin(_e4139));
                                                phi_44409_ = 0f;
                                                phi_44408_ = 0f;
                                                phi_44407_ = 0i;
                                                loop {
                                                    let _e4146 = phi_44411_;
                                                    let _e4148 = phi_44409_;
                                                    let _e4150 = phi_44408_;
                                                    let _e4152 = phi_44407_;
                                                    local_88 = _e4150;
                                                    local_89 = _e4148;
                                                    if (_e4152 < _e4126) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e4156 = ((f32(_e4152) + 0.5f) * (1f / f32(_e4126)));
                                                        let _e4160 = (1f - (0.5f * _e4156));
                                                        let _e4165 = clamp((_e4109 + ((_e4146 * sqrt(_e4156)) * (_e4112 * _e4107))), _e4121.xy, _e4121.zw);
                                                        let _e4170 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4165.x, _e4165.y, _e4077.z).xy, _e4077.z);
                                                        phi_44411_ = vec2<f32>(((_e4146.x * -0.7373688f) - (_e4146.y * 0.6754903f)), ((_e4146.x * 0.6754903f) + (_e4146.y * -0.7373688f)));
                                                        phi_44409_ = (_e4148 + _e4160);
                                                        phi_44408_ = (_e4150 + (_e4160 * _e4170));
                                                        phi_44407_ = (_e4152 + 1i);
                                                    }
                                                }
                                                let _e4185 = local_88;
                                                let _e4187 = local_89;
                                                phi_44410_ = (_e4185 / _e4187);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e4192 = global.member_22[2u];
                                                    let _e4193 = i32(_e4192);
                                                    if (_e4193 <= 0i) {
                                                        let _e4197 = clamp(_e4109, _e4121.xy, _e4121.zw);
                                                        let _e4202 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4197.x, _e4197.y, _e4077.z).xy, _e4077.z);
                                                        phi_44406_ = _e4202;
                                                        break;
                                                    }
                                                    let _e4204 = ((_e4109 / _e4112) + vec2<f32>(0.5f, 0.5f));
                                                    let _e4205 = floor(_e4204);
                                                    let _e4206 = (_e4204 - _e4205);
                                                    let _e4208 = (_e4193 == 1i);
                                                    if _e4208 {
                                                        let _e4209 = (_e4206 * 2f);
                                                        local_39[0i] = (vec2<f32>(3f, 3f) - _e4209);
                                                        local_39[1i] = (vec2<f32>(1f, 1f) + _e4209);
                                                        let _e4215 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(2f, 2f) - _e4206) / _e4215) - vec2<f32>(1f, 1f));
                                                        let _e4219 = local_39[1i];
                                                        local_40[1i] = ((_e4206 / _e4219) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e4223 = (_e4206 * 3f);
                                                        local_39[0i] = (vec2<f32>(4f, 4f) - _e4223);
                                                        local_39[1i] = vec2<f32>(7f, 7f);
                                                        local_39[2i] = (vec2<f32>(1f, 1f) + _e4223);
                                                        let _e4231 = local_39[0i];
                                                        local_40[0i] = (((vec2<f32>(3f, 3f) - (_e4206 * 2f)) / _e4231) - vec2<f32>(2f, 2f));
                                                        let _e4236 = local_39[1i];
                                                        local_40[1i] = ((vec2<f32>(3f, 3f) + _e4206) / _e4236);
                                                        let _e4239 = local_39[2i];
                                                        local_40[2i] = ((_e4206 / _e4239) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e4244 = select(3i, 2i, _e4208);
                                                    phi_44399_ = 0f;
                                                    phi_44396_ = 0i;
                                                    loop {
                                                        let _e4246 = phi_44399_;
                                                        let _e4248 = phi_44396_;
                                                        local_90 = _e4246;
                                                        if (_e4248 < _e4244) {
                                                            phi_44405_ = _e4246;
                                                            phi_44402_ = 0i;
                                                            loop {
                                                                let _e4251 = phi_44405_;
                                                                let _e4253 = phi_44402_;
                                                                local_155 = _e4251;
                                                                if (_e4253 < _e4244) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e4257 = local_40[_e4253][0u];
                                                                    let _e4260 = local_40[_e4248][1u];
                                                                    let _e4266 = clamp((_e4112 * ((_e4205 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4257, _e4260))), _e4121.xy, _e4121.zw);
                                                                    let _e4269 = local_39[_e4253][0u];
                                                                    let _e4272 = local_39[_e4248][1u];
                                                                    let _e4278 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4266.x, _e4266.y, _e4077.z).xy, _e4077.z);
                                                                    phi_44405_ = (_e4251 + ((_e4269 * _e4272) * _e4278));
                                                                    phi_44402_ = (_e4253 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15350 = local_155;
                                                            phi_44399_ = _e15350;
                                                            phi_44396_ = (_e4248 + 1i);
                                                        }
                                                    }
                                                    let _e4284 = local_90;
                                                    phi_44406_ = (_e4284 * select(0.0069444445f, 0.0625f, _e4208));
                                                    break;
                                                }
                                            }
                                            let _e4287 = phi_44406_;
                                            phi_44410_ = _e4287;
                                            break;
                                        }
                                    }
                                    let _e4289 = phi_44410_;
                                    phi_44412_ = _e4289;
                                    break;
                                }
                                let _e4290 = (_e3999 - _e4039);
                                let _e4293 = global.member_21[3u];
                                if (_e4290 >= u32(_e4293)) {
                                    phi_44412_ = 1f;
                                    break;
                                }
                                let _e4298 = global.member_27[_e4290];
                                let _e4301 = global.member_28[_e4290];
                                let _e4303 = _e4298.xyz;
                                let _e4306 = (_e4298.w * length((_e1444 - _e4303)));
                                let _e4309 = global.member_25[0u];
                                let _e4315 = global.member_25[1u];
                                let _e4319 = (((_e1444 + (_e1451 * (_e4306 * _e4309))) + (_e4013 * (_e4306 * _e4315))) - _e4303);
                                let _e4320 = abs(_e4319);
                                let _e4323 = (_e4320.x >= _e4320.y);
                                phi_15090_ = _e4323;
                                if _e4323 {
                                    phi_15090_ = (_e4320.x >= _e4320.z);
                                }
                                let _e4327 = phi_15090_;
                                if _e4327 {
                                    phi_44378_ = select(1i, 0i, (_e4319.x > 0f));
                                    phi_44376_ = _e4320.x;
                                } else {
                                    let _e4332 = (_e4320.y >= _e4320.z);
                                    if _e4332 {
                                        phi_44379_ = select(3i, 2i, (_e4319.y > 0f));
                                    } else {
                                        phi_44379_ = select(5i, 4i, (_e4319.z > 0f));
                                    }
                                    let _e4340 = phi_44379_;
                                    phi_44378_ = _e4340;
                                    phi_44376_ = select(_e4320.z, _e4320.y, _e4332);
                                }
                                let _e4343 = phi_44378_;
                                let _e4345 = phi_44376_;
                                if (_e4345 <= 0f) {
                                    phi_44412_ = 1f;
                                    break;
                                }
                                local_41 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                let _e4348 = local_41[_e4343];
                                local_42 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                let _e4351 = local_42[_e4343];
                                let _e4356 = global.member_24[2u];
                                let _e4359 = (vec2<f32>(dot(_e4319, _e4348), dot(_e4319, _e4351)) / vec2((_e4345 * _e4356)));
                                let _e4363 = (_e4301.z + (_e4301.w / _e4345));
                                if (_e4363 > 1f) {
                                    phi_44412_ = 1f;
                                    break;
                                }
                                let _e4378 = global.member_24;
                                let _e4379 = _e4378.xy;
                                let _e4381 = (_e4301.xy + (vec2<f32>(f32((_e4343 - (i32(floor((f32(_e4343) / f32(3i)))) * 3i))), f32((_e4343 / 3i))) * _e4379));
                                let _e4391 = global.member_25[3u];
                                let _e4393 = (_e4381 + (vec2<f32>((0.5f + (0.5f * _e4359.x)), (0.5f - (0.5f * _e4359.y))) * _e4379));
                                let _e4395 = global.member_22;
                                let _e4396 = _e4395.xy;
                                let _e4397 = (_e4396 * 0.5f);
                                let _e4398 = (_e4381 + _e4397);
                                let _e4400 = ((_e4381 + _e4379) - _e4397);
                                let _e4405 = vec4<f32>(_e4398.x, _e4398.y, _e4400.x, _e4400.y);
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e4409 = global.member_25[2u];
                                        let _e4410 = i32(_e4409);
                                        if (_e4410 > 0i) {
                                            let _e4415 = global.member_10[3u];
                                            let _e4423 = (fract((52.982918f * fract(dot((_e3930 + vec2((5.588238f * _e4415))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                            phi_44395_ = vec2<f32>(cos(_e4423), sin(_e4423));
                                            phi_44393_ = 0f;
                                            phi_44392_ = 0f;
                                            phi_44391_ = 0i;
                                            loop {
                                                let _e4430 = phi_44395_;
                                                let _e4432 = phi_44393_;
                                                let _e4434 = phi_44392_;
                                                let _e4436 = phi_44391_;
                                                local_91 = _e4434;
                                                local_92 = _e4432;
                                                if (_e4436 < _e4410) {
                                                    continue;
                                                } else {
                                                    break;
                                                }
                                                continuing {
                                                    let _e4440 = ((f32(_e4436) + 0.5f) * (1f / f32(_e4410)));
                                                    let _e4444 = (1f - (0.5f * _e4440));
                                                    let _e4449 = clamp((_e4393 + ((_e4430 * sqrt(_e4440)) * (_e4396 * _e4391))), _e4405.xy, _e4405.zw);
                                                    let _e4454 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4449.x, _e4449.y, _e4363).xy, _e4363);
                                                    phi_44395_ = vec2<f32>(((_e4430.x * -0.7373688f) - (_e4430.y * 0.6754903f)), ((_e4430.x * 0.6754903f) + (_e4430.y * -0.7373688f)));
                                                    phi_44393_ = (_e4432 + _e4444);
                                                    phi_44392_ = (_e4434 + (_e4444 * _e4454));
                                                    phi_44391_ = (_e4436 + 1i);
                                                }
                                            }
                                            let _e4469 = local_91;
                                            let _e4471 = local_92;
                                            phi_44394_ = (_e4469 / _e4471);
                                            break;
                                        }
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e4476 = global.member_22[2u];
                                                let _e4477 = i32(_e4476);
                                                if (_e4477 <= 0i) {
                                                    let _e4481 = clamp(_e4393, _e4405.xy, _e4405.zw);
                                                    let _e4486 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4481.x, _e4481.y, _e4363).xy, _e4363);
                                                    phi_44390_ = _e4486;
                                                    break;
                                                }
                                                let _e4488 = ((_e4393 / _e4396) + vec2<f32>(0.5f, 0.5f));
                                                let _e4489 = floor(_e4488);
                                                let _e4490 = (_e4488 - _e4489);
                                                let _e4492 = (_e4477 == 1i);
                                                if _e4492 {
                                                    let _e4493 = (_e4490 * 2f);
                                                    local_37[0i] = (vec2<f32>(3f, 3f) - _e4493);
                                                    local_37[1i] = (vec2<f32>(1f, 1f) + _e4493);
                                                    let _e4499 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(2f, 2f) - _e4490) / _e4499) - vec2<f32>(1f, 1f));
                                                    let _e4503 = local_37[1i];
                                                    local_38[1i] = ((_e4490 / _e4503) + vec2<f32>(1f, 1f));
                                                } else {
                                                    let _e4507 = (_e4490 * 3f);
                                                    local_37[0i] = (vec2<f32>(4f, 4f) - _e4507);
                                                    local_37[1i] = vec2<f32>(7f, 7f);
                                                    local_37[2i] = (vec2<f32>(1f, 1f) + _e4507);
                                                    let _e4515 = local_37[0i];
                                                    local_38[0i] = (((vec2<f32>(3f, 3f) - (_e4490 * 2f)) / _e4515) - vec2<f32>(2f, 2f));
                                                    let _e4520 = local_37[1i];
                                                    local_38[1i] = ((vec2<f32>(3f, 3f) + _e4490) / _e4520);
                                                    let _e4523 = local_37[2i];
                                                    local_38[2i] = ((_e4490 / _e4523) + vec2<f32>(2f, 2f));
                                                }
                                                let _e4528 = select(3i, 2i, _e4492);
                                                phi_44383_ = 0f;
                                                phi_44380_ = 0i;
                                                loop {
                                                    let _e4530 = phi_44383_;
                                                    let _e4532 = phi_44380_;
                                                    local_93 = _e4530;
                                                    if (_e4532 < _e4528) {
                                                        phi_44389_ = _e4530;
                                                        phi_44386_ = 0i;
                                                        loop {
                                                            let _e4535 = phi_44389_;
                                                            let _e4537 = phi_44386_;
                                                            local_156 = _e4535;
                                                            if (_e4537 < _e4528) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e4541 = local_38[_e4537][0u];
                                                                let _e4544 = local_38[_e4532][1u];
                                                                let _e4550 = clamp((_e4396 * ((_e4489 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e4541, _e4544))), _e4405.xy, _e4405.zw);
                                                                let _e4553 = local_37[_e4537][0u];
                                                                let _e4556 = local_37[_e4532][1u];
                                                                let _e4562 = textureSampleCompare(global_2, global_1, vec3<f32>(_e4550.x, _e4550.y, _e4363).xy, _e4363);
                                                                phi_44389_ = (_e4535 + ((_e4553 * _e4556) * _e4562));
                                                                phi_44386_ = (_e4537 + 1i);
                                                            }
                                                        }
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e15369 = local_156;
                                                        phi_44383_ = _e15369;
                                                        phi_44380_ = (_e4532 + 1i);
                                                    }
                                                }
                                                let _e4568 = local_93;
                                                phi_44390_ = (_e4568 * select(0.0069444445f, 0.0625f, _e4492));
                                                break;
                                            }
                                        }
                                        let _e4571 = phi_44390_;
                                        phi_44394_ = _e4571;
                                        break;
                                    }
                                }
                                let _e4573 = phi_44394_;
                                phi_44412_ = _e4573;
                                break;
                            }
                        }
                        let _e4575 = phi_44412_;
                        phi_44475_ = (_e4034 * _e4575);
                    }
                    let _e4578 = phi_44475_;
                    let _e4579 = dot(_e1436, _e4013);
                    local_154 = (_e3981 + (((_e2231 * max(_e4579, 0f)) * _e4578) + (_e4578 * ((pow(max(dot(_e1436, normalize((_e4013 + _e1446))), 0f), _e2334) * _e2338) * step(0f, _e4579)))));
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e15336 = local_154;
                    phi_43388_ = _e15336;
                    phi_43384_ = (_e3983 + bitcast<u32>(1i));
                }
            }
            let _e15380 = local_157;
            phi_43386_ = _e15380;
        }
        let _e4597 = phi_43386_;
        phi_44031_ = vec3<f32>(0f, 0f, 0f);
        phi_43385_ = _e4597;
    } else {
        if _e471 {
            phi_41882_ = vec4<f32>(0f, 0f, 0f, 0f);
            if (_e621.x > 0f) {
                let _e4602 = textureSampleGrad(global_32, global_8, _e619, _e617.xy, _e617.zw);
                phi_41882_ = (_e4602 * _e621.x);
            }
            let _e4605 = phi_41882_;
            phi_41896_ = _e4605;
            if (_e621.y > 0f) {
                let _e4610 = textureSampleGrad(global_32, global_8, _e615, _e613.xy, _e613.zw);
                phi_41896_ = (_e4605 + (_e4610 * _e621.y));
            }
            let _e4614 = phi_41896_;
            phi_41897_ = _e4614;
            if (_e621.z > 0f) {
                let _e4619 = textureSampleGrad(global_32, global_8, _e611, _e609.xy, _e609.zw);
                phi_41897_ = (_e4614 + (_e4619 * _e621.z));
            }
            let _e4623 = phi_41897_;
            phi_41898_ = _e4623;
        } else {
            let _e4624 = textureSample(global_32, global_8, _e467);
            phi_41898_ = _e4624;
        }
        let _e4626 = phi_41898_;
        let _e4629 = global_11.member_4[0u];
        let _e4632 = clamp((_e4629 * _e4626.z), 0f, 1f);
        let _e4635 = global_11.member_4[1u];
        let _e4638 = clamp((_e4635 * _e4626.y), 0.045f, 1f);
        phi_42115_ = _e4632;
        phi_42114_ = _e4638;
        if (_e1062 > 0f) {
            phi_42115_ = mix(_e4632, _e1060.y, _e1062);
            phi_42114_ = mix(_e4638, max(_e1060.x, 0.045f), _e1062);
        }
        let _e4646 = phi_42115_;
        let _e4648 = phi_42114_;
        let _e4651 = global_25.member_1[2u];
        if (_e4651 > 0.5f) {
            let _e4654 = ((_e453 - vec2<f32>(0.5f, 0.5f)) * 2f);
            let _e4655 = length(_e4654);
            let _e4658 = global_25.member_4[3u];
            let _e4661 = global_25.member_5[3u];
            let _e4662 = (_e4655 > 1f);
            if _e4662 {
                phi_42880_ = (_e4654 / vec2(_e4655));
            } else {
                phi_42880_ = _e4654;
            }
            let _e4666 = phi_42880_;
            switch bitcast<i32>(0u) {
                default: {
                    let _e4670 = asin(min(length(_e4666), 1f));
                    let _e4672 = asin(clamp(_e4658, 0.05f, 0.95f));
                    let _e4674 = min((_e4670 / _e4672), 1f);
                    let _e4676 = (1f - (_e4674 * _e4674));
                    let _e4682 = atan2(_e4666.y, (_e4666.x + 0.000000001f));
                    let _e4683 = sin(_e4670);
                    let _e4684 = cos(_e4682);
                    let _e4686 = sin(_e4682);
                    let _e4688 = cos(_e4670);
                    let _e4689 = vec3<f32>((_e4683 * _e4684), (_e4683 * _e4686), _e4688);
                    let _e4690 = (1f + ((0.08f * _e4676) * _e4676));
                    let _e4691 = (_e4689 * _e4690);
                    local_94 = _e4691;
                    local_95 = _e4691;
                    local_96 = _e4691;
                    local_97 = _e4691;
                    if (_e4670 >= _e4672) {
                        phi_42881_ = _e4689;
                        break;
                    }
                    phi_42881_ = normalize((_e4689 + ((vec3<f32>((_e4688 * _e4684), (_e4688 * _e4686), -(_e4683)) * (((0.32f * _e4674) * _e4676) / _e4672)) / vec3(_e4690))));
                    break;
                }
            }
            let _e4706 = phi_42881_;
            phi_42882_ = _e4706;
            if _e4662 {
                phi_42882_ = vec3<f32>(_e4706.x, _e4706.y, -(_e4706.z));
            }
            let _e4713 = phi_42882_;
            let _e4714 = global_13;
            let _e4715 = _e4714.xyz;
            if (dot(_e4715, _e4715) < 0.000000000001f) {
                let _e4720 = normalize((cross(_e1451, vec3<f32>(1f, 0f, 0f)) + vec3<f32>(0f, 0.0001f, 0f)));
                phi_42887_ = _e1451;
                phi_42886_ = _e4720;
                phi_42885_ = cross(_e4720, _e1451);
            } else {
                let _e4722 = normalize(_e4715);
                let _e4725 = (_e1451 - (_e4722 * _e4713.x));
                let _e4726 = length(_e4725);
                let _e4727 = _e4713.yz;
                let _e4731 = (_e4727 / vec2(max(length(_e4727), 0.000001f)));
                if (_e4726 > 0.000001f) {
                    phi_42883_ = (_e4725 / vec3(_e4726));
                } else {
                    phi_42883_ = _e1451;
                }
                let _e4736 = phi_42883_;
                let _e4737 = cross(_e4722, _e4736);
                phi_42887_ = ((_e4736 * _e4731.y) + (_e4737 * _e4731.x));
                phi_42886_ = ((_e4736 * _e4731.x) - (_e4737 * _e4731.y));
                phi_42885_ = _e4722;
            }
            let _e4747 = phi_42887_;
            let _e4749 = phi_42886_;
            let _e4751 = phi_42885_;
            let _e4758 = global_25.member_6[2u];
            let _e4759 = (1.08f - _e4758);
            let _e4760 = (_e4655 < 1f);
            phi_16202_ = _e4760;
            if _e4760 {
                let _e4762 = local_94;
                phi_16202_ = (_e4762.z > _e4759);
            }
            let _e4766 = phi_16202_;
            if _e4766 {
                let _e4768 = refract(-(vec3<f32>(dot(_e1446, _e4751), dot(_e1446, _e4749), dot(_e1446, _e4747))), _e4713, 0.74850297f);
                phi_42891_ = _e4654;
                if (_e4768.z < -0.001f) {
                    let _e4772 = local_95;
                    let _e4778 = local_97;
                    phi_42891_ = (_e4772.xy + (_e4768.xy * ((_e4759 - _e4778.z) / _e4768.z)));
                }
                let _e4785 = phi_42891_;
                let _e4788 = length(_e4785);
                let _e4789 = smoothstep((_e4658 - 0.035f), (_e4658 + 0.015f), _e4788);
                let _e4791 = global_25.member_4;
                let _e4792 = _e4791.xyz;
                let _e4793 = (_e4788 / _e4658);
                let _e4797 = atan2(_e4785.y, (_e4785.x + 0.000000001f));
                let _e4800 = vec2<f32>(cos(_e4797), sin(_e4797));
                let _e4801 = (_e4800 * 26f);
                let _e4805 = vec3<f32>(_e4801.x, _e4801.y, (_e4793 * 2.2f));
                let _e4806 = floor(_e4805);
                let _e4807 = (_e4805 - _e4806);
                let _e4811 = ((_e4807 * _e4807) * (vec3<f32>(3f, 3f, 3f) - (_e4807 * 2f)));
                let _e4813 = bitcast<vec3<u32>>(vec3<i32>(_e4806));
                let _e4822 = ((((_e4813.x * 1597334677u) ^ (_e4813.y * 3812015801u)) ^ (_e4813.z * 2798796415u)) * 1597334677u);
                let _e4831 = bitcast<vec3<u32>>(vec3<i32>((_e4806 + vec3<f32>(1f, 0f, 0f))));
                let _e4840 = ((((_e4831.x * 1597334677u) ^ (_e4831.y * 3812015801u)) ^ (_e4831.z * 2798796415u)) * 1597334677u);
                let _e4851 = bitcast<vec3<u32>>(vec3<i32>((_e4806 + vec3<f32>(0f, 1f, 0f))));
                let _e4860 = ((((_e4851.x * 1597334677u) ^ (_e4851.y * 3812015801u)) ^ (_e4851.z * 2798796415u)) * 1597334677u);
                let _e4869 = bitcast<vec3<u32>>(vec3<i32>((_e4806 + vec3<f32>(1f, 1f, 0f))));
                let _e4878 = ((((_e4869.x * 1597334677u) ^ (_e4869.y * 3812015801u)) ^ (_e4869.z * 2798796415u)) * 1597334677u);
                let _e4890 = bitcast<vec3<u32>>(vec3<i32>((_e4806 + vec3<f32>(0f, 0f, 1f))));
                let _e4899 = ((((_e4890.x * 1597334677u) ^ (_e4890.y * 3812015801u)) ^ (_e4890.z * 2798796415u)) * 1597334677u);
                let _e4908 = bitcast<vec3<u32>>(vec3<i32>((_e4806 + vec3<f32>(1f, 0f, 1f))));
                let _e4917 = ((((_e4908.x * 1597334677u) ^ (_e4908.y * 3812015801u)) ^ (_e4908.z * 2798796415u)) * 1597334677u);
                let _e4927 = bitcast<vec3<u32>>(vec3<i32>((_e4806 + vec3<f32>(0f, 1f, 1f))));
                let _e4936 = ((((_e4927.x * 1597334677u) ^ (_e4927.y * 3812015801u)) ^ (_e4927.z * 2798796415u)) * 1597334677u);
                let _e4945 = bitcast<vec3<u32>>(vec3<i32>((_e4806 + vec3<f32>(1f, 1f, 1f))));
                let _e4954 = ((((_e4945.x * 1597334677u) ^ (_e4945.y * 3812015801u)) ^ (_e4945.z * 2798796415u)) * 1597334677u);
                let _e4966 = (_e4800 * 61f);
                let _e4971 = vec3<f32>(_e4966.x, _e4966.y, ((_e4793 * 4f) + 7f));
                let _e4972 = floor(_e4971);
                let _e4973 = (_e4971 - _e4972);
                let _e4977 = ((_e4973 * _e4973) * (vec3<f32>(3f, 3f, 3f) - (_e4973 * 2f)));
                let _e4979 = bitcast<vec3<u32>>(vec3<i32>(_e4972));
                let _e4988 = ((((_e4979.x * 1597334677u) ^ (_e4979.y * 3812015801u)) ^ (_e4979.z * 2798796415u)) * 1597334677u);
                let _e4997 = bitcast<vec3<u32>>(vec3<i32>((_e4972 + vec3<f32>(1f, 0f, 0f))));
                let _e5006 = ((((_e4997.x * 1597334677u) ^ (_e4997.y * 3812015801u)) ^ (_e4997.z * 2798796415u)) * 1597334677u);
                let _e5017 = bitcast<vec3<u32>>(vec3<i32>((_e4972 + vec3<f32>(0f, 1f, 0f))));
                let _e5026 = ((((_e5017.x * 1597334677u) ^ (_e5017.y * 3812015801u)) ^ (_e5017.z * 2798796415u)) * 1597334677u);
                let _e5035 = bitcast<vec3<u32>>(vec3<i32>((_e4972 + vec3<f32>(1f, 1f, 0f))));
                let _e5044 = ((((_e5035.x * 1597334677u) ^ (_e5035.y * 3812015801u)) ^ (_e5035.z * 2798796415u)) * 1597334677u);
                let _e5056 = bitcast<vec3<u32>>(vec3<i32>((_e4972 + vec3<f32>(0f, 0f, 1f))));
                let _e5065 = ((((_e5056.x * 1597334677u) ^ (_e5056.y * 3812015801u)) ^ (_e5056.z * 2798796415u)) * 1597334677u);
                let _e5074 = bitcast<vec3<u32>>(vec3<i32>((_e4972 + vec3<f32>(1f, 0f, 1f))));
                let _e5083 = ((((_e5074.x * 1597334677u) ^ (_e5074.y * 3812015801u)) ^ (_e5074.z * 2798796415u)) * 1597334677u);
                let _e5093 = bitcast<vec3<u32>>(vec3<i32>((_e4972 + vec3<f32>(0f, 1f, 1f))));
                let _e5102 = ((((_e5093.x * 1597334677u) ^ (_e5093.y * 3812015801u)) ^ (_e5093.z * 2798796415u)) * 1597334677u);
                let _e5111 = bitcast<vec3<u32>>(vec3<i32>((_e4972 + vec3<f32>(1f, 1f, 1f))));
                let _e5120 = ((((_e5111.x * 1597334677u) ^ (_e5111.y * 3812015801u)) ^ (_e5111.z * 2798796415u)) * 1597334677u);
                let _e5133 = (_e4800 * 9f);
                let _e5138 = vec3<f32>(_e5133.x, _e5133.y, ((_e4793 * 7f) + 3f));
                let _e5139 = floor(_e5138);
                let _e5140 = (_e5138 - _e5139);
                let _e5144 = ((_e5140 * _e5140) * (vec3<f32>(3f, 3f, 3f) - (_e5140 * 2f)));
                let _e5146 = bitcast<vec3<u32>>(vec3<i32>(_e5139));
                let _e5155 = ((((_e5146.x * 1597334677u) ^ (_e5146.y * 3812015801u)) ^ (_e5146.z * 2798796415u)) * 1597334677u);
                let _e5164 = bitcast<vec3<u32>>(vec3<i32>((_e5139 + vec3<f32>(1f, 0f, 0f))));
                let _e5173 = ((((_e5164.x * 1597334677u) ^ (_e5164.y * 3812015801u)) ^ (_e5164.z * 2798796415u)) * 1597334677u);
                let _e5184 = bitcast<vec3<u32>>(vec3<i32>((_e5139 + vec3<f32>(0f, 1f, 0f))));
                let _e5193 = ((((_e5184.x * 1597334677u) ^ (_e5184.y * 3812015801u)) ^ (_e5184.z * 2798796415u)) * 1597334677u);
                let _e5202 = bitcast<vec3<u32>>(vec3<i32>((_e5139 + vec3<f32>(1f, 1f, 0f))));
                let _e5211 = ((((_e5202.x * 1597334677u) ^ (_e5202.y * 3812015801u)) ^ (_e5202.z * 2798796415u)) * 1597334677u);
                let _e5223 = bitcast<vec3<u32>>(vec3<i32>((_e5139 + vec3<f32>(0f, 0f, 1f))));
                let _e5232 = ((((_e5223.x * 1597334677u) ^ (_e5223.y * 3812015801u)) ^ (_e5223.z * 2798796415u)) * 1597334677u);
                let _e5241 = bitcast<vec3<u32>>(vec3<i32>((_e5139 + vec3<f32>(1f, 0f, 1f))));
                let _e5250 = ((((_e5241.x * 1597334677u) ^ (_e5241.y * 3812015801u)) ^ (_e5241.z * 2798796415u)) * 1597334677u);
                let _e5260 = bitcast<vec3<u32>>(vec3<i32>((_e5139 + vec3<f32>(0f, 1f, 1f))));
                let _e5269 = ((((_e5260.x * 1597334677u) ^ (_e5260.y * 3812015801u)) ^ (_e5260.z * 2798796415u)) * 1597334677u);
                let _e5278 = bitcast<vec3<u32>>(vec3<i32>((_e5139 + vec3<f32>(1f, 1f, 1f))));
                let _e5287 = ((((_e5278.x * 1597334677u) ^ (_e5278.y * 3812015801u)) ^ (_e5278.z * 2798796415u)) * 1597334677u);
                let _e5317 = global_25.member_6[0u];
                let _e5329 = global_25.member_5;
                let _e5337 = (_e4654 / vec2(max(_e4655, 0.0001f)));
                let _e5338 = (_e5337 * 6f);
                let _e5343 = vec3<f32>(_e5338.x, _e5338.y, ((_e4655 * 2.2f) + 1.7f));
                let _e5344 = floor(_e5343);
                let _e5345 = (_e5343 - _e5344);
                let _e5349 = ((_e5345 * _e5345) * (vec3<f32>(3f, 3f, 3f) - (_e5345 * 2f)));
                let _e5351 = bitcast<vec3<u32>>(vec3<i32>(_e5344));
                let _e5360 = ((((_e5351.x * 1597334677u) ^ (_e5351.y * 3812015801u)) ^ (_e5351.z * 2798796415u)) * 1597334677u);
                let _e5369 = bitcast<vec3<u32>>(vec3<i32>((_e5344 + vec3<f32>(1f, 0f, 0f))));
                let _e5378 = ((((_e5369.x * 1597334677u) ^ (_e5369.y * 3812015801u)) ^ (_e5369.z * 2798796415u)) * 1597334677u);
                let _e5389 = bitcast<vec3<u32>>(vec3<i32>((_e5344 + vec3<f32>(0f, 1f, 0f))));
                let _e5398 = ((((_e5389.x * 1597334677u) ^ (_e5389.y * 3812015801u)) ^ (_e5389.z * 2798796415u)) * 1597334677u);
                let _e5407 = bitcast<vec3<u32>>(vec3<i32>((_e5344 + vec3<f32>(1f, 1f, 0f))));
                let _e5416 = ((((_e5407.x * 1597334677u) ^ (_e5407.y * 3812015801u)) ^ (_e5407.z * 2798796415u)) * 1597334677u);
                let _e5428 = bitcast<vec3<u32>>(vec3<i32>((_e5344 + vec3<f32>(0f, 0f, 1f))));
                let _e5437 = ((((_e5428.x * 1597334677u) ^ (_e5428.y * 3812015801u)) ^ (_e5428.z * 2798796415u)) * 1597334677u);
                let _e5446 = bitcast<vec3<u32>>(vec3<i32>((_e5344 + vec3<f32>(1f, 0f, 1f))));
                let _e5455 = ((((_e5446.x * 1597334677u) ^ (_e5446.y * 3812015801u)) ^ (_e5446.z * 2798796415u)) * 1597334677u);
                let _e5465 = bitcast<vec3<u32>>(vec3<i32>((_e5344 + vec3<f32>(0f, 1f, 1f))));
                let _e5474 = ((((_e5465.x * 1597334677u) ^ (_e5465.y * 3812015801u)) ^ (_e5465.z * 2798796415u)) * 1597334677u);
                let _e5483 = bitcast<vec3<u32>>(vec3<i32>((_e5344 + vec3<f32>(1f, 1f, 1f))));
                let _e5492 = ((((_e5483.x * 1597334677u) ^ (_e5483.y * 3812015801u)) ^ (_e5483.z * 2798796415u)) * 1597334677u);
                let _e5503 = (_e5337 * 15f);
                let _e5508 = vec3<f32>(_e5503.x, _e5503.y, ((_e4655 * 5f) + 9.3f));
                let _e5509 = floor(_e5508);
                let _e5510 = (_e5508 - _e5509);
                let _e5514 = ((_e5510 * _e5510) * (vec3<f32>(3f, 3f, 3f) - (_e5510 * 2f)));
                let _e5516 = bitcast<vec3<u32>>(vec3<i32>(_e5509));
                let _e5525 = ((((_e5516.x * 1597334677u) ^ (_e5516.y * 3812015801u)) ^ (_e5516.z * 2798796415u)) * 1597334677u);
                let _e5534 = bitcast<vec3<u32>>(vec3<i32>((_e5509 + vec3<f32>(1f, 0f, 0f))));
                let _e5543 = ((((_e5534.x * 1597334677u) ^ (_e5534.y * 3812015801u)) ^ (_e5534.z * 2798796415u)) * 1597334677u);
                let _e5554 = bitcast<vec3<u32>>(vec3<i32>((_e5509 + vec3<f32>(0f, 1f, 0f))));
                let _e5563 = ((((_e5554.x * 1597334677u) ^ (_e5554.y * 3812015801u)) ^ (_e5554.z * 2798796415u)) * 1597334677u);
                let _e5572 = bitcast<vec3<u32>>(vec3<i32>((_e5509 + vec3<f32>(1f, 1f, 0f))));
                let _e5581 = ((((_e5572.x * 1597334677u) ^ (_e5572.y * 3812015801u)) ^ (_e5572.z * 2798796415u)) * 1597334677u);
                let _e5593 = bitcast<vec3<u32>>(vec3<i32>((_e5509 + vec3<f32>(0f, 0f, 1f))));
                let _e5602 = ((((_e5593.x * 1597334677u) ^ (_e5593.y * 3812015801u)) ^ (_e5593.z * 2798796415u)) * 1597334677u);
                let _e5611 = bitcast<vec3<u32>>(vec3<i32>((_e5509 + vec3<f32>(1f, 0f, 1f))));
                let _e5620 = ((((_e5611.x * 1597334677u) ^ (_e5611.y * 3812015801u)) ^ (_e5611.z * 2798796415u)) * 1597334677u);
                let _e5630 = bitcast<vec3<u32>>(vec3<i32>((_e5509 + vec3<f32>(0f, 1f, 1f))));
                let _e5639 = ((((_e5630.x * 1597334677u) ^ (_e5630.y * 3812015801u)) ^ (_e5630.z * 2798796415u)) * 1597334677u);
                let _e5648 = bitcast<vec3<u32>>(vec3<i32>((_e5509 + vec3<f32>(1f, 1f, 1f))));
                let _e5657 = ((((_e5648.x * 1597334677u) ^ (_e5648.y * 3812015801u)) ^ (_e5648.z * 2798796415u)) * 1597334677u);
                let _e5687 = global_25.member_6[1u];
                phi_42898_ = _e4789;
                phi_42896_ = (1f - _e4789);
                phi_42892_ = mix(mix(vec3<f32>(0.004f, 0.004f, 0.004f), (mix(((_e4792 * (0.45f + (1.1f * ((mix(mix(mix((f32(((_e4822 ^ (_e4822 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4840 ^ (_e4840 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4811.x), mix((f32(((_e4860 ^ (_e4860 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4878 ^ (_e4878 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4811.x), _e4811.y), mix(mix((f32(((_e4899 ^ (_e4899 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4917 ^ (_e4917 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4811.x), mix((f32(((_e4936 ^ (_e4936 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e4954 ^ (_e4954 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4811.x), _e4811.y), _e4811.z) * 0.65f) + (mix(mix(mix((f32(((_e4988 ^ (_e4988 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5006 ^ (_e5006 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4977.x), mix((f32(((_e5026 ^ (_e5026 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5044 ^ (_e5044 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4977.x), _e4977.y), mix(mix((f32(((_e5065 ^ (_e5065 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5083 ^ (_e5083 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4977.x), mix((f32(((_e5102 ^ (_e5102 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5120 ^ (_e5120 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e4977.x), _e4977.y), _e4977.z) * 0.35f))))) * mix(0.55f, 1f, smoothstep(0.25f, 0.55f, mix(mix(mix((f32(((_e5155 ^ (_e5155 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5173 ^ (_e5173 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5144.x), mix((f32(((_e5193 ^ (_e5193 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5211 ^ (_e5211 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5144.x), _e5144.y), mix(mix((f32(((_e5232 ^ (_e5232 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5250 ^ (_e5250 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5144.x), mix((f32(((_e5269 ^ (_e5269 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5287 ^ (_e5287 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5144.x), _e5144.y), _e5144.z)))), ((_e4792 * 1.7f) + vec3<f32>(0.05f, 0.035f, 0f)), vec3((exp(-(pow(((_e4793 - (_e4661 + 0.17f)) * 11.111111f), 2f))) * 0.55f))) * (1f - ((_e5317 * 0.85f) * smoothstep(0.72f, 1f, _e4793)))), vec3(smoothstep((_e4661 - 0.025f), (_e4661 + 0.025f), _e4793))), (mix((_e5329.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4655)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5360 ^ (_e5360 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5378 ^ (_e5378 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5349.x), mix((f32(((_e5398 ^ (_e5398 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5416 ^ (_e5416 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5349.x), _e5349.y), mix(mix((f32(((_e5437 ^ (_e5437 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5455 ^ (_e5455 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5349.x), mix((f32(((_e5474 ^ (_e5474 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5492 ^ (_e5492 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5349.x), _e5349.y), _e5349.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5525 ^ (_e5525 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5543 ^ (_e5543 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5514.x), mix((f32(((_e5563 ^ (_e5563 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5581 ^ (_e5581 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5514.x), _e5514.y), mix(mix((f32(((_e5602 ^ (_e5602 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5620 ^ (_e5620 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5514.x), mix((f32(((_e5639 ^ (_e5639 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5657 ^ (_e5657 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5514.x), _e5514.y), _e5514.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4655))) * smoothstep((_e4658 + 0.08f), 0.95f, _e4655)) * _e5687) * 1.4f), 0f, 0.8f))) * (1f - (0.6f * _e5317))), vec3(_e4789));
            } else {
                let _e5700 = global_25.member_5;
                let _e5708 = (_e4654 / vec2(max(_e4655, 0.0001f)));
                let _e5709 = (_e5708 * 6f);
                let _e5714 = vec3<f32>(_e5709.x, _e5709.y, ((_e4655 * 2.2f) + 1.7f));
                let _e5715 = floor(_e5714);
                let _e5716 = (_e5714 - _e5715);
                let _e5720 = ((_e5716 * _e5716) * (vec3<f32>(3f, 3f, 3f) - (_e5716 * 2f)));
                let _e5722 = bitcast<vec3<u32>>(vec3<i32>(_e5715));
                let _e5731 = ((((_e5722.x * 1597334677u) ^ (_e5722.y * 3812015801u)) ^ (_e5722.z * 2798796415u)) * 1597334677u);
                let _e5740 = bitcast<vec3<u32>>(vec3<i32>((_e5715 + vec3<f32>(1f, 0f, 0f))));
                let _e5749 = ((((_e5740.x * 1597334677u) ^ (_e5740.y * 3812015801u)) ^ (_e5740.z * 2798796415u)) * 1597334677u);
                let _e5760 = bitcast<vec3<u32>>(vec3<i32>((_e5715 + vec3<f32>(0f, 1f, 0f))));
                let _e5769 = ((((_e5760.x * 1597334677u) ^ (_e5760.y * 3812015801u)) ^ (_e5760.z * 2798796415u)) * 1597334677u);
                let _e5778 = bitcast<vec3<u32>>(vec3<i32>((_e5715 + vec3<f32>(1f, 1f, 0f))));
                let _e5787 = ((((_e5778.x * 1597334677u) ^ (_e5778.y * 3812015801u)) ^ (_e5778.z * 2798796415u)) * 1597334677u);
                let _e5799 = bitcast<vec3<u32>>(vec3<i32>((_e5715 + vec3<f32>(0f, 0f, 1f))));
                let _e5808 = ((((_e5799.x * 1597334677u) ^ (_e5799.y * 3812015801u)) ^ (_e5799.z * 2798796415u)) * 1597334677u);
                let _e5817 = bitcast<vec3<u32>>(vec3<i32>((_e5715 + vec3<f32>(1f, 0f, 1f))));
                let _e5826 = ((((_e5817.x * 1597334677u) ^ (_e5817.y * 3812015801u)) ^ (_e5817.z * 2798796415u)) * 1597334677u);
                let _e5836 = bitcast<vec3<u32>>(vec3<i32>((_e5715 + vec3<f32>(0f, 1f, 1f))));
                let _e5845 = ((((_e5836.x * 1597334677u) ^ (_e5836.y * 3812015801u)) ^ (_e5836.z * 2798796415u)) * 1597334677u);
                let _e5854 = bitcast<vec3<u32>>(vec3<i32>((_e5715 + vec3<f32>(1f, 1f, 1f))));
                let _e5863 = ((((_e5854.x * 1597334677u) ^ (_e5854.y * 3812015801u)) ^ (_e5854.z * 2798796415u)) * 1597334677u);
                let _e5874 = (_e5708 * 15f);
                let _e5879 = vec3<f32>(_e5874.x, _e5874.y, ((_e4655 * 5f) + 9.3f));
                let _e5880 = floor(_e5879);
                let _e5881 = (_e5879 - _e5880);
                let _e5885 = ((_e5881 * _e5881) * (vec3<f32>(3f, 3f, 3f) - (_e5881 * 2f)));
                let _e5887 = bitcast<vec3<u32>>(vec3<i32>(_e5880));
                let _e5896 = ((((_e5887.x * 1597334677u) ^ (_e5887.y * 3812015801u)) ^ (_e5887.z * 2798796415u)) * 1597334677u);
                let _e5905 = bitcast<vec3<u32>>(vec3<i32>((_e5880 + vec3<f32>(1f, 0f, 0f))));
                let _e5914 = ((((_e5905.x * 1597334677u) ^ (_e5905.y * 3812015801u)) ^ (_e5905.z * 2798796415u)) * 1597334677u);
                let _e5925 = bitcast<vec3<u32>>(vec3<i32>((_e5880 + vec3<f32>(0f, 1f, 0f))));
                let _e5934 = ((((_e5925.x * 1597334677u) ^ (_e5925.y * 3812015801u)) ^ (_e5925.z * 2798796415u)) * 1597334677u);
                let _e5943 = bitcast<vec3<u32>>(vec3<i32>((_e5880 + vec3<f32>(1f, 1f, 0f))));
                let _e5952 = ((((_e5943.x * 1597334677u) ^ (_e5943.y * 3812015801u)) ^ (_e5943.z * 2798796415u)) * 1597334677u);
                let _e5964 = bitcast<vec3<u32>>(vec3<i32>((_e5880 + vec3<f32>(0f, 0f, 1f))));
                let _e5973 = ((((_e5964.x * 1597334677u) ^ (_e5964.y * 3812015801u)) ^ (_e5964.z * 2798796415u)) * 1597334677u);
                let _e5982 = bitcast<vec3<u32>>(vec3<i32>((_e5880 + vec3<f32>(1f, 0f, 1f))));
                let _e5991 = ((((_e5982.x * 1597334677u) ^ (_e5982.y * 3812015801u)) ^ (_e5982.z * 2798796415u)) * 1597334677u);
                let _e6001 = bitcast<vec3<u32>>(vec3<i32>((_e5880 + vec3<f32>(0f, 1f, 1f))));
                let _e6010 = ((((_e6001.x * 1597334677u) ^ (_e6001.y * 3812015801u)) ^ (_e6001.z * 2798796415u)) * 1597334677u);
                let _e6019 = bitcast<vec3<u32>>(vec3<i32>((_e5880 + vec3<f32>(1f, 1f, 1f))));
                let _e6028 = ((((_e6019.x * 1597334677u) ^ (_e6019.y * 3812015801u)) ^ (_e6019.z * 2798796415u)) * 1597334677u);
                let _e6058 = global_25.member_6[1u];
                let _e6066 = global_25.member_6[0u];
                phi_42898_ = 1f;
                phi_42896_ = 0f;
                phi_42892_ = (mix((_e5700.xyz * mix(vec3<f32>(1f, 1f, 1f), vec3<f32>(1.02f, 0.86f, 0.82f), vec3(smoothstep(0.45f, 1f, _e4655)))), vec3<f32>(0.5f, 0.07f, 0.06f), vec3(clamp(((((pow((1f - abs(((2f * mix(mix(mix((f32(((_e5731 ^ (_e5731 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5749 ^ (_e5749 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5720.x), mix((f32(((_e5769 ^ (_e5769 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5787 ^ (_e5787 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5720.x), _e5720.y), mix(mix((f32(((_e5808 ^ (_e5808 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5826 ^ (_e5826 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5720.x), mix((f32(((_e5845 ^ (_e5845 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5863 ^ (_e5863 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5720.x), _e5720.y), _e5720.z)) - 1f))), 24f) + ((0.5f * pow((1f - abs(((2f * mix(mix(mix((f32(((_e5896 ^ (_e5896 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5914 ^ (_e5914 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5885.x), mix((f32(((_e5934 ^ (_e5934 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5952 ^ (_e5952 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5885.x), _e5885.y), mix(mix((f32(((_e5973 ^ (_e5973 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e5991 ^ (_e5991 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5885.x), mix((f32(((_e6010 ^ (_e6010 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), (f32(((_e6028 ^ (_e6028 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f), _e5885.x), _e5885.y), _e5885.z)) - 1f))), 30f)) * smoothstep(0.6f, 0.9f, _e4655))) * smoothstep((_e4658 + 0.08f), 0.95f, _e4655)) * _e6058) * 1.4f), 0f, 0.8f))) * (1f - ((_e6066 * 0.35f) * (1f - smoothstep(_e4658, (_e4658 + 0.07f), _e4655)))));
            }
            let _e6075 = phi_42898_;
            let _e6077 = phi_42896_;
            let _e6079 = phi_42892_;
            let _e6096 = select((((1f - (0.65f * smoothstep(0.45f, 0.95f, abs(_e4654.x)))) * (1f - (0.45f * smoothstep(0.15f, 0.6f, _e4654.y)))) * (1f - (0.3f * smoothstep(0.25f, 0.7f, -(_e4654.y))))), 0.2f, _e4662);
            let _e6097 = mix(1f, _e6096, 0.6f);
            let _e6098 = dot(_e1451, _e1440);
            let _e6115 = mix(_e1451, _e4747, vec3(_e6077));
            let _e6117 = reflect(-(_e1446), _e1451);
            let _e6120 = global.member_29[0u];
            let _e6121 = (_e6120 > 0.5f);
            if _e6121 {
                let _e6123 = global.member_29;
                let _e6130 = ((_e6123.z * _e6115.x) - (_e6123.w * _e6115.z));
                let _e6134 = ((_e6123.w * _e6115.x) + (_e6123.z * _e6115.z));
                let _e6138 = (1.092548f * _e6130);
                local_36 = array<f32, 9>(0.282095f, (0.488603f * _e6115.y), (0.488603f * _e6134), (0.488603f * _e6130), (_e6138 * _e6115.y), ((1.092548f * _e6115.y) * _e6134), (0.315392f * (((3f * _e6134) * _e6134) - 1f)), (_e6138 * _e6134), (0.546274f * ((_e6130 * _e6130) - (_e6115.y * _e6115.y))));
                phi_42901_ = vec3<f32>(0f, 0f, 0f);
                phi_42900_ = 0i;
                loop {
                    let _e6153 = phi_42901_;
                    let _e6155 = phi_42900_;
                    local_98 = _e6153;
                    if (_e6155 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e6159 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e6155, 0i)), 0i);
                        let _e6162 = local_36[_e6155];
                        phi_42901_ = (_e6153 + (_e6159.xyz * _e6162));
                        phi_42900_ = (_e6155 + 1i);
                    }
                }
                let _e6167 = local_98;
                let _e6171 = global.member_29[1u];
                let _e6189 = vec2<f32>(((atan2(((_e6123.z * _e6117.x) - (_e6123.w * _e6117.z)), -(((_e6123.w * _e6117.x) + (_e6123.z * _e6117.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e6117.y, -1f, 1f)) * 0.31830987f));
                let _e6191 = ((_e6189 * vec2<f32>(512f, 256f)) - vec2<f32>(0.5f, 0.5f));
                let _e6192 = floor(_e6191);
                let _e6193 = (_e6191 - _e6192);
                let _e6195 = i32(_e6192.x);
                let _e6197 = i32(_e6192.y);
                phi_42902_ = _e6195;
                if (_e6195 < 0i) {
                    phi_42902_ = (_e6195 + 512i);
                }
                let _e6201 = phi_42902_;
                phi_42903_ = _e6201;
                if (_e6201 >= 512i) {
                    phi_42903_ = (_e6201 - 512i);
                }
                let _e6205 = phi_42903_;
                let _e6206 = (_e6205 + 1i);
                let _e6208 = select(_e6206, 0i, (_e6206 == 512i));
                let _e6210 = min((_e6197 + 1i), 255i);
                let _e6211 = max(_e6197, 0i);
                let _e6213 = textureLoad(global_7, vec2<i32>(_e6205, _e6211), 0i);
                let _e6216 = textureLoad(global_7, vec2<i32>(_e6208, _e6211), 0i);
                let _e6219 = textureLoad(global_7, vec2<i32>(_e6205, _e6210), 0i);
                let _e6222 = textureLoad(global_7, vec2<i32>(_e6208, _e6210), 0i);
                let _e6225 = vec3(_e6193.x);
                let _e6232 = ((_e6189 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                let _e6233 = floor(_e6232);
                let _e6234 = (_e6232 - _e6233);
                let _e6236 = i32(_e6233.x);
                let _e6238 = i32(_e6233.y);
                phi_42909_ = _e6236;
                if (_e6236 < 0i) {
                    phi_42909_ = (_e6236 + 256i);
                }
                let _e6242 = phi_42909_;
                phi_42910_ = _e6242;
                if (_e6242 >= 256i) {
                    phi_42910_ = (_e6242 - 256i);
                }
                let _e6246 = phi_42910_;
                let _e6247 = (_e6246 + 1i);
                let _e6249 = select(_e6247, 0i, (_e6247 == 256i));
                let _e6251 = min((_e6238 + 1i), 127i);
                let _e6252 = max(_e6238, 0i);
                let _e6255 = textureLoad(global_7, (vec2<i32>(0i, 256i) + vec2<i32>(_e6246, _e6252)), 0i);
                let _e6259 = textureLoad(global_7, (vec2<i32>(0i, 256i) + vec2<i32>(_e6249, _e6252)), 0i);
                let _e6263 = textureLoad(global_7, (vec2<i32>(0i, 256i) + vec2<i32>(_e6246, _e6251)), 0i);
                let _e6267 = textureLoad(global_7, (vec2<i32>(0i, 256i) + vec2<i32>(_e6249, _e6251)), 0i);
                let _e6270 = vec3(_e6234.x);
                phi_42926_ = (mix(mix(mix(_e6213.xyz, _e6216.xyz, _e6225), mix(_e6219.xyz, _e6222.xyz, _e6225), vec3(_e6193.y)), mix(mix(_e6255.xyz, _e6259.xyz, _e6270), mix(_e6263.xyz, _e6267.xyz, _e6270), vec3(_e6234.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e6171);
                phi_42916_ = (max(_e6167, vec3<f32>(0f, 0f, 0f)) * _e6171);
            } else {
                let _e6279 = global.member_9;
                let _e6280 = _e6279.xyz;
                let _e6282 = global.member_8;
                let _e6283 = _e6282.xyz;
                let _e6291 = global.member_8[3u];
                let _e6292 = (mix(_e6280, _e6283, vec3(((_e6115.y * 0.5f) + 0.5f))) * _e6291);
                phi_42926_ = mix((mix(_e6280, _e6283, vec3(((_e6117.y * 0.5f) + 0.5f))) * _e6291), _e6292, vec3<f32>(0.07f, 0.07f, 0.07f));
                phi_42916_ = _e6292;
            }
            let _e6301 = phi_42926_;
            let _e6303 = phi_42916_;
            let _e6306 = global.member_34[1u];
            phi_43017_ = _e6303;
            if (_e6306 > 0.5f) {
                let _e6311 = global.member_34[0u];
                phi_42924_ = _e6303;
                phi_42923_ = 0i;
                loop {
                    let _e6314 = phi_42924_;
                    let _e6316 = phi_42923_;
                    local_158 = _e6314;
                    if (_e6316 < i32(_e6306)) {
                        let _e6319 = (8i * (i32(_e6311) + _e6316));
                        let _e6323 = global_6.member[(_e6319 + 3i)];
                        let _e6324 = bitcast<vec4<f32>>(_e6323);
                        let _e6327 = global_6.member[_e6319];
                        let _e6328 = bitcast<vec4<f32>>(_e6327);
                        let _e6332 = global_6.member[(_e6319 + 1i)];
                        let _e6333 = bitcast<vec4<f32>>(_e6332);
                        let _e6337 = global_6.member[(_e6319 + 2i)];
                        let _e6338 = bitcast<vec4<f32>>(_e6337);
                        let _e6339 = _e6328.xyz;
                        let _e6343 = _e6333.xyz;
                        let _e6347 = _e6338.xyz;
                        let _e6351 = vec3<f32>((dot(_e6339, _e1444) + _e6328.w), (dot(_e6343, _e1444) + _e6333.w), (dot(_e6347, _e1444) + _e6338.w));
                        let _e6352 = _e6324.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e6356 = (_e6352 - abs(_e6351));
                                let _e6361 = min(_e6356.x, min(_e6356.y, _e6356.z));
                                if (_e6361 <= 0f) {
                                    phi_43208_ = 0f;
                                    break;
                                }
                                if (_e6324.w <= 0f) {
                                    phi_43208_ = 1f;
                                    break;
                                }
                                let _e6365 = min((_e6361 / _e6324.w), 1f);
                                phi_43208_ = ((_e6365 * _e6365) * (3f - (2f * _e6365)));
                                break;
                            }
                        }
                        let _e6371 = phi_43208_;
                        if (_e6371 <= 0f) {
                            phi_44663_ = _e6314;
                            continue;
                        }
                        let _e6376 = global_6.member[(_e6319 + 4i)];
                        let _e6378 = bitcast<vec4<f32>>(_e6376).xyz;
                        let _e6382 = global_6.member[(_e6319 + 5i)];
                        let _e6383 = bitcast<vec4<f32>>(_e6382);
                        let _e6388 = global_6.member[(_e6319 + 6i)][0u];
                        let _e6389 = bitcast<i32>(_e6388);
                        let _e6390 = dot(_e6339, _e6115);
                        let _e6391 = dot(_e6343, _e6115);
                        let _e6392 = dot(_e6347, _e6115);
                        let _e6393 = vec3<f32>(_e6390, _e6391, _e6392);
                        let _e6399 = ((_e1444 + (_e6115 * _e6383.x)) + (_e1446 * _e6383.y));
                        let _e6414 = clamp(((((vec3<f32>((dot(_e6339, _e6399) + _e6328.w), (dot(_e6343, _e6399) + _e6333.w), (dot(_e6347, _e6399) + _e6338.w)) + _e6352) / max((_e6352 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e6378) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e6378 - vec3<f32>(1f, 1f, 1f)));
                        let _e6415 = vec3<i32>(_e6378);
                        let _e6419 = min(vec3<i32>(_e6414), max((_e6415 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e6421 = (_e6414 - vec3<f32>(_e6419));
                        let _e6422 = (0.488603f * _e6391);
                        let _e6423 = (0.488603f * _e6392);
                        let _e6424 = (0.488603f * _e6390);
                        let _e6425 = (1.092548f * _e6390);
                        let _e6426 = (_e6425 * _e6391);
                        let _e6428 = ((1.092548f * _e6391) * _e6392);
                        let _e6432 = (0.315392f * (((3f * _e6392) * _e6392) - 1f));
                        let _e6433 = (_e6425 * _e6392);
                        let _e6437 = (0.546274f * ((_e6390 * _e6390) - (_e6391 * _e6391)));
                        let _e6438 = (_e6415 - vec3<i32>(1i, 1i, 1i));
                        let _e6439 = min(_e6419, _e6438);
                        let _e6450 = (_e6389 + ((_e6439.x + (_e6415.x * (_e6439.y + (_e6415.y * _e6439.z)))) * 4i));
                        let _e6451 = (vec3<f32>(1f, 1f, 1f) - _e6421);
                        let _e6458 = ((((((vec3<f32>(_e6439) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6378) * _e6352) * 2f) - _e6352) - _e6351);
                        let _e6464 = (dot((_e6458 * inverseSqrt(max(dot(_e6458, _e6458), 0.0000000001f))), _e6393) + 1f);
                        let _e6467 = (_e6451.x * _e6451.y);
                        let _e6474 = (_e6450 + 3i);
                        let _e6478 = global_6.member[_e6474][1u];
                        let _e6483 = (((_e6467 * _e6451.z) * ((0.25f * (_e6464 * _e6464)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6478).y > 0.5f)));
                        let _e6486 = global_6.member[_e6450];
                        let _e6490 = global_6.member[(_e6450 + 1i)];
                        let _e6494 = global_6.member[(_e6450 + 2i)];
                        let _e6497 = global_6.member[_e6474];
                        let _e6499 = unpack2x16float(_e6486.x);
                        let _e6501 = unpack2x16float(_e6486.y);
                        let _e6503 = unpack2x16float(_e6486.z);
                        let _e6505 = unpack2x16float(_e6486.w);
                        let _e6507 = unpack2x16float(_e6490.x);
                        let _e6509 = unpack2x16float(_e6490.y);
                        let _e6511 = unpack2x16float(_e6490.z);
                        let _e6513 = unpack2x16float(_e6490.w);
                        let _e6515 = unpack2x16float(_e6494.x);
                        let _e6517 = unpack2x16float(_e6494.y);
                        let _e6519 = unpack2x16float(_e6494.z);
                        let _e6521 = unpack2x16float(_e6494.w);
                        let _e6523 = unpack2x16float(_e6497.x);
                        let _e6579 = ((((((((((vec3<f32>(_e6499.x, _e6499.y, _e6501.x) * 0.282095f) + (vec3<f32>(_e6501.y, _e6503.x, _e6503.y) * _e6422)) + (vec3<f32>(_e6505.x, _e6505.y, _e6507.x) * _e6423)) + (vec3<f32>(_e6507.y, _e6509.x, _e6509.y) * _e6424)) + (vec3<f32>(_e6511.x, _e6511.y, _e6513.x) * _e6426)) + (vec3<f32>(_e6513.y, _e6515.x, _e6515.y) * _e6428)) + (vec3<f32>(_e6517.x, _e6517.y, _e6519.x) * _e6432)) + (vec3<f32>(_e6519.y, _e6521.x, _e6521.y) * _e6433)) + (vec3<f32>(_e6523.x, _e6523.y, unpack2x16float(_e6497.y).x) * _e6437)) * _e6483);
                        let _e6585 = min((_e6419 + vec3<i32>(1i, 0i, 0i)), _e6438);
                        let _e6594 = (_e6389 + ((_e6585.x + (_e6415.x * (_e6585.y + (_e6415.y * _e6585.z)))) * 4i));
                        let _e6601 = ((((((vec3<f32>(_e6585) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6378) * _e6352) * 2f) - _e6352) - _e6351);
                        let _e6607 = (dot((_e6601 * inverseSqrt(max(dot(_e6601, _e6601), 0.0000000001f))), _e6393) + 1f);
                        let _e6609 = (_e6421.x * _e6451.y);
                        let _e6615 = (_e6594 + 3i);
                        let _e6619 = global_6.member[_e6615][1u];
                        let _e6624 = (((_e6609 * _e6451.z) * ((0.25f * (_e6607 * _e6607)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6619).y > 0.5f)));
                        let _e6627 = global_6.member[_e6594];
                        let _e6631 = global_6.member[(_e6594 + 1i)];
                        let _e6635 = global_6.member[(_e6594 + 2i)];
                        let _e6638 = global_6.member[_e6615];
                        let _e6640 = unpack2x16float(_e6627.x);
                        let _e6642 = unpack2x16float(_e6627.y);
                        let _e6644 = unpack2x16float(_e6627.z);
                        let _e6646 = unpack2x16float(_e6627.w);
                        let _e6648 = unpack2x16float(_e6631.x);
                        let _e6650 = unpack2x16float(_e6631.y);
                        let _e6652 = unpack2x16float(_e6631.z);
                        let _e6654 = unpack2x16float(_e6631.w);
                        let _e6656 = unpack2x16float(_e6635.x);
                        let _e6658 = unpack2x16float(_e6635.y);
                        let _e6660 = unpack2x16float(_e6635.z);
                        let _e6662 = unpack2x16float(_e6635.w);
                        let _e6664 = unpack2x16float(_e6638.x);
                        let _e6720 = ((((((((((vec3<f32>(_e6640.x, _e6640.y, _e6642.x) * 0.282095f) + (vec3<f32>(_e6642.y, _e6644.x, _e6644.y) * _e6422)) + (vec3<f32>(_e6646.x, _e6646.y, _e6648.x) * _e6423)) + (vec3<f32>(_e6648.y, _e6650.x, _e6650.y) * _e6424)) + (vec3<f32>(_e6652.x, _e6652.y, _e6654.x) * _e6426)) + (vec3<f32>(_e6654.y, _e6656.x, _e6656.y) * _e6428)) + (vec3<f32>(_e6658.x, _e6658.y, _e6660.x) * _e6432)) + (vec3<f32>(_e6660.y, _e6662.x, _e6662.y) * _e6433)) + (vec3<f32>(_e6664.x, _e6664.y, unpack2x16float(_e6638.y).x) * _e6437)) * _e6624);
                        let _e6727 = min((_e6419 + vec3<i32>(0i, 1i, 0i)), _e6438);
                        let _e6736 = (_e6389 + ((_e6727.x + (_e6415.x * (_e6727.y + (_e6415.y * _e6727.z)))) * 4i));
                        let _e6743 = ((((((vec3<f32>(_e6727) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6378) * _e6352) * 2f) - _e6352) - _e6351);
                        let _e6749 = (dot((_e6743 * inverseSqrt(max(dot(_e6743, _e6743), 0.0000000001f))), _e6393) + 1f);
                        let _e6751 = (_e6451.x * _e6421.y);
                        let _e6757 = (_e6736 + 3i);
                        let _e6761 = global_6.member[_e6757][1u];
                        let _e6766 = (((_e6751 * _e6451.z) * ((0.25f * (_e6749 * _e6749)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6761).y > 0.5f)));
                        let _e6769 = global_6.member[_e6736];
                        let _e6773 = global_6.member[(_e6736 + 1i)];
                        let _e6777 = global_6.member[(_e6736 + 2i)];
                        let _e6780 = global_6.member[_e6757];
                        let _e6782 = unpack2x16float(_e6769.x);
                        let _e6784 = unpack2x16float(_e6769.y);
                        let _e6786 = unpack2x16float(_e6769.z);
                        let _e6788 = unpack2x16float(_e6769.w);
                        let _e6790 = unpack2x16float(_e6773.x);
                        let _e6792 = unpack2x16float(_e6773.y);
                        let _e6794 = unpack2x16float(_e6773.z);
                        let _e6796 = unpack2x16float(_e6773.w);
                        let _e6798 = unpack2x16float(_e6777.x);
                        let _e6800 = unpack2x16float(_e6777.y);
                        let _e6802 = unpack2x16float(_e6777.z);
                        let _e6804 = unpack2x16float(_e6777.w);
                        let _e6806 = unpack2x16float(_e6780.x);
                        let _e6862 = ((((((((((vec3<f32>(_e6782.x, _e6782.y, _e6784.x) * 0.282095f) + (vec3<f32>(_e6784.y, _e6786.x, _e6786.y) * _e6422)) + (vec3<f32>(_e6788.x, _e6788.y, _e6790.x) * _e6423)) + (vec3<f32>(_e6790.y, _e6792.x, _e6792.y) * _e6424)) + (vec3<f32>(_e6794.x, _e6794.y, _e6796.x) * _e6426)) + (vec3<f32>(_e6796.y, _e6798.x, _e6798.y) * _e6428)) + (vec3<f32>(_e6800.x, _e6800.y, _e6802.x) * _e6432)) + (vec3<f32>(_e6802.y, _e6804.x, _e6804.y) * _e6433)) + (vec3<f32>(_e6806.x, _e6806.y, unpack2x16float(_e6780.y).x) * _e6437)) * _e6766);
                        let _e6869 = min((_e6419 + vec3<i32>(1i, 1i, 0i)), _e6438);
                        let _e6878 = (_e6389 + ((_e6869.x + (_e6415.x * (_e6869.y + (_e6415.y * _e6869.z)))) * 4i));
                        let _e6885 = ((((((vec3<f32>(_e6869) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6378) * _e6352) * 2f) - _e6352) - _e6351);
                        let _e6891 = (dot((_e6885 * inverseSqrt(max(dot(_e6885, _e6885), 0.0000000001f))), _e6393) + 1f);
                        let _e6892 = (_e6421.x * _e6421.y);
                        let _e6898 = (_e6878 + 3i);
                        let _e6902 = global_6.member[_e6898][1u];
                        let _e6907 = (((_e6892 * _e6451.z) * ((0.25f * (_e6891 * _e6891)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e6902).y > 0.5f)));
                        let _e6910 = global_6.member[_e6878];
                        let _e6914 = global_6.member[(_e6878 + 1i)];
                        let _e6918 = global_6.member[(_e6878 + 2i)];
                        let _e6921 = global_6.member[_e6898];
                        let _e6923 = unpack2x16float(_e6910.x);
                        let _e6925 = unpack2x16float(_e6910.y);
                        let _e6927 = unpack2x16float(_e6910.z);
                        let _e6929 = unpack2x16float(_e6910.w);
                        let _e6931 = unpack2x16float(_e6914.x);
                        let _e6933 = unpack2x16float(_e6914.y);
                        let _e6935 = unpack2x16float(_e6914.z);
                        let _e6937 = unpack2x16float(_e6914.w);
                        let _e6939 = unpack2x16float(_e6918.x);
                        let _e6941 = unpack2x16float(_e6918.y);
                        let _e6943 = unpack2x16float(_e6918.z);
                        let _e6945 = unpack2x16float(_e6918.w);
                        let _e6947 = unpack2x16float(_e6921.x);
                        let _e7003 = ((((((((((vec3<f32>(_e6923.x, _e6923.y, _e6925.x) * 0.282095f) + (vec3<f32>(_e6925.y, _e6927.x, _e6927.y) * _e6422)) + (vec3<f32>(_e6929.x, _e6929.y, _e6931.x) * _e6423)) + (vec3<f32>(_e6931.y, _e6933.x, _e6933.y) * _e6424)) + (vec3<f32>(_e6935.x, _e6935.y, _e6937.x) * _e6426)) + (vec3<f32>(_e6937.y, _e6939.x, _e6939.y) * _e6428)) + (vec3<f32>(_e6941.x, _e6941.y, _e6943.x) * _e6432)) + (vec3<f32>(_e6943.y, _e6945.x, _e6945.y) * _e6433)) + (vec3<f32>(_e6947.x, _e6947.y, unpack2x16float(_e6921.y).x) * _e6437)) * _e6907);
                        let _e7010 = min((_e6419 + vec3<i32>(0i, 0i, 1i)), _e6438);
                        let _e7019 = (_e6389 + ((_e7010.x + (_e6415.x * (_e7010.y + (_e6415.y * _e7010.z)))) * 4i));
                        let _e7026 = ((((((vec3<f32>(_e7010) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6378) * _e6352) * 2f) - _e6352) - _e6351);
                        let _e7032 = (dot((_e7026 * inverseSqrt(max(dot(_e7026, _e7026), 0.0000000001f))), _e6393) + 1f);
                        let _e7039 = (_e7019 + 3i);
                        let _e7043 = global_6.member[_e7039][1u];
                        let _e7048 = (((_e6467 * _e6421.z) * ((0.25f * (_e7032 * _e7032)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7043).y > 0.5f)));
                        let _e7051 = global_6.member[_e7019];
                        let _e7055 = global_6.member[(_e7019 + 1i)];
                        let _e7059 = global_6.member[(_e7019 + 2i)];
                        let _e7062 = global_6.member[_e7039];
                        let _e7064 = unpack2x16float(_e7051.x);
                        let _e7066 = unpack2x16float(_e7051.y);
                        let _e7068 = unpack2x16float(_e7051.z);
                        let _e7070 = unpack2x16float(_e7051.w);
                        let _e7072 = unpack2x16float(_e7055.x);
                        let _e7074 = unpack2x16float(_e7055.y);
                        let _e7076 = unpack2x16float(_e7055.z);
                        let _e7078 = unpack2x16float(_e7055.w);
                        let _e7080 = unpack2x16float(_e7059.x);
                        let _e7082 = unpack2x16float(_e7059.y);
                        let _e7084 = unpack2x16float(_e7059.z);
                        let _e7086 = unpack2x16float(_e7059.w);
                        let _e7088 = unpack2x16float(_e7062.x);
                        let _e7144 = ((((((((((vec3<f32>(_e7064.x, _e7064.y, _e7066.x) * 0.282095f) + (vec3<f32>(_e7066.y, _e7068.x, _e7068.y) * _e6422)) + (vec3<f32>(_e7070.x, _e7070.y, _e7072.x) * _e6423)) + (vec3<f32>(_e7072.y, _e7074.x, _e7074.y) * _e6424)) + (vec3<f32>(_e7076.x, _e7076.y, _e7078.x) * _e6426)) + (vec3<f32>(_e7078.y, _e7080.x, _e7080.y) * _e6428)) + (vec3<f32>(_e7082.x, _e7082.y, _e7084.x) * _e6432)) + (vec3<f32>(_e7084.y, _e7086.x, _e7086.y) * _e6433)) + (vec3<f32>(_e7088.x, _e7088.y, unpack2x16float(_e7062.y).x) * _e6437)) * _e7048);
                        let _e7151 = min((_e6419 + vec3<i32>(1i, 0i, 1i)), _e6438);
                        let _e7160 = (_e6389 + ((_e7151.x + (_e6415.x * (_e7151.y + (_e6415.y * _e7151.z)))) * 4i));
                        let _e7167 = ((((((vec3<f32>(_e7151) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6378) * _e6352) * 2f) - _e6352) - _e6351);
                        let _e7173 = (dot((_e7167 * inverseSqrt(max(dot(_e7167, _e7167), 0.0000000001f))), _e6393) + 1f);
                        let _e7179 = (_e7160 + 3i);
                        let _e7183 = global_6.member[_e7179][1u];
                        let _e7188 = (((_e6609 * _e6421.z) * ((0.25f * (_e7173 * _e7173)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7183).y > 0.5f)));
                        let _e7191 = global_6.member[_e7160];
                        let _e7195 = global_6.member[(_e7160 + 1i)];
                        let _e7199 = global_6.member[(_e7160 + 2i)];
                        let _e7202 = global_6.member[_e7179];
                        let _e7204 = unpack2x16float(_e7191.x);
                        let _e7206 = unpack2x16float(_e7191.y);
                        let _e7208 = unpack2x16float(_e7191.z);
                        let _e7210 = unpack2x16float(_e7191.w);
                        let _e7212 = unpack2x16float(_e7195.x);
                        let _e7214 = unpack2x16float(_e7195.y);
                        let _e7216 = unpack2x16float(_e7195.z);
                        let _e7218 = unpack2x16float(_e7195.w);
                        let _e7220 = unpack2x16float(_e7199.x);
                        let _e7222 = unpack2x16float(_e7199.y);
                        let _e7224 = unpack2x16float(_e7199.z);
                        let _e7226 = unpack2x16float(_e7199.w);
                        let _e7228 = unpack2x16float(_e7202.x);
                        let _e7284 = ((((((((((vec3<f32>(_e7204.x, _e7204.y, _e7206.x) * 0.282095f) + (vec3<f32>(_e7206.y, _e7208.x, _e7208.y) * _e6422)) + (vec3<f32>(_e7210.x, _e7210.y, _e7212.x) * _e6423)) + (vec3<f32>(_e7212.y, _e7214.x, _e7214.y) * _e6424)) + (vec3<f32>(_e7216.x, _e7216.y, _e7218.x) * _e6426)) + (vec3<f32>(_e7218.y, _e7220.x, _e7220.y) * _e6428)) + (vec3<f32>(_e7222.x, _e7222.y, _e7224.x) * _e6432)) + (vec3<f32>(_e7224.y, _e7226.x, _e7226.y) * _e6433)) + (vec3<f32>(_e7228.x, _e7228.y, unpack2x16float(_e7202.y).x) * _e6437)) * _e7188);
                        let _e7291 = min((_e6419 + vec3<i32>(0i, 1i, 1i)), _e6438);
                        let _e7300 = (_e6389 + ((_e7291.x + (_e6415.x * (_e7291.y + (_e6415.y * _e7291.z)))) * 4i));
                        let _e7307 = ((((((vec3<f32>(_e7291) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6378) * _e6352) * 2f) - _e6352) - _e6351);
                        let _e7313 = (dot((_e7307 * inverseSqrt(max(dot(_e7307, _e7307), 0.0000000001f))), _e6393) + 1f);
                        let _e7319 = (_e7300 + 3i);
                        let _e7323 = global_6.member[_e7319][1u];
                        let _e7328 = (((_e6751 * _e6421.z) * ((0.25f * (_e7313 * _e7313)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7323).y > 0.5f)));
                        let _e7331 = global_6.member[_e7300];
                        let _e7335 = global_6.member[(_e7300 + 1i)];
                        let _e7339 = global_6.member[(_e7300 + 2i)];
                        let _e7342 = global_6.member[_e7319];
                        let _e7344 = unpack2x16float(_e7331.x);
                        let _e7346 = unpack2x16float(_e7331.y);
                        let _e7348 = unpack2x16float(_e7331.z);
                        let _e7350 = unpack2x16float(_e7331.w);
                        let _e7352 = unpack2x16float(_e7335.x);
                        let _e7354 = unpack2x16float(_e7335.y);
                        let _e7356 = unpack2x16float(_e7335.z);
                        let _e7358 = unpack2x16float(_e7335.w);
                        let _e7360 = unpack2x16float(_e7339.x);
                        let _e7362 = unpack2x16float(_e7339.y);
                        let _e7364 = unpack2x16float(_e7339.z);
                        let _e7366 = unpack2x16float(_e7339.w);
                        let _e7368 = unpack2x16float(_e7342.x);
                        let _e7424 = ((((((((((vec3<f32>(_e7344.x, _e7344.y, _e7346.x) * 0.282095f) + (vec3<f32>(_e7346.y, _e7348.x, _e7348.y) * _e6422)) + (vec3<f32>(_e7350.x, _e7350.y, _e7352.x) * _e6423)) + (vec3<f32>(_e7352.y, _e7354.x, _e7354.y) * _e6424)) + (vec3<f32>(_e7356.x, _e7356.y, _e7358.x) * _e6426)) + (vec3<f32>(_e7358.y, _e7360.x, _e7360.y) * _e6428)) + (vec3<f32>(_e7362.x, _e7362.y, _e7364.x) * _e6432)) + (vec3<f32>(_e7364.y, _e7366.x, _e7366.y) * _e6433)) + (vec3<f32>(_e7368.x, _e7368.y, unpack2x16float(_e7342.y).x) * _e6437)) * _e7328);
                        let _e7431 = min((_e6419 + vec3<i32>(1i, 1i, 1i)), _e6438);
                        let _e7440 = (_e6389 + ((_e7431.x + (_e6415.x * (_e7431.y + (_e6415.y * _e7431.z)))) * 4i));
                        let _e7447 = ((((((vec3<f32>(_e7431) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e6378) * _e6352) * 2f) - _e6352) - _e6351);
                        let _e7453 = (dot((_e7447 * inverseSqrt(max(dot(_e7447, _e7447), 0.0000000001f))), _e6393) + 1f);
                        let _e7459 = (_e7440 + 3i);
                        let _e7463 = global_6.member[_e7459][1u];
                        let _e7468 = (((_e6892 * _e6421.z) * ((0.25f * (_e7453 * _e7453)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e7463).y > 0.5f)));
                        let _e7471 = global_6.member[_e7440];
                        let _e7475 = global_6.member[(_e7440 + 1i)];
                        let _e7479 = global_6.member[(_e7440 + 2i)];
                        let _e7482 = global_6.member[_e7459];
                        let _e7484 = unpack2x16float(_e7471.x);
                        let _e7486 = unpack2x16float(_e7471.y);
                        let _e7488 = unpack2x16float(_e7471.z);
                        let _e7490 = unpack2x16float(_e7471.w);
                        let _e7492 = unpack2x16float(_e7475.x);
                        let _e7494 = unpack2x16float(_e7475.y);
                        let _e7496 = unpack2x16float(_e7475.z);
                        let _e7498 = unpack2x16float(_e7475.w);
                        let _e7500 = unpack2x16float(_e7479.x);
                        let _e7502 = unpack2x16float(_e7479.y);
                        let _e7504 = unpack2x16float(_e7479.z);
                        let _e7506 = unpack2x16float(_e7479.w);
                        let _e7508 = unpack2x16float(_e7482.x);
                        let _e7564 = ((((((((((vec3<f32>(_e7484.x, _e7484.y, _e7486.x) * 0.282095f) + (vec3<f32>(_e7486.y, _e7488.x, _e7488.y) * _e6422)) + (vec3<f32>(_e7490.x, _e7490.y, _e7492.x) * _e6423)) + (vec3<f32>(_e7492.y, _e7494.x, _e7494.y) * _e6424)) + (vec3<f32>(_e7496.x, _e7496.y, _e7498.x) * _e6426)) + (vec3<f32>(_e7498.y, _e7500.x, _e7500.y) * _e6428)) + (vec3<f32>(_e7502.x, _e7502.y, _e7504.x) * _e6432)) + (vec3<f32>(_e7504.y, _e7506.x, _e7506.y) * _e6433)) + (vec3<f32>(_e7508.x, _e7508.y, unpack2x16float(_e7482.y).x) * _e6437)) * _e7468);
                        let _e7569 = (((((((vec4<f32>(_e6579.x, _e6579.y, _e6579.z, _e6483) + vec4<f32>(_e6720.x, _e6720.y, _e6720.z, _e6624)) + vec4<f32>(_e6862.x, _e6862.y, _e6862.z, _e6766)) + vec4<f32>(_e7003.x, _e7003.y, _e7003.z, _e6907)) + vec4<f32>(_e7144.x, _e7144.y, _e7144.z, _e7048)) + vec4<f32>(_e7284.x, _e7284.y, _e7284.z, _e7188)) + vec4<f32>(_e7424.x, _e7424.y, _e7424.z, _e7328)) + vec4<f32>(_e7564.x, _e7564.y, _e7564.z, _e7468));
                        phi_44664_ = _e6314;
                        if (_e7569.w > 0.00001f) {
                            phi_44664_ = mix(_e6314, ((max(_e7569.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e7569.w)) * _e6383.z), vec3(_e6371));
                        }
                        let _e7581 = phi_44664_;
                        phi_44663_ = _e7581;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7583 = phi_44663_;
                        phi_42924_ = _e7583;
                        phi_42923_ = (_e6316 + 1i);
                    }
                }
                let _e15419 = local_158;
                phi_43017_ = _e15419;
            }
            let _e7586 = phi_43017_;
            let _e7589 = global.member_34[0u];
            phi_43038_ = _e6301;
            if (_e7589 > 0.5f) {
                phi_42995_ = vec3<f32>(0f, 0f, 0f);
                phi_42929_ = 0f;
                phi_42928_ = 0i;
                loop {
                    let _e7593 = phi_42995_;
                    let _e7595 = phi_42929_;
                    let _e7597 = phi_42928_;
                    local_99 = _e7595;
                    local_100 = _e7593;
                    if (_e7597 < i32(_e7589)) {
                        if (_e7595 > 0.999f) {
                            break;
                        }
                        let _e7600 = (_e7597 * 8i);
                        let _e7603 = global_6.member[_e7600];
                        let _e7604 = bitcast<vec4<f32>>(_e7603);
                        let _e7608 = global_6.member[(_e7600 + 1i)];
                        let _e7609 = bitcast<vec4<f32>>(_e7608);
                        let _e7613 = global_6.member[(_e7600 + 2i)];
                        let _e7614 = bitcast<vec4<f32>>(_e7613);
                        let _e7615 = _e7604.xyz;
                        let _e7619 = _e7609.xyz;
                        let _e7623 = _e7614.xyz;
                        let _e7627 = vec3<f32>((dot(_e7615, _e1444) + _e7604.w), (dot(_e7619, _e1444) + _e7609.w), (dot(_e7623, _e1444) + _e7614.w));
                        let _e7631 = global_6.member[(_e7600 + 3i)];
                        let _e7632 = bitcast<vec4<f32>>(_e7631);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e7637 = (_e7632.xyz - abs(_e7627));
                                let _e7642 = min(_e7637.x, min(_e7637.y, _e7637.z));
                                if (_e7642 <= 0f) {
                                    phi_42930_ = 0f;
                                    break;
                                }
                                if (_e7632.w <= 0f) {
                                    phi_42930_ = 1f;
                                    break;
                                }
                                let _e7646 = min((_e7642 / _e7632.w), 1f);
                                phi_42930_ = ((_e7646 * _e7646) * (3f - (2f * _e7646)));
                                break;
                            }
                        }
                        let _e7652 = phi_42930_;
                        if (_e7652 <= 0f) {
                            phi_44669_ = _e7593;
                            phi_44668_ = _e7595;
                            continue;
                        }
                        let _e7657 = global_6.member[(_e7600 + 4i)];
                        let _e7658 = bitcast<vec4<f32>>(_e7657);
                        let _e7662 = global_6.member[(_e7600 + 5i)];
                        let _e7663 = bitcast<vec4<f32>>(_e7662);
                        let _e7667 = vec3<f32>(dot(_e7615, _e6117), dot(_e7619, _e6117), dot(_e7623, _e6117));
                        if (_e7658.w > 0.5f) {
                            let _e7670 = _e7658.xyz;
                            let _e7672 = -(_e7670);
                            let _e7673 = clamp(_e7627, _e7672, _e7670);
                            let _e7677 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e7667));
                            let _e7681 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e7672, _e7670, step(vec3<f32>(0f, 0f, 0f), _e7667)) - _e7673) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e7667, _e7677)), _e7677);
                            let _e7690 = ((_e7673 + (_e7667 * max(min(_e7681.x, min(_e7681.y, _e7681.z)), 0f))) - _e7663.xyz);
                            if (dot(_e7690, _e7690) > 0.000000000001f) {
                                phi_42931_ = normalize(_e7690);
                            } else {
                                phi_42931_ = _e7667;
                            }
                            let _e7695 = phi_42931_;
                            phi_42932_ = _e7695;
                        } else {
                            phi_42932_ = _e7667;
                        }
                        let _e7697 = phi_42932_;
                        let _e7702 = global_6.member[(_e7600 + 6i)][0u];
                        let _e7703 = bitcast<i32>(_e7702);
                        let _e7714 = vec2<f32>(((atan2(_e7697.x, -(_e7697.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e7697.y, -1f, 1f)) * 0.31830987f));
                        let _e7716 = ((_e7714 * vec2<f32>(256f, 128f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7717 = floor(_e7716);
                        let _e7718 = (_e7716 - _e7717);
                        let _e7720 = i32(_e7717.x);
                        let _e7722 = i32(_e7717.y);
                        phi_42933_ = _e7720;
                        if (_e7720 < 0i) {
                            phi_42933_ = (_e7720 + 256i);
                        }
                        let _e7726 = phi_42933_;
                        phi_42934_ = _e7726;
                        if (_e7726 >= 256i) {
                            phi_42934_ = (_e7726 - 256i);
                        }
                        let _e7730 = phi_42934_;
                        let _e7731 = (_e7730 + 1i);
                        let _e7733 = select(_e7731, 0i, (_e7731 == 256i));
                        let _e7738 = (_e7703 + (max(_e7722, 0i) * 256i));
                        let _e7739 = (_e7738 + _e7730);
                        let _e7744 = global_6.member[(_e7739 >> bitcast<u32>(1i))];
                        if ((_e7739 & 1i) == 0i) {
                            phi_42940_ = _e7744.xy;
                        } else {
                            phi_42940_ = _e7744.zw;
                        }
                        let _e7750 = phi_42940_;
                        let _e7752 = unpack2x16float(_e7750.x);
                        let _e7759 = (_e7738 + _e7733);
                        let _e7764 = global_6.member[(_e7759 >> bitcast<u32>(1i))];
                        if ((_e7759 & 1i) == 0i) {
                            phi_42942_ = _e7764.xy;
                        } else {
                            phi_42942_ = _e7764.zw;
                        }
                        let _e7770 = phi_42942_;
                        let _e7772 = unpack2x16float(_e7770.x);
                        let _e7780 = (_e7703 + (min((_e7722 + 1i), 127i) * 256i));
                        let _e7781 = (_e7780 + _e7730);
                        let _e7786 = global_6.member[(_e7781 >> bitcast<u32>(1i))];
                        if ((_e7781 & 1i) == 0i) {
                            phi_42945_ = _e7786.xy;
                        } else {
                            phi_42945_ = _e7786.zw;
                        }
                        let _e7792 = phi_42945_;
                        let _e7794 = unpack2x16float(_e7792.x);
                        let _e7801 = (_e7780 + _e7733);
                        let _e7806 = global_6.member[(_e7801 >> bitcast<u32>(1i))];
                        if ((_e7801 & 1i) == 0i) {
                            phi_42946_ = _e7806.xy;
                        } else {
                            phi_42946_ = _e7806.zw;
                        }
                        let _e7812 = phi_42946_;
                        let _e7814 = unpack2x16float(_e7812.x);
                        let _e7822 = vec3(_e7718.x);
                        let _e7828 = (_e7703 + 32768i);
                        let _e7830 = ((_e7714 * vec2<f32>(128f, 64f)) - vec2<f32>(0.5f, 0.5f));
                        let _e7831 = floor(_e7830);
                        let _e7832 = (_e7830 - _e7831);
                        let _e7834 = i32(_e7831.x);
                        let _e7836 = i32(_e7831.y);
                        phi_42947_ = _e7834;
                        if (_e7834 < 0i) {
                            phi_42947_ = (_e7834 + 128i);
                        }
                        let _e7840 = phi_42947_;
                        phi_42948_ = _e7840;
                        if (_e7840 >= 128i) {
                            phi_42948_ = (_e7840 - 128i);
                        }
                        let _e7844 = phi_42948_;
                        let _e7845 = (_e7844 + 1i);
                        let _e7847 = select(_e7845, 0i, (_e7845 == 128i));
                        let _e7852 = (_e7828 + (max(_e7836, 0i) * 128i));
                        let _e7853 = (_e7852 + _e7844);
                        let _e7858 = global_6.member[(_e7853 >> bitcast<u32>(1i))];
                        if ((_e7853 & 1i) == 0i) {
                            phi_42954_ = _e7858.xy;
                        } else {
                            phi_42954_ = _e7858.zw;
                        }
                        let _e7864 = phi_42954_;
                        let _e7866 = unpack2x16float(_e7864.x);
                        let _e7873 = (_e7852 + _e7847);
                        let _e7878 = global_6.member[(_e7873 >> bitcast<u32>(1i))];
                        if ((_e7873 & 1i) == 0i) {
                            phi_42956_ = _e7878.xy;
                        } else {
                            phi_42956_ = _e7878.zw;
                        }
                        let _e7884 = phi_42956_;
                        let _e7886 = unpack2x16float(_e7884.x);
                        let _e7894 = (_e7828 + (min((_e7836 + 1i), 63i) * 128i));
                        let _e7895 = (_e7894 + _e7844);
                        let _e7900 = global_6.member[(_e7895 >> bitcast<u32>(1i))];
                        if ((_e7895 & 1i) == 0i) {
                            phi_42959_ = _e7900.xy;
                        } else {
                            phi_42959_ = _e7900.zw;
                        }
                        let _e7906 = phi_42959_;
                        let _e7908 = unpack2x16float(_e7906.x);
                        let _e7915 = (_e7894 + _e7847);
                        let _e7920 = global_6.member[(_e7915 >> bitcast<u32>(1i))];
                        if ((_e7915 & 1i) == 0i) {
                            phi_42960_ = _e7920.xy;
                        } else {
                            phi_42960_ = _e7920.zw;
                        }
                        let _e7926 = phi_42960_;
                        let _e7928 = unpack2x16float(_e7926.x);
                        let _e7936 = vec3(_e7832.x);
                        let _e7946 = (_e7652 * (1f - _e7595));
                        phi_44669_ = (_e7593 + ((mix(mix(mix(vec3<f32>(_e7752.x, _e7752.y, unpack2x16float(_e7750.y).x), vec3<f32>(_e7772.x, _e7772.y, unpack2x16float(_e7770.y).x), _e7822), mix(vec3<f32>(_e7794.x, _e7794.y, unpack2x16float(_e7792.y).x), vec3<f32>(_e7814.x, _e7814.y, unpack2x16float(_e7812.y).x), _e7822), vec3(_e7718.y)), mix(mix(vec3<f32>(_e7866.x, _e7866.y, unpack2x16float(_e7864.y).x), vec3<f32>(_e7886.x, _e7886.y, unpack2x16float(_e7884.y).x), _e7936), mix(vec3<f32>(_e7908.x, _e7908.y, unpack2x16float(_e7906.y).x), vec3<f32>(_e7928.x, _e7928.y, unpack2x16float(_e7926.y).x), _e7936), vec3(_e7832.y)), vec3<f32>(0.35f, 0.35f, 0.35f)) * _e7663.w) * _e7946));
                        phi_44668_ = (_e7595 + _e7946);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e7951 = phi_44669_;
                        let _e7953 = phi_44668_;
                        phi_42995_ = _e7951;
                        phi_42929_ = _e7953;
                        phi_42928_ = (_e7597 + 1i);
                    }
                }
                let _e7956 = local_99;
                let _e7960 = local_100;
                phi_43038_ = (_e7960 + (_e6301 * (1f - _e7956)));
            }
            let _e7963 = phi_43038_;
            let _e7966 = ((((vec3(((max(((dot(_e4747, _e1440) * 0.65f) + (_e6098 * 0.35f)), 0f) * _e6077) + (max(((_e6098 + 0.3f) * 0.7692308f), 0f) * _e6075))) * _e2238) * _e2229) * _e6097) + ((_e7586 * _e2325) * _e6096));
            let _e7968 = max(dot(_e1451, _e1446), 0.0001f);
            let _e7969 = clamp(_e6098, 0f, 1f);
            let _e7977 = clamp(dot(_e1451, _e1448), 0f, 1f);
            let _e7980 = (((_e7977 * _e7977) * -0.999976f) + 1f);
            let _e7986 = sqrt((((_e7968 * _e7968) * 0.999976f) + 0.00002401f));
            let _e8002 = (((((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1446, _e1448), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e7980) * _e7980) * max(((_e7969 * _e7986) + (_e7968 * sqrt((((_e7969 * _e7969) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e7969) * _e2238) * _e2229) * _e6097);
            let _e8005 = global.member_13[3u];
            phi_43110_ = _e7966;
            phi_43073_ = _e8002;
            if (_e8005 > 0.5f) {
                let _e8008 = global.member_11;
                let _e8013 = global.member_11[3u];
                let _e8015 = global_3;
                let _e8018 = global.member_12;
                let _e8023 = global.member_13;
                let _e8026 = clamp(floor((_e8015.xy * _e8018.xy)), vec2<f32>(0f, 0f), (_e8023.xy - vec2<f32>(1f, 1f)));
                let _e8031 = global.member_12[2u];
                let _e8035 = global.member_12[3u];
                let _e8040 = global.member_13[2u];
                let _e8045 = global.member_13[1u];
                let _e8051 = global.member_13[0u];
                let _e8055 = u32(((((clamp(floor(((log2(max((dot(_e8008.xyz, _e1444) + _e8013), 0.000001f)) * _e8031) + _e8035)), 0f, (_e8040 - 1f)) * _e8045) + _e8026.y) * _e8051) + _e8026.x));
                let _e8062 = global_23.member[(_e8055 >> bitcast<u32>(2i))][(_e8055 & 3u)];
                let _e8063 = (_e8062 & 65535u);
                phi_43111_ = _e7966;
                phi_43074_ = _e8002;
                phi_43070_ = _e8063;
                loop {
                    let _e8067 = phi_43111_;
                    let _e8069 = phi_43074_;
                    let _e8071 = phi_43070_;
                    local_159 = _e8067;
                    local_160 = _e8069;
                    if (_e8071 < (_e8063 + (_e8062 >> bitcast<u32>(16i)))) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8074 = (_e8071 / 3u);
                        let _e8081 = global_24.member[(_e8074 >> bitcast<u32>(2i))][(_e8074 & 3u)];
                        let _e8087 = ((_e8081 >> bitcast<u32>(((_e8071 - (_e8074 * 3u)) * 10u))) & 1023u);
                        let _e8090 = global_19.member[_e8087];
                        let _e8092 = (_e8090.xyz - _e1444);
                        let _e8093 = dot(_e8092, _e8092);
                        let _e8095 = (_e8093 * _e8090.w);
                        let _e8098 = clamp((1f - (_e8095 * _e8095)), 0f, 1f);
                        let _e8101 = (_e8092 * inverseSqrt(max(_e8093, 0.00000001f)));
                        let _e8104 = global_21.member[_e8087];
                        let _e8107 = global_22.member[_e8087];
                        let _e8115 = clamp(((dot(-(_e8101), _e8107.xyz) * _e8104.w) + _e8107.w), 0f, 1f);
                        let _e8123 = ((_e8104.xyz * ((((_e8098 * _e8098) * _e8115) * _e8115) / max(_e8093, 0.0001f))) * _e6097);
                        let _e8124 = dot(_e1451, _e8101);
                        let _e8140 = normalize((_e8101 + _e1446));
                        let _e8141 = clamp(_e8124, 0f, 1f);
                        let _e8149 = clamp(dot(_e1451, _e8140), 0f, 1f);
                        let _e8152 = (((_e8149 * _e8149) * -0.999976f) + 1f);
                        phi_43111_ = (_e8067 + (vec3(((max(((dot(_e4747, _e8101) * 0.65f) + (_e8124 * 0.35f)), 0f) * _e6077) + (max(((_e8124 + 0.3f) * 0.7692308f), 0f) * _e6075))) * _e8123));
                        phi_43074_ = (_e8069 + (((((vec3<f32>(0.025f, 0.025f, 0.025f) + (vec3<f32>(0.975f, 0.975f, 0.975f) * pow((1f - clamp(dot(_e1446, _e8140), 0f, 1f)), 5f))) * (0.000012005f / (((3.1415927f * _e8152) * _e8152) * max(((_e8141 * _e7986) + (_e7968 * sqrt((((_e8141 * _e8141) * 0.999976f) + 0.00002401f)))), 0.00001f)))) * 3.1415927f) * _e8141) * _e8123));
                        phi_43070_ = (_e8071 + bitcast<u32>(1i));
                    }
                }
                let _e15448 = local_159;
                phi_43110_ = _e15448;
                let _e15451 = local_160;
                phi_43073_ = _e15451;
            }
            let _e8173 = phi_43110_;
            let _e8175 = phi_43073_;
            if _e6121 {
                let _e8180 = textureSample(global_9, global_10, (((vec2<f32>(_e7968, 0.07f) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_43071_ = _e8180.xy;
            } else {
                phi_43071_ = ((vec2<f32>(-1.04f, 1.04f) * ((min(0.8649f, exp2((-9.28f * _e7968))) * 0.93f) + 0.040575f)) + vec2<f32>(0.99995995f, -0.038459998f));
            }
            let _e8190 = phi_43071_;
            let _e8195 = ((vec3<f32>(0.025f, 0.025f, 0.025f) * _e8190.x) + vec3(_e8190.y));
            let _e8199 = (_e8175 + ((_e8195 * _e7963) * mix(1f, _e6096, 0.7f)));
            phi_44051_ = _e8199;
            phi_43389_ = ((((_e6079 * _e2231) * _e8173) * (vec3<f32>(1f, 1f, 1f) - _e8195)) + _e8199);
        } else {
            switch bitcast<i32>(0u) {
                default: {
                    let _e8207 = global_25.member_3[1u];
                    let _e8210 = global_25.member_3[0u];
                    if ((_e8210 <= 0f) || (_e8207 <= 0f)) {
                        phi_42116_ = _e1436;
                        break;
                    }
                    let _e8214 = global_14;
                    let _e8215 = dpdx(_e8214);
                    let _e8216 = dpdy(_e8214);
                    let _e8220 = (max(length(_e8215), length(_e8216)) * _e8207);
                    let _e8222 = (1f - smoothstep(0.25f, 0.7f, _e8220));
                    if (_e8222 <= 0f) {
                        phi_42116_ = _e1436;
                        break;
                    }
                    let _e8224 = (_e8214 * _e8207);
                    let _e8225 = floor(_e8224);
                    let _e8226 = (_e8224 - _e8225);
                    let _e8230 = ((_e8226 * _e8226) * (vec3<f32>(3f, 3f, 3f) - (_e8226 * 2f)));
                    let _e8235 = bitcast<vec3<u32>>(vec3<i32>(_e8225));
                    let _e8244 = ((((_e8235.x * 1597334677u) ^ (_e8235.y * 3812015801u)) ^ (_e8235.z * 2798796415u)) * 1597334677u);
                    let _e8249 = f32(((_e8244 ^ (_e8244 >> bitcast<u32>(16i))) & 65535u));
                    let _e8250 = (_e8249 * 0.000015259022f);
                    let _e8253 = bitcast<vec3<u32>>(vec3<i32>((_e8225 + vec3<f32>(1f, 0f, 0f))));
                    let _e8262 = ((((_e8253.x * 1597334677u) ^ (_e8253.y * 3812015801u)) ^ (_e8253.z * 2798796415u)) * 1597334677u);
                    let _e8268 = (f32(((_e8262 ^ (_e8262 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8271 = bitcast<vec3<u32>>(vec3<i32>((_e8225 + vec3<f32>(0f, 1f, 0f))));
                    let _e8280 = ((((_e8271.x * 1597334677u) ^ (_e8271.y * 3812015801u)) ^ (_e8271.z * 2798796415u)) * 1597334677u);
                    let _e8286 = (f32(((_e8280 ^ (_e8280 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8289 = bitcast<vec3<u32>>(vec3<i32>((_e8225 + vec3<f32>(1f, 1f, 0f))));
                    let _e8298 = ((((_e8289.x * 1597334677u) ^ (_e8289.y * 3812015801u)) ^ (_e8289.z * 2798796415u)) * 1597334677u);
                    let _e8304 = (f32(((_e8298 ^ (_e8298 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8307 = bitcast<vec3<u32>>(vec3<i32>((_e8225 + vec3<f32>(0f, 0f, 1f))));
                    let _e8316 = ((((_e8307.x * 1597334677u) ^ (_e8307.y * 3812015801u)) ^ (_e8307.z * 2798796415u)) * 1597334677u);
                    let _e8322 = (f32(((_e8316 ^ (_e8316 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8325 = bitcast<vec3<u32>>(vec3<i32>((_e8225 + vec3<f32>(1f, 0f, 1f))));
                    let _e8334 = ((((_e8325.x * 1597334677u) ^ (_e8325.y * 3812015801u)) ^ (_e8325.z * 2798796415u)) * 1597334677u);
                    let _e8340 = (f32(((_e8334 ^ (_e8334 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8343 = bitcast<vec3<u32>>(vec3<i32>((_e8225 + vec3<f32>(0f, 1f, 1f))));
                    let _e8352 = ((((_e8343.x * 1597334677u) ^ (_e8343.y * 3812015801u)) ^ (_e8343.z * 2798796415u)) * 1597334677u);
                    let _e8358 = (f32(((_e8352 ^ (_e8352 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8361 = bitcast<vec3<u32>>(vec3<i32>((_e8225 + vec3<f32>(1f, 1f, 1f))));
                    let _e8370 = ((((_e8361.x * 1597334677u) ^ (_e8361.y * 3812015801u)) ^ (_e8361.z * 2798796415u)) * 1597334677u);
                    let _e8377 = (_e8268 - _e8250);
                    let _e8378 = (_e8286 - _e8250);
                    let _e8379 = (_e8322 - _e8250);
                    let _e8380 = (_e8250 - _e8268);
                    let _e8382 = ((_e8380 - _e8286) + _e8304);
                    let _e8385 = (((_e8250 - _e8286) - _e8322) + _e8358);
                    let _e8387 = ((_e8380 - _e8322) + _e8340);
                    let _e8395 = ((((((((_e8249 * -0.000015259022f) + _e8268) + _e8286) - _e8304) + _e8322) - _e8340) - _e8358) + (f32(((_e8370 ^ (_e8370 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8405 = (_e8382 * _e8230.x);
                    let _e8408 = (_e8385 * _e8230.y);
                    let _e8411 = (_e8387 * _e8230.z);
                    let _e8415 = ((_e8395 * _e8230.x) * _e8230.y);
                    let _e8417 = (((((((_e8250 + (_e8377 * _e8230.x)) + (_e8378 * _e8230.y)) + (_e8379 * _e8230.z)) + (_e8405 * _e8230.y)) + (_e8408 * _e8230.z)) + (_e8411 * _e8230.x)) + (_e8415 * _e8230.z));
                    let _e8435 = (((_e8226 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8226)) * vec3<f32>((((_e8377 + (_e8382 * _e8230.y)) + _e8411) + ((_e8395 * _e8230.y) * _e8230.z)), (((_e8378 + (_e8385 * _e8230.z)) + _e8405) + ((_e8395 * _e8230.z) * _e8230.x)), (((_e8379 + (_e8387 * _e8230.x)) + _e8408) + _e8415)));
                    let _e8440 = (1f - _e8417);
                    let _e8447 = ((_e8224 * vec3<f32>(2.9f, 2.3f, 2.6f)) + vec3<f32>(13.1f, 7.7f, 3.3f));
                    let _e8448 = floor(_e8447);
                    let _e8449 = (_e8447 - _e8448);
                    let _e8453 = ((_e8449 * _e8449) * (vec3<f32>(3f, 3f, 3f) - (_e8449 * 2f)));
                    let _e8458 = bitcast<vec3<u32>>(vec3<i32>(_e8448));
                    let _e8467 = ((((_e8458.x * 1597334677u) ^ (_e8458.y * 3812015801u)) ^ (_e8458.z * 2798796415u)) * 1597334677u);
                    let _e8472 = f32(((_e8467 ^ (_e8467 >> bitcast<u32>(16i))) & 65535u));
                    let _e8473 = (_e8472 * 0.000015259022f);
                    let _e8476 = bitcast<vec3<u32>>(vec3<i32>((_e8448 + vec3<f32>(1f, 0f, 0f))));
                    let _e8485 = ((((_e8476.x * 1597334677u) ^ (_e8476.y * 3812015801u)) ^ (_e8476.z * 2798796415u)) * 1597334677u);
                    let _e8491 = (f32(((_e8485 ^ (_e8485 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8494 = bitcast<vec3<u32>>(vec3<i32>((_e8448 + vec3<f32>(0f, 1f, 0f))));
                    let _e8503 = ((((_e8494.x * 1597334677u) ^ (_e8494.y * 3812015801u)) ^ (_e8494.z * 2798796415u)) * 1597334677u);
                    let _e8509 = (f32(((_e8503 ^ (_e8503 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8512 = bitcast<vec3<u32>>(vec3<i32>((_e8448 + vec3<f32>(1f, 1f, 0f))));
                    let _e8521 = ((((_e8512.x * 1597334677u) ^ (_e8512.y * 3812015801u)) ^ (_e8512.z * 2798796415u)) * 1597334677u);
                    let _e8527 = (f32(((_e8521 ^ (_e8521 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8530 = bitcast<vec3<u32>>(vec3<i32>((_e8448 + vec3<f32>(0f, 0f, 1f))));
                    let _e8539 = ((((_e8530.x * 1597334677u) ^ (_e8530.y * 3812015801u)) ^ (_e8530.z * 2798796415u)) * 1597334677u);
                    let _e8545 = (f32(((_e8539 ^ (_e8539 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8548 = bitcast<vec3<u32>>(vec3<i32>((_e8448 + vec3<f32>(1f, 0f, 1f))));
                    let _e8557 = ((((_e8548.x * 1597334677u) ^ (_e8548.y * 3812015801u)) ^ (_e8548.z * 2798796415u)) * 1597334677u);
                    let _e8563 = (f32(((_e8557 ^ (_e8557 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8566 = bitcast<vec3<u32>>(vec3<i32>((_e8448 + vec3<f32>(0f, 1f, 1f))));
                    let _e8575 = ((((_e8566.x * 1597334677u) ^ (_e8566.y * 3812015801u)) ^ (_e8566.z * 2798796415u)) * 1597334677u);
                    let _e8581 = (f32(((_e8575 ^ (_e8575 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f);
                    let _e8584 = bitcast<vec3<u32>>(vec3<i32>((_e8448 + vec3<f32>(1f, 1f, 1f))));
                    let _e8593 = ((((_e8584.x * 1597334677u) ^ (_e8584.y * 3812015801u)) ^ (_e8584.z * 2798796415u)) * 1597334677u);
                    let _e8603 = (_e8473 - _e8491);
                    let _e8605 = ((_e8603 - _e8509) + _e8527);
                    let _e8608 = (((_e8473 - _e8509) - _e8545) + _e8581);
                    let _e8610 = ((_e8603 - _e8545) + _e8563);
                    let _e8618 = ((((((((_e8472 * -0.000015259022f) + _e8491) + _e8509) - _e8527) + _e8545) - _e8563) - _e8581) + (f32(((_e8593 ^ (_e8593 >> bitcast<u32>(16i))) & 65535u)) * 0.000015259022f));
                    let _e8644 = (((_e8449 * 6f) * (vec3<f32>(1f, 1f, 1f) - _e8449)) * vec3<f32>(((((_e8491 - _e8473) + (_e8605 * _e8453.y)) + (_e8610 * _e8453.z)) + ((_e8618 * _e8453.y) * _e8453.z)), ((((_e8509 - _e8473) + (_e8608 * _e8453.z)) + (_e8605 * _e8453.x)) + ((_e8618 * _e8453.z) * _e8453.x)), ((((_e8545 - _e8473) + (_e8610 * _e8453.x)) + (_e8608 * _e8453.y)) + ((_e8618 * _e8453.x) * _e8453.y))));
                    let _e8658 = (((vec4<f32>(_e8417, _e8435.x, _e8435.y, _e8435.z).yzw * (((4f * _e8440) * _e8440) * _e8440)) + ((vec3<f32>(1.015f, 0.805f, 0.91f) * vec4<f32>(f32(), _e8644.x, _e8644.y, _e8644.z).yzw) * (1f - smoothstep(0.2f, 0.5f, (_e8220 * 2.9f))))) * ((0.25f * _e8210) * _e8222));
                    let _e8661 = dpdx(_e1444);
                    let _e8662 = dpdy(_e1444);
                    let _e8663 = cross(_e8662, _e1436);
                    let _e8665 = dot(_e8661, _e8663);
                    let _e8666 = abs(_e8665);
                    if (_e8666 < 0.00000000000000000001f) {
                        phi_42116_ = _e1436;
                        break;
                    }
                    phi_42116_ = normalize(((_e1436 * _e8666) - (((_e8663 * dot(_e8658, _e8215)) + (cross(_e1436, _e8661) * dot(_e8658, _e8216))) * sign(_e8665))));
                    break;
                }
            }
            let _e8677 = phi_42116_;
            let _e8679 = max(dot(_e8677, _e1446), 0.0001f);
            let _e8683 = mix(vec3<f32>(0.028f, 0.028f, 0.028f), _e2231, vec3(_e4646));
            let _e8686 = global_25.member[3u];
            let _e8688 = clamp((vec3<f32>(0.48f, 0.41f, 0.28f) * _e8686), vec3<f32>(0f, 0f, 0f), vec3<f32>(1f, 1f, 1f));
            let _e8689 = (_e8686 > 0f);
            phi_23849_ = _e8689;
            if _e8689 {
                let _e8692 = global_25.member_1[0u];
                phi_23849_ = (_e8692 > 0f);
            }
            let _e8695 = phi_23849_;
            let _e8698 = global_25.member_1[3u];
            let _e8700 = (_e8695 && (_e8698 <= 0.5f));
            if _e8695 {
                let _e8703 = global_25.member_1[1u];
                phi_42117_ = _e8703;
            } else {
                phi_42117_ = 0f;
            }
            let _e8705 = phi_42117_;
            let _e8706 = (_e8705 > 0f);
            phi_42118_ = 0f;
            if (_e8700 || _e8706) {
                let _e8708 = fwidth(_e1451);
                let _e8710 = fwidth(_e1444);
                phi_42118_ = clamp((length(_e8708) / max(length(_e8710), 0.0000001f)), 0f, 400f);
            }
            let _e8716 = phi_42118_;
            let _e8717 = max(_e8716, 2f);
            if _e8700 {
                let _e8719 = global_25.member;
                let _e8723 = global_25.member_1[0u];
                phi_42119_ = 0i;
                loop {
                    let _e8728 = phi_42119_;
                    if (_e8728 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8732 = (((_e8719.xyz * (_e8723 * 0.5f)) * _e8716) * select(1.72f, 0.52f, (_e8728 == 0i)));
                        let _e8733 = (_e8732 * 1.3556262f);
                        local_3[_e8728] = cos(_e8733);
                        local_2[_e8728] = sin(_e8733);
                        let _e8738 = (_e8732 * 2.85697f);
                        local_1[_e8728] = cos(_e8738);
                        local[_e8728] = sin(_e8738);
                        phi_42119_ = (_e8728 + 1i);
                    }
                }
            }
            if _e8700 {
                phi_42125_ = normalize(mix(_e8677, _e1451, vec3(_e8688.x)));
            } else {
                phi_42125_ = _e8677;
            }
            let _e8749 = phi_42125_;
            if _e8700 {
                phi_42127_ = normalize(mix(_e8677, _e1451, vec3((_e8688.y * 0.6f))));
            } else {
                phi_42127_ = _e8677;
            }
            let _e8756 = phi_42127_;
            if _e8700 {
                phi_42129_ = normalize(mix(_e8677, _e1451, vec3((_e8688.z * 0.4f))));
            } else {
                phi_42129_ = _e8677;
            }
            let _e8763 = phi_42129_;
            let _e8765 = dot(_e8756, _e1440);
            let _e8767 = vec3<f32>(dot(_e8749, _e1440), _e8765, dot(_e8763, _e1440));
            if _e8700 {
                let _e8768 = clamp(_e8767, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                let _e8772 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e8768 * _e8768)), vec3<f32>(0f, 0f, 0f)));
                phi_42131_ = vec3<f32>(0f, 0f, 0f);
                phi_42130_ = 0i;
                loop {
                    let _e8774 = phi_42131_;
                    let _e8776 = phi_42130_;
                    local_101 = _e8774;
                    if (_e8776 < 2i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e8781 = local_3[_e8776];
                        let _e8784 = local_2[_e8776];
                        let _e8788 = local_3[_e8776];
                        let _e8790 = local_2[_e8776];
                        let _e8798 = local_1[_e8776];
                        let _e8801 = local[_e8776];
                        let _e8805 = local_1[_e8776];
                        let _e8807 = local[_e8776];
                        phi_42131_ = (_e8774 + ((((max(_e8768, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e8768 * _e8781) - (_e8772 * _e8784)), vec3<f32>(0f, 0f, 0f)) + max(((_e8768 * _e8788) + (_e8772 * _e8790)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e8768 * _e8798) - (_e8772 * _e8801)), vec3<f32>(0f, 0f, 0f)) + max(((_e8768 * _e8805) + (_e8772 * _e8807)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e8776 == 0i))));
                        phi_42130_ = (_e8776 + 1i);
                    }
                }
                let _e8821 = local_101;
                phi_42132_ = mix(max(_e8767, vec3<f32>(0f, 0f, 0f)), _e8821, _e8688);
            } else {
                phi_42132_ = vec3(max(_e8765, 0f));
            }
            let _e8826 = phi_42132_;
            let _e8828 = ((_e8826 * _e2238) * _e2229);
            switch bitcast<i32>(0u) {
                default: {
                    let _e8831 = clamp(dot(_e8677, _e1440), 0f, 1f);
                    if (_e8831 <= 0f) {
                        phi_42139_ = vec3<f32>(0f, 0f, 0f);
                        break;
                    }
                    let _e8834 = clamp(dot(_e8677, _e1448), 0f, 1f);
                    let _e8844 = global_25.member_2[0u];
                    let _e8846 = clamp((_e4648 * _e8844), 0.045f, 1f);
                    let _e8847 = (_e8846 * _e8846);
                    let _e8848 = (_e8847 * _e8847);
                    let _e8849 = (_e8834 * _e8834);
                    let _e8852 = ((_e8849 * (_e8848 - 1f)) + 1f);
                    let _e8856 = (_e8679 * _e8679);
                    let _e8857 = (1f - _e8848);
                    let _e8862 = (_e8831 * _e8831);
                    let _e8870 = ((_e8848 / ((3.1415927f * _e8852) * _e8852)) * (0.5f / max(((_e8831 * sqrt(((_e8856 * _e8857) + _e8848))) + (_e8679 * sqrt(((_e8862 * _e8857) + _e8848)))), 0.00001f)));
                    let _e8873 = global_25.member_2[3u];
                    phi_42138_ = _e8870;
                    if (_e8873 > 0.5f) {
                        let _e8877 = global_25.member_2[1u];
                        let _e8879 = clamp((_e4648 * _e8877), 0.045f, 1f);
                        let _e8880 = (_e8879 * _e8879);
                        let _e8881 = (_e8880 * _e8880);
                        let _e8884 = ((_e8849 * (_e8881 - 1f)) + 1f);
                        let _e8888 = (1f - _e8881);
                        let _e8903 = global_25.member_2[2u];
                        phi_42138_ = mix(_e8870, ((_e8881 / ((3.1415927f * _e8884) * _e8884)) * (0.5f / max(((_e8831 * sqrt(((_e8856 * _e8888) + _e8881))) + (_e8679 * sqrt(((_e8862 * _e8888) + _e8881)))), 0.00001f))), _e8903);
                    }
                    let _e8906 = phi_42138_;
                    phi_42139_ = ((_e8683 + ((vec3<f32>(1f, 1f, 1f) - _e8683) * pow((1f - clamp(dot(_e1446, _e1448), 0f, 1f)), 5f))) * ((_e8906 * 3.1415927f) * _e8831));
                    break;
                }
            }
            let _e8911 = phi_42139_;
            let _e8913 = ((_e8911 * _e2238) * _e2229);
            phi_23978_ = _e8706;
            if _e8706 {
                phi_23978_ = (dot(_e1451, _e1440) < 0.1f);
            }
            let _e8917 = phi_23978_;
            phi_23984_ = _e8917;
            if _e8917 {
                phi_23984_ = (_e2237 > 0f);
            }
            let _e8920 = phi_23984_;
            phi_42439_ = _e8828;
            if _e8920 {
                if _e1454 {
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e8924 = global.member_21[0u];
                            let _e8925 = i32(_e8924);
                            if ((_e1457 < 0.5f) || (_e8925 == 0i)) {
                                let _e8932 = global_25.member_1[1u];
                                let _e8935 = ((1200f / _e8717) / (0.6f + (6f * _e8932)));
                                let _e8937 = (-(_e8935) * _e8935);
                                phi_42219_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8937 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8937 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8937 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8937 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8937 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8937 * 0.13495277f))));
                                break;
                            }
                            let _e8962 = global.member_20;
                            let _e8967 = global.member_20[3u];
                            let _e8968 = (dot(_e8962.xyz, _e1444) + _e8967);
                            phi_42144_ = 0i;
                            loop {
                                let _e8970 = phi_42144_;
                                local_102 = _e8970;
                                local_103 = _e8970;
                                local_104 = _e8970;
                                local_105 = _e8970;
                                local_106 = _e8970;
                                local_112 = _e8970;
                                local_113 = _e8970;
                                let _e8972 = (_e8970 < (_e8925 - 1i));
                                phi_25669_ = _e8972;
                                if _e8972 {
                                    let _e8975 = global.member_16[_e8970];
                                    phi_25669_ = (_e8968 > _e8975);
                                }
                                let _e8978 = phi_25669_;
                                if _e8978 {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    phi_42144_ = (_e8970 + 1i);
                                }
                            }
                            let _e8982 = local_102;
                            let _e8984 = global.member_16[_e8982];
                            if (_e8968 > _e8984) {
                                let _e8989 = global_25.member_1[1u];
                                let _e8992 = ((1200f / _e8717) / (0.6f + (6f * _e8989)));
                                let _e8994 = (-(_e8992) * _e8992);
                                phi_42219_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e8994 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e8994 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e8994 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e8994 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e8994 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e8994 * 0.13495277f))));
                                break;
                            }
                            let _e9020 = local_103;
                            let _e9022 = global.member_18[_e9020];
                            let _e9026 = (_e1444 - (_e1451 * max((_e9022 * 2f), 0.004f)));
                            let _e9028 = (_e9026 + (_e1440 * 0.02f));
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e9032 = local_104;
                                    let _e9034 = global.member_14[_e9032];
                                    let _e9039 = (_e9034 * vec4<f32>(_e9028.x, _e9028.y, _e9028.z, 1f));
                                    let _e9041 = (_e9039.x < 0f);
                                    phi_25858_ = _e9041;
                                    local_111 = _e9034;
                                    local_114 = _e9034;
                                    local_115 = _e9034;
                                    local_116 = _e9034;
                                    if !(_e9041) {
                                        phi_25858_ = (_e9039.x > 1f);
                                    }
                                    let _e9045 = phi_25858_;
                                    phi_25865_ = _e9045;
                                    if !(_e9045) {
                                        phi_25865_ = (_e9039.y < 0f);
                                    }
                                    let _e9050 = phi_25865_;
                                    phi_25872_ = _e9050;
                                    if !(_e9050) {
                                        phi_25872_ = (_e9039.y > 1f);
                                    }
                                    let _e9055 = phi_25872_;
                                    if _e9055 {
                                        phi_42163_ = 1f;
                                        break;
                                    }
                                    let _e9057 = local_105;
                                    let _e9061 = local_106;
                                    let _e9067 = global.member_23;
                                    let _e9068 = _e9067.xy;
                                    let _e9069 = (vec2<f32>(f32((_e9057 & 1i)), f32((_e9061 >> bitcast<u32>(1i)))) * _e9068);
                                    let _e9071 = min(_e9039.z, 1f);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9075 = global.member_25[2u];
                                            local_107 = _e9075;
                                            if (_e9075 <= 0f) {
                                                let _e9079 = global.member_22[2u];
                                                phi_42146_ = _e9079;
                                                break;
                                            }
                                            let _e9082 = global.member_14[0i];
                                            let _e9102 = global.member_25[3u];
                                            phi_42146_ = max((_e9102 * (length(vec3<f32>(_e9034[0].x, _e9034[1].x, _e9034[2].x)) / length(vec3<f32>(_e9082[0].x, _e9082[1].x, _e9082[2].x)))), min(_e9102, 1f));
                                            break;
                                        }
                                    }
                                    let _e9107 = phi_42146_;
                                    let _e9110 = (_e9069 + (_e9039.xy * _e9068));
                                    let _e9112 = global.member_22;
                                    let _e9113 = _e9112.xy;
                                    let _e9114 = (_e9113 * 0.5f);
                                    let _e9115 = (_e9069 + _e9114);
                                    let _e9117 = ((_e9069 + _e9068) - _e9114);
                                    let _e9122 = vec4<f32>(_e9115.x, _e9115.y, _e9117.x, _e9117.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9125 = local_107;
                                            let _e9126 = i32(_e9125);
                                            if (_e9126 > 0i) {
                                                let _e9129 = global_3;
                                                let _e9133 = global.member_10[3u];
                                                let _e9141 = (fract((52.982918f * fract(dot((_e9129.xy + vec2((5.588238f * _e9133))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_42162_ = vec2<f32>(cos(_e9141), sin(_e9141));
                                                phi_42160_ = 0f;
                                                phi_42159_ = 0f;
                                                phi_42158_ = 0i;
                                                loop {
                                                    let _e9148 = phi_42162_;
                                                    let _e9150 = phi_42160_;
                                                    let _e9152 = phi_42159_;
                                                    let _e9154 = phi_42158_;
                                                    local_108 = _e9152;
                                                    local_109 = _e9150;
                                                    if (_e9154 < _e9126) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e9158 = ((f32(_e9154) + 0.5f) * (1f / f32(_e9126)));
                                                        let _e9162 = (1f - (0.5f * _e9158));
                                                        let _e9167 = clamp((_e9110 + ((_e9148 * sqrt(_e9158)) * (_e9113 * _e9107))), _e9122.xy, _e9122.zw);
                                                        let _e9172 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9167.x, _e9167.y, _e9071).xy, _e9071);
                                                        phi_42162_ = vec2<f32>(((_e9148.x * -0.7373688f) - (_e9148.y * 0.6754903f)), ((_e9148.x * 0.6754903f) + (_e9148.y * -0.7373688f)));
                                                        phi_42160_ = (_e9150 + _e9162);
                                                        phi_42159_ = (_e9152 + (_e9162 * _e9172));
                                                        phi_42158_ = (_e9154 + 1i);
                                                    }
                                                }
                                                let _e9187 = local_108;
                                                let _e9189 = local_109;
                                                phi_42161_ = (_e9187 / _e9189);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9194 = global.member_22[2u];
                                                    let _e9195 = i32(_e9194);
                                                    if (_e9195 <= 0i) {
                                                        let _e9199 = clamp(_e9110, _e9122.xy, _e9122.zw);
                                                        let _e9204 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9199.x, _e9199.y, _e9071).xy, _e9071);
                                                        phi_42157_ = _e9204;
                                                        break;
                                                    }
                                                    let _e9206 = ((_e9110 / _e9113) + vec2<f32>(0.5f, 0.5f));
                                                    let _e9207 = floor(_e9206);
                                                    let _e9208 = (_e9206 - _e9207);
                                                    let _e9210 = (_e9195 == 1i);
                                                    if _e9210 {
                                                        let _e9211 = (_e9208 * 2f);
                                                        local_32[0i] = (vec2<f32>(3f, 3f) - _e9211);
                                                        local_32[1i] = (vec2<f32>(1f, 1f) + _e9211);
                                                        let _e9217 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(2f, 2f) - _e9208) / _e9217) - vec2<f32>(1f, 1f));
                                                        let _e9221 = local_32[1i];
                                                        local_33[1i] = ((_e9208 / _e9221) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e9225 = (_e9208 * 3f);
                                                        local_32[0i] = (vec2<f32>(4f, 4f) - _e9225);
                                                        local_32[1i] = vec2<f32>(7f, 7f);
                                                        local_32[2i] = (vec2<f32>(1f, 1f) + _e9225);
                                                        let _e9233 = local_32[0i];
                                                        local_33[0i] = (((vec2<f32>(3f, 3f) - (_e9208 * 2f)) / _e9233) - vec2<f32>(2f, 2f));
                                                        let _e9238 = local_32[1i];
                                                        local_33[1i] = ((vec2<f32>(3f, 3f) + _e9208) / _e9238);
                                                        let _e9241 = local_32[2i];
                                                        local_33[2i] = ((_e9208 / _e9241) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e9246 = select(3i, 2i, _e9210);
                                                    phi_42150_ = 0f;
                                                    phi_42147_ = 0i;
                                                    loop {
                                                        let _e9248 = phi_42150_;
                                                        let _e9250 = phi_42147_;
                                                        local_110 = _e9248;
                                                        if (_e9250 < _e9246) {
                                                            phi_42156_ = _e9248;
                                                            phi_42153_ = 0i;
                                                            loop {
                                                                let _e9253 = phi_42156_;
                                                                let _e9255 = phi_42153_;
                                                                local_161 = _e9253;
                                                                if (_e9255 < _e9246) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e9259 = local_33[_e9255][0u];
                                                                    let _e9262 = local_33[_e9250][1u];
                                                                    let _e9268 = clamp((_e9113 * ((_e9207 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9259, _e9262))), _e9122.xy, _e9122.zw);
                                                                    let _e9271 = local_32[_e9255][0u];
                                                                    let _e9274 = local_32[_e9250][1u];
                                                                    let _e9280 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9268.x, _e9268.y, _e9071).xy, _e9071);
                                                                    phi_42156_ = (_e9253 + ((_e9271 * _e9274) * _e9280));
                                                                    phi_42153_ = (_e9255 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15489 = local_161;
                                                            phi_42150_ = _e15489;
                                                            phi_42147_ = (_e9250 + 1i);
                                                        }
                                                    }
                                                    let _e9286 = local_110;
                                                    phi_42157_ = (_e9286 * select(0.0069444445f, 0.0625f, _e9210));
                                                    break;
                                                }
                                            }
                                            let _e9289 = phi_42157_;
                                            phi_42161_ = _e9289;
                                            break;
                                        }
                                    }
                                    let _e9291 = phi_42161_;
                                    phi_42163_ = _e9291;
                                    break;
                                }
                            }
                            let _e9293 = phi_42163_;
                            if (_e9293 <= 0f) {
                                phi_42219_ = vec3<f32>(0f, 0f, 0f);
                                break;
                            }
                            phi_42166_ = vec3<f32>(1f, 1f, 1f);
                            phi_42165_ = vec3<f32>(0f, 0f, 0f);
                            phi_42164_ = 0i;
                            loop {
                                let _e9296 = phi_42166_;
                                let _e9298 = phi_42165_;
                                let _e9300 = phi_42164_;
                                local_165 = _e9298;
                                if (_e9300 < 4i) {
                                    local_34 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9303 = local_34[_e9300];
                                    let _e9307 = global_25.member_1[1u];
                                    let _e9310 = ((_e9303 * 1000f) / (0.6f + (6f * _e9307)));
                                    let _e9312 = (-(_e9310) * _e9310);
                                    let _e9335 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9312 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9312 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9312 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9312 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9312 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9312 * 0.13495277f))));
                                    local_35 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                    let _e9338 = local_35[_e9300];
                                    let _e9340 = (_e9026 + (_e1440 * _e9338));
                                    local_162 = _e9335;
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e9347 = local_111;
                                            let _e9348 = (_e9347 * vec4<f32>(_e9340.x, _e9340.y, _e9340.z, 1f));
                                            let _e9350 = (_e9348.x < 0f);
                                            phi_26387_ = _e9350;
                                            if !(_e9350) {
                                                phi_26387_ = (_e9348.x > 1f);
                                            }
                                            let _e9354 = phi_26387_;
                                            phi_26394_ = _e9354;
                                            if !(_e9354) {
                                                phi_26394_ = (_e9348.y < 0f);
                                            }
                                            let _e9359 = phi_26394_;
                                            phi_26401_ = _e9359;
                                            if !(_e9359) {
                                                phi_26401_ = (_e9348.y > 1f);
                                            }
                                            let _e9364 = phi_26401_;
                                            if _e9364 {
                                                phi_42196_ = 1f;
                                                break;
                                            }
                                            let _e9366 = local_112;
                                            let _e9370 = local_113;
                                            let _e9376 = global.member_23;
                                            let _e9377 = _e9376.xy;
                                            let _e9378 = (vec2<f32>(f32((_e9366 & 1i)), f32((_e9370 >> bitcast<u32>(1i)))) * _e9377);
                                            let _e9380 = min(_e9348.z, 1f);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9384 = global.member_25[2u];
                                                    local_117 = _e9384;
                                                    if (_e9384 <= 0f) {
                                                        let _e9388 = global.member_22[2u];
                                                        phi_42179_ = _e9388;
                                                        break;
                                                    }
                                                    let _e9391 = global.member_14[0i];
                                                    let _e9393 = local_114;
                                                    let _e9397 = local_115;
                                                    let _e9401 = local_116;
                                                    let _e9417 = global.member_25[3u];
                                                    phi_42179_ = max((_e9417 * (length(vec3<f32>(_e9393[0].x, _e9397[1].x, _e9401[2].x)) / length(vec3<f32>(_e9391[0].x, _e9391[1].x, _e9391[2].x)))), min(_e9417, 1f));
                                                    break;
                                                }
                                            }
                                            let _e9422 = phi_42179_;
                                            let _e9425 = (_e9378 + (_e9348.xy * _e9377));
                                            let _e9427 = global.member_22;
                                            let _e9428 = _e9427.xy;
                                            let _e9429 = (_e9428 * 0.5f);
                                            let _e9430 = (_e9378 + _e9429);
                                            let _e9432 = ((_e9378 + _e9377) - _e9429);
                                            let _e9437 = vec4<f32>(_e9430.x, _e9430.y, _e9432.x, _e9432.y);
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e9440 = local_117;
                                                    let _e9441 = i32(_e9440);
                                                    if (_e9441 > 0i) {
                                                        let _e9444 = global_3;
                                                        let _e9448 = global.member_10[3u];
                                                        let _e9456 = (fract((52.982918f * fract(dot((_e9444.xy + vec2((5.588238f * _e9448))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                        phi_42195_ = vec2<f32>(cos(_e9456), sin(_e9456));
                                                        phi_42193_ = 0f;
                                                        phi_42192_ = 0f;
                                                        phi_42191_ = 0i;
                                                        loop {
                                                            let _e9463 = phi_42195_;
                                                            let _e9465 = phi_42193_;
                                                            let _e9467 = phi_42192_;
                                                            let _e9469 = phi_42191_;
                                                            local_118 = _e9467;
                                                            local_119 = _e9465;
                                                            if (_e9469 < _e9441) {
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e9473 = ((f32(_e9469) + 0.5f) * (1f / f32(_e9441)));
                                                                let _e9477 = (1f - (0.5f * _e9473));
                                                                let _e9482 = clamp((_e9425 + ((_e9463 * sqrt(_e9473)) * (_e9428 * _e9422))), _e9437.xy, _e9437.zw);
                                                                let _e9487 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9482.x, _e9482.y, _e9380).xy, _e9380);
                                                                phi_42195_ = vec2<f32>(((_e9463.x * -0.7373688f) - (_e9463.y * 0.6754903f)), ((_e9463.x * 0.6754903f) + (_e9463.y * -0.7373688f)));
                                                                phi_42193_ = (_e9465 + _e9477);
                                                                phi_42192_ = (_e9467 + (_e9477 * _e9487));
                                                                phi_42191_ = (_e9469 + 1i);
                                                            }
                                                        }
                                                        let _e9502 = local_118;
                                                        let _e9504 = local_119;
                                                        phi_42194_ = (_e9502 / _e9504);
                                                        break;
                                                    }
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e9509 = global.member_22[2u];
                                                            let _e9510 = i32(_e9509);
                                                            if (_e9510 <= 0i) {
                                                                let _e9514 = clamp(_e9425, _e9437.xy, _e9437.zw);
                                                                let _e9519 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9514.x, _e9514.y, _e9380).xy, _e9380);
                                                                phi_42190_ = _e9519;
                                                                break;
                                                            }
                                                            let _e9521 = ((_e9425 / _e9428) + vec2<f32>(0.5f, 0.5f));
                                                            let _e9522 = floor(_e9521);
                                                            let _e9523 = (_e9521 - _e9522);
                                                            let _e9525 = (_e9510 == 1i);
                                                            if _e9525 {
                                                                let _e9526 = (_e9523 * 2f);
                                                                local_30[0i] = (vec2<f32>(3f, 3f) - _e9526);
                                                                local_30[1i] = (vec2<f32>(1f, 1f) + _e9526);
                                                                let _e9532 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(2f, 2f) - _e9523) / _e9532) - vec2<f32>(1f, 1f));
                                                                let _e9536 = local_30[1i];
                                                                local_31[1i] = ((_e9523 / _e9536) + vec2<f32>(1f, 1f));
                                                            } else {
                                                                let _e9540 = (_e9523 * 3f);
                                                                local_30[0i] = (vec2<f32>(4f, 4f) - _e9540);
                                                                local_30[1i] = vec2<f32>(7f, 7f);
                                                                local_30[2i] = (vec2<f32>(1f, 1f) + _e9540);
                                                                let _e9548 = local_30[0i];
                                                                local_31[0i] = (((vec2<f32>(3f, 3f) - (_e9523 * 2f)) / _e9548) - vec2<f32>(2f, 2f));
                                                                let _e9553 = local_30[1i];
                                                                local_31[1i] = ((vec2<f32>(3f, 3f) + _e9523) / _e9553);
                                                                let _e9556 = local_30[2i];
                                                                local_31[2i] = ((_e9523 / _e9556) + vec2<f32>(2f, 2f));
                                                            }
                                                            let _e9561 = select(3i, 2i, _e9525);
                                                            phi_42183_ = 0f;
                                                            phi_42180_ = 0i;
                                                            loop {
                                                                let _e9563 = phi_42183_;
                                                                let _e9565 = phi_42180_;
                                                                local_120 = _e9563;
                                                                if (_e9565 < _e9561) {
                                                                    phi_42189_ = _e9563;
                                                                    phi_42186_ = 0i;
                                                                    loop {
                                                                        let _e9568 = phi_42189_;
                                                                        let _e9570 = phi_42186_;
                                                                        local_164 = _e9568;
                                                                        if (_e9570 < _e9561) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e9574 = local_31[_e9570][0u];
                                                                            let _e9577 = local_31[_e9565][1u];
                                                                            let _e9583 = clamp((_e9428 * ((_e9522 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e9574, _e9577))), _e9437.xy, _e9437.zw);
                                                                            let _e9586 = local_30[_e9570][0u];
                                                                            let _e9589 = local_30[_e9565][1u];
                                                                            let _e9595 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9583.x, _e9583.y, _e9380).xy, _e9380);
                                                                            phi_42189_ = (_e9568 + ((_e9586 * _e9589) * _e9595));
                                                                            phi_42186_ = (_e9570 + 1i);
                                                                        }
                                                                    }
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e15523 = local_164;
                                                                    phi_42183_ = _e15523;
                                                                    phi_42180_ = (_e9565 + 1i);
                                                                }
                                                            }
                                                            let _e9601 = local_120;
                                                            phi_42190_ = (_e9601 * select(0.0069444445f, 0.0625f, _e9525));
                                                            break;
                                                        }
                                                    }
                                                    let _e9604 = phi_42190_;
                                                    phi_42194_ = _e9604;
                                                    break;
                                                }
                                            }
                                            let _e9606 = phi_42194_;
                                            phi_42196_ = _e9606;
                                            break;
                                        }
                                    }
                                    let _e9608 = phi_42196_;
                                    local_163 = (_e9298 + ((_e9296 - _e9335) * _e9608));
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e15499 = local_162;
                                    phi_42166_ = _e15499;
                                    let _e15502 = local_163;
                                    phi_42165_ = _e15502;
                                    phi_42164_ = (_e9300 + 1i);
                                }
                            }
                            let _e15533 = local_165;
                            phi_42219_ = _e15533;
                            break;
                        }
                    }
                    let _e9613 = phi_42219_;
                    phi_42220_ = _e9613;
                } else {
                    let _e9617 = global_25.member_1[1u];
                    let _e9620 = ((1200f / _e8717) / (0.6f + (6f * _e9617)));
                    let _e9622 = (-(_e9620) * _e9620);
                    phi_42220_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e9622 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e9622 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e9622 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e9622 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e9622 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e9622 * 0.13495277f))));
                }
                let _e9647 = phi_42220_;
                let _e9648 = dot(_e1451, _e1440);
                phi_42439_ = (_e8828 + ((_e9647 * _e2238) * (((smoothstep(0.1f, -0.3f, _e9648) * clamp((0.3f - _e9648), 0f, 1f)) * _e8705) * 2f)));
            }
            let _e9659 = phi_42439_;
            let _e9662 = global.member_13[3u];
            phi_42473_ = _e8913;
            phi_42438_ = _e9659;
            if (_e9662 > 0.5f) {
                let _e9665 = global.member_11;
                let _e9670 = global.member_11[3u];
                let _e9672 = global_3;
                let _e9673 = _e9672.xy;
                let _e9675 = global.member_12;
                let _e9680 = global.member_13;
                let _e9683 = clamp(floor((_e9673 * _e9675.xy)), vec2<f32>(0f, 0f), (_e9680.xy - vec2<f32>(1f, 1f)));
                let _e9688 = global.member_12[2u];
                let _e9692 = global.member_12[3u];
                let _e9697 = global.member_13[2u];
                let _e9702 = global.member_13[1u];
                let _e9708 = global.member_13[0u];
                let _e9712 = u32(((((clamp(floor(((log2(max((dot(_e9665.xyz, _e1444) + _e9670), 0.000001f)) * _e9688) + _e9692)), 0f, (_e9697 - 1f)) * _e9702) + _e9683.y) * _e9708) + _e9683.x));
                let _e9719 = global_23.member[(_e9712 >> bitcast<u32>(2i))][(_e9712 & 3u)];
                let _e9720 = (_e9719 & 65535u);
                phi_42504_ = _e8913;
                phi_42440_ = _e9659;
                phi_42252_ = _e9720;
                loop {
                    let _e9724 = phi_42504_;
                    let _e9726 = phi_42440_;
                    let _e9728 = phi_42252_;
                    local_177 = _e9724;
                    local_178 = _e9726;
                    if (_e9728 < (_e9720 + (_e9719 >> bitcast<u32>(16i)))) {
                        let _e9731 = (_e9728 / 3u);
                        let _e9738 = global_24.member[(_e9731 >> bitcast<u32>(2i))][(_e9731 & 3u)];
                        let _e9744 = ((_e9738 >> bitcast<u32>(((_e9728 - (_e9731 * 3u)) * 10u))) & 1023u);
                        let _e9747 = global_19.member[_e9744];
                        let _e9749 = (_e9747.xyz - _e1444);
                        let _e9750 = dot(_e9749, _e9749);
                        let _e9752 = (_e9750 * _e9747.w);
                        let _e9755 = clamp((1f - (_e9752 * _e9752)), 0f, 1f);
                        let _e9758 = (_e9749 * inverseSqrt(max(_e9750, 0.00000001f)));
                        let _e9761 = global_21.member[_e9744];
                        let _e9764 = global_22.member[_e9744];
                        let _e9772 = clamp(((dot(-(_e9758), _e9764.xyz) * _e9761.w) + _e9764.w), 0f, 1f);
                        let _e9779 = (_e9761.xyz * ((((_e9755 * _e9755) * _e9772) * _e9772) / max(_e9750, 0.0001f)));
                        if _e1454 {
                            switch bitcast<i32>(0u) {
                                default: {
                                    let _e9783 = global.member_21[2u];
                                    let _e9784 = u32(_e9783);
                                    if (_e9744 < _e9784) {
                                        let _e9788 = global.member_26[_e9744];
                                        let _e9791 = global.member_15[_e9744];
                                        let _e9800 = (_e9788.z * max((_e9791 * vec4<f32>(_e1444.x, _e1444.y, _e1444.z, 1f)).w, 0f));
                                        let _e9803 = global.member_25[0u];
                                        let _e9809 = global.member_25[1u];
                                        let _e9812 = ((_e1444 + (_e1451 * (_e9800 * _e9803))) + (_e9758 * (_e9800 * _e9809)));
                                        let _e9817 = (_e9791 * vec4<f32>(_e9812.x, _e9812.y, _e9812.z, 1f));
                                        if (_e9817.w <= 0f) {
                                            phi_42567_ = 1f;
                                            break;
                                        }
                                        let _e9822 = (_e9817.xyz / vec3(_e9817.w));
                                        let _e9824 = (_e9822.x < 0f);
                                        phi_27146_ = _e9824;
                                        if !(_e9824) {
                                            phi_27146_ = (_e9822.x > 1f);
                                        }
                                        let _e9828 = phi_27146_;
                                        phi_27153_ = _e9828;
                                        if !(_e9828) {
                                            phi_27153_ = (_e9822.y < 0f);
                                        }
                                        let _e9833 = phi_27153_;
                                        phi_27160_ = _e9833;
                                        if !(_e9833) {
                                            phi_27160_ = (_e9822.y > 1f);
                                        }
                                        let _e9838 = phi_27160_;
                                        phi_27167_ = _e9838;
                                        if !(_e9838) {
                                            phi_27167_ = (_e9822.z > 1f);
                                        }
                                        let _e9843 = phi_27167_;
                                        if _e9843 {
                                            phi_42567_ = 1f;
                                            break;
                                        }
                                        let _e9846 = _e9788.xy;
                                        let _e9848 = global.member_23;
                                        let _e9849 = _e9848.zw;
                                        let _e9852 = global.member_25[3u];
                                        let _e9854 = (_e9846 + (_e9822.xy * _e9849));
                                        let _e9856 = global.member_22;
                                        let _e9857 = _e9856.xy;
                                        let _e9858 = (_e9857 * 0.5f);
                                        let _e9859 = (_e9846 + _e9858);
                                        let _e9861 = ((_e9846 + _e9849) - _e9858);
                                        let _e9866 = vec4<f32>(_e9859.x, _e9859.y, _e9861.x, _e9861.y);
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e9870 = global.member_25[2u];
                                                let _e9871 = i32(_e9870);
                                                if (_e9871 > 0i) {
                                                    let _e9876 = global.member_10[3u];
                                                    let _e9884 = (fract((52.982918f * fract(dot((_e9673 + vec2((5.588238f * _e9876))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                    phi_42566_ = vec2<f32>(cos(_e9884), sin(_e9884));
                                                    phi_42564_ = 0f;
                                                    phi_42563_ = 0f;
                                                    phi_42562_ = 0i;
                                                    loop {
                                                        let _e9891 = phi_42566_;
                                                        let _e9893 = phi_42564_;
                                                        let _e9895 = phi_42563_;
                                                        let _e9897 = phi_42562_;
                                                        local_121 = _e9895;
                                                        local_122 = _e9893;
                                                        if (_e9897 < _e9871) {
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e9901 = ((f32(_e9897) + 0.5f) * (1f / f32(_e9871)));
                                                            let _e9905 = (1f - (0.5f * _e9901));
                                                            let _e9910 = clamp((_e9854 + ((_e9891 * sqrt(_e9901)) * (_e9857 * _e9852))), _e9866.xy, _e9866.zw);
                                                            let _e9915 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9910.x, _e9910.y, _e9822.z).xy, _e9822.z);
                                                            phi_42566_ = vec2<f32>(((_e9891.x * -0.7373688f) - (_e9891.y * 0.6754903f)), ((_e9891.x * 0.6754903f) + (_e9891.y * -0.7373688f)));
                                                            phi_42564_ = (_e9893 + _e9905);
                                                            phi_42563_ = (_e9895 + (_e9905 * _e9915));
                                                            phi_42562_ = (_e9897 + 1i);
                                                        }
                                                    }
                                                    let _e9930 = local_121;
                                                    let _e9932 = local_122;
                                                    phi_42565_ = (_e9930 / _e9932);
                                                    break;
                                                }
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e9937 = global.member_22[2u];
                                                        let _e9938 = i32(_e9937);
                                                        if (_e9938 <= 0i) {
                                                            let _e9942 = clamp(_e9854, _e9866.xy, _e9866.zw);
                                                            let _e9947 = textureSampleCompare(global_2, global_1, vec3<f32>(_e9942.x, _e9942.y, _e9822.z).xy, _e9822.z);
                                                            phi_42561_ = _e9947;
                                                            break;
                                                        }
                                                        let _e9949 = ((_e9854 / _e9857) + vec2<f32>(0.5f, 0.5f));
                                                        let _e9950 = floor(_e9949);
                                                        let _e9951 = (_e9949 - _e9950);
                                                        let _e9953 = (_e9938 == 1i);
                                                        if _e9953 {
                                                            let _e9954 = (_e9951 * 2f);
                                                            local_26[0i] = (vec2<f32>(3f, 3f) - _e9954);
                                                            local_26[1i] = (vec2<f32>(1f, 1f) + _e9954);
                                                            let _e9960 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(2f, 2f) - _e9951) / _e9960) - vec2<f32>(1f, 1f));
                                                            let _e9964 = local_26[1i];
                                                            local_27[1i] = ((_e9951 / _e9964) + vec2<f32>(1f, 1f));
                                                        } else {
                                                            let _e9968 = (_e9951 * 3f);
                                                            local_26[0i] = (vec2<f32>(4f, 4f) - _e9968);
                                                            local_26[1i] = vec2<f32>(7f, 7f);
                                                            local_26[2i] = (vec2<f32>(1f, 1f) + _e9968);
                                                            let _e9976 = local_26[0i];
                                                            local_27[0i] = (((vec2<f32>(3f, 3f) - (_e9951 * 2f)) / _e9976) - vec2<f32>(2f, 2f));
                                                            let _e9981 = local_26[1i];
                                                            local_27[1i] = ((vec2<f32>(3f, 3f) + _e9951) / _e9981);
                                                            let _e9984 = local_26[2i];
                                                            local_27[2i] = ((_e9951 / _e9984) + vec2<f32>(2f, 2f));
                                                        }
                                                        let _e9989 = select(3i, 2i, _e9953);
                                                        phi_42554_ = 0f;
                                                        phi_42551_ = 0i;
                                                        loop {
                                                            let _e9991 = phi_42554_;
                                                            let _e9993 = phi_42551_;
                                                            local_123 = _e9991;
                                                            if (_e9993 < _e9989) {
                                                                phi_42560_ = _e9991;
                                                                phi_42557_ = 0i;
                                                                loop {
                                                                    let _e9996 = phi_42560_;
                                                                    let _e9998 = phi_42557_;
                                                                    local_168 = _e9996;
                                                                    if (_e9998 < _e9989) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e10002 = local_27[_e9998][0u];
                                                                        let _e10005 = local_27[_e9993][1u];
                                                                        let _e10011 = clamp((_e9857 * ((_e9950 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10002, _e10005))), _e9866.xy, _e9866.zw);
                                                                        let _e10014 = local_26[_e9998][0u];
                                                                        let _e10017 = local_26[_e9993][1u];
                                                                        let _e10023 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10011.x, _e10011.y, _e9822.z).xy, _e9822.z);
                                                                        phi_42560_ = (_e9996 + ((_e10014 * _e10017) * _e10023));
                                                                        phi_42557_ = (_e9998 + 1i);
                                                                    }
                                                                }
                                                                continue;
                                                            } else {
                                                                break;
                                                            }
                                                            continuing {
                                                                let _e15555 = local_168;
                                                                phi_42554_ = _e15555;
                                                                phi_42551_ = (_e9993 + 1i);
                                                            }
                                                        }
                                                        let _e10029 = local_123;
                                                        phi_42561_ = (_e10029 * select(0.0069444445f, 0.0625f, _e9953));
                                                        break;
                                                    }
                                                }
                                                let _e10032 = phi_42561_;
                                                phi_42565_ = _e10032;
                                                break;
                                            }
                                        }
                                        let _e10034 = phi_42565_;
                                        phi_42567_ = _e10034;
                                        break;
                                    }
                                    let _e10035 = (_e9744 - _e9784);
                                    let _e10038 = global.member_21[3u];
                                    if (_e10035 >= u32(_e10038)) {
                                        phi_42567_ = 1f;
                                        break;
                                    }
                                    let _e10043 = global.member_27[_e10035];
                                    let _e10046 = global.member_28[_e10035];
                                    let _e10048 = _e10043.xyz;
                                    let _e10051 = (_e10043.w * length((_e1444 - _e10048)));
                                    let _e10054 = global.member_25[0u];
                                    let _e10060 = global.member_25[1u];
                                    let _e10064 = (((_e1444 + (_e1451 * (_e10051 * _e10054))) + (_e9758 * (_e10051 * _e10060))) - _e10048);
                                    let _e10065 = abs(_e10064);
                                    let _e10068 = (_e10065.x >= _e10065.y);
                                    phi_27239_ = _e10068;
                                    if _e10068 {
                                        phi_27239_ = (_e10065.x >= _e10065.z);
                                    }
                                    let _e10072 = phi_27239_;
                                    if _e10072 {
                                        phi_42533_ = select(1i, 0i, (_e10064.x > 0f));
                                        phi_42531_ = _e10065.x;
                                    } else {
                                        let _e10077 = (_e10065.y >= _e10065.z);
                                        if _e10077 {
                                            phi_42534_ = select(3i, 2i, (_e10064.y > 0f));
                                        } else {
                                            phi_42534_ = select(5i, 4i, (_e10064.z > 0f));
                                        }
                                        let _e10085 = phi_42534_;
                                        phi_42533_ = _e10085;
                                        phi_42531_ = select(_e10065.z, _e10065.y, _e10077);
                                    }
                                    let _e10088 = phi_42533_;
                                    let _e10090 = phi_42531_;
                                    if (_e10090 <= 0f) {
                                        phi_42567_ = 1f;
                                        break;
                                    }
                                    local_28 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                    let _e10093 = local_28[_e10088];
                                    local_29 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                    let _e10096 = local_29[_e10088];
                                    let _e10101 = global.member_24[2u];
                                    let _e10104 = (vec2<f32>(dot(_e10064, _e10093), dot(_e10064, _e10096)) / vec2((_e10090 * _e10101)));
                                    let _e10108 = (_e10046.z + (_e10046.w / _e10090));
                                    if (_e10108 > 1f) {
                                        phi_42567_ = 1f;
                                        break;
                                    }
                                    let _e10123 = global.member_24;
                                    let _e10124 = _e10123.xy;
                                    let _e10126 = (_e10046.xy + (vec2<f32>(f32((_e10088 - (i32(floor((f32(_e10088) / f32(3i)))) * 3i))), f32((_e10088 / 3i))) * _e10124));
                                    let _e10136 = global.member_25[3u];
                                    let _e10138 = (_e10126 + (vec2<f32>((0.5f + (0.5f * _e10104.x)), (0.5f - (0.5f * _e10104.y))) * _e10124));
                                    let _e10140 = global.member_22;
                                    let _e10141 = _e10140.xy;
                                    let _e10142 = (_e10141 * 0.5f);
                                    let _e10143 = (_e10126 + _e10142);
                                    let _e10145 = ((_e10126 + _e10124) - _e10142);
                                    let _e10150 = vec4<f32>(_e10143.x, _e10143.y, _e10145.x, _e10145.y);
                                    switch bitcast<i32>(0u) {
                                        default: {
                                            let _e10154 = global.member_25[2u];
                                            let _e10155 = i32(_e10154);
                                            if (_e10155 > 0i) {
                                                let _e10160 = global.member_10[3u];
                                                let _e10168 = (fract((52.982918f * fract(dot((_e9673 + vec2((5.588238f * _e10160))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                phi_42550_ = vec2<f32>(cos(_e10168), sin(_e10168));
                                                phi_42548_ = 0f;
                                                phi_42547_ = 0f;
                                                phi_42546_ = 0i;
                                                loop {
                                                    let _e10175 = phi_42550_;
                                                    let _e10177 = phi_42548_;
                                                    let _e10179 = phi_42547_;
                                                    let _e10181 = phi_42546_;
                                                    local_124 = _e10179;
                                                    local_125 = _e10177;
                                                    if (_e10181 < _e10155) {
                                                        continue;
                                                    } else {
                                                        break;
                                                    }
                                                    continuing {
                                                        let _e10185 = ((f32(_e10181) + 0.5f) * (1f / f32(_e10155)));
                                                        let _e10189 = (1f - (0.5f * _e10185));
                                                        let _e10194 = clamp((_e10138 + ((_e10175 * sqrt(_e10185)) * (_e10141 * _e10136))), _e10150.xy, _e10150.zw);
                                                        let _e10199 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10194.x, _e10194.y, _e10108).xy, _e10108);
                                                        phi_42550_ = vec2<f32>(((_e10175.x * -0.7373688f) - (_e10175.y * 0.6754903f)), ((_e10175.x * 0.6754903f) + (_e10175.y * -0.7373688f)));
                                                        phi_42548_ = (_e10177 + _e10189);
                                                        phi_42547_ = (_e10179 + (_e10189 * _e10199));
                                                        phi_42546_ = (_e10181 + 1i);
                                                    }
                                                }
                                                let _e10214 = local_124;
                                                let _e10216 = local_125;
                                                phi_42549_ = (_e10214 / _e10216);
                                                break;
                                            }
                                            switch bitcast<i32>(0u) {
                                                default: {
                                                    let _e10221 = global.member_22[2u];
                                                    let _e10222 = i32(_e10221);
                                                    if (_e10222 <= 0i) {
                                                        let _e10226 = clamp(_e10138, _e10150.xy, _e10150.zw);
                                                        let _e10231 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10226.x, _e10226.y, _e10108).xy, _e10108);
                                                        phi_42545_ = _e10231;
                                                        break;
                                                    }
                                                    let _e10233 = ((_e10138 / _e10141) + vec2<f32>(0.5f, 0.5f));
                                                    let _e10234 = floor(_e10233);
                                                    let _e10235 = (_e10233 - _e10234);
                                                    let _e10237 = (_e10222 == 1i);
                                                    if _e10237 {
                                                        let _e10238 = (_e10235 * 2f);
                                                        local_24[0i] = (vec2<f32>(3f, 3f) - _e10238);
                                                        local_24[1i] = (vec2<f32>(1f, 1f) + _e10238);
                                                        let _e10244 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(2f, 2f) - _e10235) / _e10244) - vec2<f32>(1f, 1f));
                                                        let _e10248 = local_24[1i];
                                                        local_25[1i] = ((_e10235 / _e10248) + vec2<f32>(1f, 1f));
                                                    } else {
                                                        let _e10252 = (_e10235 * 3f);
                                                        local_24[0i] = (vec2<f32>(4f, 4f) - _e10252);
                                                        local_24[1i] = vec2<f32>(7f, 7f);
                                                        local_24[2i] = (vec2<f32>(1f, 1f) + _e10252);
                                                        let _e10260 = local_24[0i];
                                                        local_25[0i] = (((vec2<f32>(3f, 3f) - (_e10235 * 2f)) / _e10260) - vec2<f32>(2f, 2f));
                                                        let _e10265 = local_24[1i];
                                                        local_25[1i] = ((vec2<f32>(3f, 3f) + _e10235) / _e10265);
                                                        let _e10268 = local_24[2i];
                                                        local_25[2i] = ((_e10235 / _e10268) + vec2<f32>(2f, 2f));
                                                    }
                                                    let _e10273 = select(3i, 2i, _e10237);
                                                    phi_42538_ = 0f;
                                                    phi_42535_ = 0i;
                                                    loop {
                                                        let _e10275 = phi_42538_;
                                                        let _e10277 = phi_42535_;
                                                        local_126 = _e10275;
                                                        if (_e10277 < _e10273) {
                                                            phi_42544_ = _e10275;
                                                            phi_42541_ = 0i;
                                                            loop {
                                                                let _e10280 = phi_42544_;
                                                                let _e10282 = phi_42541_;
                                                                local_169 = _e10280;
                                                                if (_e10282 < _e10273) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10286 = local_25[_e10282][0u];
                                                                    let _e10289 = local_25[_e10277][1u];
                                                                    let _e10295 = clamp((_e10141 * ((_e10234 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10286, _e10289))), _e10150.xy, _e10150.zw);
                                                                    let _e10298 = local_24[_e10282][0u];
                                                                    let _e10301 = local_24[_e10277][1u];
                                                                    let _e10307 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10295.x, _e10295.y, _e10108).xy, _e10108);
                                                                    phi_42544_ = (_e10280 + ((_e10298 * _e10301) * _e10307));
                                                                    phi_42541_ = (_e10282 + 1i);
                                                                }
                                                            }
                                                            continue;
                                                        } else {
                                                            break;
                                                        }
                                                        continuing {
                                                            let _e15574 = local_169;
                                                            phi_42538_ = _e15574;
                                                            phi_42535_ = (_e10277 + 1i);
                                                        }
                                                    }
                                                    let _e10313 = local_126;
                                                    phi_42545_ = (_e10313 * select(0.0069444445f, 0.0625f, _e10237));
                                                    break;
                                                }
                                            }
                                            let _e10316 = phi_42545_;
                                            phi_42549_ = _e10316;
                                            break;
                                        }
                                    }
                                    let _e10318 = phi_42549_;
                                    phi_42567_ = _e10318;
                                    break;
                                }
                            }
                            let _e10320 = phi_42567_;
                            phi_42568_ = _e10320;
                        } else {
                            phi_42568_ = 1f;
                        }
                        let _e10322 = phi_42568_;
                        let _e10324 = dot(_e8756, _e9758);
                        let _e10326 = vec3<f32>(dot(_e8749, _e9758), _e10324, dot(_e8763, _e9758));
                        if _e8700 {
                            let _e10327 = clamp(_e10326, vec3<f32>(-1f, -1f, -1f), vec3<f32>(1f, 1f, 1f));
                            let _e10331 = sqrt(max((vec3<f32>(1f, 1f, 1f) - (_e10327 * _e10327)), vec3<f32>(0f, 0f, 0f)));
                            phi_42570_ = vec3<f32>(0f, 0f, 0f);
                            phi_42569_ = 0i;
                            loop {
                                let _e10333 = phi_42570_;
                                let _e10335 = phi_42569_;
                                local_127 = _e10333;
                                if (_e10335 < 2i) {
                                    continue;
                                } else {
                                    break;
                                }
                                continuing {
                                    let _e10340 = local_3[_e10335];
                                    let _e10343 = local_2[_e10335];
                                    let _e10347 = local_3[_e10335];
                                    let _e10349 = local_2[_e10335];
                                    let _e10357 = local_1[_e10335];
                                    let _e10360 = local[_e10335];
                                    let _e10364 = local_1[_e10335];
                                    let _e10366 = local[_e10335];
                                    phi_42570_ = (_e10333 + ((((max(_e10327, vec3<f32>(0f, 0f, 0f)) * 0.5333333f) + ((max(((_e10327 * _e10340) - (_e10331 * _e10343)), vec3<f32>(0f, 0f, 0f)) + max(((_e10327 * _e10347) + (_e10331 * _e10349)), vec3<f32>(0f, 0f, 0f))) * 0.2220759f)) + ((max(((_e10327 * _e10357) - (_e10331 * _e10360)), vec3<f32>(0f, 0f, 0f)) + max(((_e10327 * _e10364) + (_e10331 * _e10366)), vec3<f32>(0f, 0f, 0f))) * 0.0112574f)) * select(0.57f, 0.43f, (_e10335 == 0i))));
                                    phi_42569_ = (_e10335 + 1i);
                                }
                            }
                            let _e10380 = local_127;
                            phi_42571_ = mix(max(_e10326, vec3<f32>(0f, 0f, 0f)), _e10380, _e8688);
                        } else {
                            phi_42571_ = vec3(max(_e10324, 0f));
                        }
                        let _e10385 = phi_42571_;
                        let _e10388 = (_e9726 + ((_e10385 * _e9779) * _e10322));
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e10391 = normalize((_e9758 + _e1446));
                                let _e10393 = clamp(dot(_e8677, _e9758), 0f, 1f);
                                if (_e10393 <= 0f) {
                                    phi_42619_ = vec3<f32>(0f, 0f, 0f);
                                    break;
                                }
                                let _e10396 = clamp(dot(_e8677, _e10391), 0f, 1f);
                                let _e10406 = global_25.member_2[0u];
                                let _e10408 = clamp((_e4648 * _e10406), 0.045f, 1f);
                                let _e10409 = (_e10408 * _e10408);
                                let _e10410 = (_e10409 * _e10409);
                                let _e10411 = (_e10396 * _e10396);
                                let _e10414 = ((_e10411 * (_e10410 - 1f)) + 1f);
                                let _e10418 = (_e8679 * _e8679);
                                let _e10419 = (1f - _e10410);
                                let _e10424 = (_e10393 * _e10393);
                                let _e10432 = ((_e10410 / ((3.1415927f * _e10414) * _e10414)) * (0.5f / max(((_e10393 * sqrt(((_e10418 * _e10419) + _e10410))) + (_e8679 * sqrt(((_e10424 * _e10419) + _e10410)))), 0.00001f)));
                                let _e10435 = global_25.member_2[3u];
                                phi_42618_ = _e10432;
                                if (_e10435 > 0.5f) {
                                    let _e10439 = global_25.member_2[1u];
                                    let _e10441 = clamp((_e4648 * _e10439), 0.045f, 1f);
                                    let _e10442 = (_e10441 * _e10441);
                                    let _e10443 = (_e10442 * _e10442);
                                    let _e10446 = ((_e10411 * (_e10443 - 1f)) + 1f);
                                    let _e10450 = (1f - _e10443);
                                    let _e10465 = global_25.member_2[2u];
                                    phi_42618_ = mix(_e10432, ((_e10443 / ((3.1415927f * _e10446) * _e10446)) * (0.5f / max(((_e10393 * sqrt(((_e10418 * _e10450) + _e10443))) + (_e8679 * sqrt(((_e10424 * _e10450) + _e10443)))), 0.00001f))), _e10465);
                                }
                                let _e10468 = phi_42618_;
                                phi_42619_ = ((_e8683 + ((vec3<f32>(1f, 1f, 1f) - _e8683) * pow((1f - clamp(dot(_e1446, _e10391), 0f, 1f)), 5f))) * ((_e10468 * 3.1415927f) * _e10393));
                                break;
                            }
                        }
                        let _e10473 = phi_42619_;
                        local_166 = (_e9724 + ((_e10473 * _e9779) * _e10322));
                        phi_24096_ = _e8706;
                        if _e8706 {
                            phi_24096_ = (dot(_e1451, _e9758) < 0.1f);
                        }
                        let _e10480 = phi_24096_;
                        phi_44605_ = _e10388;
                        if _e10480 {
                            if _e1454 {
                                switch bitcast<i32>(0u) {
                                    default: {
                                        let _e10484 = global.member_21[2u];
                                        let _e10487 = global.member_21[3u];
                                        if (_e9744 >= u32((_e10484 + _e10487))) {
                                            let _e10494 = global_25.member_1[1u];
                                            let _e10497 = ((1200f / _e8717) / (0.6f + (6f * _e10494)));
                                            let _e10499 = (-(_e10497) * _e10497);
                                            phi_42762_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e10499 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e10499 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e10499 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e10499 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e10499 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e10499 * 0.13495277f))));
                                            break;
                                        }
                                        let _e10524 = (_e1444 - (_e1451 * 0.004f));
                                        let _e10526 = (_e10524 + (_e9758 * 0.02f));
                                        switch bitcast<i32>(0u) {
                                            default: {
                                                let _e10528 = u32(_e10484);
                                                let _e10529 = (_e9744 < _e10528);
                                                local_134 = _e10529;
                                                local_138 = _e10528;
                                                if _e10529 {
                                                    let _e10532 = global.member_26[_e9744];
                                                    let _e10535 = global.member_15[_e9744];
                                                    let _e10544 = (_e10532.z * max((_e10535 * vec4<f32>(_e10526.x, _e10526.y, _e10526.z, 1f)).w, 0f));
                                                    let _e10547 = global.member_25[0u];
                                                    let _e10553 = global.member_25[1u];
                                                    let _e10556 = ((_e10526 + (_e1451 * (_e10544 * _e10547))) + (_e9758 * (_e10544 * _e10553)));
                                                    let _e10561 = (_e10535 * vec4<f32>(_e10556.x, _e10556.y, _e10556.z, 1f));
                                                    if (_e10561.w <= 0f) {
                                                        phi_42681_ = 1f;
                                                        break;
                                                    }
                                                    let _e10566 = (_e10561.xyz / vec3(_e10561.w));
                                                    let _e10568 = (_e10566.x < 0f);
                                                    phi_28613_ = _e10568;
                                                    if !(_e10568) {
                                                        phi_28613_ = (_e10566.x > 1f);
                                                    }
                                                    let _e10572 = phi_28613_;
                                                    phi_28620_ = _e10572;
                                                    if !(_e10572) {
                                                        phi_28620_ = (_e10566.y < 0f);
                                                    }
                                                    let _e10577 = phi_28620_;
                                                    phi_28627_ = _e10577;
                                                    if !(_e10577) {
                                                        phi_28627_ = (_e10566.y > 1f);
                                                    }
                                                    let _e10582 = phi_28627_;
                                                    phi_28634_ = _e10582;
                                                    if !(_e10582) {
                                                        phi_28634_ = (_e10566.z > 1f);
                                                    }
                                                    let _e10587 = phi_28634_;
                                                    if _e10587 {
                                                        phi_42681_ = 1f;
                                                        break;
                                                    }
                                                    let _e10590 = _e10532.xy;
                                                    let _e10592 = global.member_23;
                                                    let _e10593 = _e10592.zw;
                                                    let _e10596 = global.member_25[3u];
                                                    let _e10598 = (_e10590 + (_e10566.xy * _e10593));
                                                    let _e10600 = global.member_22;
                                                    let _e10601 = _e10600.xy;
                                                    let _e10602 = (_e10601 * 0.5f);
                                                    let _e10603 = (_e10590 + _e10602);
                                                    let _e10605 = ((_e10590 + _e10593) - _e10602);
                                                    let _e10610 = vec4<f32>(_e10603.x, _e10603.y, _e10605.x, _e10605.y);
                                                    switch bitcast<i32>(0u) {
                                                        default: {
                                                            let _e10614 = global.member_25[2u];
                                                            let _e10615 = i32(_e10614);
                                                            if (_e10615 > 0i) {
                                                                let _e10620 = global.member_10[3u];
                                                                let _e10628 = (fract((52.982918f * fract(dot((_e9673 + vec2((5.588238f * _e10620))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                phi_42680_ = vec2<f32>(cos(_e10628), sin(_e10628));
                                                                phi_42678_ = 0f;
                                                                phi_42677_ = 0f;
                                                                phi_42676_ = 0i;
                                                                loop {
                                                                    let _e10635 = phi_42680_;
                                                                    let _e10637 = phi_42678_;
                                                                    let _e10639 = phi_42677_;
                                                                    let _e10641 = phi_42676_;
                                                                    local_128 = _e10639;
                                                                    local_129 = _e10637;
                                                                    if (_e10641 < _e10615) {
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e10645 = ((f32(_e10641) + 0.5f) * (1f / f32(_e10615)));
                                                                        let _e10649 = (1f - (0.5f * _e10645));
                                                                        let _e10654 = clamp((_e10598 + ((_e10635 * sqrt(_e10645)) * (_e10601 * _e10596))), _e10610.xy, _e10610.zw);
                                                                        let _e10659 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10654.x, _e10654.y, _e10566.z).xy, _e10566.z);
                                                                        phi_42680_ = vec2<f32>(((_e10635.x * -0.7373688f) - (_e10635.y * 0.6754903f)), ((_e10635.x * 0.6754903f) + (_e10635.y * -0.7373688f)));
                                                                        phi_42678_ = (_e10637 + _e10649);
                                                                        phi_42677_ = (_e10639 + (_e10649 * _e10659));
                                                                        phi_42676_ = (_e10641 + 1i);
                                                                    }
                                                                }
                                                                let _e10674 = local_128;
                                                                let _e10676 = local_129;
                                                                phi_42679_ = (_e10674 / _e10676);
                                                                break;
                                                            }
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e10681 = global.member_22[2u];
                                                                    let _e10682 = i32(_e10681);
                                                                    if (_e10682 <= 0i) {
                                                                        let _e10686 = clamp(_e10598, _e10610.xy, _e10610.zw);
                                                                        let _e10691 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10686.x, _e10686.y, _e10566.z).xy, _e10566.z);
                                                                        phi_42675_ = _e10691;
                                                                        break;
                                                                    }
                                                                    let _e10693 = ((_e10598 / _e10601) + vec2<f32>(0.5f, 0.5f));
                                                                    let _e10694 = floor(_e10693);
                                                                    let _e10695 = (_e10693 - _e10694);
                                                                    let _e10697 = (_e10682 == 1i);
                                                                    if _e10697 {
                                                                        let _e10698 = (_e10695 * 2f);
                                                                        local_18[0i] = (vec2<f32>(3f, 3f) - _e10698);
                                                                        local_18[1i] = (vec2<f32>(1f, 1f) + _e10698);
                                                                        let _e10704 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(2f, 2f) - _e10695) / _e10704) - vec2<f32>(1f, 1f));
                                                                        let _e10708 = local_18[1i];
                                                                        local_19[1i] = ((_e10695 / _e10708) + vec2<f32>(1f, 1f));
                                                                    } else {
                                                                        let _e10712 = (_e10695 * 3f);
                                                                        local_18[0i] = (vec2<f32>(4f, 4f) - _e10712);
                                                                        local_18[1i] = vec2<f32>(7f, 7f);
                                                                        local_18[2i] = (vec2<f32>(1f, 1f) + _e10712);
                                                                        let _e10720 = local_18[0i];
                                                                        local_19[0i] = (((vec2<f32>(3f, 3f) - (_e10695 * 2f)) / _e10720) - vec2<f32>(2f, 2f));
                                                                        let _e10725 = local_18[1i];
                                                                        local_19[1i] = ((vec2<f32>(3f, 3f) + _e10695) / _e10725);
                                                                        let _e10728 = local_18[2i];
                                                                        local_19[2i] = ((_e10695 / _e10728) + vec2<f32>(2f, 2f));
                                                                    }
                                                                    let _e10733 = select(3i, 2i, _e10697);
                                                                    phi_42668_ = 0f;
                                                                    phi_42665_ = 0i;
                                                                    loop {
                                                                        let _e10735 = phi_42668_;
                                                                        let _e10737 = phi_42665_;
                                                                        local_130 = _e10735;
                                                                        if (_e10737 < _e10733) {
                                                                            phi_42674_ = _e10735;
                                                                            phi_42671_ = 0i;
                                                                            loop {
                                                                                let _e10740 = phi_42674_;
                                                                                let _e10742 = phi_42671_;
                                                                                local_170 = _e10740;
                                                                                if (_e10742 < _e10733) {
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e10746 = local_19[_e10742][0u];
                                                                                    let _e10749 = local_19[_e10737][1u];
                                                                                    let _e10755 = clamp((_e10601 * ((_e10694 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e10746, _e10749))), _e10610.xy, _e10610.zw);
                                                                                    let _e10758 = local_18[_e10742][0u];
                                                                                    let _e10761 = local_18[_e10737][1u];
                                                                                    let _e10767 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10755.x, _e10755.y, _e10566.z).xy, _e10566.z);
                                                                                    phi_42674_ = (_e10740 + ((_e10758 * _e10761) * _e10767));
                                                                                    phi_42671_ = (_e10742 + 1i);
                                                                                }
                                                                            }
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e15602 = local_170;
                                                                            phi_42668_ = _e15602;
                                                                            phi_42665_ = (_e10737 + 1i);
                                                                        }
                                                                    }
                                                                    let _e10773 = local_130;
                                                                    phi_42675_ = (_e10773 * select(0.0069444445f, 0.0625f, _e10697));
                                                                    break;
                                                                }
                                                            }
                                                            let _e10776 = phi_42675_;
                                                            phi_42679_ = _e10776;
                                                            break;
                                                        }
                                                    }
                                                    let _e10778 = phi_42679_;
                                                    phi_42681_ = _e10778;
                                                    break;
                                                }
                                                let _e10779 = (_e9744 - _e10528);
                                                if (_e10779 >= u32(_e10487)) {
                                                    phi_42681_ = 1f;
                                                    break;
                                                }
                                                let _e10784 = global.member_27[_e10779];
                                                let _e10787 = global.member_28[_e10779];
                                                let _e10789 = _e10784.xyz;
                                                let _e10792 = (_e10784.w * length((_e10526 - _e10789)));
                                                let _e10795 = global.member_25[0u];
                                                let _e10801 = global.member_25[1u];
                                                let _e10805 = (((_e10526 + (_e1451 * (_e10792 * _e10795))) + (_e9758 * (_e10792 * _e10801))) - _e10789);
                                                let _e10806 = abs(_e10805);
                                                let _e10809 = (_e10806.x >= _e10806.y);
                                                phi_28706_ = _e10809;
                                                if _e10809 {
                                                    phi_28706_ = (_e10806.x >= _e10806.z);
                                                }
                                                let _e10813 = phi_28706_;
                                                if _e10813 {
                                                    phi_42647_ = select(1i, 0i, (_e10805.x > 0f));
                                                    phi_42645_ = _e10806.x;
                                                } else {
                                                    let _e10818 = (_e10806.y >= _e10806.z);
                                                    if _e10818 {
                                                        phi_42648_ = select(3i, 2i, (_e10805.y > 0f));
                                                    } else {
                                                        phi_42648_ = select(5i, 4i, (_e10805.z > 0f));
                                                    }
                                                    let _e10826 = phi_42648_;
                                                    phi_42647_ = _e10826;
                                                    phi_42645_ = select(_e10806.z, _e10806.y, _e10818);
                                                }
                                                let _e10829 = phi_42647_;
                                                let _e10831 = phi_42645_;
                                                if (_e10831 <= 0f) {
                                                    phi_42681_ = 1f;
                                                    break;
                                                }
                                                local_20 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                let _e10834 = local_20[_e10829];
                                                local_21 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                let _e10837 = local_21[_e10829];
                                                let _e10842 = global.member_24[2u];
                                                let _e10845 = (vec2<f32>(dot(_e10805, _e10834), dot(_e10805, _e10837)) / vec2((_e10831 * _e10842)));
                                                let _e10849 = (_e10787.z + (_e10787.w / _e10831));
                                                if (_e10849 > 1f) {
                                                    phi_42681_ = 1f;
                                                    break;
                                                }
                                                let _e10864 = global.member_24;
                                                let _e10865 = _e10864.xy;
                                                let _e10867 = (_e10787.xy + (vec2<f32>(f32((_e10829 - (i32(floor((f32(_e10829) / f32(3i)))) * 3i))), f32((_e10829 / 3i))) * _e10865));
                                                let _e10877 = global.member_25[3u];
                                                let _e10879 = (_e10867 + (vec2<f32>((0.5f + (0.5f * _e10845.x)), (0.5f - (0.5f * _e10845.y))) * _e10865));
                                                let _e10881 = global.member_22;
                                                let _e10882 = _e10881.xy;
                                                let _e10883 = (_e10882 * 0.5f);
                                                let _e10884 = (_e10867 + _e10883);
                                                let _e10886 = ((_e10867 + _e10865) - _e10883);
                                                let _e10891 = vec4<f32>(_e10884.x, _e10884.y, _e10886.x, _e10886.y);
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e10895 = global.member_25[2u];
                                                        let _e10896 = i32(_e10895);
                                                        if (_e10896 > 0i) {
                                                            let _e10901 = global.member_10[3u];
                                                            let _e10909 = (fract((52.982918f * fract(dot((_e9673 + vec2((5.588238f * _e10901))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                            phi_42664_ = vec2<f32>(cos(_e10909), sin(_e10909));
                                                            phi_42662_ = 0f;
                                                            phi_42661_ = 0f;
                                                            phi_42660_ = 0i;
                                                            loop {
                                                                let _e10916 = phi_42664_;
                                                                let _e10918 = phi_42662_;
                                                                let _e10920 = phi_42661_;
                                                                let _e10922 = phi_42660_;
                                                                local_131 = _e10920;
                                                                local_132 = _e10918;
                                                                if (_e10922 < _e10896) {
                                                                    continue;
                                                                } else {
                                                                    break;
                                                                }
                                                                continuing {
                                                                    let _e10926 = ((f32(_e10922) + 0.5f) * (1f / f32(_e10896)));
                                                                    let _e10930 = (1f - (0.5f * _e10926));
                                                                    let _e10935 = clamp((_e10879 + ((_e10916 * sqrt(_e10926)) * (_e10882 * _e10877))), _e10891.xy, _e10891.zw);
                                                                    let _e10940 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10935.x, _e10935.y, _e10849).xy, _e10849);
                                                                    phi_42664_ = vec2<f32>(((_e10916.x * -0.7373688f) - (_e10916.y * 0.6754903f)), ((_e10916.x * 0.6754903f) + (_e10916.y * -0.7373688f)));
                                                                    phi_42662_ = (_e10918 + _e10930);
                                                                    phi_42661_ = (_e10920 + (_e10930 * _e10940));
                                                                    phi_42660_ = (_e10922 + 1i);
                                                                }
                                                            }
                                                            let _e10955 = local_131;
                                                            let _e10957 = local_132;
                                                            phi_42663_ = (_e10955 / _e10957);
                                                            break;
                                                        }
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e10962 = global.member_22[2u];
                                                                let _e10963 = i32(_e10962);
                                                                if (_e10963 <= 0i) {
                                                                    let _e10967 = clamp(_e10879, _e10891.xy, _e10891.zw);
                                                                    let _e10972 = textureSampleCompare(global_2, global_1, vec3<f32>(_e10967.x, _e10967.y, _e10849).xy, _e10849);
                                                                    phi_42659_ = _e10972;
                                                                    break;
                                                                }
                                                                let _e10974 = ((_e10879 / _e10882) + vec2<f32>(0.5f, 0.5f));
                                                                let _e10975 = floor(_e10974);
                                                                let _e10976 = (_e10974 - _e10975);
                                                                let _e10978 = (_e10963 == 1i);
                                                                if _e10978 {
                                                                    let _e10979 = (_e10976 * 2f);
                                                                    local_16[0i] = (vec2<f32>(3f, 3f) - _e10979);
                                                                    local_16[1i] = (vec2<f32>(1f, 1f) + _e10979);
                                                                    let _e10985 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(2f, 2f) - _e10976) / _e10985) - vec2<f32>(1f, 1f));
                                                                    let _e10989 = local_16[1i];
                                                                    local_17[1i] = ((_e10976 / _e10989) + vec2<f32>(1f, 1f));
                                                                } else {
                                                                    let _e10993 = (_e10976 * 3f);
                                                                    local_16[0i] = (vec2<f32>(4f, 4f) - _e10993);
                                                                    local_16[1i] = vec2<f32>(7f, 7f);
                                                                    local_16[2i] = (vec2<f32>(1f, 1f) + _e10993);
                                                                    let _e11001 = local_16[0i];
                                                                    local_17[0i] = (((vec2<f32>(3f, 3f) - (_e10976 * 2f)) / _e11001) - vec2<f32>(2f, 2f));
                                                                    let _e11006 = local_16[1i];
                                                                    local_17[1i] = ((vec2<f32>(3f, 3f) + _e10976) / _e11006);
                                                                    let _e11009 = local_16[2i];
                                                                    local_17[2i] = ((_e10976 / _e11009) + vec2<f32>(2f, 2f));
                                                                }
                                                                let _e11014 = select(3i, 2i, _e10978);
                                                                phi_42652_ = 0f;
                                                                phi_42649_ = 0i;
                                                                loop {
                                                                    let _e11016 = phi_42652_;
                                                                    let _e11018 = phi_42649_;
                                                                    local_133 = _e11016;
                                                                    if (_e11018 < _e11014) {
                                                                        phi_42658_ = _e11016;
                                                                        phi_42655_ = 0i;
                                                                        loop {
                                                                            let _e11021 = phi_42658_;
                                                                            let _e11023 = phi_42655_;
                                                                            local_171 = _e11021;
                                                                            if (_e11023 < _e11014) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e11027 = local_17[_e11023][0u];
                                                                                let _e11030 = local_17[_e11018][1u];
                                                                                let _e11036 = clamp((_e10882 * ((_e10975 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11027, _e11030))), _e10891.xy, _e10891.zw);
                                                                                let _e11039 = local_16[_e11023][0u];
                                                                                let _e11042 = local_16[_e11018][1u];
                                                                                let _e11048 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11036.x, _e11036.y, _e10849).xy, _e10849);
                                                                                phi_42658_ = (_e11021 + ((_e11039 * _e11042) * _e11048));
                                                                                phi_42655_ = (_e11023 + 1i);
                                                                            }
                                                                        }
                                                                        continue;
                                                                    } else {
                                                                        break;
                                                                    }
                                                                    continuing {
                                                                        let _e15621 = local_171;
                                                                        phi_42652_ = _e15621;
                                                                        phi_42649_ = (_e11018 + 1i);
                                                                    }
                                                                }
                                                                let _e11054 = local_133;
                                                                phi_42659_ = (_e11054 * select(0.0069444445f, 0.0625f, _e10978));
                                                                break;
                                                            }
                                                        }
                                                        let _e11057 = phi_42659_;
                                                        phi_42663_ = _e11057;
                                                        break;
                                                    }
                                                }
                                                let _e11059 = phi_42663_;
                                                phi_42681_ = _e11059;
                                                break;
                                            }
                                        }
                                        let _e11061 = phi_42681_;
                                        if (_e11061 <= 0f) {
                                            phi_42762_ = vec3<f32>(0f, 0f, 0f);
                                            break;
                                        }
                                        phi_42684_ = vec3<f32>(1f, 1f, 1f);
                                        phi_42683_ = vec3<f32>(0f, 0f, 0f);
                                        phi_42682_ = 0i;
                                        loop {
                                            let _e11064 = phi_42684_;
                                            let _e11066 = phi_42683_;
                                            let _e11068 = phi_42682_;
                                            local_176 = _e11066;
                                            if (_e11068 < 4i) {
                                                local_22 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e11071 = local_22[_e11068];
                                                let _e11075 = global_25.member_1[1u];
                                                let _e11078 = ((_e11071 * 1000f) / (0.6f + (6f * _e11075)));
                                                let _e11080 = (-(_e11078) * _e11078);
                                                let _e11103 = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e11080 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e11080 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e11080 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e11080 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e11080 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e11080 * 0.13495277f))));
                                                local_23 = array<f32, 4>(0.002f, 0.005f, 0.01f, 0.02f);
                                                let _e11106 = local_23[_e11068];
                                                let _e11108 = (_e10524 + (_e9758 * _e11106));
                                                local_172 = _e11103;
                                                switch bitcast<i32>(0u) {
                                                    default: {
                                                        let _e11111 = local_134;
                                                        if _e11111 {
                                                            let _e11114 = global.member_26[_e9744];
                                                            let _e11117 = global.member_15[_e9744];
                                                            let _e11126 = (_e11114.z * max((_e11117 * vec4<f32>(_e11108.x, _e11108.y, _e11108.z, 1f)).w, 0f));
                                                            let _e11129 = global.member_25[0u];
                                                            let _e11135 = global.member_25[1u];
                                                            let _e11138 = ((_e11108 + (_e1451 * (_e11126 * _e11129))) + (_e9758 * (_e11126 * _e11135)));
                                                            let _e11143 = (_e11117 * vec4<f32>(_e11138.x, _e11138.y, _e11138.z, 1f));
                                                            if (_e11143.w <= 0f) {
                                                                phi_42721_ = 1f;
                                                                break;
                                                            }
                                                            let _e11148 = (_e11143.xyz / vec3(_e11143.w));
                                                            let _e11150 = (_e11148.x < 0f);
                                                            phi_29676_ = _e11150;
                                                            if !(_e11150) {
                                                                phi_29676_ = (_e11148.x > 1f);
                                                            }
                                                            let _e11154 = phi_29676_;
                                                            phi_29683_ = _e11154;
                                                            if !(_e11154) {
                                                                phi_29683_ = (_e11148.y < 0f);
                                                            }
                                                            let _e11159 = phi_29683_;
                                                            phi_29690_ = _e11159;
                                                            if !(_e11159) {
                                                                phi_29690_ = (_e11148.y > 1f);
                                                            }
                                                            let _e11164 = phi_29690_;
                                                            phi_29697_ = _e11164;
                                                            if !(_e11164) {
                                                                phi_29697_ = (_e11148.z > 1f);
                                                            }
                                                            let _e11169 = phi_29697_;
                                                            if _e11169 {
                                                                phi_42721_ = 1f;
                                                                break;
                                                            }
                                                            let _e11172 = _e11114.xy;
                                                            let _e11174 = global.member_23;
                                                            let _e11175 = _e11174.zw;
                                                            let _e11178 = global.member_25[3u];
                                                            let _e11180 = (_e11172 + (_e11148.xy * _e11175));
                                                            let _e11182 = global.member_22;
                                                            let _e11183 = _e11182.xy;
                                                            let _e11184 = (_e11183 * 0.5f);
                                                            let _e11185 = (_e11172 + _e11184);
                                                            let _e11187 = ((_e11172 + _e11175) - _e11184);
                                                            let _e11192 = vec4<f32>(_e11185.x, _e11185.y, _e11187.x, _e11187.y);
                                                            switch bitcast<i32>(0u) {
                                                                default: {
                                                                    let _e11196 = global.member_25[2u];
                                                                    let _e11197 = i32(_e11196);
                                                                    if (_e11197 > 0i) {
                                                                        let _e11202 = global.member_10[3u];
                                                                        let _e11210 = (fract((52.982918f * fract(dot((_e9673 + vec2((5.588238f * _e11202))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                        phi_42720_ = vec2<f32>(cos(_e11210), sin(_e11210));
                                                                        phi_42718_ = 0f;
                                                                        phi_42717_ = 0f;
                                                                        phi_42716_ = 0i;
                                                                        loop {
                                                                            let _e11217 = phi_42720_;
                                                                            let _e11219 = phi_42718_;
                                                                            let _e11221 = phi_42717_;
                                                                            let _e11223 = phi_42716_;
                                                                            local_135 = _e11221;
                                                                            local_136 = _e11219;
                                                                            if (_e11223 < _e11197) {
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e11227 = ((f32(_e11223) + 0.5f) * (1f / f32(_e11197)));
                                                                                let _e11231 = (1f - (0.5f * _e11227));
                                                                                let _e11236 = clamp((_e11180 + ((_e11217 * sqrt(_e11227)) * (_e11183 * _e11178))), _e11192.xy, _e11192.zw);
                                                                                let _e11241 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11236.x, _e11236.y, _e11148.z).xy, _e11148.z);
                                                                                phi_42720_ = vec2<f32>(((_e11217.x * -0.7373688f) - (_e11217.y * 0.6754903f)), ((_e11217.x * 0.6754903f) + (_e11217.y * -0.7373688f)));
                                                                                phi_42718_ = (_e11219 + _e11231);
                                                                                phi_42717_ = (_e11221 + (_e11231 * _e11241));
                                                                                phi_42716_ = (_e11223 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11256 = local_135;
                                                                        let _e11258 = local_136;
                                                                        phi_42719_ = (_e11256 / _e11258);
                                                                        break;
                                                                    }
                                                                    switch bitcast<i32>(0u) {
                                                                        default: {
                                                                            let _e11263 = global.member_22[2u];
                                                                            let _e11264 = i32(_e11263);
                                                                            if (_e11264 <= 0i) {
                                                                                let _e11268 = clamp(_e11180, _e11192.xy, _e11192.zw);
                                                                                let _e11273 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11268.x, _e11268.y, _e11148.z).xy, _e11148.z);
                                                                                phi_42715_ = _e11273;
                                                                                break;
                                                                            }
                                                                            let _e11275 = ((_e11180 / _e11183) + vec2<f32>(0.5f, 0.5f));
                                                                            let _e11276 = floor(_e11275);
                                                                            let _e11277 = (_e11275 - _e11276);
                                                                            let _e11279 = (_e11264 == 1i);
                                                                            if _e11279 {
                                                                                let _e11280 = (_e11277 * 2f);
                                                                                local_12[0i] = (vec2<f32>(3f, 3f) - _e11280);
                                                                                local_12[1i] = (vec2<f32>(1f, 1f) + _e11280);
                                                                                let _e11286 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(2f, 2f) - _e11277) / _e11286) - vec2<f32>(1f, 1f));
                                                                                let _e11290 = local_12[1i];
                                                                                local_13[1i] = ((_e11277 / _e11290) + vec2<f32>(1f, 1f));
                                                                            } else {
                                                                                let _e11294 = (_e11277 * 3f);
                                                                                local_12[0i] = (vec2<f32>(4f, 4f) - _e11294);
                                                                                local_12[1i] = vec2<f32>(7f, 7f);
                                                                                local_12[2i] = (vec2<f32>(1f, 1f) + _e11294);
                                                                                let _e11302 = local_12[0i];
                                                                                local_13[0i] = (((vec2<f32>(3f, 3f) - (_e11277 * 2f)) / _e11302) - vec2<f32>(2f, 2f));
                                                                                let _e11307 = local_12[1i];
                                                                                local_13[1i] = ((vec2<f32>(3f, 3f) + _e11277) / _e11307);
                                                                                let _e11310 = local_12[2i];
                                                                                local_13[2i] = ((_e11277 / _e11310) + vec2<f32>(2f, 2f));
                                                                            }
                                                                            let _e11315 = select(3i, 2i, _e11279);
                                                                            phi_42708_ = 0f;
                                                                            phi_42705_ = 0i;
                                                                            loop {
                                                                                let _e11317 = phi_42708_;
                                                                                let _e11319 = phi_42705_;
                                                                                local_137 = _e11317;
                                                                                if (_e11319 < _e11315) {
                                                                                    phi_42714_ = _e11317;
                                                                                    phi_42711_ = 0i;
                                                                                    loop {
                                                                                        let _e11322 = phi_42714_;
                                                                                        let _e11324 = phi_42711_;
                                                                                        local_174 = _e11322;
                                                                                        if (_e11324 < _e11315) {
                                                                                            continue;
                                                                                        } else {
                                                                                            break;
                                                                                        }
                                                                                        continuing {
                                                                                            let _e11328 = local_13[_e11324][0u];
                                                                                            let _e11331 = local_13[_e11319][1u];
                                                                                            let _e11337 = clamp((_e11183 * ((_e11276 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11328, _e11331))), _e11192.xy, _e11192.zw);
                                                                                            let _e11340 = local_12[_e11324][0u];
                                                                                            let _e11343 = local_12[_e11319][1u];
                                                                                            let _e11349 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11337.x, _e11337.y, _e11148.z).xy, _e11148.z);
                                                                                            phi_42714_ = (_e11322 + ((_e11340 * _e11343) * _e11349));
                                                                                            phi_42711_ = (_e11324 + 1i);
                                                                                        }
                                                                                    }
                                                                                    continue;
                                                                                } else {
                                                                                    break;
                                                                                }
                                                                                continuing {
                                                                                    let _e15649 = local_174;
                                                                                    phi_42708_ = _e15649;
                                                                                    phi_42705_ = (_e11319 + 1i);
                                                                                }
                                                                            }
                                                                            let _e11355 = local_137;
                                                                            phi_42715_ = (_e11355 * select(0.0069444445f, 0.0625f, _e11279));
                                                                            break;
                                                                        }
                                                                    }
                                                                    let _e11358 = phi_42715_;
                                                                    phi_42719_ = _e11358;
                                                                    break;
                                                                }
                                                            }
                                                            let _e11360 = phi_42719_;
                                                            phi_42721_ = _e11360;
                                                            break;
                                                        }
                                                        let _e11362 = local_138;
                                                        let _e11363 = (_e9744 - _e11362);
                                                        if (_e11363 >= u32(_e10487)) {
                                                            phi_42721_ = 1f;
                                                            break;
                                                        }
                                                        let _e11368 = global.member_27[_e11363];
                                                        let _e11371 = global.member_28[_e11363];
                                                        let _e11373 = _e11368.xyz;
                                                        let _e11376 = (_e11368.w * length((_e11108 - _e11373)));
                                                        let _e11379 = global.member_25[0u];
                                                        let _e11385 = global.member_25[1u];
                                                        let _e11389 = (((_e11108 + (_e1451 * (_e11376 * _e11379))) + (_e9758 * (_e11376 * _e11385))) - _e11373);
                                                        let _e11390 = abs(_e11389);
                                                        let _e11393 = (_e11390.x >= _e11390.y);
                                                        phi_29769_ = _e11393;
                                                        if _e11393 {
                                                            phi_29769_ = (_e11390.x >= _e11390.z);
                                                        }
                                                        let _e11397 = phi_29769_;
                                                        if _e11397 {
                                                            phi_42687_ = select(1i, 0i, (_e11389.x > 0f));
                                                            phi_42685_ = _e11390.x;
                                                        } else {
                                                            let _e11402 = (_e11390.y >= _e11390.z);
                                                            if _e11402 {
                                                                phi_42688_ = select(3i, 2i, (_e11389.y > 0f));
                                                            } else {
                                                                phi_42688_ = select(5i, 4i, (_e11389.z > 0f));
                                                            }
                                                            let _e11410 = phi_42688_;
                                                            phi_42687_ = _e11410;
                                                            phi_42685_ = select(_e11390.z, _e11390.y, _e11402);
                                                        }
                                                        let _e11413 = phi_42687_;
                                                        let _e11415 = phi_42685_;
                                                        if (_e11415 <= 0f) {
                                                            phi_42721_ = 1f;
                                                            break;
                                                        }
                                                        local_14 = array<vec3<f32>, 6>(vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 0f, -1f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(-1f, 0f, 0f), vec3<f32>(1f, 0f, 0f));
                                                        let _e11418 = local_14[_e11413];
                                                        local_15 = array<vec3<f32>, 6>(vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 0f, -1f), vec3<f32>(0f, 0f, 1f), vec3<f32>(0f, 1f, 0f), vec3<f32>(0f, 1f, 0f));
                                                        let _e11421 = local_15[_e11413];
                                                        let _e11426 = global.member_24[2u];
                                                        let _e11429 = (vec2<f32>(dot(_e11389, _e11418), dot(_e11389, _e11421)) / vec2((_e11415 * _e11426)));
                                                        let _e11433 = (_e11371.z + (_e11371.w / _e11415));
                                                        if (_e11433 > 1f) {
                                                            phi_42721_ = 1f;
                                                            break;
                                                        }
                                                        let _e11448 = global.member_24;
                                                        let _e11449 = _e11448.xy;
                                                        let _e11451 = (_e11371.xy + (vec2<f32>(f32((_e11413 - (i32(floor((f32(_e11413) / f32(3i)))) * 3i))), f32((_e11413 / 3i))) * _e11449));
                                                        let _e11461 = global.member_25[3u];
                                                        let _e11463 = (_e11451 + (vec2<f32>((0.5f + (0.5f * _e11429.x)), (0.5f - (0.5f * _e11429.y))) * _e11449));
                                                        let _e11465 = global.member_22;
                                                        let _e11466 = _e11465.xy;
                                                        let _e11467 = (_e11466 * 0.5f);
                                                        let _e11468 = (_e11451 + _e11467);
                                                        let _e11470 = ((_e11451 + _e11449) - _e11467);
                                                        let _e11475 = vec4<f32>(_e11468.x, _e11468.y, _e11470.x, _e11470.y);
                                                        switch bitcast<i32>(0u) {
                                                            default: {
                                                                let _e11479 = global.member_25[2u];
                                                                let _e11480 = i32(_e11479);
                                                                if (_e11480 > 0i) {
                                                                    let _e11485 = global.member_10[3u];
                                                                    let _e11493 = (fract((52.982918f * fract(dot((_e9673 + vec2((5.588238f * _e11485))), vec2<f32>(0.06711056f, 0.00583715f))))) * 6.2831855f);
                                                                    phi_42704_ = vec2<f32>(cos(_e11493), sin(_e11493));
                                                                    phi_42702_ = 0f;
                                                                    phi_42701_ = 0f;
                                                                    phi_42700_ = 0i;
                                                                    loop {
                                                                        let _e11500 = phi_42704_;
                                                                        let _e11502 = phi_42702_;
                                                                        let _e11504 = phi_42701_;
                                                                        let _e11506 = phi_42700_;
                                                                        local_139 = _e11504;
                                                                        local_140 = _e11502;
                                                                        if (_e11506 < _e11480) {
                                                                            continue;
                                                                        } else {
                                                                            break;
                                                                        }
                                                                        continuing {
                                                                            let _e11510 = ((f32(_e11506) + 0.5f) * (1f / f32(_e11480)));
                                                                            let _e11514 = (1f - (0.5f * _e11510));
                                                                            let _e11519 = clamp((_e11463 + ((_e11500 * sqrt(_e11510)) * (_e11466 * _e11461))), _e11475.xy, _e11475.zw);
                                                                            let _e11524 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11519.x, _e11519.y, _e11433).xy, _e11433);
                                                                            phi_42704_ = vec2<f32>(((_e11500.x * -0.7373688f) - (_e11500.y * 0.6754903f)), ((_e11500.x * 0.6754903f) + (_e11500.y * -0.7373688f)));
                                                                            phi_42702_ = (_e11502 + _e11514);
                                                                            phi_42701_ = (_e11504 + (_e11514 * _e11524));
                                                                            phi_42700_ = (_e11506 + 1i);
                                                                        }
                                                                    }
                                                                    let _e11539 = local_139;
                                                                    let _e11541 = local_140;
                                                                    phi_42703_ = (_e11539 / _e11541);
                                                                    break;
                                                                }
                                                                switch bitcast<i32>(0u) {
                                                                    default: {
                                                                        let _e11546 = global.member_22[2u];
                                                                        let _e11547 = i32(_e11546);
                                                                        if (_e11547 <= 0i) {
                                                                            let _e11551 = clamp(_e11463, _e11475.xy, _e11475.zw);
                                                                            let _e11556 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11551.x, _e11551.y, _e11433).xy, _e11433);
                                                                            phi_42699_ = _e11556;
                                                                            break;
                                                                        }
                                                                        let _e11558 = ((_e11463 / _e11466) + vec2<f32>(0.5f, 0.5f));
                                                                        let _e11559 = floor(_e11558);
                                                                        let _e11560 = (_e11558 - _e11559);
                                                                        let _e11562 = (_e11547 == 1i);
                                                                        if _e11562 {
                                                                            let _e11563 = (_e11560 * 2f);
                                                                            local_10[0i] = (vec2<f32>(3f, 3f) - _e11563);
                                                                            local_10[1i] = (vec2<f32>(1f, 1f) + _e11563);
                                                                            let _e11569 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(2f, 2f) - _e11560) / _e11569) - vec2<f32>(1f, 1f));
                                                                            let _e11573 = local_10[1i];
                                                                            local_11[1i] = ((_e11560 / _e11573) + vec2<f32>(1f, 1f));
                                                                        } else {
                                                                            let _e11577 = (_e11560 * 3f);
                                                                            local_10[0i] = (vec2<f32>(4f, 4f) - _e11577);
                                                                            local_10[1i] = vec2<f32>(7f, 7f);
                                                                            local_10[2i] = (vec2<f32>(1f, 1f) + _e11577);
                                                                            let _e11585 = local_10[0i];
                                                                            local_11[0i] = (((vec2<f32>(3f, 3f) - (_e11560 * 2f)) / _e11585) - vec2<f32>(2f, 2f));
                                                                            let _e11590 = local_10[1i];
                                                                            local_11[1i] = ((vec2<f32>(3f, 3f) + _e11560) / _e11590);
                                                                            let _e11593 = local_10[2i];
                                                                            local_11[2i] = ((_e11560 / _e11593) + vec2<f32>(2f, 2f));
                                                                        }
                                                                        let _e11598 = select(3i, 2i, _e11562);
                                                                        phi_42692_ = 0f;
                                                                        phi_42689_ = 0i;
                                                                        loop {
                                                                            let _e11600 = phi_42692_;
                                                                            let _e11602 = phi_42689_;
                                                                            local_141 = _e11600;
                                                                            if (_e11602 < _e11598) {
                                                                                phi_42698_ = _e11600;
                                                                                phi_42695_ = 0i;
                                                                                loop {
                                                                                    let _e11605 = phi_42698_;
                                                                                    let _e11607 = phi_42695_;
                                                                                    local_175 = _e11605;
                                                                                    if (_e11607 < _e11598) {
                                                                                        continue;
                                                                                    } else {
                                                                                        break;
                                                                                    }
                                                                                    continuing {
                                                                                        let _e11611 = local_11[_e11607][0u];
                                                                                        let _e11614 = local_11[_e11602][1u];
                                                                                        let _e11620 = clamp((_e11466 * ((_e11559 - vec2<f32>(0.5f, 0.5f)) + vec2<f32>(_e11611, _e11614))), _e11475.xy, _e11475.zw);
                                                                                        let _e11623 = local_10[_e11607][0u];
                                                                                        let _e11626 = local_10[_e11602][1u];
                                                                                        let _e11632 = textureSampleCompare(global_2, global_1, vec3<f32>(_e11620.x, _e11620.y, _e11433).xy, _e11433);
                                                                                        phi_42698_ = (_e11605 + ((_e11623 * _e11626) * _e11632));
                                                                                        phi_42695_ = (_e11607 + 1i);
                                                                                    }
                                                                                }
                                                                                continue;
                                                                            } else {
                                                                                break;
                                                                            }
                                                                            continuing {
                                                                                let _e15669 = local_175;
                                                                                phi_42692_ = _e15669;
                                                                                phi_42689_ = (_e11602 + 1i);
                                                                            }
                                                                        }
                                                                        let _e11638 = local_141;
                                                                        phi_42699_ = (_e11638 * select(0.0069444445f, 0.0625f, _e11562));
                                                                        break;
                                                                    }
                                                                }
                                                                let _e11641 = phi_42699_;
                                                                phi_42703_ = _e11641;
                                                                break;
                                                            }
                                                        }
                                                        let _e11643 = phi_42703_;
                                                        phi_42721_ = _e11643;
                                                        break;
                                                    }
                                                }
                                                let _e11645 = phi_42721_;
                                                local_173 = (_e11066 + ((_e11064 - _e11103) * _e11645));
                                                continue;
                                            } else {
                                                break;
                                            }
                                            continuing {
                                                let _e15631 = local_172;
                                                phi_42684_ = _e15631;
                                                let _e15634 = local_173;
                                                phi_42683_ = _e15634;
                                                phi_42682_ = (_e11068 + 1i);
                                            }
                                        }
                                        let _e15679 = local_176;
                                        phi_42762_ = _e15679;
                                        break;
                                    }
                                }
                                let _e11650 = phi_42762_;
                                phi_42763_ = _e11650;
                            } else {
                                let _e11654 = global_25.member_1[1u];
                                let _e11657 = ((1200f / _e8717) / (0.6f + (6f * _e11654)));
                                let _e11659 = (-(_e11657) * _e11657);
                                phi_42763_ = ((((((vec3<f32>(0.233f, 0.455f, 0.649f) * exp((_e11659 * 156.25f))) + (vec3<f32>(0.1f, 0.336f, 0.344f) * exp((_e11659 * 20.661158f)))) + (vec3<f32>(0.118f, 0.198f, 0f) * exp((_e11659 * 5.3475933f)))) + (vec3<f32>(0.113f, 0.007f, 0.007f) * exp((_e11659 * 1.7636685f)))) + (vec3<f32>(0.358f, 0.004f, 0f) * exp((_e11659 * 0.5025126f)))) + (vec3<f32>(0.078f, 0f, 0f) * exp((_e11659 * 0.13495277f))));
                            }
                            let _e11684 = phi_42763_;
                            let _e11685 = dot(_e1451, _e9758);
                            phi_44605_ = (_e10388 + ((_e11684 * _e9779) * (((smoothstep(0.1f, -0.3f, _e11685) * clamp((0.3f - _e11685), 0f, 1f)) * _e8705) * 2f)));
                        }
                        let _e11696 = phi_44605_;
                        local_167 = _e11696;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e15538 = local_166;
                        phi_42504_ = _e15538;
                        let _e15541 = local_167;
                        phi_42440_ = _e15541;
                        phi_42252_ = (_e9728 + bitcast<u32>(1i));
                    }
                }
                let _e15684 = local_177;
                phi_42473_ = _e15684;
                let _e15687 = local_178;
                phi_42438_ = _e15687;
            }
            let _e11700 = phi_42473_;
            let _e11702 = phi_42438_;
            let _e11705 = global_25.member_2[0u];
            let _e11708 = global_25.member_2[1u];
            let _e11711 = global_25.member_2[2u];
            let _e11714 = clamp((_e4648 * mix(_e11705, _e11708, _e11711)), 0.045f, 1f);
            let _e11716 = reflect(-(_e1446), _e8677);
            let _e11719 = global.member_29[0u];
            let _e11720 = (_e11719 > 0.5f);
            if _e11720 {
                let _e11722 = global.member_29;
                let _e11729 = ((_e11722.z * _e8677.x) - (_e11722.w * _e8677.z));
                let _e11733 = ((_e11722.w * _e8677.x) + (_e11722.z * _e8677.z));
                let _e11737 = (1.092548f * _e11729);
                local_9 = array<f32, 9>(0.282095f, (0.488603f * _e8677.y), (0.488603f * _e11733), (0.488603f * _e11729), (_e11737 * _e8677.y), ((1.092548f * _e8677.y) * _e11733), (0.315392f * (((3f * _e11733) * _e11733) - 1f)), (_e11737 * _e11733), (0.546274f * ((_e11729 * _e11729) - (_e8677.y * _e8677.y))));
                phi_42288_ = vec3<f32>(0f, 0f, 0f);
                phi_42287_ = 0i;
                loop {
                    let _e11752 = phi_42288_;
                    let _e11754 = phi_42287_;
                    local_142 = _e11752;
                    if (_e11754 < 9i) {
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e11758 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e11754, 0i)), 0i);
                        let _e11761 = local_9[_e11754];
                        phi_42288_ = (_e11752 + (_e11758.xyz * _e11761));
                        phi_42287_ = (_e11754 + 1i);
                    }
                }
                let _e11766 = local_142;
                let _e11770 = global.member_29[1u];
                let _e11788 = vec2<f32>(((atan2(((_e11722.z * _e11716.x) - (_e11722.w * _e11716.z)), -(((_e11722.w * _e11716.x) + (_e11722.z * _e11716.z)))) * 0.15915494f) + 0.5f), (acos(clamp(_e11716.y, -1f, 1f)) * 0.31830987f));
                let _e11789 = (_e11714 * 5f);
                let _e11791 = min(i32(_e11789), 4i);
                local_7 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11793 = local_7[_e11791];
                let _e11797 = ((_e11788 * vec2<f32>(_e11793.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11798 = floor(_e11797);
                let _e11799 = (_e11797 - _e11798);
                let _e11801 = i32(_e11798.x);
                let _e11803 = i32(_e11798.y);
                phi_42289_ = _e11801;
                if (_e11801 < 0i) {
                    phi_42289_ = (_e11801 + _e11793.z);
                }
                let _e11808 = phi_42289_;
                phi_42290_ = _e11808;
                if (_e11808 >= _e11793.z) {
                    phi_42290_ = (_e11808 - _e11793.z);
                }
                let _e11813 = phi_42290_;
                let _e11814 = (_e11813 + 1i);
                let _e11816 = select(_e11814, 0i, (_e11814 == _e11793.z));
                let _e11820 = min((_e11803 + 1i), (_e11793.w - 1i));
                let _e11821 = max(_e11803, 0i);
                let _e11822 = _e11793.xy;
                let _e11825 = textureLoad(global_7, (_e11822 + vec2<i32>(_e11813, _e11821)), 0i);
                let _e11829 = textureLoad(global_7, (_e11822 + vec2<i32>(_e11816, _e11821)), 0i);
                let _e11833 = textureLoad(global_7, (_e11822 + vec2<i32>(_e11813, _e11820)), 0i);
                let _e11837 = textureLoad(global_7, (_e11822 + vec2<i32>(_e11816, _e11820)), 0i);
                let _e11840 = vec3(_e11799.x);
                local_8 = array<vec4<i32>, 6>(vec4<i32>(0i, 0i, 512i, 256i), vec4<i32>(0i, 256i, 256i, 128i), vec4<i32>(256i, 256i, 128i, 64i), vec4<i32>(384i, 256i, 64i, 32i), vec4<i32>(448i, 256i, 32i, 16i), vec4<i32>(480i, 256i, 16i, 8i));
                let _e11848 = local_8[(_e11791 + 1i)];
                let _e11852 = ((_e11788 * vec2<f32>(_e11848.zw)) - vec2<f32>(0.5f, 0.5f));
                let _e11853 = floor(_e11852);
                let _e11854 = (_e11852 - _e11853);
                let _e11856 = i32(_e11853.x);
                let _e11858 = i32(_e11853.y);
                phi_42296_ = _e11856;
                if (_e11856 < 0i) {
                    phi_42296_ = (_e11856 + _e11848.z);
                }
                let _e11863 = phi_42296_;
                phi_42297_ = _e11863;
                if (_e11863 >= _e11848.z) {
                    phi_42297_ = (_e11863 - _e11848.z);
                }
                let _e11868 = phi_42297_;
                let _e11869 = (_e11868 + 1i);
                let _e11871 = select(_e11869, 0i, (_e11869 == _e11848.z));
                let _e11875 = min((_e11858 + 1i), (_e11848.w - 1i));
                let _e11876 = max(_e11858, 0i);
                let _e11877 = _e11848.xy;
                let _e11880 = textureLoad(global_7, (_e11877 + vec2<i32>(_e11868, _e11876)), 0i);
                let _e11884 = textureLoad(global_7, (_e11877 + vec2<i32>(_e11871, _e11876)), 0i);
                let _e11888 = textureLoad(global_7, (_e11877 + vec2<i32>(_e11868, _e11875)), 0i);
                let _e11892 = textureLoad(global_7, (_e11877 + vec2<i32>(_e11871, _e11875)), 0i);
                let _e11895 = vec3(_e11854.x);
                phi_42313_ = (mix(mix(mix(_e11825.xyz, _e11829.xyz, _e11840), mix(_e11833.xyz, _e11837.xyz, _e11840), vec3(_e11799.y)), mix(mix(_e11880.xyz, _e11884.xyz, _e11895), mix(_e11888.xyz, _e11892.xyz, _e11895), vec3(_e11854.y)), vec3((_e11789 - f32(_e11791)))) * _e11770);
                phi_42303_ = (max(_e11766, vec3<f32>(0f, 0f, 0f)) * _e11770);
            } else {
                let _e11907 = global.member_9;
                let _e11908 = _e11907.xyz;
                let _e11910 = global.member_8;
                let _e11911 = _e11910.xyz;
                let _e11919 = global.member_8[3u];
                let _e11920 = (mix(_e11908, _e11911, vec3(((_e8677.y * 0.5f) + 0.5f))) * _e11919);
                phi_42313_ = mix((mix(_e11908, _e11911, vec3(((_e11716.y * 0.5f) + 0.5f))) * _e11919), _e11920, vec3(_e11714));
                phi_42303_ = _e11920;
            }
            let _e11930 = phi_42313_;
            let _e11932 = phi_42303_;
            let _e11935 = global.member_34[1u];
            phi_42404_ = _e11932;
            if (_e11935 > 0.5f) {
                let _e11940 = global.member_34[0u];
                phi_42311_ = _e11932;
                phi_42310_ = 0i;
                loop {
                    let _e11943 = phi_42311_;
                    let _e11945 = phi_42310_;
                    local_179 = _e11943;
                    if (_e11945 < i32(_e11935)) {
                        let _e11948 = (8i * (i32(_e11940) + _e11945));
                        let _e11952 = global_6.member[(_e11948 + 3i)];
                        let _e11953 = bitcast<vec4<f32>>(_e11952);
                        let _e11956 = global_6.member[_e11948];
                        let _e11957 = bitcast<vec4<f32>>(_e11956);
                        let _e11961 = global_6.member[(_e11948 + 1i)];
                        let _e11962 = bitcast<vec4<f32>>(_e11961);
                        let _e11966 = global_6.member[(_e11948 + 2i)];
                        let _e11967 = bitcast<vec4<f32>>(_e11966);
                        let _e11968 = _e11957.xyz;
                        let _e11972 = _e11962.xyz;
                        let _e11976 = _e11967.xyz;
                        let _e11980 = vec3<f32>((dot(_e11968, _e1444) + _e11957.w), (dot(_e11972, _e1444) + _e11962.w), (dot(_e11976, _e1444) + _e11967.w));
                        let _e11981 = _e11953.xyz;
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e11985 = (_e11981 - abs(_e11980));
                                let _e11990 = min(_e11985.x, min(_e11985.y, _e11985.z));
                                if (_e11990 <= 0f) {
                                    phi_42526_ = 0f;
                                    break;
                                }
                                if (_e11953.w <= 0f) {
                                    phi_42526_ = 1f;
                                    break;
                                }
                                let _e11994 = min((_e11990 / _e11953.w), 1f);
                                phi_42526_ = ((_e11994 * _e11994) * (3f - (2f * _e11994)));
                                break;
                            }
                        }
                        let _e12000 = phi_42526_;
                        if (_e12000 <= 0f) {
                            phi_44598_ = _e11943;
                            continue;
                        }
                        let _e12005 = global_6.member[(_e11948 + 4i)];
                        let _e12007 = bitcast<vec4<f32>>(_e12005).xyz;
                        let _e12011 = global_6.member[(_e11948 + 5i)];
                        let _e12012 = bitcast<vec4<f32>>(_e12011);
                        let _e12017 = global_6.member[(_e11948 + 6i)][0u];
                        let _e12018 = bitcast<i32>(_e12017);
                        let _e12019 = dot(_e11968, _e8677);
                        let _e12020 = dot(_e11972, _e8677);
                        let _e12021 = dot(_e11976, _e8677);
                        let _e12022 = vec3<f32>(_e12019, _e12020, _e12021);
                        let _e12028 = ((_e1444 + (_e8677 * _e12012.x)) + (_e1446 * _e12012.y));
                        let _e12043 = clamp(((((vec3<f32>((dot(_e11968, _e12028) + _e11957.w), (dot(_e11972, _e12028) + _e11962.w), (dot(_e11976, _e12028) + _e11967.w)) + _e11981) / max((_e11981 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e12007) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e12007 - vec3<f32>(1f, 1f, 1f)));
                        let _e12044 = vec3<i32>(_e12007);
                        let _e12048 = min(vec3<i32>(_e12043), max((_e12044 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                        let _e12050 = (_e12043 - vec3<f32>(_e12048));
                        let _e12051 = (0.488603f * _e12020);
                        let _e12052 = (0.488603f * _e12021);
                        let _e12053 = (0.488603f * _e12019);
                        let _e12054 = (1.092548f * _e12019);
                        let _e12055 = (_e12054 * _e12020);
                        let _e12057 = ((1.092548f * _e12020) * _e12021);
                        let _e12061 = (0.315392f * (((3f * _e12021) * _e12021) - 1f));
                        let _e12062 = (_e12054 * _e12021);
                        let _e12066 = (0.546274f * ((_e12019 * _e12019) - (_e12020 * _e12020)));
                        let _e12067 = (_e12044 - vec3<i32>(1i, 1i, 1i));
                        let _e12068 = min(_e12048, _e12067);
                        let _e12079 = (_e12018 + ((_e12068.x + (_e12044.x * (_e12068.y + (_e12044.y * _e12068.z)))) * 4i));
                        let _e12080 = (vec3<f32>(1f, 1f, 1f) - _e12050);
                        let _e12087 = ((((((vec3<f32>(_e12068) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12007) * _e11981) * 2f) - _e11981) - _e11980);
                        let _e12093 = (dot((_e12087 * inverseSqrt(max(dot(_e12087, _e12087), 0.0000000001f))), _e12022) + 1f);
                        let _e12096 = (_e12080.x * _e12080.y);
                        let _e12103 = (_e12079 + 3i);
                        let _e12107 = global_6.member[_e12103][1u];
                        let _e12112 = (((_e12096 * _e12080.z) * ((0.25f * (_e12093 * _e12093)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12107).y > 0.5f)));
                        let _e12115 = global_6.member[_e12079];
                        let _e12119 = global_6.member[(_e12079 + 1i)];
                        let _e12123 = global_6.member[(_e12079 + 2i)];
                        let _e12126 = global_6.member[_e12103];
                        let _e12128 = unpack2x16float(_e12115.x);
                        let _e12130 = unpack2x16float(_e12115.y);
                        let _e12132 = unpack2x16float(_e12115.z);
                        let _e12134 = unpack2x16float(_e12115.w);
                        let _e12136 = unpack2x16float(_e12119.x);
                        let _e12138 = unpack2x16float(_e12119.y);
                        let _e12140 = unpack2x16float(_e12119.z);
                        let _e12142 = unpack2x16float(_e12119.w);
                        let _e12144 = unpack2x16float(_e12123.x);
                        let _e12146 = unpack2x16float(_e12123.y);
                        let _e12148 = unpack2x16float(_e12123.z);
                        let _e12150 = unpack2x16float(_e12123.w);
                        let _e12152 = unpack2x16float(_e12126.x);
                        let _e12208 = ((((((((((vec3<f32>(_e12128.x, _e12128.y, _e12130.x) * 0.282095f) + (vec3<f32>(_e12130.y, _e12132.x, _e12132.y) * _e12051)) + (vec3<f32>(_e12134.x, _e12134.y, _e12136.x) * _e12052)) + (vec3<f32>(_e12136.y, _e12138.x, _e12138.y) * _e12053)) + (vec3<f32>(_e12140.x, _e12140.y, _e12142.x) * _e12055)) + (vec3<f32>(_e12142.y, _e12144.x, _e12144.y) * _e12057)) + (vec3<f32>(_e12146.x, _e12146.y, _e12148.x) * _e12061)) + (vec3<f32>(_e12148.y, _e12150.x, _e12150.y) * _e12062)) + (vec3<f32>(_e12152.x, _e12152.y, unpack2x16float(_e12126.y).x) * _e12066)) * _e12112);
                        let _e12214 = min((_e12048 + vec3<i32>(1i, 0i, 0i)), _e12067);
                        let _e12223 = (_e12018 + ((_e12214.x + (_e12044.x * (_e12214.y + (_e12044.y * _e12214.z)))) * 4i));
                        let _e12230 = ((((((vec3<f32>(_e12214) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12007) * _e11981) * 2f) - _e11981) - _e11980);
                        let _e12236 = (dot((_e12230 * inverseSqrt(max(dot(_e12230, _e12230), 0.0000000001f))), _e12022) + 1f);
                        let _e12238 = (_e12050.x * _e12080.y);
                        let _e12244 = (_e12223 + 3i);
                        let _e12248 = global_6.member[_e12244][1u];
                        let _e12253 = (((_e12238 * _e12080.z) * ((0.25f * (_e12236 * _e12236)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12248).y > 0.5f)));
                        let _e12256 = global_6.member[_e12223];
                        let _e12260 = global_6.member[(_e12223 + 1i)];
                        let _e12264 = global_6.member[(_e12223 + 2i)];
                        let _e12267 = global_6.member[_e12244];
                        let _e12269 = unpack2x16float(_e12256.x);
                        let _e12271 = unpack2x16float(_e12256.y);
                        let _e12273 = unpack2x16float(_e12256.z);
                        let _e12275 = unpack2x16float(_e12256.w);
                        let _e12277 = unpack2x16float(_e12260.x);
                        let _e12279 = unpack2x16float(_e12260.y);
                        let _e12281 = unpack2x16float(_e12260.z);
                        let _e12283 = unpack2x16float(_e12260.w);
                        let _e12285 = unpack2x16float(_e12264.x);
                        let _e12287 = unpack2x16float(_e12264.y);
                        let _e12289 = unpack2x16float(_e12264.z);
                        let _e12291 = unpack2x16float(_e12264.w);
                        let _e12293 = unpack2x16float(_e12267.x);
                        let _e12349 = ((((((((((vec3<f32>(_e12269.x, _e12269.y, _e12271.x) * 0.282095f) + (vec3<f32>(_e12271.y, _e12273.x, _e12273.y) * _e12051)) + (vec3<f32>(_e12275.x, _e12275.y, _e12277.x) * _e12052)) + (vec3<f32>(_e12277.y, _e12279.x, _e12279.y) * _e12053)) + (vec3<f32>(_e12281.x, _e12281.y, _e12283.x) * _e12055)) + (vec3<f32>(_e12283.y, _e12285.x, _e12285.y) * _e12057)) + (vec3<f32>(_e12287.x, _e12287.y, _e12289.x) * _e12061)) + (vec3<f32>(_e12289.y, _e12291.x, _e12291.y) * _e12062)) + (vec3<f32>(_e12293.x, _e12293.y, unpack2x16float(_e12267.y).x) * _e12066)) * _e12253);
                        let _e12356 = min((_e12048 + vec3<i32>(0i, 1i, 0i)), _e12067);
                        let _e12365 = (_e12018 + ((_e12356.x + (_e12044.x * (_e12356.y + (_e12044.y * _e12356.z)))) * 4i));
                        let _e12372 = ((((((vec3<f32>(_e12356) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12007) * _e11981) * 2f) - _e11981) - _e11980);
                        let _e12378 = (dot((_e12372 * inverseSqrt(max(dot(_e12372, _e12372), 0.0000000001f))), _e12022) + 1f);
                        let _e12380 = (_e12080.x * _e12050.y);
                        let _e12386 = (_e12365 + 3i);
                        let _e12390 = global_6.member[_e12386][1u];
                        let _e12395 = (((_e12380 * _e12080.z) * ((0.25f * (_e12378 * _e12378)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12390).y > 0.5f)));
                        let _e12398 = global_6.member[_e12365];
                        let _e12402 = global_6.member[(_e12365 + 1i)];
                        let _e12406 = global_6.member[(_e12365 + 2i)];
                        let _e12409 = global_6.member[_e12386];
                        let _e12411 = unpack2x16float(_e12398.x);
                        let _e12413 = unpack2x16float(_e12398.y);
                        let _e12415 = unpack2x16float(_e12398.z);
                        let _e12417 = unpack2x16float(_e12398.w);
                        let _e12419 = unpack2x16float(_e12402.x);
                        let _e12421 = unpack2x16float(_e12402.y);
                        let _e12423 = unpack2x16float(_e12402.z);
                        let _e12425 = unpack2x16float(_e12402.w);
                        let _e12427 = unpack2x16float(_e12406.x);
                        let _e12429 = unpack2x16float(_e12406.y);
                        let _e12431 = unpack2x16float(_e12406.z);
                        let _e12433 = unpack2x16float(_e12406.w);
                        let _e12435 = unpack2x16float(_e12409.x);
                        let _e12491 = ((((((((((vec3<f32>(_e12411.x, _e12411.y, _e12413.x) * 0.282095f) + (vec3<f32>(_e12413.y, _e12415.x, _e12415.y) * _e12051)) + (vec3<f32>(_e12417.x, _e12417.y, _e12419.x) * _e12052)) + (vec3<f32>(_e12419.y, _e12421.x, _e12421.y) * _e12053)) + (vec3<f32>(_e12423.x, _e12423.y, _e12425.x) * _e12055)) + (vec3<f32>(_e12425.y, _e12427.x, _e12427.y) * _e12057)) + (vec3<f32>(_e12429.x, _e12429.y, _e12431.x) * _e12061)) + (vec3<f32>(_e12431.y, _e12433.x, _e12433.y) * _e12062)) + (vec3<f32>(_e12435.x, _e12435.y, unpack2x16float(_e12409.y).x) * _e12066)) * _e12395);
                        let _e12498 = min((_e12048 + vec3<i32>(1i, 1i, 0i)), _e12067);
                        let _e12507 = (_e12018 + ((_e12498.x + (_e12044.x * (_e12498.y + (_e12044.y * _e12498.z)))) * 4i));
                        let _e12514 = ((((((vec3<f32>(_e12498) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12007) * _e11981) * 2f) - _e11981) - _e11980);
                        let _e12520 = (dot((_e12514 * inverseSqrt(max(dot(_e12514, _e12514), 0.0000000001f))), _e12022) + 1f);
                        let _e12521 = (_e12050.x * _e12050.y);
                        let _e12527 = (_e12507 + 3i);
                        let _e12531 = global_6.member[_e12527][1u];
                        let _e12536 = (((_e12521 * _e12080.z) * ((0.25f * (_e12520 * _e12520)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12531).y > 0.5f)));
                        let _e12539 = global_6.member[_e12507];
                        let _e12543 = global_6.member[(_e12507 + 1i)];
                        let _e12547 = global_6.member[(_e12507 + 2i)];
                        let _e12550 = global_6.member[_e12527];
                        let _e12552 = unpack2x16float(_e12539.x);
                        let _e12554 = unpack2x16float(_e12539.y);
                        let _e12556 = unpack2x16float(_e12539.z);
                        let _e12558 = unpack2x16float(_e12539.w);
                        let _e12560 = unpack2x16float(_e12543.x);
                        let _e12562 = unpack2x16float(_e12543.y);
                        let _e12564 = unpack2x16float(_e12543.z);
                        let _e12566 = unpack2x16float(_e12543.w);
                        let _e12568 = unpack2x16float(_e12547.x);
                        let _e12570 = unpack2x16float(_e12547.y);
                        let _e12572 = unpack2x16float(_e12547.z);
                        let _e12574 = unpack2x16float(_e12547.w);
                        let _e12576 = unpack2x16float(_e12550.x);
                        let _e12632 = ((((((((((vec3<f32>(_e12552.x, _e12552.y, _e12554.x) * 0.282095f) + (vec3<f32>(_e12554.y, _e12556.x, _e12556.y) * _e12051)) + (vec3<f32>(_e12558.x, _e12558.y, _e12560.x) * _e12052)) + (vec3<f32>(_e12560.y, _e12562.x, _e12562.y) * _e12053)) + (vec3<f32>(_e12564.x, _e12564.y, _e12566.x) * _e12055)) + (vec3<f32>(_e12566.y, _e12568.x, _e12568.y) * _e12057)) + (vec3<f32>(_e12570.x, _e12570.y, _e12572.x) * _e12061)) + (vec3<f32>(_e12572.y, _e12574.x, _e12574.y) * _e12062)) + (vec3<f32>(_e12576.x, _e12576.y, unpack2x16float(_e12550.y).x) * _e12066)) * _e12536);
                        let _e12639 = min((_e12048 + vec3<i32>(0i, 0i, 1i)), _e12067);
                        let _e12648 = (_e12018 + ((_e12639.x + (_e12044.x * (_e12639.y + (_e12044.y * _e12639.z)))) * 4i));
                        let _e12655 = ((((((vec3<f32>(_e12639) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12007) * _e11981) * 2f) - _e11981) - _e11980);
                        let _e12661 = (dot((_e12655 * inverseSqrt(max(dot(_e12655, _e12655), 0.0000000001f))), _e12022) + 1f);
                        let _e12668 = (_e12648 + 3i);
                        let _e12672 = global_6.member[_e12668][1u];
                        let _e12677 = (((_e12096 * _e12050.z) * ((0.25f * (_e12661 * _e12661)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12672).y > 0.5f)));
                        let _e12680 = global_6.member[_e12648];
                        let _e12684 = global_6.member[(_e12648 + 1i)];
                        let _e12688 = global_6.member[(_e12648 + 2i)];
                        let _e12691 = global_6.member[_e12668];
                        let _e12693 = unpack2x16float(_e12680.x);
                        let _e12695 = unpack2x16float(_e12680.y);
                        let _e12697 = unpack2x16float(_e12680.z);
                        let _e12699 = unpack2x16float(_e12680.w);
                        let _e12701 = unpack2x16float(_e12684.x);
                        let _e12703 = unpack2x16float(_e12684.y);
                        let _e12705 = unpack2x16float(_e12684.z);
                        let _e12707 = unpack2x16float(_e12684.w);
                        let _e12709 = unpack2x16float(_e12688.x);
                        let _e12711 = unpack2x16float(_e12688.y);
                        let _e12713 = unpack2x16float(_e12688.z);
                        let _e12715 = unpack2x16float(_e12688.w);
                        let _e12717 = unpack2x16float(_e12691.x);
                        let _e12773 = ((((((((((vec3<f32>(_e12693.x, _e12693.y, _e12695.x) * 0.282095f) + (vec3<f32>(_e12695.y, _e12697.x, _e12697.y) * _e12051)) + (vec3<f32>(_e12699.x, _e12699.y, _e12701.x) * _e12052)) + (vec3<f32>(_e12701.y, _e12703.x, _e12703.y) * _e12053)) + (vec3<f32>(_e12705.x, _e12705.y, _e12707.x) * _e12055)) + (vec3<f32>(_e12707.y, _e12709.x, _e12709.y) * _e12057)) + (vec3<f32>(_e12711.x, _e12711.y, _e12713.x) * _e12061)) + (vec3<f32>(_e12713.y, _e12715.x, _e12715.y) * _e12062)) + (vec3<f32>(_e12717.x, _e12717.y, unpack2x16float(_e12691.y).x) * _e12066)) * _e12677);
                        let _e12780 = min((_e12048 + vec3<i32>(1i, 0i, 1i)), _e12067);
                        let _e12789 = (_e12018 + ((_e12780.x + (_e12044.x * (_e12780.y + (_e12044.y * _e12780.z)))) * 4i));
                        let _e12796 = ((((((vec3<f32>(_e12780) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12007) * _e11981) * 2f) - _e11981) - _e11980);
                        let _e12802 = (dot((_e12796 * inverseSqrt(max(dot(_e12796, _e12796), 0.0000000001f))), _e12022) + 1f);
                        let _e12808 = (_e12789 + 3i);
                        let _e12812 = global_6.member[_e12808][1u];
                        let _e12817 = (((_e12238 * _e12050.z) * ((0.25f * (_e12802 * _e12802)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12812).y > 0.5f)));
                        let _e12820 = global_6.member[_e12789];
                        let _e12824 = global_6.member[(_e12789 + 1i)];
                        let _e12828 = global_6.member[(_e12789 + 2i)];
                        let _e12831 = global_6.member[_e12808];
                        let _e12833 = unpack2x16float(_e12820.x);
                        let _e12835 = unpack2x16float(_e12820.y);
                        let _e12837 = unpack2x16float(_e12820.z);
                        let _e12839 = unpack2x16float(_e12820.w);
                        let _e12841 = unpack2x16float(_e12824.x);
                        let _e12843 = unpack2x16float(_e12824.y);
                        let _e12845 = unpack2x16float(_e12824.z);
                        let _e12847 = unpack2x16float(_e12824.w);
                        let _e12849 = unpack2x16float(_e12828.x);
                        let _e12851 = unpack2x16float(_e12828.y);
                        let _e12853 = unpack2x16float(_e12828.z);
                        let _e12855 = unpack2x16float(_e12828.w);
                        let _e12857 = unpack2x16float(_e12831.x);
                        let _e12913 = ((((((((((vec3<f32>(_e12833.x, _e12833.y, _e12835.x) * 0.282095f) + (vec3<f32>(_e12835.y, _e12837.x, _e12837.y) * _e12051)) + (vec3<f32>(_e12839.x, _e12839.y, _e12841.x) * _e12052)) + (vec3<f32>(_e12841.y, _e12843.x, _e12843.y) * _e12053)) + (vec3<f32>(_e12845.x, _e12845.y, _e12847.x) * _e12055)) + (vec3<f32>(_e12847.y, _e12849.x, _e12849.y) * _e12057)) + (vec3<f32>(_e12851.x, _e12851.y, _e12853.x) * _e12061)) + (vec3<f32>(_e12853.y, _e12855.x, _e12855.y) * _e12062)) + (vec3<f32>(_e12857.x, _e12857.y, unpack2x16float(_e12831.y).x) * _e12066)) * _e12817);
                        let _e12920 = min((_e12048 + vec3<i32>(0i, 1i, 1i)), _e12067);
                        let _e12929 = (_e12018 + ((_e12920.x + (_e12044.x * (_e12920.y + (_e12044.y * _e12920.z)))) * 4i));
                        let _e12936 = ((((((vec3<f32>(_e12920) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12007) * _e11981) * 2f) - _e11981) - _e11980);
                        let _e12942 = (dot((_e12936 * inverseSqrt(max(dot(_e12936, _e12936), 0.0000000001f))), _e12022) + 1f);
                        let _e12948 = (_e12929 + 3i);
                        let _e12952 = global_6.member[_e12948][1u];
                        let _e12957 = (((_e12380 * _e12050.z) * ((0.25f * (_e12942 * _e12942)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e12952).y > 0.5f)));
                        let _e12960 = global_6.member[_e12929];
                        let _e12964 = global_6.member[(_e12929 + 1i)];
                        let _e12968 = global_6.member[(_e12929 + 2i)];
                        let _e12971 = global_6.member[_e12948];
                        let _e12973 = unpack2x16float(_e12960.x);
                        let _e12975 = unpack2x16float(_e12960.y);
                        let _e12977 = unpack2x16float(_e12960.z);
                        let _e12979 = unpack2x16float(_e12960.w);
                        let _e12981 = unpack2x16float(_e12964.x);
                        let _e12983 = unpack2x16float(_e12964.y);
                        let _e12985 = unpack2x16float(_e12964.z);
                        let _e12987 = unpack2x16float(_e12964.w);
                        let _e12989 = unpack2x16float(_e12968.x);
                        let _e12991 = unpack2x16float(_e12968.y);
                        let _e12993 = unpack2x16float(_e12968.z);
                        let _e12995 = unpack2x16float(_e12968.w);
                        let _e12997 = unpack2x16float(_e12971.x);
                        let _e13053 = ((((((((((vec3<f32>(_e12973.x, _e12973.y, _e12975.x) * 0.282095f) + (vec3<f32>(_e12975.y, _e12977.x, _e12977.y) * _e12051)) + (vec3<f32>(_e12979.x, _e12979.y, _e12981.x) * _e12052)) + (vec3<f32>(_e12981.y, _e12983.x, _e12983.y) * _e12053)) + (vec3<f32>(_e12985.x, _e12985.y, _e12987.x) * _e12055)) + (vec3<f32>(_e12987.y, _e12989.x, _e12989.y) * _e12057)) + (vec3<f32>(_e12991.x, _e12991.y, _e12993.x) * _e12061)) + (vec3<f32>(_e12993.y, _e12995.x, _e12995.y) * _e12062)) + (vec3<f32>(_e12997.x, _e12997.y, unpack2x16float(_e12971.y).x) * _e12066)) * _e12957);
                        let _e13060 = min((_e12048 + vec3<i32>(1i, 1i, 1i)), _e12067);
                        let _e13069 = (_e12018 + ((_e13060.x + (_e12044.x * (_e13060.y + (_e12044.y * _e13060.z)))) * 4i));
                        let _e13076 = ((((((vec3<f32>(_e13060) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e12007) * _e11981) * 2f) - _e11981) - _e11980);
                        let _e13082 = (dot((_e13076 * inverseSqrt(max(dot(_e13076, _e13076), 0.0000000001f))), _e12022) + 1f);
                        let _e13088 = (_e13069 + 3i);
                        let _e13092 = global_6.member[_e13088][1u];
                        let _e13097 = (((_e12521 * _e12050.z) * ((0.25f * (_e13082 * _e13082)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13092).y > 0.5f)));
                        let _e13100 = global_6.member[_e13069];
                        let _e13104 = global_6.member[(_e13069 + 1i)];
                        let _e13108 = global_6.member[(_e13069 + 2i)];
                        let _e13111 = global_6.member[_e13088];
                        let _e13113 = unpack2x16float(_e13100.x);
                        let _e13115 = unpack2x16float(_e13100.y);
                        let _e13117 = unpack2x16float(_e13100.z);
                        let _e13119 = unpack2x16float(_e13100.w);
                        let _e13121 = unpack2x16float(_e13104.x);
                        let _e13123 = unpack2x16float(_e13104.y);
                        let _e13125 = unpack2x16float(_e13104.z);
                        let _e13127 = unpack2x16float(_e13104.w);
                        let _e13129 = unpack2x16float(_e13108.x);
                        let _e13131 = unpack2x16float(_e13108.y);
                        let _e13133 = unpack2x16float(_e13108.z);
                        let _e13135 = unpack2x16float(_e13108.w);
                        let _e13137 = unpack2x16float(_e13111.x);
                        let _e13193 = ((((((((((vec3<f32>(_e13113.x, _e13113.y, _e13115.x) * 0.282095f) + (vec3<f32>(_e13115.y, _e13117.x, _e13117.y) * _e12051)) + (vec3<f32>(_e13119.x, _e13119.y, _e13121.x) * _e12052)) + (vec3<f32>(_e13121.y, _e13123.x, _e13123.y) * _e12053)) + (vec3<f32>(_e13125.x, _e13125.y, _e13127.x) * _e12055)) + (vec3<f32>(_e13127.y, _e13129.x, _e13129.y) * _e12057)) + (vec3<f32>(_e13131.x, _e13131.y, _e13133.x) * _e12061)) + (vec3<f32>(_e13133.y, _e13135.x, _e13135.y) * _e12062)) + (vec3<f32>(_e13137.x, _e13137.y, unpack2x16float(_e13111.y).x) * _e12066)) * _e13097);
                        let _e13198 = (((((((vec4<f32>(_e12208.x, _e12208.y, _e12208.z, _e12112) + vec4<f32>(_e12349.x, _e12349.y, _e12349.z, _e12253)) + vec4<f32>(_e12491.x, _e12491.y, _e12491.z, _e12395)) + vec4<f32>(_e12632.x, _e12632.y, _e12632.z, _e12536)) + vec4<f32>(_e12773.x, _e12773.y, _e12773.z, _e12677)) + vec4<f32>(_e12913.x, _e12913.y, _e12913.z, _e12817)) + vec4<f32>(_e13053.x, _e13053.y, _e13053.z, _e12957)) + vec4<f32>(_e13193.x, _e13193.y, _e13193.z, _e13097));
                        phi_44599_ = _e11943;
                        if (_e13198.w > 0.00001f) {
                            phi_44599_ = mix(_e11943, ((max(_e13198.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e13198.w)) * _e12012.z), vec3(_e12000));
                        }
                        let _e13210 = phi_44599_;
                        phi_44598_ = _e13210;
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13212 = phi_44598_;
                        phi_42311_ = _e13212;
                        phi_42310_ = (_e11945 + 1i);
                    }
                }
                let _e15704 = local_179;
                phi_42404_ = _e15704;
            }
            let _e13215 = phi_42404_;
            let _e13218 = global.member_34[0u];
            phi_42425_ = _e11930;
            if (_e13218 > 0.5f) {
                phi_42382_ = vec3<f32>(0f, 0f, 0f);
                phi_42316_ = 0f;
                phi_42315_ = 0i;
                loop {
                    let _e13222 = phi_42382_;
                    let _e13224 = phi_42316_;
                    let _e13226 = phi_42315_;
                    local_143 = _e13224;
                    local_144 = _e13222;
                    if (_e13226 < i32(_e13218)) {
                        if (_e13224 > 0.999f) {
                            break;
                        }
                        let _e13229 = (_e13226 * 8i);
                        let _e13232 = global_6.member[_e13229];
                        let _e13233 = bitcast<vec4<f32>>(_e13232);
                        let _e13237 = global_6.member[(_e13229 + 1i)];
                        let _e13238 = bitcast<vec4<f32>>(_e13237);
                        let _e13242 = global_6.member[(_e13229 + 2i)];
                        let _e13243 = bitcast<vec4<f32>>(_e13242);
                        let _e13244 = _e13233.xyz;
                        let _e13248 = _e13238.xyz;
                        let _e13252 = _e13243.xyz;
                        let _e13256 = vec3<f32>((dot(_e13244, _e1444) + _e13233.w), (dot(_e13248, _e1444) + _e13238.w), (dot(_e13252, _e1444) + _e13243.w));
                        let _e13260 = global_6.member[(_e13229 + 3i)];
                        let _e13261 = bitcast<vec4<f32>>(_e13260);
                        switch bitcast<i32>(0u) {
                            default: {
                                let _e13266 = (_e13261.xyz - abs(_e13256));
                                let _e13271 = min(_e13266.x, min(_e13266.y, _e13266.z));
                                if (_e13271 <= 0f) {
                                    phi_42317_ = 0f;
                                    break;
                                }
                                if (_e13261.w <= 0f) {
                                    phi_42317_ = 1f;
                                    break;
                                }
                                let _e13275 = min((_e13271 / _e13261.w), 1f);
                                phi_42317_ = ((_e13275 * _e13275) * (3f - (2f * _e13275)));
                                break;
                            }
                        }
                        let _e13281 = phi_42317_;
                        if (_e13281 <= 0f) {
                            phi_44604_ = _e13222;
                            phi_44603_ = _e13224;
                            continue;
                        }
                        let _e13286 = global_6.member[(_e13229 + 4i)];
                        let _e13287 = bitcast<vec4<f32>>(_e13286);
                        let _e13291 = global_6.member[(_e13229 + 5i)];
                        let _e13292 = bitcast<vec4<f32>>(_e13291);
                        let _e13296 = vec3<f32>(dot(_e13244, _e11716), dot(_e13248, _e11716), dot(_e13252, _e11716));
                        if (_e13287.w > 0.5f) {
                            let _e13299 = _e13287.xyz;
                            let _e13301 = -(_e13299);
                            let _e13302 = clamp(_e13256, _e13301, _e13299);
                            let _e13306 = step(vec3<f32>(0.000001f, 0.000001f, 0.000001f), abs(_e13296));
                            let _e13310 = mix(vec3<f32>(1000000000000000000000000000000f, 1000000000000000000000000000000f, 1000000000000000000000000000000f), ((mix(_e13301, _e13299, step(vec3<f32>(0f, 0f, 0f), _e13296)) - _e13302) / mix(vec3<f32>(0.000001f, 0.000001f, 0.000001f), _e13296, _e13306)), _e13306);
                            let _e13319 = ((_e13302 + (_e13296 * max(min(_e13310.x, min(_e13310.y, _e13310.z)), 0f))) - _e13292.xyz);
                            if (dot(_e13319, _e13319) > 0.000000000001f) {
                                phi_42318_ = normalize(_e13319);
                            } else {
                                phi_42318_ = _e13296;
                            }
                            let _e13324 = phi_42318_;
                            phi_42319_ = _e13324;
                        } else {
                            phi_42319_ = _e13296;
                        }
                        let _e13326 = phi_42319_;
                        let _e13331 = global_6.member[(_e13229 + 6i)][0u];
                        let _e13332 = bitcast<i32>(_e13331);
                        let _e13343 = vec2<f32>(((atan2(_e13326.x, -(_e13326.z)) * 0.15915494f) + 0.5f), (acos(clamp(_e13326.y, -1f, 1f)) * 0.31830987f));
                        let _e13344 = (_e11714 * 5f);
                        let _e13346 = min(i32(_e13344), 4i);
                        local_6 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13348 = local_6[_e13346];
                        let _e13350 = (_e13332 + _e13348.x);
                        let _e13354 = ((_e13343 * vec2<f32>(_e13348.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13355 = floor(_e13354);
                        let _e13356 = (_e13354 - _e13355);
                        let _e13358 = i32(_e13355.x);
                        let _e13360 = i32(_e13355.y);
                        phi_42320_ = _e13358;
                        if (_e13358 < 0i) {
                            phi_42320_ = (_e13358 + _e13348.y);
                        }
                        let _e13365 = phi_42320_;
                        phi_42321_ = _e13365;
                        if (_e13365 >= _e13348.y) {
                            phi_42321_ = (_e13365 - _e13348.y);
                        }
                        let _e13370 = phi_42321_;
                        let _e13371 = (_e13370 + 1i);
                        let _e13373 = select(_e13371, 0i, (_e13371 == _e13348.y));
                        let _e13380 = (_e13350 + (max(_e13360, 0i) * _e13348.y));
                        let _e13381 = (_e13380 + _e13370);
                        let _e13386 = global_6.member[(_e13381 >> bitcast<u32>(1i))];
                        if ((_e13381 & 1i) == 0i) {
                            phi_42327_ = _e13386.xy;
                        } else {
                            phi_42327_ = _e13386.zw;
                        }
                        let _e13392 = phi_42327_;
                        let _e13394 = unpack2x16float(_e13392.x);
                        let _e13401 = (_e13380 + _e13373);
                        let _e13406 = global_6.member[(_e13401 >> bitcast<u32>(1i))];
                        if ((_e13401 & 1i) == 0i) {
                            phi_42329_ = _e13406.xy;
                        } else {
                            phi_42329_ = _e13406.zw;
                        }
                        let _e13412 = phi_42329_;
                        let _e13414 = unpack2x16float(_e13412.x);
                        let _e13422 = (_e13350 + (min((_e13360 + 1i), (_e13348.z - 1i)) * _e13348.y));
                        let _e13423 = (_e13422 + _e13370);
                        let _e13428 = global_6.member[(_e13423 >> bitcast<u32>(1i))];
                        if ((_e13423 & 1i) == 0i) {
                            phi_42332_ = _e13428.xy;
                        } else {
                            phi_42332_ = _e13428.zw;
                        }
                        let _e13434 = phi_42332_;
                        let _e13436 = unpack2x16float(_e13434.x);
                        let _e13443 = (_e13422 + _e13373);
                        let _e13448 = global_6.member[(_e13443 >> bitcast<u32>(1i))];
                        if ((_e13443 & 1i) == 0i) {
                            phi_42333_ = _e13448.xy;
                        } else {
                            phi_42333_ = _e13448.zw;
                        }
                        let _e13454 = phi_42333_;
                        let _e13456 = unpack2x16float(_e13454.x);
                        let _e13464 = vec3(_e13356.x);
                        local_5 = array<vec3<i32>, 6>(vec3<i32>(0i, 256i, 128i), vec3<i32>(32768i, 128i, 64i), vec3<i32>(40960i, 64i, 32i), vec3<i32>(43008i, 32i, 16i), vec3<i32>(43520i, 16i, 8i), vec3<i32>(43648i, 8i, 4i));
                        let _e13472 = local_5[(_e13346 + 1i)];
                        let _e13474 = (_e13332 + _e13472.x);
                        let _e13478 = ((_e13343 * vec2<f32>(_e13472.yz)) - vec2<f32>(0.5f, 0.5f));
                        let _e13479 = floor(_e13478);
                        let _e13480 = (_e13478 - _e13479);
                        let _e13482 = i32(_e13479.x);
                        let _e13484 = i32(_e13479.y);
                        phi_42334_ = _e13482;
                        if (_e13482 < 0i) {
                            phi_42334_ = (_e13482 + _e13472.y);
                        }
                        let _e13489 = phi_42334_;
                        phi_42335_ = _e13489;
                        if (_e13489 >= _e13472.y) {
                            phi_42335_ = (_e13489 - _e13472.y);
                        }
                        let _e13494 = phi_42335_;
                        let _e13495 = (_e13494 + 1i);
                        let _e13497 = select(_e13495, 0i, (_e13495 == _e13472.y));
                        let _e13504 = (_e13474 + (max(_e13484, 0i) * _e13472.y));
                        let _e13505 = (_e13504 + _e13494);
                        let _e13510 = global_6.member[(_e13505 >> bitcast<u32>(1i))];
                        if ((_e13505 & 1i) == 0i) {
                            phi_42341_ = _e13510.xy;
                        } else {
                            phi_42341_ = _e13510.zw;
                        }
                        let _e13516 = phi_42341_;
                        let _e13518 = unpack2x16float(_e13516.x);
                        let _e13525 = (_e13504 + _e13497);
                        let _e13530 = global_6.member[(_e13525 >> bitcast<u32>(1i))];
                        if ((_e13525 & 1i) == 0i) {
                            phi_42343_ = _e13530.xy;
                        } else {
                            phi_42343_ = _e13530.zw;
                        }
                        let _e13536 = phi_42343_;
                        let _e13538 = unpack2x16float(_e13536.x);
                        let _e13546 = (_e13474 + (min((_e13484 + 1i), (_e13472.z - 1i)) * _e13472.y));
                        let _e13547 = (_e13546 + _e13494);
                        let _e13552 = global_6.member[(_e13547 >> bitcast<u32>(1i))];
                        if ((_e13547 & 1i) == 0i) {
                            phi_42346_ = _e13552.xy;
                        } else {
                            phi_42346_ = _e13552.zw;
                        }
                        let _e13558 = phi_42346_;
                        let _e13560 = unpack2x16float(_e13558.x);
                        let _e13567 = (_e13546 + _e13497);
                        let _e13572 = global_6.member[(_e13567 >> bitcast<u32>(1i))];
                        if ((_e13567 & 1i) == 0i) {
                            phi_42347_ = _e13572.xy;
                        } else {
                            phi_42347_ = _e13572.zw;
                        }
                        let _e13578 = phi_42347_;
                        let _e13580 = unpack2x16float(_e13578.x);
                        let _e13588 = vec3(_e13480.x);
                        let _e13601 = (_e13281 * (1f - _e13224));
                        phi_44604_ = (_e13222 + ((mix(mix(mix(vec3<f32>(_e13394.x, _e13394.y, unpack2x16float(_e13392.y).x), vec3<f32>(_e13414.x, _e13414.y, unpack2x16float(_e13412.y).x), _e13464), mix(vec3<f32>(_e13436.x, _e13436.y, unpack2x16float(_e13434.y).x), vec3<f32>(_e13456.x, _e13456.y, unpack2x16float(_e13454.y).x), _e13464), vec3(_e13356.y)), mix(mix(vec3<f32>(_e13518.x, _e13518.y, unpack2x16float(_e13516.y).x), vec3<f32>(_e13538.x, _e13538.y, unpack2x16float(_e13536.y).x), _e13588), mix(vec3<f32>(_e13560.x, _e13560.y, unpack2x16float(_e13558.y).x), vec3<f32>(_e13580.x, _e13580.y, unpack2x16float(_e13578.y).x), _e13588), vec3(_e13480.y)), vec3((_e13344 - f32(_e13346)))) * _e13292.w) * _e13601));
                        phi_44603_ = (_e13224 + _e13601);
                        continue;
                    } else {
                        break;
                    }
                    continuing {
                        let _e13606 = phi_44604_;
                        let _e13608 = phi_44603_;
                        phi_42382_ = _e13606;
                        phi_42316_ = _e13608;
                        phi_42315_ = (_e13226 + 1i);
                    }
                }
                let _e13611 = local_143;
                let _e13615 = local_144;
                phi_42425_ = (_e13615 + (_e11930 * (1f - _e13611)));
            }
            let _e13618 = phi_42425_;
            if _e11720 {
                let _e13623 = textureSample(global_9, global_10, (((vec2<f32>(_e8679, _e11714) * 31f) + vec2<f32>(0.5f, 0.5f)) * vec2<f32>(0.03125f, 0.03125f)));
                phi_42426_ = _e13623.xy;
            } else {
                let _e13626 = ((vec4<f32>(-1f, -0.0275f, -0.572f, 0.022f) * _e11714) + vec4<f32>(1f, 0.0425f, 1.04f, -0.04f));
                phi_42426_ = ((vec2<f32>(-1.04f, 1.04f) * ((min((_e13626.x * _e13626.x), exp2((-9.28f * _e8679))) * _e13626.x) + _e13626.y)) + _e13626.zw);
            }
            let _e13639 = phi_42426_;
            let _e13644 = ((_e8683 * _e13639.x) + vec3(_e13639.y));
            let _e13653 = (_e11700 + ((_e13644 * _e13618) * _e2325));
            phi_44051_ = _e13653;
            phi_43389_ = (((_e2231 * (1f - _e4646)) * ((_e11702 * (vec3<f32>(1f, 1f, 1f) - _e8683)) + (((vec3<f32>(1f, 1f, 1f) - _e13644) * _e13215) * _e2325))) + _e13653);
        }
        let _e13657 = phi_44051_;
        let _e13659 = phi_43389_;
        phi_44031_ = _e13657;
        phi_43385_ = _e13659;
    }
    let _e13661 = phi_44031_;
    let _e13663 = phi_43385_;
    let _e13666 = global_11.member_1[1u];
    let _e13670 = global_11.member_5;
    let _e13672 = textureSample(global_33, global_8, _e467);
    let _e13675 = global_31;
    let _e13681 = -(length(_e1445));
    let _e13684 = global.member_7[3u];
    let _e13690 = global.member_9[3u];
    phi_43595_ = (1f - exp((_e13681 * _e13684)));
    if (_e13690 != 0f) {
        let _e13694 = (_e13690 * (_e1444 - _e1443).y);
        if (abs(_e13694) < 0.0001f) {
            phi_43592_ = (1f - (0.5f * _e13694));
        } else {
            phi_43592_ = ((1f - exp(min(-(_e13694), 60f))) / _e13694);
        }
        let _e13705 = phi_43592_;
        let _e13709 = global.member_6[1u];
        let _e13712 = global.member_6[3u];
        phi_43595_ = (1f - exp(((_e13681 * (_e13684 * exp(min((-(_e13690) * (_e13709 - _e13712)), 30f)))) * _e13705)));
    }
    let _e13723 = phi_43595_;
    let _e13725 = global.member_7;
    let _e13731 = global.member_34[2u];
    phi_44026_ = mix((mix(_e13663, _e2231, vec3(_e13666)) + ((_e13670.xyz * _e13672.xyz) * (vec3<f32>(1f, 1f, 1f) + _e13675.yzw))), _e13725.xyz, vec3(_e13723));
    if (_e13731 > 0.5f) {
        let _e13735 = global.member_29[0u];
        if (_e13735 > 0.5f) {
            let _e13738 = global.member_29;
            let _e13745 = ((_e13738.z * _e1436.x) - (_e13738.w * _e1436.z));
            let _e13749 = ((_e13738.w * _e1436.x) + (_e13738.z * _e1436.z));
            let _e13753 = (1.092548f * _e13745);
            local_4 = array<f32, 9>(0.282095f, (0.488603f * _e1436.y), (0.488603f * _e13749), (0.488603f * _e13745), (_e13753 * _e1436.y), ((1.092548f * _e1436.y) * _e13749), (0.315392f * (((3f * _e13749) * _e13749) - 1f)), (_e13753 * _e13749), (0.546274f * ((_e13745 * _e13745) - (_e1436.y * _e1436.y))));
            phi_43813_ = vec3<f32>(0f, 0f, 0f);
            phi_43812_ = 0i;
            loop {
                let _e13768 = phi_43813_;
                let _e13770 = phi_43812_;
                local_145 = _e13768;
                if (_e13770 < 9i) {
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e13774 = textureLoad(global_7, (vec2<i32>(496i, 256i) + vec2<i32>(_e13770, 0i)), 0i);
                    let _e13777 = local_4[_e13770];
                    phi_43813_ = (_e13768 + (_e13774.xyz * _e13777));
                    phi_43812_ = (_e13770 + 1i);
                }
            }
            let _e13782 = local_145;
            let _e13786 = global.member_29[1u];
            phi_43814_ = (max(_e13782, vec3<f32>(0f, 0f, 0f)) * _e13786);
        } else {
            let _e13789 = global.member_9;
            let _e13792 = global.member_8;
            let _e13801 = global.member_8[3u];
            phi_43814_ = (mix(_e13789.xyz, _e13792.xyz, vec3(((_e1436.y * 0.5f) + 0.5f))) * _e13801);
        }
        let _e13804 = phi_43814_;
        let _e13807 = global.member_34[1u];
        phi_43819_ = _e13804;
        if (_e13807 > 0.5f) {
            let _e13812 = global.member_34[0u];
            phi_43818_ = _e13804;
            phi_43817_ = 0i;
            loop {
                let _e13815 = phi_43818_;
                let _e13817 = phi_43817_;
                local_180 = _e13815;
                if (_e13817 < i32(_e13807)) {
                    let _e13820 = (8i * (i32(_e13812) + _e13817));
                    let _e13824 = global_6.member[(_e13820 + 3i)];
                    let _e13825 = bitcast<vec4<f32>>(_e13824);
                    let _e13828 = global_6.member[_e13820];
                    let _e13829 = bitcast<vec4<f32>>(_e13828);
                    let _e13833 = global_6.member[(_e13820 + 1i)];
                    let _e13834 = bitcast<vec4<f32>>(_e13833);
                    let _e13838 = global_6.member[(_e13820 + 2i)];
                    let _e13839 = bitcast<vec4<f32>>(_e13838);
                    let _e13840 = _e13829.xyz;
                    let _e13844 = _e13834.xyz;
                    let _e13848 = _e13839.xyz;
                    let _e13852 = vec3<f32>((dot(_e13840, _e1444) + _e13829.w), (dot(_e13844, _e1444) + _e13834.w), (dot(_e13848, _e1444) + _e13839.w));
                    let _e13853 = _e13825.xyz;
                    switch bitcast<i32>(0u) {
                        default: {
                            let _e13857 = (_e13853 - abs(_e13852));
                            let _e13862 = min(_e13857.x, min(_e13857.y, _e13857.z));
                            if (_e13862 <= 0f) {
                                phi_44371_ = 0f;
                                break;
                            }
                            if (_e13825.w <= 0f) {
                                phi_44371_ = 1f;
                                break;
                            }
                            let _e13866 = min((_e13862 / _e13825.w), 1f);
                            phi_44371_ = ((_e13866 * _e13866) * (3f - (2f * _e13866)));
                            break;
                        }
                    }
                    let _e13872 = phi_44371_;
                    if (_e13872 <= 0f) {
                        phi_44725_ = _e13815;
                        continue;
                    }
                    let _e13877 = global_6.member[(_e13820 + 4i)];
                    let _e13879 = bitcast<vec4<f32>>(_e13877).xyz;
                    let _e13883 = global_6.member[(_e13820 + 5i)];
                    let _e13884 = bitcast<vec4<f32>>(_e13883);
                    let _e13889 = global_6.member[(_e13820 + 6i)][0u];
                    let _e13890 = bitcast<i32>(_e13889);
                    let _e13891 = dot(_e13840, _e1436);
                    let _e13892 = dot(_e13844, _e1436);
                    let _e13893 = dot(_e13848, _e1436);
                    let _e13894 = vec3<f32>(_e13891, _e13892, _e13893);
                    let _e13900 = ((_e1444 + (_e1436 * _e13884.x)) + (_e1446 * _e13884.y));
                    let _e13915 = clamp(((((vec3<f32>((dot(_e13840, _e13900) + _e13829.w), (dot(_e13844, _e13900) + _e13834.w), (dot(_e13848, _e13900) + _e13839.w)) + _e13853) / max((_e13853 * 2f), vec3<f32>(0.000001f, 0.000001f, 0.000001f))) * _e13879) - vec3<f32>(0.5f, 0.5f, 0.5f)), vec3<f32>(0f, 0f, 0f), (_e13879 - vec3<f32>(1f, 1f, 1f)));
                    let _e13916 = vec3<i32>(_e13879);
                    let _e13920 = min(vec3<i32>(_e13915), max((_e13916 - vec3<i32>(2i, 2i, 2i)), vec3<i32>(0i, 0i, 0i)));
                    let _e13922 = (_e13915 - vec3<f32>(_e13920));
                    let _e13923 = (0.488603f * _e13892);
                    let _e13924 = (0.488603f * _e13893);
                    let _e13925 = (0.488603f * _e13891);
                    let _e13926 = (1.092548f * _e13891);
                    let _e13927 = (_e13926 * _e13892);
                    let _e13929 = ((1.092548f * _e13892) * _e13893);
                    let _e13933 = (0.315392f * (((3f * _e13893) * _e13893) - 1f));
                    let _e13934 = (_e13926 * _e13893);
                    let _e13938 = (0.546274f * ((_e13891 * _e13891) - (_e13892 * _e13892)));
                    let _e13939 = (_e13916 - vec3<i32>(1i, 1i, 1i));
                    let _e13940 = min(_e13920, _e13939);
                    let _e13951 = (_e13890 + ((_e13940.x + (_e13916.x * (_e13940.y + (_e13916.y * _e13940.z)))) * 4i));
                    let _e13952 = (vec3<f32>(1f, 1f, 1f) - _e13922);
                    let _e13959 = ((((((vec3<f32>(_e13940) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13879) * _e13853) * 2f) - _e13853) - _e13852);
                    let _e13965 = (dot((_e13959 * inverseSqrt(max(dot(_e13959, _e13959), 0.0000000001f))), _e13894) + 1f);
                    let _e13968 = (_e13952.x * _e13952.y);
                    let _e13975 = (_e13951 + 3i);
                    let _e13979 = global_6.member[_e13975][1u];
                    let _e13984 = (((_e13968 * _e13952.z) * ((0.25f * (_e13965 * _e13965)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e13979).y > 0.5f)));
                    let _e13987 = global_6.member[_e13951];
                    let _e13991 = global_6.member[(_e13951 + 1i)];
                    let _e13995 = global_6.member[(_e13951 + 2i)];
                    let _e13998 = global_6.member[_e13975];
                    let _e14000 = unpack2x16float(_e13987.x);
                    let _e14002 = unpack2x16float(_e13987.y);
                    let _e14004 = unpack2x16float(_e13987.z);
                    let _e14006 = unpack2x16float(_e13987.w);
                    let _e14008 = unpack2x16float(_e13991.x);
                    let _e14010 = unpack2x16float(_e13991.y);
                    let _e14012 = unpack2x16float(_e13991.z);
                    let _e14014 = unpack2x16float(_e13991.w);
                    let _e14016 = unpack2x16float(_e13995.x);
                    let _e14018 = unpack2x16float(_e13995.y);
                    let _e14020 = unpack2x16float(_e13995.z);
                    let _e14022 = unpack2x16float(_e13995.w);
                    let _e14024 = unpack2x16float(_e13998.x);
                    let _e14080 = ((((((((((vec3<f32>(_e14000.x, _e14000.y, _e14002.x) * 0.282095f) + (vec3<f32>(_e14002.y, _e14004.x, _e14004.y) * _e13923)) + (vec3<f32>(_e14006.x, _e14006.y, _e14008.x) * _e13924)) + (vec3<f32>(_e14008.y, _e14010.x, _e14010.y) * _e13925)) + (vec3<f32>(_e14012.x, _e14012.y, _e14014.x) * _e13927)) + (vec3<f32>(_e14014.y, _e14016.x, _e14016.y) * _e13929)) + (vec3<f32>(_e14018.x, _e14018.y, _e14020.x) * _e13933)) + (vec3<f32>(_e14020.y, _e14022.x, _e14022.y) * _e13934)) + (vec3<f32>(_e14024.x, _e14024.y, unpack2x16float(_e13998.y).x) * _e13938)) * _e13984);
                    let _e14086 = min((_e13920 + vec3<i32>(1i, 0i, 0i)), _e13939);
                    let _e14095 = (_e13890 + ((_e14086.x + (_e13916.x * (_e14086.y + (_e13916.y * _e14086.z)))) * 4i));
                    let _e14102 = ((((((vec3<f32>(_e14086) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13879) * _e13853) * 2f) - _e13853) - _e13852);
                    let _e14108 = (dot((_e14102 * inverseSqrt(max(dot(_e14102, _e14102), 0.0000000001f))), _e13894) + 1f);
                    let _e14110 = (_e13922.x * _e13952.y);
                    let _e14116 = (_e14095 + 3i);
                    let _e14120 = global_6.member[_e14116][1u];
                    let _e14125 = (((_e14110 * _e13952.z) * ((0.25f * (_e14108 * _e14108)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14120).y > 0.5f)));
                    let _e14128 = global_6.member[_e14095];
                    let _e14132 = global_6.member[(_e14095 + 1i)];
                    let _e14136 = global_6.member[(_e14095 + 2i)];
                    let _e14139 = global_6.member[_e14116];
                    let _e14141 = unpack2x16float(_e14128.x);
                    let _e14143 = unpack2x16float(_e14128.y);
                    let _e14145 = unpack2x16float(_e14128.z);
                    let _e14147 = unpack2x16float(_e14128.w);
                    let _e14149 = unpack2x16float(_e14132.x);
                    let _e14151 = unpack2x16float(_e14132.y);
                    let _e14153 = unpack2x16float(_e14132.z);
                    let _e14155 = unpack2x16float(_e14132.w);
                    let _e14157 = unpack2x16float(_e14136.x);
                    let _e14159 = unpack2x16float(_e14136.y);
                    let _e14161 = unpack2x16float(_e14136.z);
                    let _e14163 = unpack2x16float(_e14136.w);
                    let _e14165 = unpack2x16float(_e14139.x);
                    let _e14221 = ((((((((((vec3<f32>(_e14141.x, _e14141.y, _e14143.x) * 0.282095f) + (vec3<f32>(_e14143.y, _e14145.x, _e14145.y) * _e13923)) + (vec3<f32>(_e14147.x, _e14147.y, _e14149.x) * _e13924)) + (vec3<f32>(_e14149.y, _e14151.x, _e14151.y) * _e13925)) + (vec3<f32>(_e14153.x, _e14153.y, _e14155.x) * _e13927)) + (vec3<f32>(_e14155.y, _e14157.x, _e14157.y) * _e13929)) + (vec3<f32>(_e14159.x, _e14159.y, _e14161.x) * _e13933)) + (vec3<f32>(_e14161.y, _e14163.x, _e14163.y) * _e13934)) + (vec3<f32>(_e14165.x, _e14165.y, unpack2x16float(_e14139.y).x) * _e13938)) * _e14125);
                    let _e14228 = min((_e13920 + vec3<i32>(0i, 1i, 0i)), _e13939);
                    let _e14237 = (_e13890 + ((_e14228.x + (_e13916.x * (_e14228.y + (_e13916.y * _e14228.z)))) * 4i));
                    let _e14244 = ((((((vec3<f32>(_e14228) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13879) * _e13853) * 2f) - _e13853) - _e13852);
                    let _e14250 = (dot((_e14244 * inverseSqrt(max(dot(_e14244, _e14244), 0.0000000001f))), _e13894) + 1f);
                    let _e14252 = (_e13952.x * _e13922.y);
                    let _e14258 = (_e14237 + 3i);
                    let _e14262 = global_6.member[_e14258][1u];
                    let _e14267 = (((_e14252 * _e13952.z) * ((0.25f * (_e14250 * _e14250)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14262).y > 0.5f)));
                    let _e14270 = global_6.member[_e14237];
                    let _e14274 = global_6.member[(_e14237 + 1i)];
                    let _e14278 = global_6.member[(_e14237 + 2i)];
                    let _e14281 = global_6.member[_e14258];
                    let _e14283 = unpack2x16float(_e14270.x);
                    let _e14285 = unpack2x16float(_e14270.y);
                    let _e14287 = unpack2x16float(_e14270.z);
                    let _e14289 = unpack2x16float(_e14270.w);
                    let _e14291 = unpack2x16float(_e14274.x);
                    let _e14293 = unpack2x16float(_e14274.y);
                    let _e14295 = unpack2x16float(_e14274.z);
                    let _e14297 = unpack2x16float(_e14274.w);
                    let _e14299 = unpack2x16float(_e14278.x);
                    let _e14301 = unpack2x16float(_e14278.y);
                    let _e14303 = unpack2x16float(_e14278.z);
                    let _e14305 = unpack2x16float(_e14278.w);
                    let _e14307 = unpack2x16float(_e14281.x);
                    let _e14363 = ((((((((((vec3<f32>(_e14283.x, _e14283.y, _e14285.x) * 0.282095f) + (vec3<f32>(_e14285.y, _e14287.x, _e14287.y) * _e13923)) + (vec3<f32>(_e14289.x, _e14289.y, _e14291.x) * _e13924)) + (vec3<f32>(_e14291.y, _e14293.x, _e14293.y) * _e13925)) + (vec3<f32>(_e14295.x, _e14295.y, _e14297.x) * _e13927)) + (vec3<f32>(_e14297.y, _e14299.x, _e14299.y) * _e13929)) + (vec3<f32>(_e14301.x, _e14301.y, _e14303.x) * _e13933)) + (vec3<f32>(_e14303.y, _e14305.x, _e14305.y) * _e13934)) + (vec3<f32>(_e14307.x, _e14307.y, unpack2x16float(_e14281.y).x) * _e13938)) * _e14267);
                    let _e14370 = min((_e13920 + vec3<i32>(1i, 1i, 0i)), _e13939);
                    let _e14379 = (_e13890 + ((_e14370.x + (_e13916.x * (_e14370.y + (_e13916.y * _e14370.z)))) * 4i));
                    let _e14386 = ((((((vec3<f32>(_e14370) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13879) * _e13853) * 2f) - _e13853) - _e13852);
                    let _e14392 = (dot((_e14386 * inverseSqrt(max(dot(_e14386, _e14386), 0.0000000001f))), _e13894) + 1f);
                    let _e14393 = (_e13922.x * _e13922.y);
                    let _e14399 = (_e14379 + 3i);
                    let _e14403 = global_6.member[_e14399][1u];
                    let _e14408 = (((_e14393 * _e13952.z) * ((0.25f * (_e14392 * _e14392)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14403).y > 0.5f)));
                    let _e14411 = global_6.member[_e14379];
                    let _e14415 = global_6.member[(_e14379 + 1i)];
                    let _e14419 = global_6.member[(_e14379 + 2i)];
                    let _e14422 = global_6.member[_e14399];
                    let _e14424 = unpack2x16float(_e14411.x);
                    let _e14426 = unpack2x16float(_e14411.y);
                    let _e14428 = unpack2x16float(_e14411.z);
                    let _e14430 = unpack2x16float(_e14411.w);
                    let _e14432 = unpack2x16float(_e14415.x);
                    let _e14434 = unpack2x16float(_e14415.y);
                    let _e14436 = unpack2x16float(_e14415.z);
                    let _e14438 = unpack2x16float(_e14415.w);
                    let _e14440 = unpack2x16float(_e14419.x);
                    let _e14442 = unpack2x16float(_e14419.y);
                    let _e14444 = unpack2x16float(_e14419.z);
                    let _e14446 = unpack2x16float(_e14419.w);
                    let _e14448 = unpack2x16float(_e14422.x);
                    let _e14504 = ((((((((((vec3<f32>(_e14424.x, _e14424.y, _e14426.x) * 0.282095f) + (vec3<f32>(_e14426.y, _e14428.x, _e14428.y) * _e13923)) + (vec3<f32>(_e14430.x, _e14430.y, _e14432.x) * _e13924)) + (vec3<f32>(_e14432.y, _e14434.x, _e14434.y) * _e13925)) + (vec3<f32>(_e14436.x, _e14436.y, _e14438.x) * _e13927)) + (vec3<f32>(_e14438.y, _e14440.x, _e14440.y) * _e13929)) + (vec3<f32>(_e14442.x, _e14442.y, _e14444.x) * _e13933)) + (vec3<f32>(_e14444.y, _e14446.x, _e14446.y) * _e13934)) + (vec3<f32>(_e14448.x, _e14448.y, unpack2x16float(_e14422.y).x) * _e13938)) * _e14408);
                    let _e14511 = min((_e13920 + vec3<i32>(0i, 0i, 1i)), _e13939);
                    let _e14520 = (_e13890 + ((_e14511.x + (_e13916.x * (_e14511.y + (_e13916.y * _e14511.z)))) * 4i));
                    let _e14527 = ((((((vec3<f32>(_e14511) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13879) * _e13853) * 2f) - _e13853) - _e13852);
                    let _e14533 = (dot((_e14527 * inverseSqrt(max(dot(_e14527, _e14527), 0.0000000001f))), _e13894) + 1f);
                    let _e14540 = (_e14520 + 3i);
                    let _e14544 = global_6.member[_e14540][1u];
                    let _e14549 = (((_e13968 * _e13922.z) * ((0.25f * (_e14533 * _e14533)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14544).y > 0.5f)));
                    let _e14552 = global_6.member[_e14520];
                    let _e14556 = global_6.member[(_e14520 + 1i)];
                    let _e14560 = global_6.member[(_e14520 + 2i)];
                    let _e14563 = global_6.member[_e14540];
                    let _e14565 = unpack2x16float(_e14552.x);
                    let _e14567 = unpack2x16float(_e14552.y);
                    let _e14569 = unpack2x16float(_e14552.z);
                    let _e14571 = unpack2x16float(_e14552.w);
                    let _e14573 = unpack2x16float(_e14556.x);
                    let _e14575 = unpack2x16float(_e14556.y);
                    let _e14577 = unpack2x16float(_e14556.z);
                    let _e14579 = unpack2x16float(_e14556.w);
                    let _e14581 = unpack2x16float(_e14560.x);
                    let _e14583 = unpack2x16float(_e14560.y);
                    let _e14585 = unpack2x16float(_e14560.z);
                    let _e14587 = unpack2x16float(_e14560.w);
                    let _e14589 = unpack2x16float(_e14563.x);
                    let _e14645 = ((((((((((vec3<f32>(_e14565.x, _e14565.y, _e14567.x) * 0.282095f) + (vec3<f32>(_e14567.y, _e14569.x, _e14569.y) * _e13923)) + (vec3<f32>(_e14571.x, _e14571.y, _e14573.x) * _e13924)) + (vec3<f32>(_e14573.y, _e14575.x, _e14575.y) * _e13925)) + (vec3<f32>(_e14577.x, _e14577.y, _e14579.x) * _e13927)) + (vec3<f32>(_e14579.y, _e14581.x, _e14581.y) * _e13929)) + (vec3<f32>(_e14583.x, _e14583.y, _e14585.x) * _e13933)) + (vec3<f32>(_e14585.y, _e14587.x, _e14587.y) * _e13934)) + (vec3<f32>(_e14589.x, _e14589.y, unpack2x16float(_e14563.y).x) * _e13938)) * _e14549);
                    let _e14652 = min((_e13920 + vec3<i32>(1i, 0i, 1i)), _e13939);
                    let _e14661 = (_e13890 + ((_e14652.x + (_e13916.x * (_e14652.y + (_e13916.y * _e14652.z)))) * 4i));
                    let _e14668 = ((((((vec3<f32>(_e14652) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13879) * _e13853) * 2f) - _e13853) - _e13852);
                    let _e14674 = (dot((_e14668 * inverseSqrt(max(dot(_e14668, _e14668), 0.0000000001f))), _e13894) + 1f);
                    let _e14680 = (_e14661 + 3i);
                    let _e14684 = global_6.member[_e14680][1u];
                    let _e14689 = (((_e14110 * _e13922.z) * ((0.25f * (_e14674 * _e14674)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14684).y > 0.5f)));
                    let _e14692 = global_6.member[_e14661];
                    let _e14696 = global_6.member[(_e14661 + 1i)];
                    let _e14700 = global_6.member[(_e14661 + 2i)];
                    let _e14703 = global_6.member[_e14680];
                    let _e14705 = unpack2x16float(_e14692.x);
                    let _e14707 = unpack2x16float(_e14692.y);
                    let _e14709 = unpack2x16float(_e14692.z);
                    let _e14711 = unpack2x16float(_e14692.w);
                    let _e14713 = unpack2x16float(_e14696.x);
                    let _e14715 = unpack2x16float(_e14696.y);
                    let _e14717 = unpack2x16float(_e14696.z);
                    let _e14719 = unpack2x16float(_e14696.w);
                    let _e14721 = unpack2x16float(_e14700.x);
                    let _e14723 = unpack2x16float(_e14700.y);
                    let _e14725 = unpack2x16float(_e14700.z);
                    let _e14727 = unpack2x16float(_e14700.w);
                    let _e14729 = unpack2x16float(_e14703.x);
                    let _e14785 = ((((((((((vec3<f32>(_e14705.x, _e14705.y, _e14707.x) * 0.282095f) + (vec3<f32>(_e14707.y, _e14709.x, _e14709.y) * _e13923)) + (vec3<f32>(_e14711.x, _e14711.y, _e14713.x) * _e13924)) + (vec3<f32>(_e14713.y, _e14715.x, _e14715.y) * _e13925)) + (vec3<f32>(_e14717.x, _e14717.y, _e14719.x) * _e13927)) + (vec3<f32>(_e14719.y, _e14721.x, _e14721.y) * _e13929)) + (vec3<f32>(_e14723.x, _e14723.y, _e14725.x) * _e13933)) + (vec3<f32>(_e14725.y, _e14727.x, _e14727.y) * _e13934)) + (vec3<f32>(_e14729.x, _e14729.y, unpack2x16float(_e14703.y).x) * _e13938)) * _e14689);
                    let _e14792 = min((_e13920 + vec3<i32>(0i, 1i, 1i)), _e13939);
                    let _e14801 = (_e13890 + ((_e14792.x + (_e13916.x * (_e14792.y + (_e13916.y * _e14792.z)))) * 4i));
                    let _e14808 = ((((((vec3<f32>(_e14792) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13879) * _e13853) * 2f) - _e13853) - _e13852);
                    let _e14814 = (dot((_e14808 * inverseSqrt(max(dot(_e14808, _e14808), 0.0000000001f))), _e13894) + 1f);
                    let _e14820 = (_e14801 + 3i);
                    let _e14824 = global_6.member[_e14820][1u];
                    let _e14829 = (((_e14252 * _e13922.z) * ((0.25f * (_e14814 * _e14814)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14824).y > 0.5f)));
                    let _e14832 = global_6.member[_e14801];
                    let _e14836 = global_6.member[(_e14801 + 1i)];
                    let _e14840 = global_6.member[(_e14801 + 2i)];
                    let _e14843 = global_6.member[_e14820];
                    let _e14845 = unpack2x16float(_e14832.x);
                    let _e14847 = unpack2x16float(_e14832.y);
                    let _e14849 = unpack2x16float(_e14832.z);
                    let _e14851 = unpack2x16float(_e14832.w);
                    let _e14853 = unpack2x16float(_e14836.x);
                    let _e14855 = unpack2x16float(_e14836.y);
                    let _e14857 = unpack2x16float(_e14836.z);
                    let _e14859 = unpack2x16float(_e14836.w);
                    let _e14861 = unpack2x16float(_e14840.x);
                    let _e14863 = unpack2x16float(_e14840.y);
                    let _e14865 = unpack2x16float(_e14840.z);
                    let _e14867 = unpack2x16float(_e14840.w);
                    let _e14869 = unpack2x16float(_e14843.x);
                    let _e14925 = ((((((((((vec3<f32>(_e14845.x, _e14845.y, _e14847.x) * 0.282095f) + (vec3<f32>(_e14847.y, _e14849.x, _e14849.y) * _e13923)) + (vec3<f32>(_e14851.x, _e14851.y, _e14853.x) * _e13924)) + (vec3<f32>(_e14853.y, _e14855.x, _e14855.y) * _e13925)) + (vec3<f32>(_e14857.x, _e14857.y, _e14859.x) * _e13927)) + (vec3<f32>(_e14859.y, _e14861.x, _e14861.y) * _e13929)) + (vec3<f32>(_e14863.x, _e14863.y, _e14865.x) * _e13933)) + (vec3<f32>(_e14865.y, _e14867.x, _e14867.y) * _e13934)) + (vec3<f32>(_e14869.x, _e14869.y, unpack2x16float(_e14843.y).x) * _e13938)) * _e14829);
                    let _e14932 = min((_e13920 + vec3<i32>(1i, 1i, 1i)), _e13939);
                    let _e14941 = (_e13890 + ((_e14932.x + (_e13916.x * (_e14932.y + (_e13916.y * _e14932.z)))) * 4i));
                    let _e14948 = ((((((vec3<f32>(_e14932) + vec3<f32>(0.5f, 0.5f, 0.5f)) / _e13879) * _e13853) * 2f) - _e13853) - _e13852);
                    let _e14954 = (dot((_e14948 * inverseSqrt(max(dot(_e14948, _e14948), 0.0000000001f))), _e13894) + 1f);
                    let _e14960 = (_e14941 + 3i);
                    let _e14964 = global_6.member[_e14960][1u];
                    let _e14969 = (((_e14393 * _e13922.z) * ((0.25f * (_e14954 * _e14954)) + 0.2f)) * select(0f, 1f, (unpack2x16float(_e14964).y > 0.5f)));
                    let _e14972 = global_6.member[_e14941];
                    let _e14976 = global_6.member[(_e14941 + 1i)];
                    let _e14980 = global_6.member[(_e14941 + 2i)];
                    let _e14983 = global_6.member[_e14960];
                    let _e14985 = unpack2x16float(_e14972.x);
                    let _e14987 = unpack2x16float(_e14972.y);
                    let _e14989 = unpack2x16float(_e14972.z);
                    let _e14991 = unpack2x16float(_e14972.w);
                    let _e14993 = unpack2x16float(_e14976.x);
                    let _e14995 = unpack2x16float(_e14976.y);
                    let _e14997 = unpack2x16float(_e14976.z);
                    let _e14999 = unpack2x16float(_e14976.w);
                    let _e15001 = unpack2x16float(_e14980.x);
                    let _e15003 = unpack2x16float(_e14980.y);
                    let _e15005 = unpack2x16float(_e14980.z);
                    let _e15007 = unpack2x16float(_e14980.w);
                    let _e15009 = unpack2x16float(_e14983.x);
                    let _e15065 = ((((((((((vec3<f32>(_e14985.x, _e14985.y, _e14987.x) * 0.282095f) + (vec3<f32>(_e14987.y, _e14989.x, _e14989.y) * _e13923)) + (vec3<f32>(_e14991.x, _e14991.y, _e14993.x) * _e13924)) + (vec3<f32>(_e14993.y, _e14995.x, _e14995.y) * _e13925)) + (vec3<f32>(_e14997.x, _e14997.y, _e14999.x) * _e13927)) + (vec3<f32>(_e14999.y, _e15001.x, _e15001.y) * _e13929)) + (vec3<f32>(_e15003.x, _e15003.y, _e15005.x) * _e13933)) + (vec3<f32>(_e15005.y, _e15007.x, _e15007.y) * _e13934)) + (vec3<f32>(_e15009.x, _e15009.y, unpack2x16float(_e14983.y).x) * _e13938)) * _e14969);
                    let _e15070 = (((((((vec4<f32>(_e14080.x, _e14080.y, _e14080.z, _e13984) + vec4<f32>(_e14221.x, _e14221.y, _e14221.z, _e14125)) + vec4<f32>(_e14363.x, _e14363.y, _e14363.z, _e14267)) + vec4<f32>(_e14504.x, _e14504.y, _e14504.z, _e14408)) + vec4<f32>(_e14645.x, _e14645.y, _e14645.z, _e14549)) + vec4<f32>(_e14785.x, _e14785.y, _e14785.z, _e14689)) + vec4<f32>(_e14925.x, _e14925.y, _e14925.z, _e14829)) + vec4<f32>(_e15065.x, _e15065.y, _e15065.z, _e14969));
                    phi_44726_ = _e13815;
                    if (_e15070.w > 0.00001f) {
                        phi_44726_ = mix(_e13815, ((max(_e15070.xyz, vec3<f32>(0f, 0f, 0f)) / vec3(_e15070.w)) * _e13884.z), vec3(_e13872));
                    }
                    let _e15082 = phi_44726_;
                    phi_44725_ = _e15082;
                    continue;
                } else {
                    break;
                }
                continuing {
                    let _e15084 = phi_44725_;
                    phi_43818_ = _e15084;
                    phi_43817_ = (_e13817 + 1i);
                }
            }
            let _e15746 = local_180;
            phi_43819_ = _e15746;
        }
        let _e15087 = phi_43819_;
        phi_44026_ = (_e15087 * _e2325);
    }
    let _e15090 = phi_44026_;
    let _e15093 = global.member_33[3u];
    phi_44066_ = _e15090;
    if (_e15093 > 0.5f) {
        phi_44066_ = (_e15090 / (vec3<f32>(1f, 1f, 1f) + _e15090));
    }
    let _e15098 = phi_44066_;
    let _e15101 = global_25.member_1[3u];
    let _e15102 = (_e15101 > 0.5f);
    phi_8177_ = _e15102;
    if _e15102 {
        phi_8177_ = (_e15093 < 0.5f);
    }
    let _e15105 = phi_8177_;
    phi_44067_ = ((_e635 * _e638) * _e625.w);
    if _e15105 {
        phi_44067_ = (-1f - max(dot((_e13661 * (1f - _e13723)), vec3<f32>(0.2126f, 0.7152f, 0.0722f)), 0f));
    }
    let _e15112 = phi_44067_;
    global_34 = vec4<f32>(_e15098.x, _e15098.y, _e15098.z, _e15112);
    let _e15117 = global_36;
    let _e15118 = global_37;
    switch bitcast<i32>(0u) {
        default: {
            if (_e15118.w <= 0f) {
                phi_44370_ = vec2<f32>(0f, 0f);
                break;
            }
            phi_44370_ = (((_e15118.xy / vec2(_e15118.w)) - (_e15117.xy / vec2(_e15117.w))) * vec2<f32>(0.5f, -0.5f));
            break;
        }
    }
    let _e15132 = phi_44370_;
    global_35 = _e15132;
    return;
}

@fragment 
fn main(@builtin(position) param: vec4<f32>, @location(1) param_1: vec3<f32>, @location(8) param_2: vec4<f32>, @location(4) param_3: vec3<f32>, @location(11) param_4: vec3<f32>, @location(12) param_5: vec3<f32>, @location(13) param_6: vec3<f32>, @location(0) param_7: vec3<f32>, @builtin(front_facing) param_8: bool, @location(2) param_9: vec2<f32>, @location(3) param_10: vec4<f32>, @location(5) param_11: vec4<f32>, @location(6) param_12: vec4<f32>, @location(7) param_13: vec4<f32>) -> FragmentOutput {
    global_3 = param;
    global_12 = param_1;
    global_13 = param_2;
    global_14 = param_3;
    global_15 = param_4;
    global_16 = param_5;
    global_17 = param_6;
    global_20 = param_7;
    global_26 = param_8;
    global_27 = param_9;
    global_29 = param_10;
    global_31 = param_11;
    global_36 = param_12;
    global_37 = param_13;
    function_();
    let _e30 = global_34;
    let _e31 = global_35;
    return FragmentOutput(_e30, _e31);
}
