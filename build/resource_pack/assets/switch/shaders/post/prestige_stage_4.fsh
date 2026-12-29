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
#define DRAINED 1.0

const float LOOK_START = 23.0;
const float LOOK_STEP = 4.0;
const vec3 LOOKS[] = vec3[](vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 72.0, 0.5), vec3(0.5, 70.46, 0.5), vec3(0.5, 70.71, 0.5), vec3(0.5, 71.16, 0.5), vec3(0.5, 71.81, 0.5), vec3(0.5, 72.66, 0.5), vec3(0.5, 73.71, 0.5), vec3(0.5, 74.96, 0.5), vec3(0.5, 76.41, 0.5), vec3(0.5, 78.06, 0.5), vec3(0.5, 79.91, 0.5), vec3(0.5, 81.84, 0.5), vec3(0.5, 83.59, 0.5), vec3(0.5, 85.14, 0.5), vec3(0.5, 86.49, 0.5), vec3(0.5, 87.64, 0.5), vec3(0.5, 88.59, 0.5), vec3(0.5, 89.34, 0.5), vec3(0.5, 89.89, 0.5), vec3(0.5, 90.24, 0.5), vec3(0.5, 90.39, 0.5), vec3(0.5, 90.4, 0.5), vec3(0.5, 90.4, 0.5), vec3(0.5, 90.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5), vec3(0.5, 93.4, 0.5));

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
const float PACES[] = float[](0.6, 1.1, 1.9, 2.8);
const vec3 GLOW = vec3(0.16, 0.95, 0.56);

// The lobby comes out of the dark as far as the wave of each heartbeat has gone, and what is behind it comes up on the last one.
vec2 lobby_light(vec3 place, float tick) {
    float spread = length(place.xz - SPAWN.xz);
    float lit = (1.0 - smoothstep(160.0, 320.0, spread)) * (1.0 - exp(-max(tick - BEATS[3].x, 0.0) / 9.0));
    float ring = 0.0;
    for (int i = 0; i < BEATS.length(); i++) {
        vec2 gone = wave_of(i, PACES[i], tick);
        lit = max(lit, 1.0 - smoothstep(0.7 * gone.x, gone.x + 0.01, spread));
        ring += gone.y * crest(spread - gone.x, 0.4 + 1.3 * PACES[i]);
    }
    return vec2(lit, tick < ORBIT_TICK ? 0.6 * ring : 0.0);
}

// The point of the screen before space is bent, and how far what it shows is.
vec2 whole;
float beyond;

// How wide the shadow around the heroes is, in blocks.
float horizon(float tick) {
    return (1.10 + 0.31 * (Heroes - 1.0) * HERO_GAP) * smoothstep(ORBIT_TICK - 8.0, CONVERGE_TICK + 6.0, tick);
}

// Until the cut, each wave bends what it passes over. Then the light that comes from behind the heroes goes around them.
vec2 lens(vec2 p, float tick) {
    vec2 aspect = vec2(ScreenSize.x / ScreenSize.y, 1.0);
    whole = p;
    beyond = min(0.05 / max(texture(DepthSampler, p / aspect + 0.5).r, 1.0e-6), 1500.0);
    if (tick >= IMPACT_TICK) return p;

    if (tick < ORBIT_TICK) {
        vec3 place = eye + beyond * (ahead + 2.0 * HALF_VIEW * (right * p.x + above * p.y));
        vec2 out_from = p - seen_at(SPAWN + vec3(0.0, 2.0, 0.0)).xy;
        float bent = 0.0;
        for (int i = 0; i < BEATS.length(); i++) {
            vec2 gone = wave_of(i, PACES[i], tick);
            float off = (length(place.xz - SPAWN.xz) - gone.x) / (0.8 + 2.2 * PACES[i]);
            bent += gone.y * off * exp(-off * off);
        }
        return p - out_from / max(length(out_from), 0.05) * 0.050 * bent;
    }

    float edge = horizon(tick);
    vec3 seen = seen_at(hero_at(0.0, tick));
    if (edge < 0.02 || beyond < seen.z + 0.7) return p;
    vec2 off = p - seen.xy;
    float away = length(off) * 2.0 * HALF_VIEW * seen.z;

    // Never the heroes themselves, who would show again around the shadow
    float body = 1.35 + 0.5 * (Heroes - 1.0) * HERO_GAP;
    return away < body ? p : seen.xy + off * max(away - 1.7 * edge * edge / away, body) / away;
}

const vec3 TILT = vec3(0.2873, 0.9578, 0.0);
const vec3 LEAN = vec3(0.1690, 0.9387, -0.3004);

// From the colour of the light up to white, by how hot it is.
vec3 glowing(float heat) {
    return GLOW * heat + vec3(0.80, 0.95, 0.85) * heat * heat * heat * 0.22;
}

// Where a ray goes through the plane of a disc, from the middle of the disc, then how far along the ray, under 0 behind the camera.
vec4 crossing(vec3 ray, vec3 heart, vec3 axis) {
    float slope = dot(ray, axis);
    float along = dot(heart - eye, axis) / (abs(slope) < 1.0e-4 ? 1.0e-4 : slope);
    return vec4(eye + ray * along - heart, along);
}

// Threads of light along the turn of a disc, `turned` being how many turns they have made where the point is.
float threads(vec3 off, float turned, float across) {
    float turn = atan(off.z, off.x) / 6.2831853 + 0.5 - turned;
    return tiledNoise(vec2(turn * 14.0, across), vec2(14.0, 256.0)) * 0.65 + tiledNoise(vec2(turn * 30.0, 2.1 * across), vec2(30.0, 256.0)) * 0.55;
}

// Until the cut: a ring of light around the whole lobby for each heartbeat, lit by its wave. The inner ones turn faster, as in any disc.
float rings(vec3 ray, float depth, float tick) {
    const float RADII[] = float[](7.0, 13.5, 22.0, 34.0);
    vec4 at = crossing(ray, SPAWN + vec3(0.0, 6.0, 0.0), LEAN);
    float away = length(at.xyz);
    if (at.w < 0.0 || at.w > depth || away > 44.0 || away < 3.0) return 0.0;

    float heat = 0.0;
    for (int i = 0; i < BEATS.length(); i++) {
        float since = tick - BEATS[i].x - 4.0;
        float grown = smoothstep(0.0, 15.0, since);
        heat += grown * (0.85 + 1.6 * hit(since, 20.0)) * crest(away - RADII[i] * (0.75 + 0.25 * grown), 0.11 * RADII[i] + 0.5);
    }
    float streaks = threads(at.xyz, 0.045 * tick / pow(away, 0.8), 0.9 * away);
    return heat * (0.10 + 1.7 * streaks * streaks);
}

// From the cut on: the disc around the heroes, 0 beside it and behind the scene.
float disc(vec3 ray, float depth, vec3 heart, float edge, float tick) {
    vec4 at = crossing(ray, heart, TILT);
    float away = length(at.xyz) / edge;
    if (at.w < 0.0 || at.w > depth || away < 1.3 || away > 5.5) return 0.0;

    // Hottest near the shadow, and on the side that comes toward the camera
    float streaks = threads(at.xyz, (tick - ORBIT_TICK) * 0.052 / pow(away, 1.5), 7.0 * away);
    float toward = dot(normalize(cross(TILT, at.xyz)), normalize(ray));
    return pow(1.5 / away, 1.6) * smoothstep(1.3, 1.6, away) * smoothstep(5.5, 3.0, away) * (0.25 + 1.9 * streaks * streaks) * (1.0 - 0.55 * toward);
}

vec3 paint(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    vec3 straight = ahead + 2.0 * HALF_VIEW * (right * whole.x + above * whole.y);
    if (tick < ORBIT_TICK) return color + glowing(rings(straight, beyond, tick));
    float edge = horizon(tick);
    if (edge < 0.02) return color;
    vec3 heart = hero_at(0.0, tick);
    vec3 seen = seen_at(heart);
    vec2 off = (whole - seen.xy) * 2.0 * HALF_VIEW * seen.z / edge;
    float away = length(off);
    float force = smoothstep(ORBIT_TICK - 6.0, CONVERGE_TICK + 6.0, tick);

    // Behind the heroes: the shadow, the thread of light around it, and the far side of the disc, which shows over and under it
    if (beyond > seen.z + 0.7) {
        float turn = atan(off.y, off.x) / 6.2831853 + 0.5;
        float streaks = tiledNoise(vec2(turn * 16.0 + tick * 0.10, away * 5.0), vec2(16.0, 256.0));
        color *= smoothstep(0.97, 1.03, away);
        color += glowing(1.5 * smoothstep(0.98, 1.10, away) * exp(-3.4 * (away - 1.0)) * (0.35 + 1.1 * streaks) * force);
        color += vec3(0.85, 1.0, 0.92) * 1.5 * crest(away - 1.06, 0.040) * force;
    }
    return color + glowing(1.35 * force * disc(straight, beyond, heart, edge, tick));
}

// The disc flies apart, and what fell in comes back out as two jets along its axis.
vec3 after(vec3 color, vec2 p, vec3 ray, float depth, float tick) {
    float since = tick - IMPACT_TICK;
    if (since > 60.0) return color;
    vec3 heart = SPAWN + vec3(0.0, LIFT_HEIGHT + 1.0, 0.0);
    vec4 at = crossing(ray, heart, TILT);
    if (at.w > 0.0 && at.w < depth) {
        float turn = atan(at.z, at.x) / 6.2831853 + 0.5;
        float streaks = tiledNoise(vec2(turn * 40.0, 3.0 + 0.02 * since), vec2(40.0, 256.0));
        float front = 1.5 + 0.95 * since;
        float gap = length(at.xyz) - front * (0.88 + 0.24 * streaks);
        float left = 1.0 - since / 60.0;
        color += glowing(1.5 * left * left * (crest(gap, 0.5 + 0.02 * front) + 0.35 * exp(min(gap, 0.0) * 0.30) * step(gap, 0.0) * streaks));
    }

    // Where the ray of the pixel passes closest to the axis of the jets
    vec3 way = normalize(ray);
    vec3 beside = cross(way, TILT);
    float apart = abs(dot(heart - eye, beside)) / max(length(beside), 1.0e-4);
    float slant = dot(way, TILT);
    float reached = (dot(heart - eye, way) - slant * dot(heart - eye, TILT)) / max(1.0 - slant * slant, 1.0e-4);
    float climbed = abs(dot(eye + way * reached - heart, TILT));
    if (reached > 0.0 && reached < depth * length(ray)) {
        float wide = 0.10 + 0.030 * climbed;
        float knots = 0.6 + 0.7 * tiledNoise(vec2(climbed * 0.55 - since * 1.1 + 200.0, 5.0), vec2(256.0));
        float shown = smoothstep(7.0 * since + 2.0, 6.0 * since - 6.0, climbed) * exp(-climbed / 40.0) * exp(-since / 15.0);
        color += (vec3(0.85, 1.0, 0.92) * crest(apart, wide) * 1.8 + GLOW * crest(apart, 4.5 * wide) * 0.6) * knots * shown;
    }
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
