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

    if (color.a < 0.1) {
        discard;
    }

    #ifdef OIT_ALPHA_ONLY
    executeAlphaOnlyPhase(gl_FragCoord.z, color.a);
    #else
    fragColor = calculateFinalColor(color);
    #endif
}
