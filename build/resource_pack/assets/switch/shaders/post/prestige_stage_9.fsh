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
const vec3 LOOKS[] = vec3[](vec3(0.5, 76.3, 0.5), vec3(0.5, 76.3, 0.5), vec3(0.5, 76.3, 0.5), vec3(0.5, 76.29, 0.5), vec3(0.5, 76.27, 0.5), vec3(0.5, 76.24, 0.5), vec3(0.5, 76.21, 0.5), vec3(0.5, 76.17, 0.5), vec3(0.5, 76.13, 0.5), vec3(0.5, 76.09, 0.5), vec3(0.5, 76.04, 0.5), vec3(0.5, 75.99, 0.5), vec3(0.5, 75.94, 0.5), vec3(0.5, 75.89, 0.5), vec3(0.5, 75.84, 0.5), vec3(0.5, 75.78, 0.5), vec3(0.5, 75.73, 0.5), vec3(0.5, 75.69, 0.5), vec3(0.5, 75.65, 0.5), vec3(0.5, 75.61, 0.5), vec3(0.5, 75.57, 0.5), vec3(0.5, 75.54, 0.5), vec3(0.5, 75.52, 0.5), vec3(0.5, 75.51, 0.5), vec3(0.5, 75.5, 0.5), vec3(0.5, 75.36, 0.5), vec3(0.5, 75.61, 0.5), vec3(0.5, 76.06, 0.5), vec3(0.5, 76.71, 0.5), vec3(0.5, 77.56, 0.5), vec3(0.5, 78.61, 0.5), vec3(0.5, 79.86, 0.5), vec3(0.5, 81.31, 0.5), vec3(0.5, 82.96, 0.5), vec3(0.5, 84.81, 0.5), vec3(0.5, 86.74, 0.5), vec3(0.5, 88.49, 0.5), vec3(0.5, 90.04, 0.5), vec3(0.5, 91.39, 0.5), vec3(0.5, 92.54, 0.5), vec3(0.5, 93.49, 0.5), vec3(0.5, 94.24, 0.5), vec3(0.5, 94.79, 0.5), vec3(0.5, 95.14, 0.5), vec3(0.5, 95.29, 0.5), vec3(0.5, 95.3, 0.5), vec3(0.5, 95.3, 0.5), vec3(0.5, 95.3, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5));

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

const vec4 STRIKES[] = vec4[](vec4(44.5, 71, 9.5, 44.0), vec4(7.5, 71, 26.5, 63.0), vec4(9.5, 71, 9.5, 82.0), vec4(0.5, 75.8, 0.5, 101.0), vec4(-23.5, 71, 16.5, 131.0), vec4(12.5, 71, 9.5, 141.0), vec4(-33.5, 71, 30.5, 150.0), vec4(-10.5, 71, 12.5, 159.0), vec4(18.5, 71, 38.5, 167.0), vec4(-29.5, 71, 20.5, 174.0), vec4(8.5, 71, 24.5, 180.0), vec4(-8.5, 71, 16.5, 186.0), vec4(24.5, 71, 30.5, 191.0), vec4(-19.5, 71, 34.5, 195.0), vec4(-37.5, 71, 36.5, 243.0), vec4(40.5, 71, 48.5, 265.0), vec4(-51.5, 71, 60.5, 286.0), vec4(30.5, 71, 30.5, 304.0), vec4(-29.5, 71, 44.5, 323.0));
const float ROOF = 5.0;

// A strike lights the world in a few jolts, each one weaker.
float jolt(float since) {
    return hit(since, 9.0) * (0.55 + 0.45 * cos(since * 2.6));
}

// The storm leaves the lobby in a grey dusk, but for the places a strike lights around it.
vec2 lobby_light(vec3 place, float tick) {
    float lit = 0.36 + 0.44 * smoothstep(8.0, 2.0, length(place - SPAWN - vec3(0.0, ROOF + 1.0, 0.0)));
    for (int i = 0; i < STRIKES.length(); i++) {
        float flash = jolt(tick - STRIKES[i].w);
        if (flash > 0.01) {
            vec3 off = (place - STRIKES[i].xyz) / 13.0;
            lit += flash * (0.35 + 2.6 / (1.0 + dot(off, off) * 2.0));
        }
    }
    float close = tick < ORBIT_TICK ? 0.0 : 1.0 - smoothstep(2.0, 5.0, from_row(place, hero_at(ROOF, tick)));
    return vec2(max(lit, close), 0.0);
}

vec2 lens(vec2 p, float tick) {
    return p;
}

const vec3 HOT = vec3(0.86, 0.82, 1.0);
const vec3 AURA = vec3(0.71, 0.36, 1.0);

float jag(float x, float seed) {
    return mix(hash12(vec2(floor(x), seed)), hash12(vec2(floor(x) + 1.0, seed)), fract(x)) - 0.5;
}

// How far a bolt strays from its straight way, for each part of it. It ends where it strikes.
float swerve(float part, float seed) {
    float broken = 0.26 * jag(part * 5.0, seed) + 0.12 * jag(part * 13.0, seed + 3.0) + 0.05 * jag(part * 33.0, seed + 5.0);
    return broken * min(1.0, 7.0 * (1.0 - part)) * min(1.0, 7.0 * part);
}

vec2 bolt_at(vec2 top, vec2 foot, float part, float seed) {
    vec2 way = foot - top;
    return top + way * part + vec2(-way.y, way.x) * swerve(part, seed);
}

float bolt(vec2 p, vec2 top, vec2 foot, float seed, float width) {
    vec2 way = foot - top;
    float part = clamp(dot(p - top, way) / max(dot(way, way), 1.0e-5), 0.0, 1.0);
    float gap = length(p - bolt_at(top, foot, part, seed));
    return 1.6 * smoothstep(width, 0.3 * width, gap) + 0.22 * width / (gap + 0.6 * width) + 0.10 * exp(-gap * 16.0);
}

// A bolt from the clouds to the place it strikes, with three branches. What stands in front of the place hides it.
float strike(vec2 p, vec3 place, float depth, float seed) {
    if (dot(place - eye, ahead) < 1.0) return 0.0;
    vec3 foot = seen_at(place);
    vec2 top = seen_at(place + vec3(24.0 * hash12(vec2(seed, 1.0)) - 12.0, 78.0, 10.0)).xy;
    float light = bolt(p, top, foot.xy, seed, 0.0052);
    for (float i = 0.0; i < 3.0; i++) {
        float part = 0.32 + 0.19 * i;
        vec2 fork = bolt_at(top, foot.xy, part, seed);
        vec2 way = (foot.xy - top) * (0.34 - 0.06 * i);
        float side = 0.75 * (mod(i, 2.0) < 0.5 ? 1.0 : -1.0);
        light += 0.45 * bolt(p, fork, fork + mat2(cos(side), sin(side), -sin(side), cos(side)) * way, seed + 11.0 * (i + 1.0), 0.0030);
    }
    return light * step(foot.z - 1.5, depth);
}

vec3 strikes(vec2 p, float depth, float tick) {
    vec3 light = vec3(0.0);
    for (int i = 0; i < STRIKES.length(); i++) {
        float since = tick - STRIKES[i].w;
        if (since < 0.0 || since > 9.0) continue;

        // The bolt of the last heartbeat splits between the heroes of a group
        float struck = i == BEATS.length() - 1 ? Heroes : 1.0;
        for (float hero = 0.0; hero < struck; hero++) {
            vec3 place = STRIKES[i].xyz + (struck > 1.0 ? in_row(hero) : vec3(0.0));
            light += HOT * strike(p, place, depth, float(i) + 7.0 * hero + 40.0 * floor(since / 3.0)) * (0.4 + jolt(since)) * smoothstep(9.0, 5.0, since);
        }
    }
    return light;
}

// The aura of a hero, and the short arcs that crackle along its edge. Every arc jumps somewhere else a few times a second.
vec3 charged(vec2 p, vec3 heart, float depth, float force, float size, float tick, float seed) {
    vec3 at = beside(p, heart, depth);
    at.xy /= size;
    if (dot(at.xy, at.xy) > 14.0) return vec3(0.0);

    vec3 light = mix(AURA, HOT, 0.25) * flame(at.xy, tick) * (0.45 + 0.50 * force);
    for (float i = 0.0; i < 6.0; i++) {
        float jump = seed + 60.0 * i + floor(tick / 2.5 + 0.37 * i);
        if (hash12(vec2(jump, 2.0)) > 0.30 + 0.45 * force) continue;

        float from = 6.2831853 * hash12(vec2(jump, 5.0));
        float to = from + 0.55 + 0.65 * hash12(vec2(jump, 8.0));
        vec2 edge = vec2(0.66, 1.18);
        float arc = bolt(at.xy, edge * vec2(cos(from), sin(from)), edge * vec2(cos(to), sin(to)) * (1.0 + 0.35 * hash12(vec2(jump, 9.0))), jump, 0.034);
        light += mix(AURA, HOT, 0.75) * arc * (0.7 + 0.5 * force);
    }
    return light * at.z;
}

// A ceiling of clouds that the wind pushes, lit from inside by the lightning.
vec3 storm_sky(vec3 way, float tick, float flash) {
    vec2 at = way.xz / max(way.y + 0.22, 0.05) * 1.5 + vec2(0.012, 0.005) * tick + 60.0;
    float cloud = tiledFbm(at, vec2(128.0), 0.0, 5);
    float fold = tiledFbm(at * 2.3 + cloud * 1.5, vec2(256.0), 0.0, 4);
    vec3 sky = mix(vec3(0.030, 0.030, 0.052), vec3(0.150, 0.142, 0.205), smoothstep(0.32, 0.72, 0.6 * cloud + 0.4 * fold));
    sky += flash * vec3(0.52, 0.48, 0.80) * smoothstep(0.25, 0.80, cloud) * (0.4 + fold);
    return mix(sky, vec3(0.034, 0.034, 0.056) * (1.0 + 3.0 * flash), smoothstep(0.03, -0.16, way.y));
}

// Streaks falling on three cylinders around the camera, which what stands in front of them hides.
float rain(vec3 way, float far, float tick) {
    float light = 0.0;
    float wide = length(way.xz);
    for (float i = 0.0; i < 3.0; i++) {
        float radius = 2.6 * pow(2.1, i);
        if (radius > far * wide) break;
        float height = eye.y + way.y / wide * radius;
        float column = atan(way.x, way.z) * (30.0 + 24.0 * i) + 0.10 * height;
        float cell = floor(column);
        float drop = fract(height * 0.17 + tick * (0.17 + 0.05 * hash12(vec2(cell, i))) + hash12(vec2(i + 9.0, cell)));
        float thin = smoothstep(0.09, 0.02, abs(fract(column) - 0.2 - 0.6 * hash12(vec2(cell, i + 4.0))));
        light += thin * smoothstep(0.62, 0.95, drop) * smoothstep(1.0, 0.95, drop) * (0.42 - 0.08 * i);
    }
    return light;
}

vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    vec3 way = normalize(ray);
    float flash = 0.0;
    for (int i = 0; i < STRIKES.length(); i++) flash += jolt(tick - STRIKES[i].w);
    color *= mix(vec3(0.78, 0.84, 1.10), vec3(1.0), min(flash, 1.0));
    float sky = smoothstep(95.0, 130.0, length(eye + ray * depth - SPAWN));
    if (sky > 0.0) color = mix(color, storm_sky(way, tick, flash), sky);

    color += strikes(p, depth, tick);
    color += vec3(0.62, 0.68, 0.90) * rain(way, depth * length(ray), tick) * (0.45 + 1.2 * min(flash, 1.0));
    if (tick < ORBIT_TICK) return color;

    // The heroes keep the charge, which grows until they fall silent
    float force = smoothstep(ORBIT_TICK, IMPLODE_TICK, tick);
    for (float hero = 0.0; hero < Heroes; hero++) color += charged(p, hero_at(ROOF, tick) + in_row(hero), depth, force, 1.0, tick, 400.0 * hero);
    return color;
}

// The storm goes on far behind the badge, and in the aura of the heroes.
vec3 after(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    float shown = smoothstep(3.0, 12.0, tick - IMPACT_TICK);
    for (float hero = 0.0; hero < Heroes; hero++) color += charged(p, hero_at(0.17, tick) + in_row(hero), depth, 0.3, 1.35, tick, 400.0 * hero) * 0.8 * shown;
    return color + strikes(p, depth, tick);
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
