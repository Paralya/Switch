#version 330
#extension GL_ARB_separate_shader_objects : require

#ifdef AFFECTED_BY_FOG_AND_LIGHT
#include <minecraft:fog.glsl>
#include <minecraft:sample_lightmap.glsl>
#endif

#include <minecraft:globals.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
#ifdef AFFECTED_BY_FOG_AND_LIGHT
layout(location = 3) in ivec2 UV2;
#endif

#ifdef AFFECTED_BY_FOG_AND_LIGHT
uniform sampler2D Sampler2;
layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
#endif

layout(location = 2) out vec4 vertexColor;
layout(location = 3) out vec2 texCoord0;
#ifndef AFFECTED_BY_FOG_AND_LIGHT
layout(location = 4) out vec2 glyphCorner;
#endif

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

// Pixels an arrow or a point is moved by.
vec3 dialogue_move(ivec3 code) {
    if (!in_dialogue(code)) return vec3(0.0);
    return vec3(code.g == NUDGE ? dialogue_wave(11.0) : 0.0, code.g == BOB ? dialogue_wave(13.0) : 0.0, 0.0);
}

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position + dialogue_move(ivec3(Color.rgb * 255.0 + 0.5)), 1.0);

#ifdef AFFECTED_BY_FOG_AND_LIGHT
    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    vertexColor = Color * sample_lightmap(Sampler2, UV2);
#else
    vertexColor = Color;
    // The game cuts a hundredth of a pixel off each side of a glyph, which tells its corners apart in a page of 256 pixels
    glyphCorner = step(0.5, fract(UV0 * 256.0));
#endif
    texCoord0 = UV0;
}
