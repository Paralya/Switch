""" The badges of the prestige as items, and the rainbow of the last one, whose colours slide along it there and in every text. """
# Imports
import colorsys
from itertools import product

import stouputils as stp
from beet import FragmentShader, ItemModel, Model, Texture
from PIL import Image
from stewbeet import Mem

from ...datapack.prestige.definitions import RANKS

# Constants
BADGE_SIDE: int = 32
""" Pixels of the square each badge is centred in, so that they all share one scale. """

SLIDING_BITS: tuple[int, int, int] = (1, 2, 3)
SLIDING_ALPHA: int = 253
""" What tells a pixel whose hue slides, in `prestige_10.png` and in its glyph: the last two bits of its red, green and blue, and its alpha. """

SLIDE_TICKS: int = 48
SLIDE_FRAMES: int = 24
""" Ticks the colours take to go around once, and frames an item shows of it, each one melting into the next. """

TEXT_FSH: str = f"""#version 330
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

const ivec4 SLIDING = ivec4({", ".join(map(str, (*SLIDING_BITS, SLIDING_ALPHA)))});
const float SLIDES_PER_DAY = {24000 // SLIDE_TICKS}.0;
""" + """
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
"""
""" The `core/text` of Minecraft 26.4 with `slide`: rebase it on the new vanilla file at each update. """


# Functions
def write_badges() -> None:
	""" Register the badge of each level as an item, thick like a sword in the hand, and the shader that moves the last one in a text. """
	assets = Mem.ctx.assets[Mem.ctx.project_id]
	for rank in RANKS:
		badge: Image.Image = Image.open(f"{stp.get_root_path(__file__, go_up=3)}/assets/textures/switch_badges/prestige_{rank}.png").convert("RGBA")
		square: Image.Image = Image.new("RGBA", (BADGE_SIDE, BADGE_SIDE))
		square.paste(badge, ((BADGE_SIDE - badge.width) // 2, (BADGE_SIDE - badge.height) // 2))
		name: str = f"prestige/badge_{rank}"
		model: str = f"{Mem.ctx.project_id}:item/{name}"
		assets.textures[f"item/{name}"] = sliding_texture(square)
		assets.models[f"item/{name}"] = Model({"parent": "minecraft:item/generated", "textures": {"layer0": model}})
		assets.item_models[name] = ItemModel({"model": {"type": "minecraft:model", "model": model}})

	Mem.ctx.assets["minecraft"].fragment_shaders["core/text"] = FragmentShader(TEXT_FSH)


def sliding_texture(picture: Image.Image) -> Texture:
	""" The picture as it is, or animated when some of its pixels slide. """
	frames: list[Image.Image] = [slid(picture, frame / SLIDE_FRAMES) for frame in range(SLIDE_FRAMES)]
	if frames[0].tobytes() == picture.tobytes():
		return Texture(picture)

	strip: Image.Image = Image.new("RGBA", (picture.width, picture.height * SLIDE_FRAMES))
	for index, frame in enumerate(frames):
		strip.paste(frame, (0, index * picture.height))
	return Texture(strip, mcmeta={"animation": {"frametime": SLIDE_TICKS // SLIDE_FRAMES, "interpolate": True}})


def slid(picture: Image.Image, part: float) -> Image.Image:
	""" The picture once the hue of its sliding pixels has gone `part` of the way around, those pixels made opaque. """
	moved: Image.Image = picture.copy()
	for place in product(range(picture.width), range(picture.height)):
		pixel = picture.getpixel(place)
		assert isinstance(pixel, tuple)
		red, green, blue, alpha = pixel
		if alpha == SLIDING_ALPHA and (red & 3, green & 3, blue & 3) == SLIDING_BITS:
			hue, saturation, value = colorsys.rgb_to_hsv(red / 255, green / 255, blue / 255)
			color: tuple[float, float, float] = colorsys.hsv_to_rgb((hue - part) % 1, saturation, value)
			moved.putpixel(place, (*(round(255 * channel) for channel in color), 255))
	return moved

