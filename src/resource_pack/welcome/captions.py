""" Words of the first login as pictures, drawn with the letters of the game: the instructions on the lower band, then the title of each world.

A title stands in the middle of the screen and an action bar over the hotbar, where a font can neither raise nor enlarge its letters.
A picture with empty rows stands anywhere. A player without the resource pack reads the same words in plain text.
"""
# Imports
import json
from dataclasses import dataclass

import stouputils as stp
from beet import Font, Language, Texture
from PIL import Image, ImageColor
from stewbeet import Mem
from stouputils.typing import JsonDict

from ...datapack.welcome.definitions import CURTAIN_TICKS, PATIENCE, WORLDS
from ..intro.text import Glyph
from .cube import LANGUAGES

type Words = tuple[tuple[str, str], ...]
""" Texts next to each other, each with its colour. """

# Constants
CAPTION_FONT: str = "welcome/captions"
FRENCH, ENGLISH = ("#{:02x}{:02x}{:02x}".format(*language.glow) for language in LANGUAGES)

LINE_PITCH: int = 10
CAPITAL: int = 7
""" Pixels from a line to the next one, and height of a capital letter. """
GAUGE_WIDTH: int = 112
GAUGE_THICK: int = 3
EMPTY: str = "#3a3a3a"
GAUGE_STEP: int = 7
""" Pixels by which the gauge of a player who waits for another one grows. """
DOT_TICKS: int = 8
""" Ticks between two dots after the words of a loading screen. """

BAND_TOP: int = 43
""" Pixels of the interface from the bottom of the screen up to the black that hides the hotbar, its hearts and its food. """
BAND_HEIGHT: float = 0.18
""" Share of the screen that each of the two bands around the cube takes: more than BAND_TOP on the smallest interface, 240 pixels high. """
BAND_SIDE: int = 8192
""" Side of that black square, wider than any screen. """
BAND: str = "\ue000\ue001\ue002"
""" Characters that draw it around the pen, which does not move. """


# Classes
@dataclass(frozen=True)
class Caption:
	""" Lines of words shown together. """
	lines: tuple[Words, ...]
	gauge: int | None = None
	""" Pixels that are full in the gauge under the words, None without a gauge. """
	plain: Words = ()
	""" What is read without the resource pack, when it is not the first line. """

	@staticmethod
	def loading(tick: int) -> Caption:
		""" The loading screen at a tick before the curtain opens: half of its gauge is for the client to answer, half for the black after that. """
		filled: float = min(1, (tick + PATIENCE) / (PATIENCE - CURTAIN_TICKS)) + max(0, 1 + tick / CURTAIN_TICKS)
		lit: int = tick // DOT_TICKS % 4
		dots: tuple[str, str] = "." * lit, "." * (3 - lit)
		return Caption(
			lines=((
				("Chargement" + dots[0], FRENCH), (dots[1], "#000000"), ("    ", FRENCH), ("Loading" + dots[0], ENGLISH), (dots[1], "#000000"),
			),),
			gauge=round(filled / 2 * GAUGE_WIDTH),
			plain=(("Chargement", FRENCH), ("   |   ", "gray"), ("Loading", ENGLISH)),
		)


@dataclass(frozen=True)
class Sheet:
	""" Captions that stand at the same place of the screen, each drawn by a character of its own. """
	name: str
	captions: tuple[Caption, ...]
	first: int
	""" Code of the character of the first one. """
	rows: int
	empty: int
	""" Pixels of the letters in the height of a picture, then those left empty at its bottom. """
	height: int
	ascent: int
	""" As in a bitmap provider, in pixels of the text that shows it. """

	def component(self, caption: Caption, behind: str = "") -> str:
		""" Text component of a caption, for a `title` command.

		Args:
			behind: Characters drawn before its picture.
		"""
		ns: str = Mem.ctx.project_id
		drawn: JsonDict = {"text": behind + chr(self.first + self.captions.index(caption)), "font": f"{ns}:{CAPTION_FONT}", "shadow_color": 0}
		plain: list[JsonDict] = [{"text": text, "color": color} for text, color in caption.plain or caption.lines[0]]
		return with_fallback(drawn, plain)

	def provider(self, glyphs: dict[str, Glyph]) -> JsonDict:
		""" Register the pictures, one under the other, and return the font provider that reads them. """
		ns: str = Mem.ctx.project_id
		pictures: list[Image.Image] = [self.draw(caption, glyphs) for caption in self.captions]
		sheet: Image.Image = Image.new("RGBA", (max(picture.width for picture in pictures), self.rows * len(pictures)))
		for row, picture in enumerate(pictures):
			sheet.paste(picture, (0, row * self.rows))
		Mem.ctx.assets[ns].textures[f"font/welcome/{self.name}"] = Texture(sheet)
		return {
			"type": "bitmap", "file": f"{ns}:font/welcome/{self.name}.png", "height": self.height, "ascent": self.ascent,
			"chars": [chr(self.first + row) for row in range(len(pictures))],
		}

	def draw(self, caption: Caption, glyphs: dict[str, Glyph]) -> Image.Image:
		""" The words of a caption centred on each other, with the shadow the game gives to its texts. """
		widths: list[int] = [sum(glyphs[char].advance for text, _ in line for char in text) for line in caption.lines]
		picture: Image.Image = Image.new("RGBA", (max(*widths, 0 if caption.gauge is None else GAUGE_WIDTH + 1), self.rows))
		tall: int = CAPITAL + LINE_PITCH * (len(caption.lines) - (caption.gauge is None))
		top: int = (self.rows - self.empty - tall) // 2
		for row, (line, width) in enumerate(zip(caption.lines, widths, strict=True)):
			left: int = (picture.width - width) // 2
			for text, color in line:
				fill = ImageColor.getrgb(color)
				for glyph in map(glyphs.__getitem__, text):
					place: tuple[int, int] = (left, top + row * LINE_PITCH + CAPITAL - glyph.ascent)
					picture.paste(tuple(channel // 4 for channel in fill), (place[0] + 1, place[1] + 1), glyph.image)
					picture.paste(fill, place, glyph.image)
					left += glyph.advance

		if caption.gauge is not None:
			left, top = (picture.width - GAUGE_WIDTH) // 2, top + tall - (CAPITAL + GAUGE_THICK) // 2
			picture.paste(EMPTY, (left, top, left + GAUGE_WIDTH, top + GAUGE_THICK))
			picture.paste(caption.lines[0][0][1], (left, top, left + caption.gauge, top + GAUGE_THICK))
		return picture


LOADING: dict[int, Caption] = {
	tick: Caption.loading(tick) for tick in (*range(-PATIENCE, -CURTAIN_TICKS, DOT_TICKS), *range(-CURTAIN_TICKS, 1))
}
""" By the first tick at which it is shown. """
HINT: Caption = Caption(
	lines=((("Regarde une face, puis clique", FRENCH),), (("Look at a face, then click", ENGLISH),)),
	plain=(("Français : regarde à gauche", FRENCH), ("   |   ", "gray"), ("English: look right", ENGLISH)),
)
PICKED: tuple[Caption, Caption] = (
	Caption(lines=((("Français", FRENCH), (" : clique pour choisir", "#ffffff")),)),
	Caption(lines=((("English", ENGLISH), (": click to choose", "#ffffff")),)),
)
""" What to do, before a player looks at a language and while they do. """
WAITING: tuple[tuple[Caption, ...], tuple[Caption, ...]] = (
	tuple(Caption(lines=((("Préparation de ton intro", FRENCH),),), gauge=filled) for filled in range(0, GAUGE_WIDTH + 1, GAUGE_STEP)),
	tuple(Caption(lines=((("Preparing your intro", ENGLISH),),), gauge=filled) for filled in range(0, GAUGE_WIDTH + 1, GAUGE_STEP)),
)
""" For a player whose language is chosen while another one is on the way. """
MODES: tuple[tuple[Caption, Caption], ...] = tuple(
	(Caption(lines=(((world.mode[0], "#ffffff"),),)), Caption(lines=(((world.mode[1], "#ffffff"),),))) for world in WORLDS
)
RULES: tuple[tuple[Caption, Caption], ...] = tuple(
	(Caption(lines=(((world.rule[0], "#e0e0e0"),),)), Caption(lines=(((world.rule[1], "#e0e0e0"),),))) for world in WORLDS
)
""" The title and the subtitle of each world. """

BAND_SHEET: Sheet = Sheet(
	name="band", captions=(HINT, *PICKED, *WAITING[0], *WAITING[1], *dict.fromkeys(LOADING.values())),
	first=0xE100, rows=20, empty=0, height=40, ascent=-23,
)
MODE_SHEET: Sheet = Sheet(
	name="modes", captions=tuple(dict.fromkeys(caption for pair in MODES for caption in pair)), first=0xE200, rows=32, empty=22, height=24, ascent=23,
)
RULE_SHEET: Sheet = Sheet(
	name="rules", captions=tuple(dict.fromkeys(caption for pair in RULES for caption in pair)), first=0xE300, rows=52, empty=42, height=52, ascent=49,
)
""" A letter of the band is as large as one of a subtitle, a letter of a mode three quarters of one of a title. """


# Functions
def write_captions(glyphs: dict[str, Glyph]) -> None:
	""" Register the font of the pictures, and the text that shows them to a player who has the resource pack. """
	ns: str = Mem.ctx.project_id
	assets = Mem.ctx.assets[ns]
	assets.textures["font/welcome/ink"] = Texture(Image.new("RGB", (1, 1)))
	assets.fonts[CAPTION_FONT] = Font(stp.json_dump({"providers": [
		{"type": "space", "advances": {BAND[0]: -BAND_SIDE // 2, BAND[2]: -BAND_SIDE // 2 - 1}},
		{"type": "bitmap", "file": f"{ns}:font/welcome/ink.png", "height": BAND_SIDE, "ascent": BAND_TOP - 65, "chars": [BAND[1]]},
		*(sheet.provider(glyphs) for sheet in (BAND_SHEET, MODE_SHEET, RULE_SHEET)),
	]}))
	assets.languages["en_us"] = Language({f"{ns}.welcome.picture": "%2$s"})


def band_text(caption: Caption | None) -> str:
	""" Component of an action bar that covers the hotbar in black, with a caption on it or alone. """
	if caption:
		return BAND_SHEET.component(caption, behind=BAND)
	return with_fallback({"text": BAND, "font": f"{Mem.ctx.project_id}:{CAPTION_FONT}", "shadow_color": 0}, [])


def with_fallback(drawn: JsonDict, plain: list[JsonDict]) -> str:
	return json.dumps(
		{"translate": f"{Mem.ctx.project_id}.welcome.picture", "fallback": "%1$s", "with": [["", *plain], drawn]}, ensure_ascii=False,
	)

