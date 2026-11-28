""" Icons of the 13 lobby jumps, two per jump: a four-pointed star, dim and hollow while the jump is to do, lit and faceted once done.

The two states differ by brightness and facets besides hue, so they read apart without colour vision.
`player/setup_lobby_jumps` picks `{ns}:jump/<key>_todo` or `{ns}:jump/<key>_done` from the jump's advancement.
"""
# Imports
import colorsys
import math

import stouputils as stp
from beet import ItemModel, Model, Texture
from PIL import Image
from stewbeet import JsonDict, Mem

COLORS: dict[str, tuple[int, int, int]] = {
	"green": (60, 210, 116), "white": (222, 230, 240), "blue": (46, 134, 240), "yellow": (250, 212, 32),
	"red": (234, 50, 68), "brown": (150, 86, 40), "purple": (156, 72, 220), "dripstone": (184, 146, 112),
	"pink": (244, 136, 184), "bricks": (190, 84, 64), "obsidian": (88, 36, 150), "duality": (204, 120, 60),
	"graviglitch": (136, 138, 146),
}
""" Midtone of each jump's star, after its lobby block and the palette of `src/recolor.py`. """

STAR: tuple[str, ...] = (
	"................",
	".......##.......",
	".......##.......",
	"......#..#......",
	"......#..#......",
	".....#....#.....",
	"..###......###..",
	".#............#.",
	".#............#.",
	"..###......###..",
	".....#....#.....",
	"......#..#......",
	"......#..#......",
	".......##.......",
	".......##.......",
	"................",
)
""" Outline of the star, `#` being its rim. """

FRAMES: int = 12
ANIMATION: JsonDict = {"frametime": 3, "interpolate": True}

PALE: tuple[int, int, int, int] = (255, 246, 222, 255)
SHADOW_HUE: tuple[float, float] = (0.68, 0.06)
LIGHT_HUE: tuple[float, float] = (0.14, 0.08)
""" Hue a tone leans toward, and by which fraction of the way: shadows turn blue, lights turn yellow. """

RIM_PIXELS: list[tuple[int, int]] = [(x, y) for y, row in enumerate(STAR) for x, pixel in enumerate(row) if pixel == "#"]
INSIDE_PIXELS: list[tuple[int, int]] = [(x, y) for y, row in enumerate(STAR) for x in range(row.find("#") + 1, row.rfind("#")) if row[x] == "."]


def write_jump_icons() -> None:
	""" Register a texture, a model and an item model for both states of every jump, each done star pulsing out of step with the others. """
	ns: str = Mem.ctx.project_id
	for index, (key, rgb) in enumerate(COLORS.items()):
		textures: dict[str, Texture] = {
			"todo": Texture(todo_star(rgb)),
			"done": Texture(done_strip(rgb, phase=index * FRAMES // len(COLORS)), mcmeta={"animation": ANIMATION}),
		}
		for state, texture in textures.items():
			name: str = f"jump/{key}_{state}"
			Mem.ctx.assets[ns].textures[f"item/{name}"] = texture
			Mem.ctx.assets[ns].models[f"item/{name}"] = Model(stp.json_dump({"parent": "minecraft:item/generated", "textures": {"layer0": f"{ns}:item/{name}"}}))
			Mem.ctx.assets[ns].item_models[name] = ItemModel(stp.json_dump({"model": {"type": "minecraft:model", "model": f"{ns}:item/{name}"}}))


def facet(x: int, y: int) -> int:
	""" 0 for the facet facing the light (top left) up to 3 for the one facing away. """
	dx, dy = x - 7.5, y - 7.5
	along, across = (dy, dx) if abs(dy) > abs(dx) else (dx, dy)
	return (across > 0) * 2 + (along > 0)


def todo_star(rgb: tuple[int, int, int]) -> Image.Image:
	image: Image.Image = Image.new("RGBA", (16, 16))
	recess: list[tuple[int, int, int, int]] = [shade(rgb, lightness, SHADOW_HUE, saturation) for lightness, saturation in ((0.17, 0.45), (0.22, 0.45), (0.25, 0.45), (0.30, 0.5))]
	rims: list[tuple[int, int, int, int]] = [shade(rgb, 0.40, SHADOW_HUE, 0.5), shade(rgb, 0.52, SHADOW_HUE, 0.55)]
	for x, y in INSIDE_PIXELS:
		image.putpixel((x, y), recess[facet(x, y)])
	for x, y in RIM_PIXELS:
		image.putpixel((x, y), rims[x + y > 15])
	return image


def done_strip(rgb: tuple[int, int, int], phase: int) -> Image.Image:
	""" The animation frames stacked from the top, starting `phase` frames into the pulse. """
	strip: Image.Image = Image.new("RGBA", (16, 16 * FRAMES))
	for frame in range(FRAMES):
		strip.paste(done_star(rgb, math.sin(2 * math.pi * (frame + phase) / FRAMES)), (0, 16 * frame))
	return strip


def done_star(rgb: tuple[int, int, int], pulse: float) -> Image.Image:
	""" The lit star at `pulse` from -1 to 1: it brightens and shows its heart tips as the pulse rises, its corner sparkles as it falls. """
	image: Image.Image = Image.new("RGBA", (16, 16))
	lightness: float = colorsys.rgb_to_hls(*(c / 255 for c in rgb))[1] + 0.08 * pulse
	tones: list[tuple[int, int, int, int]] = [
		shade(rgb, lightness + 0.18, LIGHT_HUE), shade(rgb, lightness + 0.04, LIGHT_HUE),
		shade(rgb, lightness - 0.08, SHADOW_HUE), shade(rgb, lightness - 0.18, SHADOW_HUE),
	]
	rims: list[tuple[int, int, int, int]] = [shade(rgb, max(lightness - 0.22, 0.2), SHADOW_HUE), shade(rgb, max(lightness - 0.36, 0.12), SHADOW_HUE)]

	for x, y in INSIDE_PIXELS:
		image.putpixel((x, y), tones[facet(x, y)])
	for x, y in RIM_PIXELS:
		image.putpixel((x, y), rims[x + y > 15])

	for pixel in ((7, 7), (7, 6), (6, 7)):
		image.putpixel(pixel, PALE)
	if pulse > 0:
		image.putpixel((7, 4), PALE)
		image.putpixel((4, 7), PALE)
	if pulse < 0:
		for pixel in ((4, 4), (3, 3), (13, 2), (2, 13)):
			image.putpixel(pixel, PALE)
	for pixel in ((11, 4), (4, 11)):
		image.putpixel(pixel, tones[0])
	image.putpixel((11, 11), tones[1])
	return image


def shade(rgb: tuple[int, int, int], lightness: float, hue: tuple[float, float], saturation: float = 1) -> tuple[int, int, int, int]:
	""" The colour of `rgb` at an absolute HLS lightness, its hue leaning toward `hue`. """
	h, _, s = colorsys.rgb_to_hls(*(c / 255 for c in rgb))
	target, fraction = hue
	h += ((target - h + 0.5) % 1 - 0.5) * fraction
	r, g, b = colorsys.hls_to_rgb(h % 1, min(max(lightness, 0), 1), min(s * saturation, 1))
	return (round(r * 255), round(g * 255), round(b * 255), 255)

