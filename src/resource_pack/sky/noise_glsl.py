""" Noise and star functions of `core/sky`. """
# Constants
NOISE_GLSL: str = """// Hash without Sine, David Hoskins, MIT, https://www.shadertoy.com/view/4djSRW
float hash12(vec2 p) {
    vec3 p3 = fract(vec3(p.xyx) * 0.1031);
    p3 += dot(p3, p3.yzx + 33.33);
    return fract((p3.x + p3.y) * p3.z);
}

float hash13(vec3 p) {
    p = fract(p * 0.1031);
    p += dot(p, p.zyx + 31.32);
    return fract((p.x + p.y) * p.z);
}

float tiledNoise(vec2 p, vec2 period) {
    vec2 i = floor(p);
    vec2 f = fract(p);
    f = f * f * (3.0 - 2.0 * f);
    // mod() returns the period itself when x / y rounds just below an integer: the half cell keeps the quotient off integers.
    vec2 i0 = i - period * floor((i + 0.5) / period);
    vec2 i1 = i0 + 1.0 - period * step(period - 1.5, i0);
    float a = hash12(i0);
    float b = hash12(vec2(i1.x, i0.y));
    float c = hash12(vec2(i0.x, i1.y));
    float d = hash12(i1);
    return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}

// Each octave doubles the frequency and the period and drifts along x by (octave + 1) periods per wrap.
float tiledFbm(vec2 p, vec2 period, float wraps, int octaves) {
    float value = 0.0;
    float amplitude = 0.5;
    float total = 0.0;
    for (int i = 0; i < octaves; i++) {
        value += amplitude * tiledNoise(p + vec2(wraps * period.x * float(i + 1), float(i) * 7.0), period);
        total += amplitude;
        p *= 2.0;
        period *= 2.0;
        amplitude *= 0.5;
    }
    return value / total;
}

float stars(vec3 direction, float seconds) {
    vec3 p = direction * 180.0;
    vec3 cell = floor(p);
    float seed = hash13(cell);
    if (seed < 0.985) {
        return 0.0;
    }

    vec3 center = cell + 0.5 + (vec3(hash13(cell + 1.7), hash13(cell + 3.1), hash13(cell + 5.3)) - 0.5) * 0.6;
    // Below 0.3 Hz and on a few pixels: far from the 3 flashes per second of WCAG 2.3.1. Whole cycles per wrap, so no jump when GameTime wraps.
    float speed = 6.2831853 / 1200.0 * floor(114.6 + 229.2 * hash13(cell + 9.0) + 0.5);
    float twinkle = 0.75 + 0.25 * sin(seconds * speed + seed * 40.0);
    return (1.0 - smoothstep(0.0, 0.35, length(p - center))) * twinkle * (0.4 + 0.6 * (seed - 0.985) / 0.015);
}

vec3 pick(int variant, vec3 a, vec3 b, vec3 c) {
    return variant == 0 ? a : (variant == 1 ? b : c);
}
"""

