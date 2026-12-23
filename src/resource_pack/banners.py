""" Looks of the banners that name the groups of a competitive session: their own patterns, the badge telling a player where they stand, and the flags of the signs. """
# Imports
import stouputils as stp
from beet import ItemModel, Model, Texture
from PIL import Image
from stewbeet import JsonDict, Mem

from ..datapack.competitive.definitions import GROUPS

# Constants
PATTERNS: dict[str, tuple[str, ...]] = {
	"star": (
		".......##.......",
		".......##.......",
		"......####......",
		"......####......",
		".....######.....",
		"################",
		".##############.",
		"..############..",
		"...##########...",
		"....########....",
		"....########....",
		"...##########...",
		"...####..####...",
		"..###......###..",
		"..##........##..",
		"................",
	),
	"snowflake": (
		".......##.......",
		".....#.##.#.....",
		"......####......",
		"..##...##...##..",
		"..###..##..###..",
		"....##.##.##....",
		".#...######...#.",
		"################",
		"################",
		".#...######...#.",
		"....##.##.##....",
		"..###..##..###..",
		"..##...##...##..",
		"......####......",
		".....#.##.#.....",
		".......##.......",
	),
	"bolt": (
		"........#####...",
		".......#####....",
		"......#####.....",
		".....#####......",
		"....#####.......",
		"...##########...",
		"..##########....",
		"......#####.....",
		".....#####......",
		".....####.......",
		"....####........",
		"....###.........",
		"...###..........",
		"...##...........",
		"..##............",
		"................",
	),
	"moon": (
		"......#####.....",
		"....#####.......",
		"...#####........",
		"..#####.........",
		"..#####.........",
		".#####..........",
		".#####..........",
		".#####..........",
		".######.........",
		".######.........",
		"..######........",
		"..########...##.",
		"...############.",
		"....##########..",
		"......######....",
		"................",
	),
	"heart": (
		"................",
		"..####....####..",
		".######..######.",
		"################",
		"################",
		"################",
		"################",
		".##############.",
		".##############.",
		"..############..",
		"...##########...",
		"....########....",
		".....######.....",
		"......####......",
		".......##.......",
		"................",
	),
}
SHEET: int = 64
FACES: tuple[tuple[int, int], ...] = ((3, 12), (24, 12))
""" Where a pattern sits on the front of the flag and on its back, in the sheet the game wraps around a banner. """

BADGES: dict[str, tuple[tuple[int, int, int], tuple[str, ...]]] = {
	"mine": ((31, 168, 60), (
		".......",
		".....#.",
		"....##.",
		".#.##..",
		".###...",
		"..#....",
		".......",
	)),
	"asked": ((224, 146, 0), (
		".......",
		".......",
		".......",
		".#.#.#.",
		".......",
		".......",
		".......",
	)),
	"full": ((196, 36, 52), (
		".......",
		".#...#.",
		"..#.#..",
		"...#...",
		"..#.#..",
		".#...#.",
		".......",
	)),
}
""" Tile and white glyph of each status that has a badge. """


# Functions
def write_banner_looks() -> None:
	""" Register the patterns, then two item models per dye: the vanilla banner under the badge of its status, and the flag alone. """
	ns: str = Mem.ctx.project_id
	assets = Mem.ctx.assets[ns]
	for name, rows in PATTERNS.items():
		assets.textures[f"entity/banner/{name}"] = Texture(pattern_sheet(rows))

	for status, (rgb, rows) in BADGES.items():
		path: str = f"item/competitive/badge_{status}"
		assets.textures[path] = Texture(badge(rgb, rows))
		assets.models[path] = Model(stp.json_dump({
			"parent": "minecraft:item/generated", "textures": {"layer0": f"{ns}:{path}"},
			"display": {"gui": {"translation": [0, 0, 20]}},
		}))

	badges: JsonDict = {
		"type": "minecraft:select", "property": "minecraft:custom_model_data",
		"cases": [{"when": status, "model": {"type": "minecraft:model", "model": f"{ns}:item/competitive/badge_{status}"}} for status in BADGES],
		"fallback": {"type": "minecraft:empty"},
	}
	still: JsonDict = {"left_rotation": [0, 0, 0, 1], "right_rotation": [0, 0, 0, 1]}
	for color in {group.color for group in GROUPS}:
		banner: JsonDict = {
			"type": "minecraft:special", "base": "minecraft:item/template_banner", "model": {"type": "minecraft:banner", "color": color},
			"transformation": {**still, "scale": [2 / 3, -2 / 3, -2 / 3], "translation": [0.5, 0, 0.5]},
		}
		assets.item_models[f"competitive/banner/{color}"] = ItemModel(stp.json_dump({"model": {"type": "minecraft:composite", "models": [banner, badges]}}))

		# A wall banner has no pole. Its 40 pixels hang from 20.5 above its origin, 9 behind it, and its template halves it
		size: float = 2 * 16 / 40
		flag: JsonDict = {
			**banner, "model": {"type": "minecraft:banner", "color": color, "attachment": "wall"},
			"transformation": {**still, "scale": [size, -size, -size], "translation": [0.5, 0.5 - size * 0.5 / 16, 0.5 + size * 9 / 16]},
		}
		assets.item_models[f"competitive/flag/{color}"] = ItemModel(stp.json_dump({"model": flag}))


def pattern_sheet(rows: tuple[str, ...]) -> Image.Image:
	""" The mask the game dyes, its rim a little darker as on the vanilla ones. """
	image: Image.Image = Image.new("RGBA", (SHEET, SHEET))
	pixels: set[tuple[int, int]] = {(x, y) for y, row in enumerate(rows) for x, pixel in enumerate(row) if pixel == "#"}
	for x, y in pixels:
		inside: bool = {(x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)} <= pixels
		tone: int = 255 if inside else 228
		for left, top in FACES:
			image.putpixel((left + x, top + y), (tone, tone, tone, 255))
	return image


def badge(rgb: tuple[int, int, int], rows: tuple[str, ...]) -> Image.Image:
	""" A tile with cut corners, at the top right of the slot since the count takes the bottom. """
	image: Image.Image = Image.new("RGBA", (16, 16))
	last: int = len(rows) - 1
	for y, row in enumerate(rows):
		for x, pixel in enumerate(row):
			if x not in (0, last) or y not in (0, last):
				image.putpixel((16 - len(row) + x, y), (255, 255, 255, 255) if pixel == "#" else (*rgb, 255))
	return image

