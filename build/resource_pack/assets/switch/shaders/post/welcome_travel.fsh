#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:globals.glsl>
#include <switch:clock.glsl>

#define CUBE_SIDE 1.7
#define CUBE_AHEAD 3.3
#define CUBE_PITCH 18.28125
#define BEAT_TICKS 7.0
#define PATIENCE 600.0
#define CURTAIN_TICKS 40.0
#define HIT_TICK 56.0
#define CLICK_TICKS 16.0
#define TURNED_TICK 8.0
#define TAKE_TICK 11.0
#define LAND_TICKS 26.0
#define LIVE_TICKS 80.0
#define LEAVE_TICKS 6.0
#define STAY_TICKS 112.0
#define LOBBY_TICK 688.0
#define OPEN_TICK 714.0
#define GROW_TICK 742.0
#define WELCOME_TICK 770.0
#define FADE_TICK 812.0
#define END_TICK 826.0
#define WAKE_TICKS 20.0
#define BORDER 0.125
#define EDGE 1.0
#define CORNER 3.0
#define WOOD_SHINE 0.4
#define BAND_HEIGHT 0.18
#define FRONT 24.709743811935823
#define REST 27.0
#define FOCAL 0.714
#define ROOM_LIGHT 0.5
#define LETTER_LINE 0.0032
#define SIDE 0
#define TOP 1
#define FRENCH 2
#define INK vec3(0.08627450980392157, 0.054901960784313725, 0.047058823529411764)
#define NIGHT vec3(0.0196078431372549, 0.047058823529411764, 0.09803921568627451)
#define CREAM vec3(0.984313725490196, 0.9725490196078431, 0.9294117647058824)
#define LETTER_GLOW vec3(0.27450980392156865, 0.22745098039215686, 0.3607843137254902)
#define WALL_SHADES vec2(0.85, 0.5)
#define LIGHT_A vec3(-0.16169041669088868, 0.5901303763021777, 0.7909502816965028)
#define LIGHT_B vec3(0.16169041669088868, 0.9451656954961172, -0.28375696856230354)
#define WORD vec2(39.0, 7.0)
#define STEM vec2(22.0, 4.0)
const float LETTERS[6] = float[6](714.0, 718.0, 721.0, 725.0, 728.0, 732.0);
const vec3 GLOWS[2] = vec3[2](vec3(0.23921568627450981, 0.7803921568627451, 1.0), vec3(1.0, 0.6588235294117647, 0.2196078431372549));

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

// The lobby where the journey starts is place 0, then come six worlds, and the lobby again
#define LOBBY 7.0
#define GONE 8.0
#define HOME_RADIUS 250.0
#define JUMP_BLOCKS 500.0

struct Memory {
    float place;
    float language;
    float tick;
    float focal;
};

vec2 split(float value) {
    float high = floor(value / 256.0);
    return vec2(high, floor(value) - 256.0 * high) / 255.0;
}

float joined(vec2 bytes) {
    bytes = floor(bytes * 255.0 + 0.5);
    return bytes.x * 256.0 + bytes.y;
}

Memory recalled(sampler2D memory) {
    vec4 shown = texelFetch(memory, ivec2(2, 0), 0);
    float reached = floor(texelFetch(memory, ivec2(1, 0), 0).a * 255.0 + 0.5) - 1.0;
    float language = floor(reached / 16.0);
    return Memory(reached - 16.0 * language, language, joined(shown.rg) / 64.0, joined(shown.ba) / 32767.0);
}

uniform sampler2D MemorySampler;
uniform sampler2D InSampler;
uniform sampler2D LobbySampler;
uniform sampler2D CubeSampler;

#define aspect (ScreenSize.x / ScreenSize.y)
#define PI 3.14159265
#define SAMPLES 4
const vec2 INSIDE_PIXEL[SAMPLES] = vec2[SAMPLES](vec2(-0.125, -0.375), vec2(0.375, -0.125), vec2(0.125, 0.375), vec2(-0.375, 0.125));

float ramp(float from, float to, float x) {
    return clamp((x - from) / (to - from), 0.0, 1.0);
}

float eased(float x) {
    return x * x * (3.0 - 2.0 * x);
}

float hash(vec2 p) {
    return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

// The light of the game, `shine` being the share of it that comes from the block itself.
vec3 shaded(vec3 color, vec3 normal, float shine) {
    float light = 0.4 + 0.6 * (max(0.0, dot(LIGHT_A, normal)) + max(0.0, dot(LIGHT_B, normal)));
    return color * mix(min(light, 1.0), 1.0, shine);
}

vec4 texel_of(int picture, vec2 cell) {
    return texelFetch(CubeSampler, ivec2(cell) + ivec2(16 * picture, 0), 0);
}

// Height of a pixel over its face. The pixels of the window sink one by one, from the middle outwards, and leave a hole without a floor.
float height_of(vec4 texel, vec2 cell, float open) {
    float height = floor(texel.a * 2.0 + 0.5) - 1.0;
    vec2 inset = min(cell, 15.0 - cell);
    if (min(inset.x, inset.y) < EDGE || max(inset.x, inset.y) < CORNER) return height;
    float sunk = (open - 0.08 * length(cell - 7.5) - 0.18 * hash(cell)) / 0.12;
    return sunk >= 1.0 ? -1.0e6 : mix(height, -1.0, max(sunk, 0.0));
}

// The face in front of the eyes, `away` pixels from them. The world shows through its holes.
vec3 front_face(vec2 p, int picture, float away, float focal, float open, vec3 room, vec3 world) {
    vec2 slope = p / focal;
    float outside = max(abs(slope.x), abs(slope.y));
    if (outside * (away - BORDER) > 8.0 + BORDER) return room;
    if (outside * away > 8.0 - BORDER) return INK;

    float height = picture == SIDE ? 0.0 : 1.0;
    vec2 way = vec2(slope.x, -slope.y) + 1.0e-6;
    vec2 at = 8.0 + way * (away - height);
    vec2 cell = floor(at);
    vec4 texel = texel_of(picture, cell);
    float level = height_of(texel, cell, open);
    for (int i = 0; i < 10; i++) {
        vec2 edges = (cell + step(0.0, way) - at) / way;
        float next = height - min(edges.x, edges.y);
        bool is_wood = texel.a > 0.25 && texel.a < 0.75;
        if (level >= next) return shaded(texel.rgb, vec3(0.0, 0.0, 1.0), is_wood ? WOOD_SHINE : 1.0);
        if (next < -1.0) return world;

        bool is_sideways = edges.x < edges.y;
        at += way * (height - next);
        height = next;
        cell += is_sideways ? vec2(sign(way.x), 0.0) : vec2(0.0, sign(way.y));
        if (max(abs(cell.x - 7.5), abs(cell.y - 7.5)) > 8.0) return INK;

        texel = texel_of(picture, cell);
        level = height_of(texel, cell, open);
        if (level <= height) continue;
        if (texel.a > 0.75) return mix(NIGHT, GLOWS[picture - FRENCH], level - height < 1.0 ? WALL_SHADES.x : WALL_SHADES.y);
        return shaded(texel.rgb, is_sideways ? vec3(-sign(way.x), 0.0, 0.0) : vec3(0.0, sign(way.y), 0.0), WOOD_SHINE);
    }
    return world;
}

// The closed cube, turned.
vec3 whole_cube(vec2 p, float away, float focal, mat3 turned, vec3 room) {
    vec3 ray = vec3(p, -focal) * turned + 1.0e-6;
    vec3 eye = vec3(0.0, 0.0, away + 8.0) * turned;
    vec3 seen = -sign(ray);
    vec3 enter = (seen * (8.0 + BORDER) - eye) / ray;
    vec3 leave = (-seen * (8.0 + BORDER) - eye) / ray;
    float met = max(enter.x, max(enter.y, enter.z));
    if (met > min(leave.x, min(leave.y, leave.z))) return room;

    vec3 axis = met == enter.x ? vec3(1.0, 0.0, 0.0) : met == enter.y ? vec3(0.0, 1.0, 0.0) : vec3(0.0, 0.0, 1.0);
    vec3 at = eye + ray * dot(axis, (seen * 8.0 - eye) / ray);
    vec2 place = axis.x > 0.0 ? vec2(-seen.x * at.z, -at.y) : axis.y > 0.0 ? vec2(at.x, seen.y * at.z) : vec2(seen.z * at.x, -at.y);
    if (max(abs(place.x), abs(place.y)) > 8.0 - BORDER) return INK;
    return shaded(texel_of(axis.y > 0.0 ? TOP : SIDE, floor(place + 8.0)).rgb, turned * (axis * seen), WOOD_SHINE);
}

// The cube between two worlds: the face of the language opens on the first one, and a quarter of a turn brings the next faces.
vec3 cube(vec2 p, Memory memory, vec3 world) {
    float tick = memory.tick;
    bool is_departure = memory.place == 0.0;
    bool leaves = memory.place > 0.0 && tick >= LAND_TICKS;
    bool speaks = is_departure || memory.place == 1.0 && !leaves;
    vec3 room = is_departure ? world * mix(1.0, ROOM_LIGHT, ramp(TAKE_TICK, CLICK_TICKS, tick)) : ROOM_LIGHT * texture(LobbySampler, texCoord).rgb;
    vec3 light = leaves ? world : memory.place == LOBBY ? vec3(0.0) : world * ramp(12.0, 17.0, tick);

    // As close as this, the edge of the window is out of the screen
    float inside = 2.0 * memory.focal * (aspect > 1.0 ? min(7.0 / aspect, 5.0) : min(7.0, 5.0 / aspect));
    float away = REST;
    float open = 0.0;
    float turn = 1.0;
    if (is_departure) {
        away = FRONT;
    } else if (leaves) {
        open = 1.0 - ramp(LAND_TICKS + LIVE_TICKS, LAND_TICKS + LIVE_TICKS + LEAVE_TICKS - 1.0, tick);
        away = inside * pow(REST / inside, 1.0 - open * open);
    } else {
        float dive = ramp(speaks ? 7.0 : 11.0, LAND_TICKS, tick);
        if (speaks) away = mix(FRONT, REST, eased(ramp(0.0, 7.0, tick)));
        else turn = eased(ramp(1.0, 12.0, tick));
        open = speaks ? ramp(4.0, 21.0, tick) : ramp(11.0, 22.0, tick);
        away *= pow(inside / away, dive * dive);
    }

    // It goes a little too far, then comes back
    float left = turn - 1.0;
    float yaw = -0.5 * PI * left * left * (2.4 * left + 1.4);
    float lean = 0.34 * sin(PI * turn);
    mat3 turned = mat3(1.0, 0.0, 0.0, 0.0, cos(lean), sin(lean), 0.0, -sin(lean), cos(lean))
        * mat3(cos(yaw), 0.0, -sin(yaw), 0.0, 1.0, 0.0, sin(yaw), 0.0, cos(yaw));
    int picture = speaks ? FRENCH + int(memory.language) : SIDE;

    vec3 color = vec3(0.0);
    for (int i = 0; i < SAMPLES; i++) {
        vec2 at = p + INSIDE_PIXEL[i] / ScreenSize.y;
        color += turn < 1.0
            ? whole_cube(at, away, memory.focal, turned, room)
            : front_face(at, picture, away, memory.focal, open, room, light);
    }
    return color / float(SAMPLES);
}

// Whether the word is open at a place, in its pixels from its top left.
bool is_open(vec2 place, float tick) {
    vec2 cell = floor(place);
    if (min(cell.x, cell.y) < 0.0 || cell.x >= WORD.x || cell.y >= WORD.y) return false;
    int letter = int(texelFetch(CubeSampler, ivec2(cell) + ivec2(0, 16), 0).r * 255.0 + 0.5) - 1;
    return letter >= 0 && tick >= LETTERS[letter] + 4.0 * hash(cell);
}

// The lobby through the letters, whose pixels open one by one. They grow until the screen is inside the stem of the T.
// Parts of the lobby are as black as the screen around them, so a glow and a thin line show the letters until then.
vec3 finale(vec2 p, float tick, vec3 lobby) {
    float size = min(0.66 * aspect, 1.3) / WORD.x;
    float grown = ramp(GROW_TICK, WELCOME_TICK, tick);
    float zoom = pow(1.2 * max(0.5 * aspect, 0.25) / size, grown * grown);
    vec2 center = (STEM - 0.5 * WORD) * size * (1.0 - eased(grown));

    vec3 inside = mix(LETTER_GLOW + (1.0 - LETTER_GLOW) * pow(lobby, vec3(0.8)), lobby, eased(grown));
    vec3 edge = mix(CREAM, lobby, eased(grown));
    vec2 line = vec2(LETTER_LINE / (size * zoom), 0.0);
    vec3 color = vec3(0.0);
    for (int i = 0; i < SAMPLES; i++) {
        vec2 at = p + INSIDE_PIXEL[i] / ScreenSize.y;
        vec2 place = STEM + (vec2(at.x, -at.y) - center) / (size * zoom);
        if (!is_open(place, tick)) continue;
        bool is_inside = is_open(place + line.xy, tick) && is_open(place - line.xy, tick)
            && is_open(place + line.yx, tick) && is_open(place - line.yx, tick);
        color += (is_inside ? inside : edge) / float(SAMPLES);
    }
    return mix(color, lobby, step(1.0, grown)) * (1.0 - ramp(FADE_TICK, FADE_TICK + BEAT_TICKS, tick));
}

void main() {
    Memory memory = recalled(MemorySampler);
    vec3 color = texture(InSampler, texCoord).rgb;
    vec2 p = (texCoord - 0.5) * vec2(aspect, 1.0);

    if (memory.place >= GONE) color = vec3(0.0);
    else if (memory.place == 0.0 && memory.tick < TAKE_TICK) color *= step(abs(p.y), 0.5 - BAND_HEIGHT * (1.0 - eased(ramp(0.0, 9.0, memory.tick))));
    else if (memory.place == LOBBY && memory.tick >= LAND_TICKS) color = finale(p, LOBBY_TICK + memory.tick, color);
    else if (memory.place == 0.0 || memory.tick < LAND_TICKS || memory.tick >= LAND_TICKS + LIVE_TICKS) color = cube(p, memory, color);
    fragColor = vec4(color, 1.0);
}
