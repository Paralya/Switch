# Imports
from beet import FragmentShader, VertexShader
from stewbeet import Mem

from .dialogue.shader import DIALOGUE_GLSL, DIALOGUE_MOVE_GLSL
from .prestige.badges import SLIDE_GLSL

# The `core/text` of Minecraft 26.4, plus the sliding hues of the last prestige badge and the dialogue box: rebase it at each update.

TEXT_VSH: str = """#version 330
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
""" + DIALOGUE_MOVE_GLSL + """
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
"""

TEXT_FSH: str = """#version 330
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

""" + SLIDE_GLSL + DIALOGUE_GLSL + """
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
"""


# Functions
def write_text_shader() -> None:
	minecraft = Mem.ctx.assets["minecraft"]
	minecraft.vertex_shaders["core/text"] = VertexShader(TEXT_VSH)
	minecraft.fragment_shaders["core/text"] = FragmentShader(TEXT_FSH)

