#version 450
// compile-shaders: gles -DNO_CONTACT_SHADOWS -DNO_SCREEN_SPACE
#extension GL_GOOGLE_include_directive : require

// mesh.frag without the screen-space lighting and contact shadow lookups: SceneRenderer draws
// plain opaque and blended meshes with it in frames that have neither (Low quality, and phones'
// defaults), where those branches are skipped anyway but still cost registers. On an Adreno 710
// it took 0.9 ms a frame off SampleGame's 7 ms scene pass.
#define NO_CONTACT_SHADOWS
#define NO_SCREEN_SPACE
#include "mesh_surface.glsl"
