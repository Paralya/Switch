#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:globals.glsl>
#include <switch:clock.glsl>

uniform sampler2D ClockSampler;
uniform sampler2D InSampler;

layout(std140) uniform BarsConfig {
    float From;
    float To;
    float Start;
    float End;
};

layout(location = 0) in vec2 texCoord;
layout(location = 0) out vec4 fragColor;

void main() {
    float ticks = clock_elapsed(texture(ClockSampler, vec2(0.5)), GameTime);
    float bar = mix(From, To, smoothstep(Start, End, ticks));
    float lit = step(bar, texCoord.y) * step(bar, 1.0 - texCoord.y);
    fragColor = vec4(texture(InSampler, texCoord).rgb * lit, 1.0);
}
