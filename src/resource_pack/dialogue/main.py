""" Fonts of the dialogue box of the lobby: the pictures all characters share, those of each one, and the default font lowered to each row of text. """
# Imports
import functools
import math

import stouputils as stp
from beet import Font, Texture
from beet.contrib.vanilla import Vanilla
from PIL import Image, ImageColor, ImageDraw
from stewbeet import JsonDict, Mem

from ...datapack.lobby.npc.definitions import NPCS, Npc
from ..intro.text import Glyph
from .layout import (
	ARROW,
	BLINK,
	BOX,
	BOX_ASCENT,
	BOX_HEIGHT,
	BOX_WIDTH,
	CLOSE_TICKS,
	CLOSING,
	FACE,
	LIFTS,
	MARKERS,
	OPEN_TICKS,
	OPENING,
	OWN,
	ROW_HEIGHT,
	ROWS,
	SHARED,
	SPACES,
	STILL,
	TAB,
	TALK,
	TEXT_Y,
	TURN,
	Strip,
)
from .panel import EDGE, HEAT, arrow, marker, panel, turn

type Point = tuple[int, int]

# Constants
FACE_BACK: str = "#12386E"
NAME_COLOR: str = "#E2FBFF"
SCALE: int = 5
""" Pixels of the box in one of a skin. """


# Functions
def write_dialogue_box(glyphs: dict[str, Glyph]) -> None:
	ns: str = Mem.ctx.project_id
	pictures: dict[str, list[Image.Image]] = {
		BOX.name: [panel(tick) for tick in range(BOX.frames)],
		TURN.name: [turn(tick) for tick in range(TURN.frames)],
		ARROW.name: [arrow(frame) for frame in range(ARROW.frames)],
		MARKERS[0].name: [marker(frame) for frame in range(MARKERS[0].frames)],
	}
	write_font("box", SHARED, pictures)
	for npc in NPCS:
		write_font(npc.key, OWN, draw_npc(npc, glyphs))

	vanilla: Font = Vanilla(ctx=Mem.ctx).mount("assets/minecraft/font").assets.fonts["minecraft:include/default"]
	letters: list[JsonDict] = [provider for provider in vanilla.data["providers"] if provider["type"] == "bitmap"]
	for row in range(ROWS):
		down: int = TEXT_Y + ROW_HEIGHT * row - BOX_ASCENT + 7
		Mem.ctx.assets[ns].fonts[f"dialogue/row_{row}"] = Font(stp.json_dump({"providers": [
			{"type": "space", "advances": {" ": 4}},
			*(provider | {"ascent": provider["ascent"] - down} for provider in letters),
		]}))


def write_font(name: str, strips: tuple[Strip, ...], pictures: dict[str, list[Image.Image]]) -> None:
	""" Register a font with the strips, whose pictures are given by their name. """
	ns: str = Mem.ctx.project_id
	for key, frames in pictures.items():
		Mem.ctx.assets[ns].textures[f"font/dialogue/{name}/{key}"] = Texture(sheet(next(strip for strip in strips if strip.name == key), frames))

	Mem.ctx.assets[ns].fonts[f"dialogue/{name}"] = Font(stp.json_dump({"providers": [
		{"type": "space", "advances": {char: advance for advance, char in SPACES.items()}},
		*({
			"type": "bitmap", "file": f"{ns}:font/dialogue/{name}/{strip.name}.png", "height": strip.height, "ascent": BOX_ASCENT - strip.y,
			"chars": [strip.chars(frame) for frame in range(strip.frames)],
		} for strip in strips),
	]}))


def sheet(strip: Strip, frames: list[Image.Image]) -> Image.Image:
	""" The pictures one under the other, each part keeping its full width thanks to a last column too faint to be drawn. """
	image: Image.Image = Image.new("RGBA", (strip.width, strip.height * strip.frames))
	for part in range(1, strip.parts + 1):
		image.paste((0, 0, 0, 1), (part * strip.width // strip.parts - 1, 0, part * strip.width // strip.parts, image.height))
	for index, frame in enumerate(frames):
		image.alpha_composite(frame, (0, index * strip.height))
	return image


def draw_npc(npc: Npc, glyphs: dict[str, Glyph]) -> dict[str, list[Image.Image]]:
	skin: Image.Image = Image.open(f"{stp.get_root_path(__file__, go_up=3)}/assets/textures/npc/{npc.key}.png").convert("RGBA")
	head: Image.Image = skin.crop((8, 8, 16, 16))
	head.alpha_composite(skin.crop((40, 8, 48, 16)))
	faces: dict[int, Image.Image] = {STILL: face(head, {}, 0), BLINK: face(head, npc.blink, 0)}
	for index, lift in enumerate(LIFTS):
		faces[TALK + 2 * index] = face(head, {}, lift)
		faces[TALK + 2 * index + 1] = face(head, npc.mouth, lift)

	tab: Image.Image = name_tab(npc.name, glyphs)
	def whole(tick: int, flash: float = 0) -> Image.Image:
		""" The box with its character, on the canvas of its opening. """
		canvas: Image.Image = Image.new("RGBA", (OPENING.width, OPENING.height))
		for picture, x, y in ((panel(tick, flash), 0, 0), (faces[STILL], FACE.x, FACE.y), (tab, TAB.x, TAB.y)):
			canvas.alpha_composite(picture, (x - OPENING.x, y - OPENING.y))
		return canvas

	lit: Image.Image = whole(0, flash=1)
	return {
		TAB.name: [tab],
		FACE.name: [faces[frame] for frame in range(FACE.frames)],
		OPENING.name: [twisted(whole(tick), smooth((tick + 1) / (OPEN_TICKS + 1))) for tick in range(OPEN_TICKS)],
		CLOSING.name: [twisted(lit, 1 - smooth((tick + 1) / (CLOSE_TICKS + 1))) for tick in range(CLOSE_TICKS)],
	}


def face(head: Image.Image, changed: dict[Point, str], lift: int) -> Image.Image:
	""" A head in its frame.

	Args:
		lift: Pixels it goes up by.
	"""
	head = head.copy()
	for place, color in changed.items():
		head.putpixel(place, ImageColor.getrgb(color))

	image: Image.Image = Image.new("RGBA", (FACE.width, FACE.height))
	draw = ImageDraw.Draw(image)
	draw.rounded_rectangle((0, 0, FACE.width - 1, FACE.height - 1), 2, fill=EDGE)
	draw.rectangle((1, 1, FACE.width - 2, FACE.height - 2), fill=HEAT[1])
	draw.rectangle((2, 2, FACE.width - 3, FACE.height - 3), fill=HEAT[2])

	inside: Image.Image = Image.new("RGBA", (8 * SCALE, 8 * SCALE), FACE_BACK)
	inside.paste(head.resize(inside.size, Image.Resampling.NEAREST), (0, -lift))
	image.paste(inside, (3, 3))
	return image


def name_tab(name: str, glyphs: dict[str, Glyph]) -> Image.Image:
	image: Image.Image = Image.new("RGBA", (TAB.width, TAB.height))
	draw = ImageDraw.Draw(image)
	right: int = sum(glyphs[char].advance for char in name) + 11
	draw.rounded_rectangle((0, 0, right, 14), 1, fill=EDGE)
	draw.rectangle((1, 1, right - 1, 13), fill=HEAT[2])
	draw.rectangle((2, 2, right - 2, 12), fill=FACE_BACK)

	x: int = 6
	for glyph in map(glyphs.__getitem__, name):
		image.paste(ImageColor.getrgb(NAME_COLOR), (x, 11 - glyph.ascent), glyph.image)
		x += glyph.advance
	return image


def smooth(x: float) -> float:
	return x * x * (3 - 2 * x)


def twisted(canvas: Image.Image, opened: float) -> Image.Image:
	""" The box partly swallowed by its own centre, 1 being fully open. """
	image: Image.Image = Image.new("RGBA", canvas.size)
	source, target = canvas.load(), image.load()
	assert source is not None and target is not None
	for place, origin in twist(opened):
		target[place] = source[origin]
	return image


@functools.cache
def twist(opened: float) -> list[tuple[Point, Point]]:
	""" Where each pixel of the opening comes from: the closer to the centre, the more it shrinks and turns. """
	center_x, center_y = BOX_WIDTH // 2 - OPENING.x, BOX_HEIGHT // 2 - OPENING.y
	moves: list[tuple[Point, Point]] = []
	for y in range(OPENING.height):
		for x in range(OPENING.width):
			far: float = math.hypot(x - center_x, y - center_y) + 1e-6
			reach: float = far / max(opened ** (1 + 14 / (far + 14)), 1e-3)
			angle: float = math.atan2(y - center_y, x - center_x) - (1 - opened) * 3.2 * math.exp(-far / 60)
			origin: Point = round(center_x + reach * math.cos(angle)), round(center_y + reach * math.sin(angle))
			if 0 <= origin[0] < OPENING.width and 0 <= origin[1] < OPENING.height:
				moves.append(((x, y), origin))
	return moves

