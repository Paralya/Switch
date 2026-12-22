#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:globals.glsl>
#include <switch:clock.glsl>

#define PRESTIGE_COST 5000.0
#define BONUS_PERCENT 20.0
#define SEAT_TICK 22.0
#define REVEAL_TICK 48.0
#define ORBIT_TICK 150.0
#define CONVERGE_TICK 200.0
#define IMPLODE_TICK 230.0
#define IMPACT_TICK 244.0
#define TITLE_TICK 262.0
#define LANDING_TICK 268.0
#define FADE_TICK 380.0
#define RETURN_TICK 402.0
#define END_TICK 424.0
#define BEAM_TICK 272.0
#define BEAM_STEP 2.0
#define LIFT_RAMP 40.0
#define LIFT_PUSH 1250.0
#define LIFT_HEIGHT 20.0
#define LOOK_SPAWN 3.0
#define LOOK_TOP 4.4
#define SUBTITLE_DROP 48.0
const vec3 SPAWN = vec3(0.5, 69.0, 0.5);
const vec2 BEATS[] = vec2[](vec2(60, 12), vec2(78, 32), vec2(96, 62), vec2(114, 110), vec2(132, 320));
const vec3 ACCENTS[] = vec3[](vec3(1.0, 0.6039215686274509, 0.2901960784313726), vec3(0.7686274509803922, 0.8392156862745098, 0.9333333333333333), vec3(1.0, 0.788235294117647, 0.1568627450980392), vec3(0.20784313725490197, 0.8784313725490196, 0.5411764705882353), vec3(0.30980392156862746, 0.9019607843137255, 0.9490196078431372), vec3(0.2901960784313726, 0.4823529411764706, 1.0), vec3(0.7058823529411765, 0.3607843137254902, 1.0), vec3(1.0, 0.24705882352941178, 0.3686274509803922), vec3(0.5529411764705883, 0.3568627450980392, 0.8392156862745098), vec3(1.0, 0.9137254901960784, 0.6901960784313725));

uniform sampler2D ClockSampler;
uniform sampler2D InSampler;

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

void main() {
    float opened = clock_ramp(texture(ClockSampler, vec2(0.5)), GameTime, END_TICK - RETURN_TICK - 4.0);
    float lit = opened * step(abs(texCoord.y - 0.5), 0.5 * opened);
    fragColor = vec4(texture(InSampler, texCoord).rgb * lit, 1.0);
}
