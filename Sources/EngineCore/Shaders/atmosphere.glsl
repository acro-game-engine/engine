// The physically based sky (SkyMode.atmosphere, SkyAtmosphere.swift): shared by the atmosphere
// LUT passes (sky_transmittance, sky_multiscatter, sky_view, sky_aerial), the sky itself
// (sky_atmosphere.vert/.frag), its image-based lighting source (env_base_atmosphere), the clouds
// (clouds, clouds_resolve, cloud_shadow) and aerial perspective (atmosphere_apply). Not compiled
// on its own; rerun Scripts/compile-shaders.sh after editing it.
//
// After Hillaire 2020, "A Scalable and Production Ready Sky and Atmosphere Rendering Technique"
// (EGSR; his sample code github.com/sebh/UnrealEngineSkyAtmosphere) and Bruneton and Neyret 2008:
// - The air: Rayleigh and Mie scattering with exponential densities, an ozone tent at 25 km.
// - Transmittance LUT (256 x 64): transmittance from radius r along zenith cosine mu to the top
//   of the atmosphere, Bruneton's (r, mu) parameterization.
// - Multiple-scattering LUT (32 x 32): Hillaire's isotropic second-order term Psi_ms(r, mu_sun),
//   L2 / (1 - f_ms) integrated over 64 directions; a sample's in-scattering adds
//   scattering x Psi_ms x illuminance.
// - Sky-view LUT (256 x 128): the sky's radiance by world azimuth (u, wrapping, as the
//   equirectangular environment) and latitude (v, square-root spaced toward the horizon), lit by
//   the sun and the moon; the sky pass and the environment read it.
// - Aerial perspective (32 x 32 x 32 froxels laid out as a 1024 x 32 image, 32 slices side by
//   side): in-scattering and transmittance from the eye to each slice's distance.
// Lengths in kilometers, the eye at (0, bottom radius + its altitude, 0).

// Uniform buffer 2 of every atmosphere pass. Must match `AtmosphereUniforms` (SkyAtmosphere.swift).
layout(set = 2, binding = 2, std140) uniform Atmosphere {
    mat4 inverseViewProj;   // clip -> world direction (rotation only)
    vec4 params;            // y: environment intensity
    vec4 extra;             // x: far-plane depth, y: 1 store c / (1 + c), z: 1 orthographic, w: 1 draw clouds
    vec4 planet;            // x: bottom radius, y: top radius, z: eye altitude (km), w: multiple-scattering strength
    vec4 rayleigh;          // rgb: scattering per km, w: scale height km
    vec4 mie;               // rgb: scattering per km (tinted), w: scale height km
    vec4 mieExtra;          // x: absorption per km, y: anisotropy g, z: km per world meter (aerial perspective), w: aerial perspective range km
    vec4 ozone;             // rgb: absorption per km at the peak
    vec4 groundAlbedo;      // rgb, w: star brightness
    vec4 sunDirection;      // xyz: toward the sun, w: cos of the disk's radius
    vec4 sunIlluminance;    // rgb: above the air (tinted), w: disk radiance scale
    vec4 moonDirection;     // xyz: toward the moon, w: cos of the disk's radius
    vec4 moonIlluminance;   // rgb, w: lit fraction
    vec4 nightSky;          // rgb: the night sky's own light, w: night factor (0 day .. 1 night)
    vec4 skyTint;           // rgb: multiplies the sky's radiance
    mat4 starRotation;      // world direction -> star field direction
    vec4 cloudLayer;        // x, y: layer bottom / top km above the ground, z: coverage, w: type
    vec4 cloudParams;       // x: density (per km), y: detail, z: silver lining, w: weather map tile km
    vec4 cloudWind;         // xy: wind offset km, z: seed offset, w: shadow strength
    vec4 cloudColor;        // rgb: albedo x tint, w: 1 with clouds
    vec4 cloudLight;        // xyz: toward the light that lights the clouds, w: unused
    vec4 cloudLightColor;   // rgb: its illuminance at the cloud layer
    vec4 cloudAmbient;      // rgb: sky light on the clouds' tops
    vec4 cloudShadow;       // xy: map center (world x, z meters), z: map extent (m), w: ground height (m)
    vec4 screen;            // xy: render size, zw: cloud target size
    vec4 cloudSteps;        // x: primary steps, y: light steps, z: 1 detail noise, w: frame index
    mat4 viewProj;          // this frame's rotation-only, unjittered view-projection (cloud reprojection)
    mat4 previousViewProj;  // last frame's
    vec4 eye;               // xyz: eye (world meters), w: cloud march range km
} atmo;

const float ATMO_PI = 3.14159265;

float atmoBottom() { return atmo.planet.x; }
float atmoTop() { return atmo.planet.y; }

// Distance along the ray from `o` (km, from the planet's center) in unit direction `d` to the
// sphere of radius `radius`: the far hit (from inside) or the near one (from outside); -1: none.
float raySphere(vec3 o, vec3 d, float radius) {
    float b = dot(o, d);
    float c = dot(o, o) - radius * radius;
    float disc = b * b - c;
    if (disc < 0.0) return -1.0;
    float s = sqrt(disc);
    float near = -b - s, far = -b + s;
    if (near >= 0.0) return near;
    return far >= 0.0 ? far : -1.0;
}

// Whether the ray from `o` along `d` hits the ground.
bool hitsGround(vec3 o, vec3 d) {
    float b = dot(o, d);
    float c = dot(o, o) - atmoBottom() * atmoBottom();
    return b < 0.0 && b * b - c >= 0.0 && -b - sqrt(b * b - c) >= 0.0;
}

struct Medium {
    vec3 rayleigh;    // scattering
    vec3 mie;         // scattering
    vec3 extinction;
};

Medium medium(float altitude) {
    altitude = max(altitude, 0.0);
    float dr = exp(-altitude / atmo.rayleigh.w);
    float dm = exp(-altitude / atmo.mie.w);
    float dozone = max(0.0, 1.0 - abs(altitude - 25.0) / 15.0);
    Medium m;
    m.rayleigh = atmo.rayleigh.rgb * dr;
    m.mie = atmo.mie.rgb * dm;
    m.extinction = m.rayleigh + m.mie + vec3(atmo.mieExtra.x * dm) + atmo.ozone.rgb * dozone;
    return m;
}

float rayleighPhase(float c) { return 3.0 / (16.0 * ATMO_PI) * (1.0 + c * c); }

// Cornette-Shanks, as Hillaire's sample.
float miePhase(float c, float g) {
    float k = 3.0 / (8.0 * ATMO_PI) * (1.0 - g * g) / (2.0 + g * g);
    return k * (1.0 + c * c) / pow(max(1.0 + g * g - 2.0 * g * c, 1e-4), 1.5);
}

// Transmittance LUT coordinates of (r, mu) (Bruneton 2017's parameterization).
vec2 transmittanceUV(float r, float mu) {
    float top = atmoTop(), bottom = atmoBottom();
    float H = sqrt(max(top * top - bottom * bottom, 0.0));
    float rho = sqrt(max(r * r - bottom * bottom, 0.0));
    float disc = r * r * (mu * mu - 1.0) + top * top;
    float d = max(-r * mu + sqrt(max(disc, 0.0)), 0.0);
    float dMin = top - r, dMax = rho + H;
    return vec2((d - dMin) / max(dMax - dMin, 1e-5), rho / max(H, 1e-5));
}

// The inverse: (r, mu) at LUT coordinates `uv`.
void transmittanceParams(vec2 uv, out float r, out float mu) {
    float top = atmoTop(), bottom = atmoBottom();
    float H = sqrt(max(top * top - bottom * bottom, 0.0));
    float rho = H * uv.y;
    r = sqrt(rho * rho + bottom * bottom);
    float dMin = top - r, dMax = rho + H;
    float d = dMin + uv.x * (dMax - dMin);
    mu = d == 0.0 ? 1.0 : (H * H - rho * rho - d * d) / (2.0 * r * d);
    mu = clamp(mu, -1.0, 1.0);
}

// Multiple-scattering LUT coordinates: x the sun's zenith cosine, y the altitude.
vec2 multiScatterUV(float r, float muSun) {
    return vec2(muSun * 0.5 + 0.5, clamp((r - atmoBottom()) / (atmoTop() - atmoBottom()), 0.0, 1.0));
}

// Sky-view LUT coordinates of a world direction: u the azimuth as the equirectangular
// environment (0.5 looking down -Z, growing toward +X), v the latitude (0 up, 0.5 the horizon,
// 1 down), square-root spaced so the horizon gets the most texels.
vec2 skyViewUV(vec3 d) {
    float u = atan(d.x, -d.z) * (0.5 / ATMO_PI) + 0.5;
    float lat = asin(clamp(d.y, -1.0, 1.0));
    float s = sqrt(abs(lat) / (0.5 * ATMO_PI));
    return vec2(u, 0.5 - 0.5 * sign(lat) * s);
}

vec3 skyViewDirection(vec2 uv) {
    float phi = (uv.x - 0.5) * 2.0 * ATMO_PI;
    float v = 0.5 - uv.y;  // + up
    float lat = sign(v) * (2.0 * v) * (2.0 * v) * 0.5 * ATMO_PI;
    float c = cos(lat);
    return vec3(c * sin(phi), sin(lat), -c * cos(phi));
}

// Kilometers of aerial perspective slice k's far end (32 slices, quadratic spacing).
float aerialSliceDistance(float k) {
    float f = (k + 1.0) / 32.0;
    return atmo.mieExtra.w * f * f;
}

// Hash for the stars and noise.
float atmoHash(vec3 p) {
    p = fract(p * 0.3183099 + vec3(0.1, 0.17, 0.13));
    p *= 17.0;
    return fract(p.x * p.y * p.z * (p.x + p.y + p.z));
}

// Interleaved gradient noise (Jimenez 2014), turned per frame.
float atmoIGN(vec2 p, float frame) {
    p += 5.588238 * mod(frame, 64.0);
    return fract(52.9829189 * fract(dot(p, vec2(0.06711056, 0.00583715))));
}
