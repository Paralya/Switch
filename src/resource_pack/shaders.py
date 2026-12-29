
# Imports
from beet import FragmentShader, VertexShader
from stewbeet.core import Mem

from .black_hole import BLACK_HOLE_GLSL
from .border import BORDER_GLSL

# GLSL shaders inlined as Python strings (only .png/.ogg/.nbt binaries stay as files).
# core/item is the vanilla 26.4 shader plus the black hole (effect id 254), the border (253), SHINE_TINT and a fog per pixel: rebase it at each update.

ITEM_FSH = """#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:globals.glsl>
#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:oit.glsl>

uniform sampler2D Sampler0;

#ifdef GLINT
uniform sampler2D GlintSampler;
#endif

#ifndef OIT_ALPHA_ONLY
layout(location = 0) in float sphericalVertexDistance;
layout(location = 1) in float cylindricalVertexDistance;
#endif
layout(location = 2) in vec4 vertexColor;
#ifndef OIT_ALPHA_ONLY
layout(location = 3) in vec4 lightMapColor;
layout(location = 4) in vec4 overlayColor;
#endif
layout(location = 5) in vec2 texCoord0;
#ifdef GLINT
layout(location = 6) in vec2 texCoordGlint;
#endif
layout(location = 7) in vec3 vPos;      // fragment world-space position (camera-relative space)
layout(location = 8) in vec4 vNearPos;  // fragment position on the camera near plane, before perspective divide
layout(location = 9) flat in vec4 vTint;

#ifndef OIT_ALPHA_ONLY
layout(location = 0) out vec4 fragColor;
#endif
""" + BLACK_HOLE_GLSL + BORDER_GLSL + """
// Effect dispatch: effect textures are solid-color markers whose RGB is a fixed
// signature ("SWI" in ASCII) and whose alpha encodes the effect ID. Requiring all
// 4 channels prevents random pixels of regular textures from triggering an effect.
const vec3 EFFECT_SIGNATURE_RGB = vec3(83., 87., 73.);

#define IF_EFFECT(effectId) if (checkEffectTexel(effectId))

bool checkEffectTexel(float effectId) {
    float tolerance = .5;
    vec4 texel = texture(Sampler0, texCoord0) * 255.;
    return all(lessThan(abs(texel - vec4(EFFECT_SIGNATURE_RGB, effectId)), vec4(tolerance)));
}

#ifndef OIT_ALPHA_ONLY
vec4 calculateFinalColor(vec4 color) {
    color.rgb = mix(overlayColor.rgb, color.rgb, overlayColor.a);
    color *= lightMapColor;

    #ifdef GLINT
    vec4 glintColor = GlintAlpha * texture(GlintSampler, texCoordGlint);// Glint color modulator?
    // Matches BlendFuntion.GLINT
    color.rgb += glintColor.rgb * glintColor.rgb;
    #endif

    color = apply_fog(color, fog_spherical_distance(vPos), fog_cylindrical_distance(vPos), FogEnvironmentalStart, FogEnvironmentalEnd, FogRenderDistanceStart, FogRenderDistanceEnd, FogColor);

    #ifdef OIT_ACCUMULATE
    color = sampleColorForAccumulation(color);
    #endif

    return color;
}
#endif

void main() {
    // An effect texel is translucent, so with Improved Transparency it goes through every OIT pass as a fully opaque surface
    IF_EFFECT(254) {
        #if defined(OIT_ALPHA_ONLY)
        executeAlphaOnlyPhase(gl_FragCoord.z, 1.0);
        #elif defined(OIT_ACCUMULATE)
        fragColor = sampleColorForAccumulation(computeBlackHole());
        #else
        fragColor = computeBlackHole();
        #endif
        return;
    }

    vec4 color = texture(Sampler0, texCoord0);
    #ifdef ALPHA_CUTOUT
    if (color.a < ALPHA_CUTOUT) {
        discard;
    }
    #endif

    IF_EFFECT(253) color = computeBorder();
    else color *= vertexColor * ColorModulator;

    #ifdef GLINT
    color.a = max(color.a, GlintAlpha);
    #endif

    #ifdef OIT_ALPHA_ONLY
    executeAlphaOnlyPhase(gl_FragCoord.z, color.a);
    #else
    fragColor = calculateFinalColor(color);
    #endif
}

"""

ITEM_VSH = """#version 330
#extension GL_ARB_separate_shader_objects : require

#include <minecraft:light.glsl>
#include <minecraft:fog.glsl>
#include <minecraft:dynamictransforms.glsl>
#include <minecraft:projection.glsl>
#include <minecraft:sample_lightmap.glsl>

layout(location = 0) in vec3 Position;
layout(location = 1) in vec4 Color;
layout(location = 2) in vec2 UV0;
layout(location = 3) in ivec2 UV1;
layout(location = 4) in ivec2 UV2;
#ifdef GLINT_SPECIAL
layout(location = 5) in vec2 UV3;
#endif
layout(location = 6) in vec3 Normal;

#ifndef OIT_ALPHA_ONLY
uniform sampler2D Sampler1;
uniform sampler2D Sampler2;

layout(location = 0) out float sphericalVertexDistance;
layout(location = 1) out float cylindricalVertexDistance;
#endif
layout(location = 2) out vec4 vertexColor;
#ifndef OIT_ALPHA_ONLY
layout(location = 3) out vec4 lightMapColor;
layout(location = 4) out vec4 overlayColor;
#endif

layout(location = 5) out vec2 texCoord0;
#ifdef GLINT
layout(location = 6) out vec2 texCoordGlint;
#endif
layout(location = 7) out vec3 vPos;
layout(location = 8) out vec4 vNearPos;
layout(location = 9) flat out vec4 vTint;

// Red and green of the tint of a face that shines by itself, whose blue is the share of its light that depends on no direction
const vec2 SHINE_TINT = vec2(254., 253.);

void main() {
    gl_Position = ProjMat * ModelViewMat * vec4(Position, 1.0);

    #ifndef OIT_ALPHA_ONLY
    sphericalVertexDistance = fog_spherical_distance(Position);
    cylindricalVertexDistance = fog_cylindrical_distance(Position);
    #endif
    vertexColor = minecraft_mix_light(Light0_Direction, Light1_Direction, Normal, Color);
    if (all(lessThan(abs(Color.rg * 255. - SHINE_TINT), vec2(.5)))) {
        vec4 lit = minecraft_mix_light(Light0_Direction, Light1_Direction, Normal, vec4(1.));
        vertexColor = mix(lit, vec4(1.), Color.b);
    }
    #ifndef OIT_ALPHA_ONLY
    lightMapColor = sample_lightmap(Sampler2, UV2);
    overlayColor = texelFetch(Sampler1, UV1, 0);
    #endif

    texCoord0 = UV0;
    #ifdef GLINT
    #ifdef GLINT_SPECIAL
    texCoordGlint = (TextureMat * vec4(UV3, 0.0, 1.0)).xy;
    #else
    texCoordGlint = (TextureMat * vec4(UV0, 0.0, 1.0)).xy;
    #endif
    #endif

    vPos = Position;
    // Kept as a vec4: the perspective divide must happen after interpolation to stay linear.
    vNearPos = inverse(ProjMat * ModelViewMat) * gl_Position.xyww;
    vTint = Color;
}
"""


def shine_tint(share: float) -> int:
	""" Tint of an item model whose faces shine by themselves, from 0, lit by the game alone, to 1, as bright as their texture. """
	return 254 << 16 | 253 << 8 | round(share * 255)


def write_shaders() -> None:
	""" Register the vanilla core/item shader override under minecraft. """
	minecraft = Mem.ctx.assets["minecraft"]
	minecraft.fragment_shaders["core/item"] = FragmentShader(ITEM_FSH)
	minecraft.vertex_shaders["core/item"] = VertexShader(ITEM_VSH)

