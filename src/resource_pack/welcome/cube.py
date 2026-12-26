""" The cube of the server's logo as a block of the game, with 16x16 pixels a side.

On two of its faces, the question mark gives way to a dark window where the two letters of a language stand, pixel by pixel.
"""
# Imports
from collections.abc import Iterable, Iterator
from dataclasses import dataclass
from itertools import product
from math import dist, exp
from random import Random

import stouputils as stp
from beet import ItemModel, Model, Texture
from PIL import Image
from stewbeet import Mem
from stouputils.typing import JsonDict

from ...datapack.welcome.definitions import PLACE_TICKS
from ..shaders import shine_tint
from .logo import FACE_SIDE, SIDE_GROUP, TOP_GROUP, logo_face

type Axes = tuple[int, int, int]
type Place = tuple[int, int]
""" Column and row of a pixel of a face. """
type Color = tuple[int, int, int]

# Constants
CUBE_MODEL: str = "welcome/cube"
""" Item model of the cube at the tick of the choice that its `custom_model_data` holds. """
LIT_TICKS: tuple[int, int] = (100, 101)
""" What it holds for a cube whose French letters, or English ones, come out of their window. """
FLIP_TICKS: int = 3
""" Ticks the pixels of half a face take to turn over around their letter. """

BORDER: float = 0.125
""" How far the black bars along its edges stand out of its faces, in pixels of a side, and how much of a face they hide. """
EDGE: int = 1
CORNER: int = 3
""" Pixels of wood, and of metal in the corners, that stay around a window. """
LETTERS: dict[str, tuple[str, ...]] = {
	"F": ("#####", "#    ", "#    ", "###  ", "#    ", "#    ", "#    ", "#    "),
	"R": ("#### ", "#   #", "#   #", "#### ", "# #  ", "#  # ", "#   #", "#   #"),
	"E": ("#####", "#    ", "#    ", "###  ", "#    ", "#    ", "#    ", "#####"),
	"N": ("#   #", "##  #", "##  #", "# # #", "# # #", "#  ##", "#  ##", "#   #"),
}
LETTER_PLACES: tuple[Place, Place] = ((2, 4), (9, 4))
""" Top left pixels of the two letters of a face. """

CREAM: Color = (251, 248, 237)
NIGHT: Color = (5, 12, 25)
INK: Color = (22, 14, 12)
""" Black of the lines of the logo. """
WALLS: str = "walls"
""" Picture of the sides of the letters: for each language a column asleep, then a lit one, with a row per pixel of depth. The rest is ink. """
WALL_SHADES: tuple[float, float] = (0.85, 0.5)
""" Share of the colour of a language on those sides, one pixel deep then two. """
SHINES: tuple[float, float] = (0.4, 1.0)
""" Share of the light of the wood, then of the windows and their letters, that comes from themselves. """


# Classes
@dataclass(frozen=True)
class Face:
	""" One of the six faces seen from the outside, whose picture reads from left to right and from top to bottom. """
	name: str
	""" As in the elements of a model. """
	right: Axes
	down: Axes
	inward: Axes

	def cell(self, column: int, row: int, depth: int = 0) -> Axes:
		""" The voxel at a place of the picture, `depth` pixels under the surface. """
		x, y, z = (
			(0 if right + down + inward > 0 else FACE_SIDE - 1) + column * right + row * down + depth * inward
			for right, down, inward in zip(self.right, self.down, self.inward, strict=True)
		)
		return x, y, z


SOUTH: Face = Face(name="south", right=(1, 0, 0), down=(0, -1, 0), inward=(0, 0, -1))
EAST: Face = Face(name="east", right=(0, 0, -1), down=(0, -1, 0), inward=(-1, 0, 0))
NORTH: Face = Face(name="north", right=(-1, 0, 0), down=(0, -1, 0), inward=(0, 0, 1))
WEST: Face = Face(name="west", right=(0, 0, 1), down=(0, -1, 0), inward=(1, 0, 0))
UP: Face = Face(name="up", right=(1, 0, 0), down=(0, 0, 1), inward=(0, -1, 0))
DOWN: Face = Face(name="down", right=(1, 0, 0), down=(0, 0, -1), inward=(0, 1, 0))
FACES: tuple[Face, ...] = (SOUTH, EAST, NORTH, WEST, UP, DOWN)


@dataclass(frozen=True)
class Language:
	""" A face on which a player chooses their language. """
	word: str
	glow: Color
	face: Face
	ticks: tuple[int, ...]
	""" Ticks of the choice at which each of its letters comes. """


LANGUAGES: tuple[Language, Language] = (
	Language(word="fr", glow=(61, 199, 255), face=SOUTH, ticks=PLACE_TICKS[:2]),
	Language(word="en", glow=(255, 168, 56), face=EAST, ticks=PLACE_TICKS[2:]),
)


@dataclass(frozen=True)
class Pixel:
	""" What a face shows at a place: the same place of a picture, at a height over the surface. """
	picture: str
	height: int = 0


# Functions
def write_cube() -> None:
	""" Register the item of the cube of the choice, with a model for each tick at which it changes. """
	ns: str = Mem.ctx.project_id
	assets = Mem.ctx.assets[ns]
	pictures: dict[str, Image.Image] = cube_pictures()
	for name, image in pictures.items():
		assets.textures[f"block/{CUBE_MODEL}_{name}"] = Texture(image)

	textures: dict[str, str] = {"particle": "#side", **{name: f"{ns}:block/{CUBE_MODEL}_{name}" for name in pictures}}
	tints: list[JsonDict] = [{"type": "minecraft:constant", "value": shine_tint(share)} for share in SHINES]
	entries: list[JsonDict] = []
	for tick in (0, *range(PLACE_TICKS[0], PLACE_TICKS[-1] + FLIP_TICKS), *LIT_TICKS):
		path: str = f"item/{CUBE_MODEL}_{tick}"
		assets.models[path] = Model(stp.json_dump({"textures": textures, "elements": list(cube_elements(tick))}))
		entries.append({"threshold": tick, "model": {"type": "minecraft:model", "model": f"{ns}:{path}", "tints": tints}})
	assets.item_models[CUBE_MODEL] = ItemModel(stp.json_dump({"model": {
		"type": "minecraft:range_dispatch", "property": "minecraft:custom_model_data", "entries": entries, "fallback": entries[0]["model"],
	}}))


def cube_pictures() -> dict[str, Image.Image]:
	""" The faces of the cube, those of a language once with their letters asleep and once `_lit`, then the sides of the letters. """
	side: Image.Image = logo_face(SIDE_GROUP)
	walls: Image.Image = Image.new("RGB", side.size, INK)
	pictures: dict[str, Image.Image] = {"side": side, "top": logo_face(TOP_GROUP), WALLS: walls}
	for index, language in enumerate(LANGUAGES):
		letters: set[Place] = letter_places(language.word)
		for lit, (suffix, light, glow) in enumerate((("", 0.7, 0.08), ("_lit", 1.0, 0.34))):
			face: Image.Image = side.copy()
			for place in window():
				share: float = glow * exp(-3.2 * (dist(place, (7.5, 7.5)) / FACE_SIDE) ** 2)
				face.putpixel(place, mixed(NIGHT, CREAM, light) if place in letters else mixed(NIGHT, language.glow, share))
			pictures[language.word + suffix] = face
			for depth, shade in enumerate(WALL_SHADES):
				walls.putpixel((index * 2 + lit, depth), mixed(NIGHT, language.glow, shade * light))
	return pictures


def cube_elements(tick: int) -> Iterator[JsonDict]:
	""" Elements of the model of the cube at a tick of the choice, or at one of LIT_TICKS. """
	spoken: dict[Face, int] = {language.face: index for index, language in enumerate(LANGUAGES)}
	last: Place = (FACE_SIDE - 1, FACE_SIDE - 1)
	for face in FACES:
		if face in spoken:
			index: int = spoken[face]
			yield from relief(face, language_pixels(index, tick), index * 2 + (tick == LIT_TICKS[index]))
		else:
			yield element(face.name, face.cell(0, 0), face.cell(*last), "top" if face in (UP, DOWN) else "side", (0, 0), last)
	yield from bars()


def bars() -> Iterator[JsonDict]:
	""" The twelve black bars. Lines painted on the faces would be half as wide around the cube as between two faces. """
	sides: tuple[tuple[float, float], ...] = ((-BORDER, BORDER), (FACE_SIDE - BORDER, FACE_SIDE + BORDER))
	ink: JsonDict = {"uv": [FACE_SIDE - 1, FACE_SIDE - 1, FACE_SIDE, FACE_SIDE], "texture": f"#{WALLS}", "tintindex": 1}
	for axis, first, second in product(range(3), sides, sides):
		spans: list[tuple[float, float]] = [first, second]
		spans.insert(axis, (-BORDER, FACE_SIDE + BORDER))
		yield {"from": [low for low, _ in spans], "to": [high for _, high in spans], "faces": {face.name: ink for face in FACES}}


def language_pixels(index: int, tick: int) -> dict[Place, Pixel]:
	""" What the face of a language shows. The pixels of each half turn over from the middle of its letter outwards, a little at random. """
	language: Language = LANGUAGES[index]
	letters: set[Place] = letter_places(language.word)
	chance = Random(index)
	is_lit: bool = tick == LIT_TICKS[index]
	pixels: dict[Place, Pixel] = {(column, row): Pixel("side") for column in range(FACE_SIDE) for row in range(FACE_SIDE)}
	for column, row in sorted(window()):
		half: int = column * 2 // FACE_SIDE
		away: float = dist((column, row), (3.5 + half * FACE_SIDE / 2, 7.5)) / 7
		if tick < language.ticks[half] + int(FLIP_TICKS * min(0.75 * away + 0.25 * chance.random(), 0.99)):
			continue
		height: int = int(is_lit) if (column, row) in letters else -1
		pixels[column, row] = Pixel(language.word + ("_lit" if is_lit else ""), height)
	return pixels


def window() -> set[Place]:
	""" Places of a face that can open, inside its wooden edge and its metal corners. """
	def inset(axis: int) -> int:
		return min(axis, FACE_SIDE - 1 - axis)
	return {
		(column, row) for column in range(FACE_SIDE) for row in range(FACE_SIDE)
		if min(inset(column), inset(row)) >= EDGE and max(inset(column), inset(row)) >= CORNER
	}


def letter_places(word: str) -> set[Place]:
	return {
		(left + column, top + row)
		for letter, (left, top) in zip(word.upper(), LETTER_PLACES, strict=True)
		for row, line in enumerate(LETTERS[letter]) for column, mark in enumerate(line) if mark == "#"
	}


def relief(face: Face, pixels: dict[Place, Pixel], walls: int) -> Iterator[JsonDict]:
	""" Elements of a face whose pixels stand at several heights: their fronts, then the sides that show.

	Args:
		walls: Column of the picture of the sides of its letters.
	"""
	for pixel in sorted(set(pixels.values()), key=repr):
		for first, last in rectangles(place for place, other in pixels.items() if other == pixel):
			yield element(face.name, face.cell(*first, -pixel.height), face.cell(*last, -pixel.height), pixel.picture, first, last)

	for place, pixel in pixels.items():
		for x, y in ((1, 0), (-1, 0), (0, 1), (0, -1)):
			beside: Pixel = pixels.get((place[0] + x, place[1] + y), pixel)
			inward: Axes = moved(moved((0, 0, 0), face.right, -x), face.down, -y)
			side: Face = next(other for other in FACES if other.inward == inward)
			for depth in range(pixel.height - beside.height):
				cell: Axes = face.cell(*place, depth - pixel.height)
				picture, color = (pixel.picture, place) if pixel.picture == "side" else (WALLS, (walls, depth))
				yield element(side.name, cell, cell, picture, color, color)


def element(side: str, first: Axes, last: Axes, picture: str, top_left: Place, bottom_right: Place) -> JsonDict:
	""" The face looking to a side of the box between two voxels, which shows a rectangle of a picture. """
	uv: tuple[int, ...] = (*top_left, bottom_right[0] + 1, bottom_right[1] + 1)
	return {
		"from": [min(axis) for axis in zip(first, last, strict=True)],
		"to": [max(axis) + 1 for axis in zip(first, last, strict=True)],
		"faces": {side: {"uv": uv, "texture": f"#{picture}", "tintindex": int(picture not in ("side", "top"))}},
	}


def rectangles(places: Iterable[Place]) -> Iterator[tuple[Place, Place]]:
	""" Cut a shape into rectangles, given by their first and last place.

	>>> list(rectangles([(0, 0), (1, 0), (0, 1), (1, 1), (0, 2)]))
	[((0, 0), (1, 1)), ((0, 2), (0, 2))]
	"""
	left: set[Place] = set(places)
	while left:
		row, column = min((row, column) for column, row in left)
		right: int = next(end for end in range(column, FACE_SIDE) if (end + 1, row) not in left)
		bottom: int = next(end for end in range(row, FACE_SIDE) if any((place, end + 1) not in left for place in range(column, right + 1)))
		left -= {(place, line) for place in range(column, right + 1) for line in range(row, bottom + 1)}
		yield (column, row), (right, bottom)


def moved(cell: Axes, step: Axes, count: int) -> Axes:
	x, y, z = (axis + move * count for axis, move in zip(cell, step, strict=True))
	return x, y, z


def mixed(first: Color, second: Color, share: float) -> Color:
	red, green, blue = (round(a + (b - a) * share) for a, b in zip(first, second, strict=True))
	return red, green, blue

