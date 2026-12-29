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
const vec3 LOOKS[] = vec3[](vec3(0.5, 74.4, 0.5), vec3(0.5, 74.4, 0.5), vec3(0.5, 74.4, 0.5), vec3(0.5, 74.42, 0.5), vec3(0.5, 74.44, 0.5), vec3(0.5, 74.47, 0.5), vec3(0.5, 74.51, 0.5), vec3(0.5, 74.56, 0.5), vec3(0.5, 74.61, 0.5), vec3(0.5, 74.66, 0.5), vec3(0.5, 74.72, 0.5), vec3(0.5, 74.79, 0.5), vec3(0.5, 74.85, 0.5), vec3(0.5, 74.92, 0.5), vec3(0.5, 74.98, 0.5), vec3(0.5, 75.04, 0.5), vec3(0.5, 75.11, 0.5), vec3(0.5, 75.16, 0.5), vec3(0.5, 75.22, 0.5), vec3(0.5, 75.27, 0.5), vec3(0.5, 75.31, 0.5), vec3(0.5, 75.35, 0.5), vec3(0.5, 75.37, 0.5), vec3(0.5, 75.39, 0.5), vec3(0.5, 75.4, 0.5), vec3(0.5, 77.6, 0.5), vec3(0.5, 77.6, 0.5), vec3(0.5, 77.6, 0.5), vec3(0.5, 77.6, 0.5), vec3(0.5, 77.6, 0.5), vec3(0.5, 78.31, 0.5), vec3(0.5, 79.56, 0.5), vec3(0.5, 81.01, 0.5), vec3(0.5, 82.66, 0.5), vec3(0.5, 84.51, 0.5), vec3(0.5, 86.44, 0.5), vec3(0.5, 88.19, 0.5), vec3(0.5, 89.74, 0.5), vec3(0.5, 91.09, 0.5), vec3(0.5, 92.24, 0.5), vec3(0.5, 93.19, 0.5), vec3(0.5, 93.94, 0.5), vec3(0.5, 94.49, 0.5), vec3(0.5, 94.84, 0.5), vec3(0.5, 94.99, 0.5), vec3(0.5, 95.0, 0.5), vec3(0.5, 95.0, 0.5), vec3(0.5, 95.0, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5));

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

// A point of the picture seen from the middle of a hero, in blocks, on the upright plane they stand in, then how much shows there of what burns around them.
vec3 beside(vec2 p, vec3 heart, float depth) {
    vec3 seen = seen_at(heart);
    float shown = mix(0.18, 1.0, smoothstep(seen.z + 0.2, seen.z + 0.9, depth)) * step(seen.z - 1.2, depth);
    return vec3((p - seen.xy) * 2.0 * HALF_VIEW * seen.z, shown);
}

// The flame around a hero: how bright it is at a point, in blocks from the middle of their body. It clings to them, brighter on its edge,
// and its tongues run up to a point above their head.
float flame(vec2 at, float tick) {
    if (abs(at.x) > 2.4 || at.y < -2.0 || at.y > 3.6) return 0.0;
    float over = at.y - clamp(at.y, -0.80, 0.45);
    vec2 off = vec2(max(abs(at.x) * (1.0 + 0.55 * max(over, 0.0)) - 0.26, 0.0) / 0.62, over / (over > 0.0 ? 1.9 : 0.42));
    float lick = tiledFbm(vec2(at.x * 3.2 + 0.25 * sin(at.y * 2.0 + tick * 0.11) + 40.0, at.y * 0.85 - tick * 0.19), vec2(256.0), 0.0, 4);
    float reach = 0.22 + 1.25 * smoothstep(0.28, 0.74, lick);
    float heat = 1.0 - length(off) / reach;
    float body = smoothstep(0.0, 0.16, heat);
    return body * (mix(1.15, 0.22, smoothstep(0.10, 0.80, heat)) + 1.3 * lick * lick * lick) + 0.20 * exp(-2.6 * max(length(off) - reach, 0.0));
}

const float ROOF = 5.0;
const float SWALLOWED = 8.0;
const float LEVELS[] = float[](-34.0, -13.0, -3.4, 0.7, 3.7);
const float EXIT_TICK = 135.0;

// How high the lava stands: each heartbeat pushes it up, then it goes over the hero.
float lava_level(float tick) {
    float level = LEVELS[0];
    for (int i = 0; i < BEATS.length(); i++) level = mix(level, LEVELS[i + 1], ease_out((tick - BEATS[i].x) / 16.0));
    return SPAWN.y + mix(level, SWALLOWED, smoothstep(BEATS[3].x + 6.0, ORBIT_TICK - 5.0, tick)) + 0.10 * sin(tick * 0.23);
}

// The lava lights the lobby from below, and flares up on each heartbeat. The heroes light what is close to them, and what flies out of them.
vec2 lobby_light(vec3 place, float tick) {
    float beat = 0.0;
    for (int i = 0; i < BEATS.length(); i++) beat += hit(tick - BEATS[i].x, 14.0);
    float glow = exp(-max(place.y - lava_level(tick), 0.0) / 8.0) * (0.75 + 0.5 * beat);
    float flung = smoothstep(0.0, 6.0, tick - BEATS[1].x) * smoothstep(36.0, 24.0, tick - BEATS[1].x);
    float close = 1.0 - smoothstep(1.5 + 3.5 * flung, 4.5 + 5.0 * flung, from_row(place, hero_at(ROOF, tick)));
    return vec2(max(0.05 + glow, 0.8 * close * smoothstep(REVEAL_TICK, BEATS[0].x, tick)), 0.0);
}

vec2 lens(vec2 p, float tick) {
    return p;
}

// How hot a feather is at a point, 0 beside it. It leaves `root` at an `angle`, `size` blocks long and half as wide as its second number, and `curl` bends it.
float feather(vec2 at, vec2 root, float angle, vec2 size, float curl, float tick, float seed) {
    vec2 way = vec2(cos(angle), sin(angle));
    vec2 off = at - root;
    float along = dot(off, way) / size.x;
    if (along < 0.0 || along > 1.0) return 0.0;

    float side = (way.x * off.y - way.y * off.x) / size.y + curl * along * along;
    if (abs(side) > 1.0) return 0.0;
    float lick = tiledNoise(vec2(along * 5.0 - tick * 0.09 + 7.0 * seed, 1.5 * side + 20.0 + 3.0 * seed), vec2(256.0));
    float vane = smoothstep(0.0, 0.18, along) * sqrt(max(1.0 - pow(max(along - 0.62, 0.0) / 0.38, 2.0), 0.0)) * (1.0 - 0.42 * lick * along);
    float edge = abs(side) / max(vane, 0.001);
    if (edge > 1.0) return 0.0;

    // Its shaft shines, its barbs slant toward the tip, and its rim is dark against the feather under it
    float barbs = 0.92 + 0.08 * sin(along * size.x * 85.0 - 9.0 * abs(side));
    float heat = (1.42 - 0.72 * along) * barbs * (1.0 - 0.70 * smoothstep(0.55, 1.0, edge)) + 0.55 * exp(-110.0 * side * side) * (1.0 - 0.7 * along);
    return max(heat + 0.55 * lick * lick * smoothstep(0.50, 0.95, along), 0.06);
}

// How hot a wing is at a point, in blocks outward from its hinge and up, 0 beside it. Short feathers lie over longer ones, and the inner ones over the outer ones.
float wing(vec2 at, float open, float tick) {
    if (length(at - vec2(1.15, 0.25)) > 3.0) return 0.0;
    vec2 elbow = mix(vec2(0.22, 0.42), vec2(0.50, 0.92), open);
    vec2 wrist = mix(vec2(0.42, 0.30), vec2(1.22, 0.86), open);
    for (float row = 0.0; row < 3.0; row++) {
        float count = 8.0 + 2.5 * row;
        for (float i = 0.0; i < count; i++) {
            float part = (i + 0.5) / count;
            float spread = smoothstep(0.0, 1.0, 1.5 * open - 0.5 * part);
            vec2 root = mix(elbow * part, mix(elbow, wrist, part), part);
            float angle = mix(-1.75 + 0.15 * part, mix(-1.66, 0.98, pow(part, 1.2)), spread) + 0.022 * sin(tick * 0.10 + 5.0 * part + row);
            float longest = mix(0.95, 2.45, smoothstep(0.0, 0.92, part)) * (0.94 + 0.12 * hash12(vec2(i, row))) * mix(0.70, 1.0, spread);
            vec2 size = row < 0.5 ? vec2(0.20 * longest + 0.16, 0.115) : row < 1.5 ? vec2(0.46 * longest, 0.125) : vec2(longest, 0.150);
            float heat = feather(at, root, angle, size, 0.45 * part, tick, i + 20.0 * row);
            if (heat > 0.0) return heat * (1.22 - 0.11 * row);
        }
    }
    return 0.0;
}

// How hot both wings are at a pixel, 0 beside them. Each one is an upright plane on the back of a hero: the first of a group for the west, the last for the east.
float wings(vec3 ray, float depth, vec3 heart, float size, float open, float swept, float tick) {
    float since = max(tick - EXIT_TICK, 0.0);
    float breath = 0.055 * sin(since * 0.14) + 0.16 * exp(-since / 9.0) * cos(since * 0.30);
    for (float side = -1.0; side < 2.0; side += 2.0) {
        vec3 hinge = heart + in_row(side < 0.0 ? 0.0 : Heroes - 1.0) + vec3(0.08 * side, 0.30, 0.24) * size;
        vec2 outward = vec2(side * cos(swept), sin(swept));
        vec2 across = vec2(-outward.y, outward.x);
        float along = dot(hinge.xz - eye.xz, across) / dot(ray.xz, across);
        if (along < 0.0 || along > depth) continue;

        vec3 spot = (eye + ray * along - hinge) / size;
        vec2 at = mat2(cos(breath), -sin(breath), sin(breath), cos(breath)) * vec2(dot(spot.xz, outward), spot.y);
        float heat = wing(at, open, tick);
        if (heat > 0.0) return heat;
    }
    return 0.0;
}

// How hot the tail is at a point, in blocks from the middle of a hero, 0 beside it: five long plumes that wave, each one ending in an eye.
float tail(vec2 at, float open, float tick) {
    if (at.y > 0.0 || at.y < -4.4 || abs(at.x) > 2.0) return 0.0;
    for (float i = 0.0; i < 5.0; i++) {
        float side = ceil(0.5 * i) * (mod(i, 2.0) < 0.5 ? 1.0 : -1.0);
        float down = max(-0.40 - at.y, 0.0);
        vec2 off = vec2(at.x - 0.06 * side + 0.075 * down * sin(1.7 * down - tick * 0.12 + 1.3 * side), at.y + 0.40);
        float angle = -1.5708 + 0.21 * side;
        float longest = (3.5 - 0.42 * abs(side)) * open;

        float ring = length(off - 0.90 * longest * vec2(cos(angle), sin(angle))) / 0.20;
        if (ring < 1.0) return 0.35 + 1.25 * smoothstep(0.42, 0.22, ring) + 0.95 * exp(-60.0 * (ring - 0.74) * (ring - 0.74));
        float heat = feather(off, vec2(0.0), angle, vec2(longest, 0.095), 0.0, tick, 50.0 + i);
        if (heat > 0.0) return heat;
    }
    return 0.0;
}

// The colour of a flame from how hot it is, from red up to white. The one of the level goes from blue up to white.
vec3 fire(float heat, float blue) {
    vec3 rise = pow(vec3(max(heat, 0.0)), vec3(0.9, 1.8, 3.4));
    return mix(vec3(1.9, 0.60, 0.15) * rise, vec3(0.14, 0.62, 2.0) * rise.zyx, blue);
}

// How far from the heroes the fire has turned blue: it starts with them at CONVERGE_TICK, then runs over the lava.
float blue_front(float tick) {
    float since = max(tick - CONVERGE_TICK, 0.0);
    return since * (1.0 + 0.50 * since) - 0.01;
}

float turned(float spread, float tick) {
    float front = blue_front(tick);
    return smoothstep(0.0, 2.0 + 0.12 * front, front - spread);
}

// Dark plates that drift apart, and the heat in their cracks.
float lava_heat(vec2 at, float tick) {
    vec2 flow = at * 0.13 + vec2(0.006, 0.004) * tick + 90.0;
    float warp = tiledFbm(flow, vec2(256.0), 0.0, 4);
    float plates = tiledFbm(flow * 1.9 + 2.6 * warp, vec2(256.0), 0.0, 4);
    return 0.16 + 0.55 * warp * warp + 1.05 * pow(1.0 - abs(2.0 * plates - 1.0), 7.0);
}

vec3 smoke_sky(vec3 way, float tick, float blue) {
    vec2 at = way.xz / max(way.y + 0.24, 0.06) * 1.3 + vec2(0.004, 0.010) * tick + 70.0;
    float cloud = tiledFbm(at, vec2(128.0), 0.0, 5);
    vec3 smoke = mix(vec3(0.020, 0.008, 0.008), vec3(0.120, 0.042, 0.030), smoothstep(0.30, 0.72, cloud));
    return mix(smoke, smoke.zyx, blue) + fire(0.25 + 0.75 * cloud, blue) * exp(-abs(way.y) * 5.0) * 0.8;
}

// The plumage is drawn over the picture, for its feathers to stand out against the fire, and glows around the heroes.
vec3 plumage(vec3 color, vec2 p, vec3 ray, float depth, vec3 heart, float size, float open, float swept, float blue, float tick) {
    for (float hero = 0.0; hero < Heroes; hero++) {
        vec3 at = beside(p, heart + in_row(hero), depth);
        color += fire(0.42 * flame(at.xy / size, tick), blue) * at.z;
        float heat = tail(at.xy / size, open, tick);
        if (heat > 0.0) color = mix(color, fire(heat, blue), 0.92 * smoothstep(0.3, 0.9, at.z));
    }
    float heat = wings(ray, depth, heart, size, open, swept, tick);
    return heat > 0.0 ? mix(color, fire(heat, blue), 0.94) : color;
}

vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    vec3 way = normalize(ray);
    vec3 place = eye + ray * depth;
    vec3 heart = hero_at(ROOF, tick);
    float level = lava_level(tick);

    // Everything takes the colour of the lava, the heroes less than the rest
    float close = 1.0 - smoothstep(0.9, 1.6, from_row(place, heart));
    vec3 tint = mix(vec3(1.35, 0.66, 0.40), vec3(0.45, 0.72, 1.40), turned(length(place - heart), tick));
    color *= mix(tint, mix(vec3(1.0), tint, 0.35) * 1.15, close);
    float sky = smoothstep(95.0, 130.0, length(place - SPAWN));
    if (sky > 0.0) color = mix(color, smoke_sky(way, tick, turned(150.0, tick)), sky);

    float far = depth * length(ray);
    float along = (level - eye.y) / (abs(ray.y) < 1.0e-4 ? 1.0e-4 : ray.y);
    if (along > 0.0 && along < depth) {
        vec3 spot = eye + ray * along;
        float off = along * length(ray);
        float spread = length(spot.xz - SPAWN.xz);
        float heat = lava_heat(spot.xz - SPAWN.xz, tick);

        // A wave leaves the kiosk on each heartbeat, then the place where the hero is about to come out boils
        for (int i = 0; i < BEATS.length(); i++) heat += 0.7 * hit(tick - BEATS[i].x, 20.0) * crest(spread - 1.6 * (tick - BEATS[i].x), 4.0);
        float out_since = tick - EXIT_TICK;
        heat += 1.5 * smoothstep(ORBIT_TICK, EXIT_TICK, tick) * exp(-spread * spread / 5.0) * (out_since < 0.0 ? 1.0 : exp(-out_since / 14.0));
        heat += 1.3 * hit(out_since, 26.0) * crest(spread - 0.45 * out_since, 0.8);
        float front = blue_front(tick);
        heat += 1.6 * step(CONVERGE_TICK, tick) * crest(spread - front, 1.0 + 0.10 * front);

        // Its edge glows where it meets what stands in it
        float blue = turned(spread, tick);
        heat += 0.9 * exp(-(far - off) * 1.1);
        color = mix(fire(0.5, blue), fire(heat, blue), exp(-off * 0.012));
        far = off;
        depth = along;
    }
    color = mix(color, fire(1.15 + 0.5 * tiledNoise(p * 4.0 + vec2(20.0, tick * 0.3), vec2(256.0)), 0.0), smoothstep(-0.1, 0.5, level - eye.y));
    color += fire(1.25, turned(8.0, tick)) * motes(way, far, 0.09 * tick, 0.34, vec2(0.75));
    if (tick < EXIT_TICK - 3.0) return color;

    // The wings open as the hero comes out, then close a little around them
    float opened = ease_out((tick - EXIT_TICK) / 15.0);
    float closing = smoothstep(IMPLODE_TICK - 12.0, IMPLODE_TICK, tick);
    float blue = turned(length(beside(p, heart, depth).xy), tick);
    return plumage(color, p, ray, depth, heart, 1.0, opened * (1.0 - 0.5 * closing), mix(mix(1.30, 0.26, opened), -0.55, closing), blue, tick);
}

// The wings open again behind the hero, blue as their badge, over the embers that fall.
vec3 after(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    float since = tick - IMPACT_TICK;
    if (since < 2.0) return color;
    color += fire(1.2, 1.0) * motes(normalize(ray), depth * length(ray), -0.05 * since, 0.30, vec2(0.75)) * smoothstep(2.0, 14.0, since);
    float open = ease_out((since - 2.0) / 18.0);
    return plumage(color, p, ray, depth, hero_at(0.17, tick), 1.9, open, mix(1.30, 0.22, open), 1.0, tick);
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
