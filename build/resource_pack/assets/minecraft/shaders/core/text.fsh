#version 330
#extension GL_ARB_separate_shader_objects : require

#ifdef AFFECTED_BY_FOG_AND_LIGHT
#include <minecraft:fog.glsl>
#endif

#include <minecraft:globals.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:oit.glsl>

uniform sampler2D Sampler0;

#ifdef AFFECTED_BY_FOG_AND_LIGHT
layout(location = 0) in float sphericalVertexDistance;
layout(location = 1) in float cylindricalVertexDistance;
#endif

layout(location = 2) in vec4 vertexColor;
layout(location = 3) in vec2 texCoord0;
#ifndef AFFECTED_BY_FOG_AND_LIGHT
layout(location = 4) in vec2 glyphCorner;
#endif

#ifndef OIT_ALPHA_ONLY
layout(location = 0) out vec4 fragColor;
#endif


const ivec4 SLIDING = ivec4(1, 2, 3, 253);
const float SLIDES_PER_DAY = 500.0;

// The colour a sliding texel has now: the same value and saturation, and a hue that goes around SLIDES_PER_DAY times while GameTime goes from 0 to 1.
vec4 slide(vec4 texel) {
    ivec4 bytes = ivec4(texel * 255.0 + 0.5);
    if (bytes.a != SLIDING.a || (bytes.rgb & 3) != SLIDING.rgb) return texel;

    float value = max(texel.r, max(texel.g, texel.b));
    float chroma = max(value - min(texel.r, min(texel.g, texel.b)), 0.001);
    float hue = value == texel.r ? (texel.g - texel.b) / chroma : value == texel.g ? 2.0 + (texel.b - texel.r) / chroma : 4.0 + (texel.r - texel.g) / chroma;
    vec3 wheel = clamp(abs(mod(hue - 6.0 * fract(GameTime * SLIDES_PER_DAY) + vec3(0.0, 4.0, 2.0), 6.0) - 3.0) - 1.0, 0.0, 1.0);
    return vec4(value - chroma + chroma * wheel, 1.0);
}

#if !defined(AFFECTED_BY_FOG_AND_LIGHT) && !defined(IS_GRAYSCALE)

const int REST = 16;
const int OPEN = 17;
const int TURN = 18;
const int CLOSE = 19;
const int NOD = 20;
const int BOB = 21;
const int NUDGE = 22;

bool in_dialogue(ivec3 code) {
    return code.r == 253 && code.g >= 16 && code.g < 23;
}

// A wave that goes up and down `times` times in a loop of the box.
float dialogue_wave(float times) {
    return sin(0.03926991 * times * mod(GameTime * 24000.0, 160.0));
}

const float LOOP = 160.0;
const float CLOCK = 64.0;
const float OPEN_TICKS = 12.0;
const float TURN_TICKS = 16.0;
const float CLOSE_TICKS = 10.0;

const vec2 BOX_CANVAS = vec2(256.0000, 110.0000);
const ivec2 BOX_CORNER = ivec2(3, 30);
const ivec2 BOX_SIZE = ivec2(250, 61);
const vec2 FACE_CANVAS = vec2(46.0000, 46.0000);
const vec2 FACE_INSIDE = vec2(3.0000, 43.0000);

const int SKY = 254;
const int LINE = 252;
const int INSIDE = 251;
const int PALETTE = 250;
const vec4[] ORBITS = vec4[](vec4(69.0788, 1.1696, 4.0000, 2.0000), vec4(91.7242, 5.6442, 4.0000, 1.0000), vec4(28.5664, 1.0645, 2.0000, 3.0000), vec4(120.2988, 1.4955, 5.0000, 1.0000), vec4(31.7604, 2.4106, 2.0000, 3.0000), vec4(99.0861, 1.2878, 2.0000, 1.0000), vec4(43.7759, 4.8543, 5.0000, 5.0000), vec4(116.6062, 5.0863, 5.0000, 1.0000), vec4(41.1452, 0.3443, 2.0000, 2.0000), vec4(60.1545, 1.4874, 5.0000, 2.0000), vec4(98.0408, 0.0243, 2.0000, 1.0000), vec4(101.0225, 1.2758, 3.0000, 1.0000));
const vec4[] METEOR_PATHS = vec4[](vec4(240.0000, 24.0000, 1.8938, 0.0000), vec4(194.0000, 14.0000, 2.1065, 7.0000), vec4(224.0000, 25.0000, 1.5306, 22.0000), vec4(222.0000, 32.0000, 2.4861, 36.0000), vec4(208.0000, 15.0000, 2.4513, 45.0000), vec4(224.0000, 17.0000, 2.0332, 55.0000), vec4(94.0000, 21.0000, 1.8087, 65.0000), vec4(206.0000, 9.0000, 1.9677, 75.0000), vec4(214.0000, 31.0000, 1.9595, 82.0000), vec4(229.0000, 35.0000, 1.5731, 95.0000), vec4(186.0000, 29.0000, 2.5383, 105.0000), vec4(215.0000, 20.0000, 1.8912, 118.0000), vec4(201.0000, 10.0000, 1.9267, 130.0000), vec4(222.0000, 36.0000, 1.8108, 142.0000), vec4(234.0000, 16.0000, 1.5020, 149.0000));
const vec3[] METEOR_LOOKS = vec3[](vec3(6.0000, 11.0000, 0.9217), vec3(6.0000, 10.0000, 0.6042), vec3(6.0000, 10.0000, 0.9416), vec3(4.0000, 9.0000, 0.8315), vec3(7.0000, 13.0000, 0.8689), vec3(6.0000, 13.0000, 0.7018), vec3(4.0000, 10.0000, 0.8961), vec3(5.0000, 13.0000, 0.7547), vec3(4.0000, 11.0000, 0.7898), vec3(5.0000, 12.0000, 0.8814), vec3(7.0000, 9.0000, 0.7390), vec3(5.0000, 9.0000, 0.8514), vec3(4.0000, 10.0000, 0.7250), vec3(6.0000, 11.0000, 0.6455), vec3(6.0000, 13.0000, 0.7058));
const vec4[] TURN_PATHS = vec4[](vec4(211.0000, 12.0000, 1.9070, 0.0000), vec4(192.0000, 20.0000, 2.1059, 1.0000), vec4(210.0000, 13.0000, 1.7551, 3.0000));
const vec3[] TURN_LOOKS = vec3[](vec3(7.0000, 13.0000, 0.6262), vec3(5.0000, 12.0000, 0.8164), vec3(5.0000, 13.0000, 0.7560));

const float TAU = 6.28318531;

// The colours of the border, which the picture of a box holds in its first pixels.
vec3 HEAT[4];

// The light of the border, from 0 to 1.
vec3 heat(float level) {
    float x = clamp(level, 0.0, 1.0) * 3.0;
    int index = min(int(x), 2);
    return mix(HEAT[index], HEAT[index + 1], x - float(index));
}

// The grains of an orbit that cross a pixel, each one lighting it little by little and leaving a short trail.
float grains(vec2 place, vec4 orbit, float time) {
    vec2 center = vec2(BOX_SIZE) / 2.0;
    float angle = atan((place.y - center.y) / 0.3, place.x - center.x);
    vec2 nearest = center + orbit.x * vec2(cos(angle), 0.3 * sin(angle));
    if (floor(nearest + 0.5) != place) return 0.0;

    float apart = TAU / orbit.z * orbit.x;
    float behind = mod((orbit.y + TAU * orbit.w * time / LOOP / orbit.z - angle) * orbit.x, apart);
    return max(max(0.33 - 0.0615 * behind, 0.33 * (behind - apart + 1.0)), 0.0);
}

// A shooting star far away, one pixel down for two to the left: path is x, y, speed and start, look is tail, life and light.
vec3 meteor(vec3 color, ivec2 place, vec4 path, vec3 look, float age) {
    int along = int(path.x) - place.x;
    if (age > look.y + 0.7 || along < 0 || place.y != int(path.y) + along / 2) return color;

    float behind = age * path.z - float(along);
    if (behind < -1.0 || behind > look.x + 1.0) return color;

    float shine = look.z * pow(max(sin(TAU / 2.0 * (age + 0.7) / (look.y + 1.4)), 0.0), 0.6);
    vec3 light = behind < 1.0 ? vec3(1.0) : mix(HEAT[3], HEAT[1], min(behind / look.x, 1.0));
    return mix(color, light, shine * min(1.0 + behind, 1.0) * (1.0 - 0.8 * max(behind, 0.0) / (look.x + 1.0)));
}

vec3 sky(vec3 color, ivec2 place, float time, bool turning, float age) {
    for (int i = 0; i < ORBITS.length(); i++) color = mix(color, HEAT[1], grains(vec2(place), ORBITS[i], time));
    for (int i = 0; i < METEOR_PATHS.length(); i++) color = meteor(color, place, METEOR_PATHS[i], METEOR_LOOKS[i], mod(time - METEOR_PATHS[i].w, LOOP));
    if (!turning) return color;

    for (int i = 0; i < TURN_PATHS.length(); i++) {
        if (age >= TURN_PATHS[i].w) color = meteor(color, place, TURN_PATHS[i], TURN_LOOKS[i], age - TURN_PATHS[i].w);
    }
    return color;
}

// How bright a pixel of the border is: two lights opposite each other go around it once in a loop. Its side is 1 on the line, 2 inside.
float glow(ivec2 place, int side, float time) {
    ivec2 far = BOX_SIZE - 1 - side;
    ivec2 sides = BOX_SIZE - 3;
    int run = 2 * sides.x + sides.y + BOX_SIZE.y - 2 - place.y;
    if (place.y == side) run = place.x - 1;
    else if (place.x == far.x) run = sides.x + place.y - 1;
    else if (place.y == far.y) run = sides.x + sides.y + BOX_SIZE.x - 2 - place.x;

    float around = float(2 * (sides.x + sides.y));
    float behind = mod(around * time / LOOP - float(run), around / 2.0);
    float trail = max(exp(-behind / 55.0), exp((behind - around / 2.0) / 5.0));
    return 0.24 + 0.08 * sin(TAU * (5.0 * float(run) / around - 2.0 * time / LOOP)) + 0.72 * trail;
}

// Where a pixel of the box comes from while its centre swallows it, 1 being fully open: the closer to the centre, the more it shrinks and turns.
vec2 twist(vec2 place, float opened) {
    vec2 center = vec2(BOX_CORNER) + vec2(BOX_SIZE) / 2.0;
    vec2 away = place - center;
    float far = length(away) + 0.0001;
    float reach = far / max(pow(opened, 1.0 + 14.0 / (far + 14.0)), 0.001);
    float angle = atan(away.y, away.x) - (1.0 - opened) * 3.2 * exp(-far / 60.0);
    return center + reach * vec2(cos(angle), sin(angle));
}

// The box, its character and its name, from the picture that holds them at rest.
vec4 dialogue_box(int motion, float time, float age) {
    vec2 place = glyphCorner * BOX_CANVAS;
    ivec2 page = ivec2(round(texCoord0 * 256.0 - place));
    for (int i = 0; i < 4; i++) HEAT[i] = texelFetch(Sampler0, page + ivec2(i, 0), 0).rgb;
    if (motion == OPEN) place = twist(place, smoothstep(0.0, OPEN_TICKS, age));
    if (motion == CLOSE) place = twist(place, 1.0 - smoothstep(0.0, CLOSE_TICKS, age));
    if (any(lessThan(place, vec2(0.0))) || any(greaterThanEqual(place, BOX_CANVAS))) return vec4(0.0);

    vec4 texel = texelFetch(Sampler0, page + ivec2(place), 0);
    ivec2 pixel = ivec2(place) - BOX_CORNER;
    int kind = int(texel.a * 255.0 + 0.5);
    if (kind == PALETTE) return vec4(0.0);
    if (kind == SKY) return vec4(sky(texel.rgb, pixel, time, motion == TURN, age), 1.0);
    if (kind != LINE && kind != INSIDE) return texel;

    // A new page flashes, and sends each light to the place of the other one
    bool turning = motion == TURN;
    float light = glow(pixel, kind == LINE ? 1 : 2, turning ? time + LOOP / 2.0 * smoothstep(0.0, TURN_TICKS, age) : time);
    if (motion == CLOSE) light += min(age, 1.0);
    if (kind == INSIDE) return vec4(heat(0.8 * (min(light, 1.0) - 0.3)), 1.0);

    float flash = turning ? 0.86 * exp(-0.28 * age) * max(1.0 - age / TURN_TICKS, 0.0) : 0.0;
    return vec4(mix(heat(light), HEAT[3], flash), 1.0);
}

vec4 dialogue(ivec3 code) {
    float time = mod(GameTime * 24000.0, LOOP);
    if (code.g < NOD) {
        // The clock of a player can be a little late on the server's, which says when things started
        float age = mod(GameTime * 24000.0 - float(code.b), CLOCK);
        return dialogue_box(code.g, time, age > CLOCK - 12.0 ? 0.0 : age);
    }
    if (code.g != NOD) return texture(Sampler0, texCoord0);

    // A talking head goes up and down behind its frame
    vec2 place = glyphCorner * FACE_CANVAS;
    ivec2 page = ivec2(round(texCoord0 * 256.0 - place));
    if (all(greaterThanEqual(place, FACE_INSIDE.xx)) && all(lessThan(place, FACE_INSIDE.yy))) {
        place.y = clamp(place.y + 1.3 * dialogue_wave(23.0), FACE_INSIDE.x, FACE_INSIDE.y - 0.01);
    }
    return texelFetch(Sampler0, page + ivec2(place), 0);
}
#endif

vec4 calculateFinalColor(vec4 color) {
    #ifdef AFFECTED_BY_FOG_AND_LIGHT
    color = apply_fog(color, sphericalVertexDistance, cylindricalVertexDistance, FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, FogColor);
    #endif

    #ifdef OIT_ACCUMULATE
    color = sampleColorForAccumulation(color);
    #endif

    return color;
}

void main() {
    #ifdef IS_GRAYSCALE
    vec4 texColor = texture(Sampler0, texCoord0).rrrr;
    #else
    vec4 texColor = slide(texture(Sampler0, texCoord0));
    #endif

    vec4 color = texColor * vertexColor * ColorModulator;

    #if !defined(AFFECTED_BY_FOG_AND_LIGHT) && !defined(IS_GRAYSCALE)
    ivec3 code = ivec3(vertexColor.rgb * 255.0 + 0.5);
    if (in_dialogue(code)) color = dialogue(code) * vec4(1.0, 1.0, 1.0, vertexColor.a) * ColorModulator;
    #endif

    if (color.a < 0.1) {
        discard;
    }

    #ifdef OIT_ALPHA_ONLY
    executeAlphaOnlyPhase(gl_FragCoord.z, color.a);
    #else
    fragColor = calculateFinalColor(color);
    #endif
}
