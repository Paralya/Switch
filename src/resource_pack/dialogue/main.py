""" Fonts of the dialogue box of the lobby: the pictures of each character, the moves of the pen, and the default font lowered to each row of text. """
# Imports
import stouputils as stp
from beet import Font, Texture
from beet.contrib.vanilla import Vanilla
from PIL import Image, ImageColor, ImageDraw
from stewbeet import JsonDict, Mem

from ...datapack.lobby.npc.definitions import NPCS, Npc
from ..intro.text import Glyph
from .layout import (
	ARROW,
	BARS,
	BLINK,
	BOX,
	BOX_ASCENT,
	FACE,
	FACE_INSIDE,
	POINTS,
	ROW_HEIGHT,
	ROWS,
	SPACES,
	STILL,
	STRIPS,
	TALK,
	TEXT_Y,
	Strip,
)
from .panel import HEAT_ALPHA, NIGHT, Theme, arrow, bar, panel, point

type Point = tuple[int, int]

# Constants
SCALE: int = 5
""" Pixels of the box in one of a skin. """


# Functions
def write_dialogue_box(glyphs: dict[str, Glyph]) -> None:
	ns: str = Mem.ctx.project_id
	write_font("spaces", (), {})
	for npc in NPCS:
		write_font(npc.key, STRIPS, draw_npc(npc, glyphs, Theme.tinted(npc.color) if npc.tinted else NIGHT))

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
			"chars": [strip.char(frame) for frame in range(strip.frames)],
		} for strip in strips),
	]}))


def sheet(strip: Strip, frames: list[Image.Image]) -> Image.Image:
	""" The pictures one under the other, which keep their full width thanks to a last column too faint to be drawn. """
	image: Image.Image = Image.new("RGBA", (strip.width, strip.height * strip.frames))
	image.paste((0, 0, 0, 1), (strip.width - 1, 0, strip.width, image.height))
	for index, frame in enumerate(frames):
		image.alpha_composite(frame, (0, index * strip.height))
	return image


def draw_npc(npc: Npc, glyphs: dict[str, Glyph], theme: Theme) -> dict[str, list[Image.Image]]:
	skin: Image.Image = Image.open(f"{stp.get_root_path(__file__, go_up=3)}/assets/textures/npc/{npc.key}.png").convert("RGBA")
	head: Image.Image = skin.crop((8, 8, 16, 16))
	head.alpha_composite(skin.crop((40, 8, 48, 16)))
	faces: dict[int, Image.Image] = {STILL: face(head, {}, theme), BLINK: face(head, npc.blink, theme), TALK: face(head, npc.mouth, theme)}

	box: Image.Image = Image.new("RGBA", (BOX.width, BOX.height))
	for picture, x, y in ((panel(theme), 0, 0), (faces[STILL], FACE.x, FACE.y), (name_tab(npc.name, glyphs, theme), 4, -6)):
		box.alpha_composite(picture, (x - BOX.x, y - BOX.y))
	for index, color in enumerate(theme.heat):
		box.putpixel((index, 0), (*color, HEAT_ALPHA))
	return {
		BOX.name: [box],
		FACE.name: [faces[frame] for frame in range(FACE.frames)],
		ARROW.name: [arrow(theme)],
		BARS[0].name: [bar(theme)],
		POINTS[0].name: [point(theme)],
	}


def face(head: Image.Image, changed: dict[Point, str], theme: Theme) -> Image.Image:
	""" A head in its frame. """
	head = head.copy()
	for place, color in changed.items():
		head.putpixel(place, ImageColor.getrgb(color))

	image: Image.Image = Image.new("RGBA", (FACE.width, FACE.height))
	draw = ImageDraw.Draw(image)
	draw.rounded_rectangle((0, 0, FACE.width - 1, FACE.height - 1), 2, fill=theme.edge)
	draw.rectangle((1, 1, FACE.width - 2, FACE.height - 2), fill=theme.heat[1])
	draw.rectangle((2, 2, FACE.width - 3, FACE.height - 3), fill=theme.heat[2])

	inside: Image.Image = Image.new("RGBA", (8 * SCALE, 8 * SCALE), theme.back)
	inside.alpha_composite(head.resize(inside.size, Image.Resampling.NEAREST))
	image.paste(inside, (FACE_INSIDE[0], FACE_INSIDE[0]))
	return image


def name_tab(name: str, glyphs: dict[str, Glyph], theme: Theme) -> Image.Image:
	right: int = sum(glyphs[char].advance for char in name) + 11
	image: Image.Image = Image.new("RGBA", (right + 1, 15))
	draw = ImageDraw.Draw(image)
	draw.rounded_rectangle((0, 0, right, 14), 1, fill=theme.edge)
	draw.rectangle((1, 1, right - 1, 13), fill=theme.heat[2])
	draw.rectangle((2, 2, right - 2, 12), fill=theme.back)

	x: int = 6
	for glyph in map(glyphs.__getitem__, name):
		image.paste(theme.name, (x, 11 - glyph.ascent), glyph.image)
		x += glyph.advance
	return image

