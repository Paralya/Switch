""" Items that the scenes of the welcome show and the game does not have, each with a model of its own. """
# Imports
from math import cos, radians, sin
from random import Random

import stouputils as stp
from beet import ItemModel, Model, Texture
from beet.contrib.vanilla import Vanilla
from PIL import Image, ImageColor, ImageOps
from stewbeet import Mem
from stouputils.typing import JsonDict

# Constants
type Corner = tuple[float, float, float]
type Area = tuple[float, float, float, float]
""" Part of a texture that a face shows: left, top, right and bottom, out of 16. """

PILLAR: str = "welcome/pillar"
""" A bedrock pillar of Pillars of Fortune, centered on its middle: one display shows it whole, where a block display shows one block. """
PILLAR_HEIGHT: int = 31
MODEL_HEIGHT: int = 3
""" Blocks that a model can cover at most: the display stretches it to the height of the pillar. """

WATER: str = "welcome/water"
""" A block of water, which no block display draws. """
WATER_COLOR: int = 0x3F76E4

HORNS: str = "welcome/horns"
""" Horns to wear on the head, whose name ends with how far they are out of it, in pixels of the skin. """
HORN_LENGTH: int = 9
HORN_PARTS: tuple[tuple[int, int, int], ...] = ((3, 5, 9), (2, 2, 5), (1, 0, 2))
""" Width of each part of a horn, from the head to the tip, with the first row of the texture it shows and the one after its last. """
HORN_FOOT: Corner = (2.7, 12, 6.5)
""" Where a horn leaves the head, from its middle across. The top of the head is at 12, the face at 4. """
HORN_LEAN: float = 34
HORN_BEND: float = 32
""" Degrees that a horn leans outwards at its foot, and that each part turns back from the one under it. """
HORN_COLORS: tuple[str, ...] = ("#2a0710", "#56101a", "#8c1a22", "#c22a26", "#ea4a30", "#ff8a55")
HORN_ROWS: tuple[str, ...] = ("555", "444", "433", "433", "322", "432", "321", "321", "210", "210")
""" Colours of a horn, row by row from its tip: a part shows as many columns as it is wide. """


# Functions
def write_stage_items() -> None:
	ns: str = Mem.ctx.project_id
	textures = Mem.ctx.assets[ns].textures
	textures[f"item/{PILLAR}"] = Texture(pillar_texture())
	textures[f"item/{HORNS}"] = Texture(horn_texture())

	whole: Area = (0, 0, 16, 16)
	pillar: JsonDict = box((0, 8 - 8 * MODEL_HEIGHT, 0), (16, 8 + 8 * MODEL_HEIGHT, 16), side=whole, top=(0, 0, 16, 16 / PILLAR_HEIGHT))
	write_item(PILLAR, f"{ns}:item/{PILLAR}", [pillar])
	write_item(WATER, "minecraft:block/water_still", [box((0, 0, 0), (16, 14.2, 16), side=whole, top=whole)], tint=WATER_COLOR)
	for length in range(1, HORN_LENGTH + 1):
		write_item(f"{HORNS}_{length}", f"{ns}:item/{HORNS}", [*horn(length, side=1), *horn(length, side=-1)])


def write_item(name: str, texture: str, elements: list[JsonDict], tint: int = 0xFFFFFF) -> None:
	""" Register an item, and its model: on a head, each of its units is a pixel of the skin. """
	ns: str = Mem.ctx.project_id
	assets = Mem.ctx.assets[ns]
	assets.models[f"item/{name}"] = Model(stp.json_dump({
		"textures": {"particle": "#skin", "skin": texture},
		"elements": elements,
		"display": {"head": {"scale": [1.6, 1.6, 1.6]}},
	}))
	assets.item_models[name] = ItemModel(stp.json_dump({
		"model": {"type": "minecraft:model", "model": f"{ns}:item/{name}", "tints": [{"type": "minecraft:constant", "value": tint}]},
	}))


def box(start: Corner, end: Corner, side: Area, top: Area) -> JsonDict:
	""" A box without its bottom. """
	areas: dict[str, Area] = {**dict.fromkeys(("north", "east", "south", "west"), side), "up": top}
	return {
		"from": start, "to": end,
		"faces": {face: {"uv": area, "texture": "#skin", "tintindex": 0} for face, area in areas.items()},
	}


def horn(length: int, side: int) -> list[JsonDict]:
	""" Boxes of a horn that is out of the head by some pixels, its tip first.

	Args:
		side: 1 or -1, the half of the head it grows on.
	"""
	across, up, depth = HORN_FOOT
	across = 8 + side * across
	lean: float = HORN_LEAN
	boxes: list[JsonDict] = []
	for width, first, last in HORN_PARTS:
		shown: int = min(last, length) - first
		if shown <= 0:
			continue

		# Each part starts a pixel inside the one under it, or the bend would show a gap
		part: JsonDict = box(
			(across - width / 2, up - 1, depth - width / 2), (across + width / 2, up + shown, depth + width / 2),
			side=(0, first, width, first + shown + 1), top=(0, first, width, first + width),
		)
		boxes.append({**part, "rotation": {"origin": [across, up, depth], "z": -side * lean}})
		across += side * shown * sin(radians(lean))
		up += shown * cos(radians(lean))
		lean -= HORN_BEND
	return boxes


def horn_texture() -> Image.Image:
	texture: Image.Image = Image.new("RGB", (16, 16))
	for y, row in enumerate(HORN_ROWS):
		for x, color in enumerate(row):
			texture.putpixel((x, y), ImageColor.getrgb(HORN_COLORS[int(color)]))
	return texture


def pillar_texture() -> Image.Image:
	""" Bedrock blocks on top of each other, each mirrored or not at random as the game does. """
	file: str = "block/bedrock"
	bedrock: Image.Image = Vanilla(ctx=Mem.ctx).mount(f"assets/minecraft/textures/{file}.png").assets.textures[f"minecraft:{file}"].image.convert("RGB")
	chance = Random(PILLAR_HEIGHT)
	texture: Image.Image = Image.new("RGB", (bedrock.width, bedrock.height * PILLAR_HEIGHT))
	for block in range(PILLAR_HEIGHT):
		texture.paste(chance.choice((bedrock, ImageOps.mirror(bedrock))), (0, bedrock.height * block))
	return texture

