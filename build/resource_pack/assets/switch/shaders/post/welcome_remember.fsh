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
uniform sampler2D DepthSampler;

bool is_home(vec2 at) {
    return max(abs(at.x), abs(at.y)) < HOME_RADIUS;
}

// Half of the width of the cube on the screen, in screen heights
float half_cube() {
    float near = 0.0;
    float far = 0.5 * ScreenSize.x / ScreenSize.y;
    for (int i = 0; i < 12; i++) {
        float middle = 0.5 * (near + far);
        float depth = texture(DepthSampler, vec2(0.5 + middle * ScreenSize.y / ScreenSize.x, 0.5)).r;
        if (0.05 / max(depth, 1.0e-6) < 4.0) near = middle;
        else far = middle;
    }
    return near;
}

void main() {
    vec4 last = texelFetch(MemorySampler, ivec2(0, 0), 0);
    vec4 jump = texelFetch(MemorySampler, ivec2(1, 0), 0);
    Memory memory = recalled(MemorySampler);
    vec2 here = vec2(CameraBlockPos.xz);
    vec2 before = vec2(joined(last.rg), joined(last.ba)) - 32768.0;

    bool is_first = jump.a == 0.0;
    bool jumps = !is_first && distance(here, before) > JUMP_BLOCKS;
    vec3 since = is_first || jumps ? clock_pack_time(GameTime) : jump.rgb;
    if (is_first) memory = Memory(is_home(here) ? 0.0 : 2.0, 0.0, is_home(here) ? 0.0 : LAND_TICKS, FOCAL);
    if (jumps) {
        memory.place = memory.place >= LOBBY ? GONE : is_home(here) ? LOBBY : memory.place + 1.0;
        memory.tick = 0.0;
    }

    // The game sets the clock back when the server is slow: what has been shown stays shown
    memory.tick = min(max(memory.tick, clock_elapsed(vec4(since, CLOCK_RUNNING), GameTime)), 1000.0);

    if (memory.place == 0.0 && memory.tick > TURNED_TICK && memory.tick < TAKE_TICK) {
        float focal = half_cube() * (FRONT - BORDER) / (8.0 + BORDER);
        // The server may have taken the cube away already, on a client whose clock is late
        if (focal > 0.2 && focal < 2.0) {
            vec3 window = texture(InSampler, vec2(0.5)).rgb;
            memory.focal = focal;
            memory.language = float(window.r > window.b);
        }
    }

    int pixel = int(gl_FragCoord.x);
    if (pixel == 0) fragColor = vec4(split(here.x + 32768.0), split(here.y + 32768.0));
    else if (pixel == 1) fragColor = vec4(since, (memory.place + 16.0 * memory.language + 1.0) / 255.0);
    else fragColor = vec4(split(memory.tick * 64.0), split(memory.focal * 32767.0));
}
