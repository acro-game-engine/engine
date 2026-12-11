// Precipitation (SceneRenderer+Weather.swift), shared by weather_precip.vert and .frag. Must
// match `WeatherPrecipUniforms` in WeatherRenderer.swift.
//
// Drops, flakes, grains and ash are procedural camera-following particles: instance i has a
// fixed hashed spot in a box of `box` meters tiled over the world and falls with `velocity`
// (gravity plus wind) times its own speed; its position wraps inside the box around the eye, so
// it stays put in the world as the camera moves and never runs out (Tatarchuk 2006's camera
// volume; Wronski 2014's camera-following rain clusters in AC4). Nothing is simulated or stored.
// The top-down occlusion map culls drops under roofs, and splashes sit on its surface.

layout(set = 2, binding = 2, std140) uniform Precip {
    mat4 viewProj;
    mat4 occlusion;   // world -> occlusion map (xy 0-1, z depth)
    vec4 eye;         // xyz: eye, w: time (s)
    vec4 box;         // xyz: box size (m), w: kind (0 rain, 1 snow, 2 sand, 3 ash, 4 splashes, 5 bolt)
    vec4 velocity;    // xyz: fall + wind (m/s), w: streak exposure (s)
    vec4 shape;       // x: width (m), y: flake size (m), z: flutter (m), w: opacity
    vec4 light;       // rgb: light reaching the particles, a: 1 with an occlusion map
    vec4 map;         // x: occlusion map size (texels), y: depth bias, z, w: world height = (depth - w) / z
    vec4 extra;       // x: speed jitter, y: ember fraction (ash), z: splash radius (m), w: bolt points
    vec4 tint;        // rgb: particle color (albedo), a: near fade (m)
    vec4 bolt[24];    // bolt points: xyz, w: half width (m)
} u;
