""" Aligned columns in chat: text padded with the pixel spaces of the font switch:community, measured in the game's own default font. """
# Imports
import functools

from ...resource_pack.intro.text import Glyph, vanilla_glyphs
from ..community.panel import space


# Functions
@functools.cache
def glyph_table() -> dict[str, Glyph]:
	return vanilla_glyphs()


def text_width(text: str) -> int:
	""" Width in pixels of the text in the default font, which the chat draws with a space of one pixel after each letter. """
	glyphs = glyph_table()
	return sum(glyphs[char].advance for char in text)


def pad_to(column: int, text: str) -> str:
	""" The spaces that bring the text up to `column` pixels, none when it is already wider. """
	return space(max(column - text_width(text), 0))

