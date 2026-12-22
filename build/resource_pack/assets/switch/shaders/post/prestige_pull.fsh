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
    float pulled = clamp(clock_elapsed(texture(ClockSampler, vec2(0.5)), GameTime) / (SEAT_TICK - 3.0), 0.0, 1.0);
    float strength = pulled * pulled * pulled;
    vec2 aspect = vec2(ScreenSize.x / ScreenSize.y, 1.0);
    vec2 p = (texCoord - 0.5) * aspect;
    float r = length(p);

    // The picture shrinks and winds up around the middle of the screen
    float angle = 4.0 * strength / (r + 0.3);
    vec2 from = mat2(cos(angle), sin(angle), -sin(angle), cos(angle)) * p / max(1.0 - strength, 0.001);
    vec2 inside = step(abs(from), aspect * 0.5);
    vec3 color = inside.x * inside.y * texture(InSampler, from / aspect + 0.5).rgb;

    // A black disc grows in its place
    float horizon = 0.95 * strength * pulled;
    color *= smoothstep(horizon, horizon + 0.05, r);
    fragColor = vec4(color * (1.0 - smoothstep(0.9, 1.0, pulled)), 1.0);
}
