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

void main() {
    Memory memory = recalled(MemorySampler);
    if (memory.place > 0.0 || memory.tick < TAKE_TICK + 1.0) discard;
    fragColor = texture(InSampler, texCoord);
}
