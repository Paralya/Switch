#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:globals.glsl>
#include <switch:clock.glsl>

#define PRESTIGE_COST 5000.0
#define BONUS_PERCENT 20.0
#define LIGHT_TICKS 20.0
#define LOAD_TICKS 40.0
#define CALL_TICK 1.0
#define SEAT_TICK 22.0
#define REVEAL_TICK 34.0
#define BEAT_STEP 19.0
#define ORBIT_TICK 120.0
#define CONVERGE_TICK 170.0
#define IMPLODE_TICK 200.0
#define IMPACT_TICK 214.0
#define TITLE_TICK 232.0
#define LANDING_TICK 238.0
#define CODA_TICK 288.0
#define CODA_TICKS 62.0
#define CODA_RANK 6.0
#define BONUS_TICK 306.0
#define PAUSE_TICKS 20.0
#define FADE_TICK 370.0
#define RETURN_TICK 386.0
#define END_TICK 402.0
#define BEAM_TICK 242.0
#define BEAM_STEP 2.0
#define MAX_HEROES 4.0
#define HERO_GAP 1.4
#define LIFT_RAMP 40.0
#define LIFT_PUSH 1250.0
#define LIFT_HEIGHT 20.0
#define LOOK_SPAWN 3.0
#define LOOK_TOP 4.4
#define SUBTITLE_DROP 48.0
#define ENTITY_LAG 2.0
#define CUT_TICKS 5.0
#define GIFT_LANDING 61.0
#define GIFT_TICK 52.0
const vec3 SPAWN = vec3(0.5, 69.0, 0.5);
const vec3 GIFT_HELD = vec3(0.0, 1.22, -0.72);
const vec2 BEATS[] = vec2[](vec2(44, 12), vec2(63, 40), vec2(82, 110), vec2(101, 320));
const vec3 ACCENTS[] = vec3[](vec3(1.0, 0.6039215686274509, 0.2901960784313726), vec3(0.7686274509803922, 0.8392156862745098, 0.9333333333333333), vec3(1.0, 0.788235294117647, 0.1568627450980392), vec3(0.20784313725490197, 0.8784313725490196, 0.5411764705882353), vec3(0.30980392156862746, 0.9019607843137255, 0.9490196078431372), vec3(0.2901960784313726, 0.4823529411764706, 1.0), vec3(0.7058823529411765, 0.3607843137254902, 1.0), vec3(1.0, 0.24705882352941178, 0.3686274509803922), vec3(0.5529411764705883, 0.3568627450980392, 0.8392156862745098), vec3(1.0, 0.9137254901960784, 0.6901960784313725));
#define DRAINED 0.0

const float LOOK_START = 23.0;
const float LOOK_STEP = 4.0;
const vec3 LOOKS[] = vec3[](vec3(0.5, 78.6, 0.5), vec3(0.5, 78.53, 0.5), vec3(0.5, 78.45, 0.5), vec3(0.5, 78.39, 0.5), vec3(0.5, 78.32, 0.5), vec3(0.5, 78.26, 0.5), vec3(0.5, 78.2, 0.5), vec3(0.5, 78.14, 0.5), vec3(0.5, 78.08, 0.5), vec3(0.5, 78.03, 0.5), vec3(0.5, 77.98, 0.5), vec3(0.5, 77.92, 0.5), vec3(0.5, 77.87, 0.5), vec3(0.5, 77.82, 0.5), vec3(0.5, 77.76, 0.5), vec3(0.5, 77.71, 0.5), vec3(0.5, 77.66, 0.5), vec3(0.5, 77.6, 0.5), vec3(0.5, 77.55, 0.5), vec3(0.5, 77.49, 0.5), vec3(0.5, 77.43, 0.5), vec3(0.5, 77.37, 0.5), vec3(0.5, 77.31, 0.5), vec3(0.5, 77.24, 0.5), vec3(0.5, 77.17, 0.5), vec3(6.13, 77.06, 2.57), vec3(5.84, 77.52, 3.23), vec3(5.48, 77.92, 3.85), vec3(5.04, 78.31, 4.42), vec3(4.54, 78.78, 4.94), vec3(3.98, 79.37, 5.39), vec3(3.37, 80.09, 5.77), vec3(2.72, 80.86, 6.08), vec3(2.03, 81.6, 6.3), vec3(1.33, 82.29, 6.44), vec3(0.61, 82.98, 6.5), vec3(-0.11, 83.76, 6.47), vec3(-0.82, 84.67, 6.35), vec3(-1.51, 85.69, 6.15), vec3(-2.18, 86.75, 5.87), vec3(-2.8, 87.77, 5.51), vec3(-3.38, 88.75, 5.08), vec3(-3.9, 89.74, 4.58), vec3(-4.35, 90.83, 4.03), vec3(-4.74, 92.05, 3.42), vec3(-5.05, 93.38, 2.77), vec3(-5.29, 94.73, 2.09), vec3(-5.43, 96.03, 1.38), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5));

// What the camera looks at, which no uniform tells: LOOKS holds it every LOOK_STEP ticks from LOOK_START.
vec3 look_at(float tick) {
    float at = clamp((tick - LOOK_START) / LOOK_STEP, 0.0, float(LOOKS.length() - 1));
    return mix(LOOKS[int(at)], LOOKS[min(int(at) + 1, LOOKS.length() - 1)], fract(at));
}

uniform sampler2D MemorySampler;

// Ticks since the effect was put on.
float elapsed() {
    return 24000.0 * clock_unpack_time(texelFetch(MemorySampler, ivec2(1, 0), 0).rgb);
}

#define TEXT_WIDTH 256.0
#define LINE_HEIGHT 12.0

uniform sampler2D TextSampler;

float ease_out(float x) {
    x = 1.0 - clamp(x, 0.0, 1.0);
    return 1.0 - x * x * x;
}

// Screen pixels per font pixel for a text `size` layout units tall, whole so the font pixels stay square.
float text_scale(float size, float unit) {
    return max(1.0, floor(size * unit * 0.9 + 0.5));
}

// Coverage of one text line, centred on `center` (screen pixels, y down), `scale` screen pixels per font pixel.
float text(int line, vec2 pixel, vec2 center, float scale) {
    vec2 local = floor((pixel - center) / scale + vec2(TEXT_WIDTH, LINE_HEIGHT) * 0.5);
    if (local.x < 0.0 || local.x >= TEXT_WIDTH || local.y < 0.0 || local.y >= LINE_HEIGHT) return 0.0;
    return texelFetch(TextSampler, ivec2(local) + ivec2(0, line * int(LINE_HEIGHT)), 0).r;
}

// White text over its own drop shadow.
vec3 draw_text(vec3 color, int line, vec2 pixel, vec2 center, float scale, float alpha) {
    color = mix(color, vec3(0.0), 0.75 * alpha * text(line, pixel - vec2(scale), center, scale));
    return mix(color, vec3(1.0), alpha * text(line, pixel, center, scale));
}
// Hash without Sine, David Hoskins, MIT, https://www.shadertoy.com/view/4djSRW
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

uniform sampler2D InSampler;
uniform sampler2D DepthSampler;
uniform sampler2D BloomSampler;

layout(std140) uniform StageConfig {
    vec3 Accent;
    float Start;
    float End;
    float Rank;
    float Heroes;
};

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

#define BAR 0.105
// Tangent of half a field of view of 80 degrees: nothing gives the real one, and another one only spreads the light beams more or less
#define HALF_VIEW 0.84

// 1 when the event happens, then dying out over about `length` ticks.
float hit(float since, float length) {
    return since < 0.0 ? 0.0 : exp(-3.0 * since / length);
}

// 1 on the crest of a wave that is `width` blocks wide.
float crest(float distance, float width) {
    return exp(-distance * distance / (width * width));
}

// The camera: where it is in the world, then the three unit vectors of its picture.
vec3 eye;
vec3 ahead;
vec3 right;
vec3 above;

// Where a place of the world is in the picture, in screen heights from its middle, then how many blocks ahead of the camera.
vec3 seen_at(vec3 place) {
    vec3 way = place - eye;
    float far = max(dot(way, ahead), 0.01);
    return vec3(vec2(dot(way, right), dot(way, above)) / (2.0 * HALF_VIEW * far), far);
}

// From the middle of the row of heroes to one of them, the first being 0.
vec3 in_row(float hero) {
    return vec3((hero - 0.5 * (Heroes - 1.0)) * HERO_GAP, 0.0, 0.0);
}

// From a place of the world to the row of heroes, given where the middle of the row is.
float from_row(vec3 place, vec3 middle) {
    float end = 0.5 * (Heroes - 1.0) * HERO_GAP;
    vec3 off = place - middle;
    return length(off - vec3(clamp(off.x, -end, end), 0.0, 0.0));
}

// Where the middle of the row is as the heroes climb, seen ENTITY_LAG ticks late, when they take off from `start` blocks above the spawn.
vec3 hero_at(float start, float tick) {
    float ramps = clamp((tick - ENTITY_LAG - ORBIT_TICK) / LIFT_RAMP, 0.0, 2.0);
    float lifted = LIFT_HEIGHT / 2.0 * (ramps < 1.0 ? ramps * ramps : 2.0 - (2.0 - ramps) * (2.0 - ramps));
    return SPAWN + vec3(0.0, start + lifted + 1.0, 0.0);
}

// The two beams of a level, on each side of the black hole, hidden by what stands in front of them.
float beams(int index, vec3 ray, float depth, float since) {
    float angle = radians(15.0 + 3.6 * float(index));
    float light = 0.0;
    for (float side = -1.0; side < 2.0; side += 2.0) {
        vec2 toward = SPAWN.xz + 62.0 * vec2(side * sin(angle), cos(angle)) - eye.xz;
        float along = dot(toward, ray.xz) / dot(ray.xz, ray.xz);
        float aside = length(toward - ray.xz * along);
        float height = eye.y + ray.y * along - SPAWN.y;
        float shown = step(0.0, along) * step(along, depth) * step(height, 40.0 * since - 60.0) * exp(-abs(height) / 90.0);
        light += shown * (0.75 * smoothstep(0.6, 0.45, aside) + 0.35 * crest(aside, 2.5));
    }
    return light * (1.0 + 1.5 * hit(since, 14.0));
}

// How many blocks the wave of a heartbeat has gone, at a pace in blocks a tick after a first push, and how much is left of it.
// The eye follows a wave whose pace is about a thirtieth of how far the camera is from it, and only sees a flash past three times that.
vec2 wave_of(int beat, float pace, float tick) {
    float since = clamp(tick - BEATS[beat].x, 0.0, 36.0);
    return vec2(pace * (since + 5.0 - 5.0 * exp(-since / 4.0)), (1.0 - since / 36.0) * smoothstep(0.0, 2.0, since));
}

// How lit a place `spread` blocks from the spawn is, as each heartbeat lets the light come up farther, and how much of the crest of a wave passes there.
// A camera that stays close gives a `shrink` under 1, for the light not to reach what is far. `paces` are those of the first wave and of the last one.
vec2 beats_light(float spread, float tick, float shrink, vec2 paces) {
    float lit = 0.0;
    float ring = 0.0;
    for (int i = 0; i < BEATS.length(); i++) {
        float pace = mix(paces.x, paces.y, float(i) / 3.0);
        vec2 gone = wave_of(i, pace, tick);
        float reach = BEATS[i].y * shrink;
        float risen = (1.0 - smoothstep(0.5 * reach, reach, spread)) * (1.0 - exp(-max(tick - BEATS[i].x, 0.0) / 6.0));
        lit = max(lit, max(risen, 1.0 - smoothstep(0.7 * gone.x, gone.x + 0.01, spread)));
        ring += gone.y * crest(spread - gone.x, 0.25 + 1.8 * pace);
    }

    // A wave starts inside the heroes, whom its whole light would burn white
    return vec2(lit, tick < ORBIT_TICK ? ring * smoothstep(0.4, 1.6, spread) : 0.0);
}

// Motes in the air, on three cylinders around the camera, hidden by what stands in front of them.
// `climb` is how many blocks they have risen, `share` how many places hold one, and a `size` longer one way than the other makes streaks of them.
float motes(vec3 way, float far, float climb, float share, vec2 size) {
    float light = 0.0;
    float wide = max(length(way.xz), 0.05);
    for (float i = 0.0; i < 3.0; i++) {
        float radius = 3.2 * pow(1.9, i);
        if (radius > far * wide) break;

        float columns = 7.0 + 5.0 * i;
        vec2 at = vec2(atan(way.x, way.z) * columns, eye.y + way.y / wide * radius - climb * (1.0 + 0.3 * i));
        at.x += 0.22 * sin(at.y * 1.7 + 2.0 * i);
        vec2 cell = floor(at);
        if (hash12(cell + 3.0 * i) > share) continue;

        vec2 off = (fract(at) - 0.2 - 0.6 * vec2(hash12(cell + 7.0 + i), hash12(cell + 31.0 + i))) * vec2(radius / columns, 1.0) / size;
        light += smoothstep(0.060, 0.012, length(off)) * (0.4 + 0.6 * hash12(cell + 53.0));
    }
    return light;
}

const float SURFACE = 95.9;
const float DRY_TICK = 314.0;
const vec3 SUN = vec3(0.55, 0.95, 1.0);

// Where the middle of the heroes is in the water: hanging, then on their way up.
vec3 swimmer(float tick) {
    float since = tick - ENTITY_LAG - ORBIT_TICK;
    if (since < 0.0) return SPAWN + vec3(0.0, 8.5 - 0.018 * (tick - REVEAL_TICK) + 0.9, 0.0);
    float angle = radians(15.0 + 1.72 * since);
    float height = 7.0 + 0.09 * since + 0.001333 * since * since;
    return SPAWN + vec3(6.0 * cos(angle), height + 0.9, 6.0 * sin(angle));
}

const vec2 PACES = vec2(0.17, 0.13);

// Each heartbeat goes through the water like the call of a whale, and leaves a little more of the sunken lobby to be seen.
vec2 lobby_light(vec3 place, float tick) {
    vec2 light = beats_light(from_row(place, tick < ORBIT_TICK ? swimmer(tick) : SPAWN), tick, 0.42, PACES);
    return vec2(light.x, 0.5 * light.y);
}

// The sphere of a heartbeat, where the ray of a pixel goes past it: how far that is from its edge, in blocks, and how much is left of the wave.
vec2 call(int beat, vec3 way, float tick) {
    vec3 off = swimmer(tick) - eye;
    float along = dot(off, way);
    vec2 gone = wave_of(beat, mix(PACES.x, PACES.y, float(beat) / 3.0), tick);
    return vec2(sqrt(max(dot(off, off) - along * along, 0.0)) - gone.x, gone.y * smoothstep(0.5, 1.6, gone.x));
}

// A drop that the splash has left on the screen, if one covers this point: how it bends the picture, and how much it shines there.
vec3 drops(vec2 p, float tick) {
    float since = tick - IMPACT_TICK;
    vec3 found = vec3(0.0);
    for (float i = 0.0; i < 2.0; i++) {
        float cells = 4.5 + 5.5 * i;
        vec2 at = p * cells + 40.0 + 20.0 * i;
        float slid = hash12(vec2(floor(at.x), 3.0 + i));
        at.y += since * (0.004 + 0.075 * slid * slid * slid);
        vec2 cell = floor(at);
        float seed = hash12(cell + 60.0 * i);
        if (seed > 0.42) continue;

        vec2 off = fract(at) - 0.5 - 0.28 * (vec2(hash12(cell + 5.0), hash12(cell + 9.0)) - 0.5);
        float size = (0.13 + 0.50 * seed) * smoothstep(0.0, 5.0, since - 6.0 * slid) * smoothstep(DRY_TICK, DRY_TICK - 70.0 * (0.3 + slid), tick);
        off.y *= 0.84;
        float inside = smoothstep(size, 0.72 * size, length(off));
        found.xy -= off / cells * inside * 1.8;
        found.z += inside * smoothstep(0.34 * size, 0.08 * size, length(off - vec2(-0.32, 0.38) * size));
    }
    return found;
}

// The water sways the picture, and the sphere of each heartbeat bends it. The camera then banks into the turn it takes as the swimmer goes past it.
vec2 lens(vec2 p, float tick) {
    if (tick >= IMPACT_TICK) return tick < DRY_TICK ? p + drops(p, tick).xy : p;
    vec2 swayed = p + 0.0032 * vec2(sin(p.y * 13.0 + tick * 0.20), cos(p.x * 11.0 + tick * 0.16));
    if (tick >= ORBIT_TICK) {
        float bank = 0.13 * sin(3.1415927 * clamp((tick - ORBIT_TICK) / 40.0, 0.0, 2.0)) + 0.012 * sin(tick * 0.19);
        return 0.94 * mat2(cos(bank), -sin(bank), sin(bank), cos(bank)) * swayed;
    }

    vec3 way = normalize(ahead + 2.0 * HALF_VIEW * (right * p.x + above * p.y));
    vec2 off = p - seen_at(swimmer(tick)).xy;
    float bent = 0.0;
    for (int i = 0; i < BEATS.length(); i++) {
        vec2 edge = call(i, way, tick) / vec2(0.32, 1.0);
        bent += edge.y * edge.x * exp(-edge.x * edge.x);
    }
    return swayed - off / max(length(off), 0.05) * 0.060 * bent;
}

float thread(vec2 at) {
    return 1.0 - abs(2.0 * tiledNoise(at, vec2(256.0)) - 1.0);
}

// The threads of light that waves draw on what lies under them: where the ridges of two moving sheets meet.
float caustic(vec2 at, float tick) {
    vec2 bent = at + 0.35 * vec2(sin(at.y * 1.7 + tick * 0.05), cos(at.x * 1.9 - tick * 0.04));
    float light = min(thread(bent + tick * vec2(0.021, 0.013) + 90.0), thread(bent * 1.31 - tick * vec2(0.017, 0.022) + 120.0));
    return pow(light, 5.0);
}

// Shafts of light falling from the surface, which open as they go down.
float shafts(vec2 p, vec3 above_them, float tick) {
    vec2 sun = seen_at(above_them).xy;
    vec2 down = p - sun;
    float fan = down.x / max(-down.y, 0.25) * (2.0 + length(sun));
    float light = tiledNoise(vec2(fan * 2.6 + tick * 0.012 + 60.0, 3.0), vec2(256.0)) * tiledNoise(vec2(fan * 6.1 - tick * 0.017 + 60.0, 9.0), vec2(256.0));
    return smoothstep(0.16, 0.75, light) * smoothstep(-0.62, 0.55, p.y);
}

vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    vec3 place = eye + ray * depth;
    vec3 heart = swimmer(tick);
    vec2 lit_from = tick < ORBIT_TICK ? SPAWN.xz : mix(SPAWN.xz, swimmer(IMPLODE_TICK).xz, 0.75);
    float shown = smoothstep(BEATS[0].x, BEATS[3].x, tick);
    float near = clamp((heart.y - SPAWN.y - 6.0) / 18.0, 0.0, 1.0);

    // The water eats the red first, and the light of the surface with the distance. Nothing in it is ever quite black
    color = max(color * vec3(0.80, 1.12, 1.06), vec3(0.010, 0.022, 0.085) * shown);
    float away = depth * length(ray);
    float lit = shown * exp(-away * 0.035) * smoothstep(1.0, 12.0, away);
    if (away < 70.0) color += SUN * (color + 0.05) * (1.6 + 1.6 * near) * caustic(place.xz * 0.55, tick) * lit;
    color += SUN * shafts(p, vec3(lit_from.x, SURFACE + 14.0, lit_from.y), tick) * (0.10 + 0.24 * near) * shown;

    // The surface from below, a round window of light that breaks up in the waves
    float up = (SURFACE - eye.y) / max(ray.y, 1.0e-4);
    if (ray.y > 0.0 && up < depth) {
        vec2 window = eye.xz + ray.xz * up;
        vec2 off = window - lit_from;
        float open = exp(-dot(off, off) / 26.0);
        color = mix(color, SUN * (0.25 + 0.9 * open + 1.1 * caustic(window * 0.8, tick)),
            smoothstep(9.6, 5.0, length(window - SPAWN.xz)) * (0.3 + 0.7 * near) * shown);
    }

    // The sphere of a heartbeat shines on its edge, where the ray goes through the most of it
    if (tick < ORBIT_TICK) {
        for (int i = 0; i < BEATS.length(); i++) {
            vec2 edge = call(i, normalize(ray), tick);
            color += SUN * edge.y * (0.55 * crest(edge.x, 0.05) + 0.16 * exp(min(edge.x, 0.0) * 2.2) * smoothstep(0.06, -0.06, edge.x));
        }
    }

    vec2 gap = p - seen_at(heart).xy;
    return color + SUN * (0.0018 + 0.006 * near) / (dot(gap, gap) + 0.09) * shown;
}

// The crown of water that the impact throws up around the heroes, a ring that the ray of the pixel goes through twice, the far side first.
vec3 crown(vec3 color, vec3 ray, float depth, float top, float since) {
    float tall = 8.0 * smoothstep(-2.0, 9.0, since) * smoothstep(34.0, 12.0, since);
    vec2 from = eye.xz - SPAWN.xz;
    float reach = 1.6 + 0.5 * (Heroes - 1.0) * HERO_GAP + 0.40 * since;
    float a = dot(ray.xz, ray.xz);
    float b = dot(from, ray.xz);
    float inside = b * b - a * (dot(from, from) - reach * reach);
    if (inside < 0.0 || tall < 0.1) return color;

    for (float side = 1.0; side > -2.0; side -= 2.0) {
        float along = (side * sqrt(inside) - b) / a;
        if (along < 0.0 || along > depth) continue;
        vec3 spot = eye + ray * along - vec3(SPAWN.x, top - 1.5 - 0.006 * since * since, SPAWN.z);
        float around = (atan(spot.z, spot.x) / 6.2831853 + 0.5) * 40.0;
        float tongues = tiledNoise(vec2(around, 7.0 + 0.02 * since), vec2(40.0, 256.0));
        float under = tall * (0.38 + 0.55 * tongues + 0.12 * tiledNoise(vec2(around * 3.0, 3.0 + 0.12 * since), vec2(120.0, 256.0))) - spot.y;
        if (under < 0.0) continue;

        // A sheet thin enough to be seen through, white where it breaks up
        float streak = tiledNoise(vec2(around * 5.0, 0.7 * spot.y - 0.34 * since), vec2(200.0, 256.0));
        float foam = min(1.0, 0.95 * exp(-under * 5.0) + 0.75 * smoothstep(0.62, 0.95, streak) * smoothstep(2.6, 0.2, under));
        float shown = mix(0.20, 0.90, foam) * smoothstep(-2.5, 0.5, spot.y) * smoothstep(0.0, 1.5, tall);
        color = mix(color, mix(vec3(0.10, 0.48, 0.85), vec3(0.88, 0.98, 1.0), foam), shown);
    }
    return color;
}

// The water bursts: it stands as a crown, sprays the screen, falls back as drops, and leaves its light dancing on the roofs.
vec3 after(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    float since = tick - IMPACT_TICK;
    float far = depth * length(ray);
    float top = SPAWN.y + LIFT_HEIGHT;

    float wet = smoothstep(130.0, 70.0, far) * smoothstep(2.0, 14.0, since) * smoothstep(DRY_TICK + 24.0, IMPACT_TICK + 20.0, tick);
    vec3 light = vec3(0.50, 0.80, 1.0) * (0.06 + 0.8 * color.b) * 2.6 * caustic((eye + ray * depth).xz * 0.28, 1.4 * tick);
    color = crown(mix(color, color * vec3(0.78, 0.94, 1.12) + light, wet), ray, depth, top, since);

    vec2 off = p - seen_at(vec3(SPAWN.x, top + 1.2, SPAWN.z)).xy;
    float spoke = tiledNoise(vec2((atan(off.y, off.x) / 6.2831853 + 0.5) * 90.0, 3.0), vec2(90.0, 256.0));
    color += SUN * 1.6 * smoothstep(0.50, 0.95, spoke) * crest(length(off) - 0.075 * since * (0.6 + 0.8 * spoke), 0.05 + 0.006 * since) * exp(-since / 8.0);

    float falling = motes(normalize(ray), far, -0.36 * since - 0.004 * since * since, 0.42, vec2(0.8, 3.0));
    color += SUN * 1.5 * falling * smoothstep(2.0, 10.0, since) * smoothstep(DRY_TICK, IMPACT_TICK + 45.0, tick);
    if (tick < DRY_TICK) color += 0.75 * drops((texCoord - 0.5) * vec2(ScreenSize.x / ScreenSize.y, 1.0), tick).z;
    return color;
}

void main() {
    float tick = min(elapsed() + Start, End);
    float since = tick - IMPACT_TICK;
    float reborn = step(0.0, since);
    vec2 aspect = vec2(ScreenSize.x / ScreenSize.y, 1.0);
    vec2 p = (texCoord - 0.5) * aspect;
    float r = length(p);
    float beat = 0.0;
    for (int i = 0; i < BEATS.length(); i++) beat += hit(tick - BEATS[i].x, 12.0);

    // The camera is known from the place it keeps in the middle of the screen
    eye = vec3(CameraBlockPos) - CameraOffset;
    ahead = normalize(look_at(tick - ENTITY_LAG) - eye);
    right = normalize(cross(ahead, vec3(0.0, 1.0, 0.0)));
    above = cross(right, ahead);

    // Lens: everything falls to the middle before the impact, whose shock wave then crosses the screen
    float fall = (1.0 - reborn) * smoothstep(IMPLODE_TICK - 2.0, IMPACT_TICK - 4.0, tick);
    float angle = 2.6 * fall * fall * exp(-2.5 * r);
    vec2 from = mat2(cos(angle), sin(angle), -sin(angle), cos(angle)) * p * (1.0 + 7.0 * fall * fall * fall);
    float wave = reborn * crest(r - since * 0.06, 0.08) * exp(-since / 9.0);
    from -= p / max(r, 0.001) * wave * 0.1 + p * beat * 0.02;
    float shake = 0.016 * hit(since, 22.0) + 0.009 * hit(tick - LANDING_TICK, 12.0);
    from = lens(from + shake * vec2(sin(tick * 5.1), cos(tick * 6.7)), tick);
    vec2 inside = step(abs(from), aspect * 0.5 + 0.02);
    vec2 uv = from / aspect + 0.5;

    // Where the pixel is in the world, from its depth
    vec3 ray = ahead + 2.0 * HALF_VIEW * (right * from.x + above * from.y);
    float depth = min(0.05 / max(texture(DepthSampler, uv).r, 1.0e-6), 1500.0);
    vec3 place = eye + ray * depth;

    vec2 light = lobby_light(place, tick);
    float lit = max(light.x, reborn);
    float ring = light.y;

    // The climb drains the colours of the lobby toward the hero, and the impact gives them back
    float kept = 400.0 * pow(0.006, clamp((tick - ORBIT_TICK - 6.0) / (IMPLODE_TICK - ORBIT_TICK - 6.0), 0.0, 1.0));
    float front = since * (4.0 + 0.17 * since);
    float fromTop = length(place - SPAWN - vec3(0.0, LIFT_HEIGHT, 0.0));
    float colored = mix(1.0 - DRAINED * smoothstep(0.6 * kept, kept, length(ray) * depth), 1.0 - smoothstep(0.85 * front, front + 0.01, fromTop), reborn);

    vec3 scene = 1.0 - (1.0 - texture(InSampler, uv).rgb) * (1.0 - (0.45 + 0.5 * beat) * texture(BloomSampler, uv).rgb);
    vec3 color = mix(vec3(0.5 * dot(scene, vec3(0.2126, 0.7152, 0.0722))), scene, colored) * mix(0.03, 1.0, lit);
    color += (2.0 * scene + 0.15) * ring;
    color += (scene + 0.35) * Accent * reborn * crest(fromTop - front, 2.0 + 0.08 * front) * exp(-since / 25.0);
    for (int i = 0; i < int(Rank); i++) {
        float shining = tick - BEAM_TICK - BEAM_STEP * float(i);
        if (shining > 0.0) color += ACCENTS[i] * beams(i, ray, depth, shining);
    }
    if (since < 0.0) color = paint(color, from, ray, depth, tick);
    else color = after(color, from, ray, depth, tick);
    color *= inside.x * inside.y * (1.0 - 0.45 * smoothstep(0.35, 1.05, r)) * (1.0 - fall * smoothstep(0.3, 0.5, length(from)));

    // Black screens: the opening, the cut until every actor has slid into place, and the silence before the impact, a point of light aside
    float cut = smoothstep(ORBIT_TICK - 5.0, ORBIT_TICK - 0.5, tick) * (1.0 - smoothstep(ORBIT_TICK + CUT_TICKS, ORBIT_TICK + CUT_TICKS + 4.0, tick));
    color *= smoothstep(REVEAL_TICK, REVEAL_TICK + 6.0, tick) * (1.0 - cut);
    color *= 1.0 - (1.0 - reborn) * smoothstep(IMPACT_TICK - 9.0, IMPACT_TICK - 5.0, tick);
    color += (1.0 - reborn) * smoothstep(IMPLODE_TICK + 2.0, IMPACT_TICK - 6.0, tick) * 0.0009 / (r * r + 0.0003);

    // The impact fills the screen once, then lets go
    color = mix(color, mix(vec3(1.0), Accent, clamp(since / 12.0, 0.0, 0.5)), reborn * exp(-since / 4.0));

    // Title: the band and the slam of the intro card, at the top since the action bar climbs with the GUI scale
    vec2 pixel = vec2(texCoord.x, 1.0 - texCoord.y) * ScreenSize;
    vec2 center = floor(ScreenSize * vec2(0.5, 0.21));
    float unit = max(1.0, floor(min(ScreenSize.x / 640.0, ScreenSize.y / 360.0)));
    float titled = step(TITLE_TICK, tick);
    float opened = ease_out((tick - TITLE_TICK) / 6.0) * titled;
    float fromTitle = abs(pixel.y - center.y);
    float halfBand = unit * 26.0 * opened;
    color = mix(color, vec3(0.02), 0.55 * step(fromTitle, halfBand) * opened);
    color = mix(color, Accent, step(abs(fromTitle - halfBand), unit) * opened);

    float slam = 1.0 - ease_out((tick - TITLE_TICK) / (LANDING_TICK - TITLE_TICK));
    float titleScale = text_scale(5.0, unit) * (1.0 + 1.5 * slam);
    vec2 split = vec2(slam * unit * 12.0, 0.0);
    color = mix(color, Accent * 0.25, titled * text(0, pixel - vec2(titleScale), center, titleScale));
    color = mix(color, vec3(1.0), titled * vec3(
        text(0, pixel + split, center, titleScale), text(0, pixel, center, titleScale), text(0, pixel - split, center, titleScale)
    ));

    // Cinema bars, which close on the last picture, CODA_TICKS sooner for a level without a coda
    float skipped = CODA_TICKS * step(Rank, CODA_RANK - 0.5);
    float closed = smoothstep(FADE_TICK - skipped, RETURN_TICK - skipped - 4.0, tick);
    float bar = mix(BAR * smoothstep(REVEAL_TICK - 6.0, REVEAL_TICK + 14.0, tick), 0.5, closed * closed);
    float bars = step(bar, texCoord.y) * step(bar, 1.0 - texCoord.y);
    fragColor = vec4(color * bars * (1.0 - closed), 1.0);
}
