""" Night of `core/sky`, with its aurora. """
# Constants
NIGHT_GLSL: str = """// Volumetric aurora after "Auroras" by nimitz, https://www.shadertoy.com/view/XtGGRt
const int AURORA_OCTAVES = 4;
const mat2 OCTAVE_ROTATION = mat2(0.95534, 0.29552, -0.29552, 0.95534);
// 0.09948 rad/s: 19 whole turns per GameTime wrap, so the drift has no jump when it wraps.
const float AURORA_TURN_SPEED = TAU * 19.0 / WRAP_SECONDS;
// Under 8 chunks of render distance, the setting small computers pick, the curtains take 12 slices instead of 20.
const float AURORA_LOW_QUALITY_DISTANCE = 128.0;
const int AURORA_MAX_SLICES = 20;

mat2 rotation(float angle) {
    float c = cos(angle);
    float s = sin(angle);
    return mat2(c, s, -s, c);
}

float triangleWave(float x) {
    return clamp(abs(fract(x) - 0.5), 0.01, 0.49);
}

vec2 triangleWave2(vec2 p) {
    return vec2(triangleWave(p.x) + triangleWave(p.y), triangleWave(p.y + triangleWave(p.x)));
}

float triangleNoise(vec2 p, float seconds) {
    float amplitude = 1.8;
    float driftScale = 2.5;
    float result = 0.0;
    p *= rotation(p.x * 0.06);
    vec2 driftPosition = p;
    for (int i = 0; i < AURORA_OCTAVES; i++) {
        vec2 drift = triangleWave2(driftPosition * 1.85) * 0.75 * rotation(seconds * AURORA_TURN_SPEED);
        p -= drift / driftScale;
        driftPosition *= 1.3;
        driftScale *= 0.45;
        amplitude *= 0.42;
        p *= 1.21 + (result - 1.0) * 0.02;
        result += triangleWave(p.x + triangleWave(p.y)) * amplitude;
        p *= -OCTAVE_ROTATION;
    }
    return clamp(1.0 / pow(result * 29.0, 1.3), 0.0, 0.55);
}

// phase sets the colour climbing each curtain: each channel is a sine of the slice height, shifted by its phase.
vec4 volumetricAurora(vec3 direction, float seconds, vec3 phase) {
    int slices = FogRenderDistanceEnd < AURORA_LOW_QUALITY_DISTANCE ? 12 : AURORA_MAX_SLICES;
    float sliceStep = 50.0 / float(slices);
    float jitterSeed = hash12(gl_FragCoord.xy);
    vec4 total = vec4(0.0);
    vec4 smeared = vec4(0.0);
    // A constant bound lets the compiler unroll the loop: a bound of slices costs the full-quality aurora 8 percent.
    for (int i = 0; i < AURORA_MAX_SLICES; i++) {
        if (i == slices) {
            break;
        }
        float slice = float(i) * sliceStep;
        float height = 0.8 + pow(slice, 1.4) * 0.002;
        float distanceToSlice = height / (direction.y * 2.0 + 0.4) - 0.006 * sliceStep * jitterSeed * smoothstep(0.0, 15.0, slice);
        float density = triangleNoise((distanceToSlice * direction).zx, seconds);
        vec3 tint = sin(1.0 - phase + slice * 0.043) * 0.5 + 0.5;
        smeared = mix(smeared, vec4(tint * density, density), 1.0 - pow(0.5, sliceStep));
        total += smeared * exp2(-slice * 0.065 - 2.5) * smoothstep(0.0, 5.0, slice) * sliceStep;
    }
    return smoothstep(0.0, 1.5, total * clamp(direction.y * 15.0 + 0.4, 0.0, 1.0) * 1.8);
}

vec3 nightSky(vec3 direction, int variant, float seconds) {
    vec3 phase = pick(variant, vec3(2.15, -0.5, 1.2), vec3(2.15, 0.2, 0.0), vec3(-0.57, 2.57, 1.0));
    float elevation = max(direction.y, 0.0);
    vec3 color = mix(vec3(0.03, 0.05, 0.11), vec3(0.004, 0.008, 0.03), pow(elevation, 0.5));
    vec4 lights = direction.y > 0.0 ? volumetricAurora(direction, seconds, phase) : vec4(0.0);
    return (color + stars(direction, seconds)) * (1.0 - lights.a) + lights.rgb;
}
"""

