""" Where everything stands in the dialogue box of the lobby, and the characters that draw it.

The box is an action bar: every picture is a character of a font, drawn over the ones before it, and the text is written on top by the game.
Each piece brings the pen back to the left edge of the box, so that nothing moves when one of them comes or goes.
"""
# Imports
from dataclasses import dataclass

# Constants
BOX_WIDTH: int = 250
BOX_HEIGHT: int = 61
BOX_ASCENT: int = 17
""" Pixels of the box over the line an action bar is written on. """

ROWS: int = 3
ROW_HEIGHT: int = 11
TEXT_X: int = 58
TEXT_Y: int = 14
ROW_WIDTHS: tuple[int, ...] = (186, 186, 166)
""" Room of each row, the last one leaving some to the arrow. """
CHOICE_INDENT: int = 9
""" Pixels before the text of a choice, for its marker. """

LOOP_TICKS: int = 152
OPEN_TICKS: int = 12
CLOSE_TICKS: int = 10
TURN_TICKS: int = 16
""" Pictures of the box at rest, of its opening, of its closing, and of the flash when a page turns: one a tick. """

STILL, BLINK, TALK = 0, 1, 2
""" Pictures of a face: at rest, eyes closed, then the first of those that talk. """
LIFTS: tuple[int, ...] = (-1, 0, 1)
""" Pixels a talking face goes up by, each with the mouth closed, then open. """

SPACES: dict[int, str] = {sign * 2 ** bit: chr(first + bit) for sign, first in ((1, 0xE001), (-1, 0xE011)) for bit in range(9)}
""" Characters that move the pen by a power of two, right then left. """


# Classes
@dataclass(frozen=True)
class Strip:
	""" Pictures that take turns at one place of the box. """
	name: str
	first: int
	""" Code of the character of the first one. """
	frames: int
	x: int
	y: int
	""" From the top left corner of the box. """
	width: int
	height: int
	parts: int = 1
	""" Characters side by side in a picture: the game draws none over 256 pixels, and packs small ones better. """

	def chars(self, frame: int) -> str:
		start: int = self.first + frame * self.parts
		return "".join(map(chr, range(start, start + self.parts)))

	def text(self, frame: int) -> str:
		""" Characters that draw a picture and bring the pen back. """
		return move(self.x) + move(-1).join(self.chars(frame)) + move(-self.x - self.width - 1)


# Functions
def move(pixels: int) -> str:
	sign: int = 1 if pixels >= 0 else -1
	return "".join(SPACES[sign * 2 ** bit] for bit in range(9) if abs(pixels) >> bit & 1)


# Strips
BOX: Strip = Strip(name="box", first=0xE100, frames=LOOP_TICKS, x=0, y=0, width=BOX_WIDTH, height=BOX_HEIGHT, parts=2)
TURN: Strip = Strip(name="turn", first=0xE300, frames=TURN_TICKS, x=0, y=0, width=BOX_WIDTH, height=BOX_HEIGHT, parts=2)
ARROW: Strip = Strip(name="arrow", first=0xE340, frames=3, x=BOX_WIDTH - 21, y=BOX_HEIGHT - 16, width=11, height=9)
MARKERS: tuple[Strip, ...] = tuple(
	Strip(name="marker", first=0xE350 + 4 * row, frames=3, x=TEXT_X - 4, y=TEXT_Y + ROW_HEIGHT * row - 2, width=188, height=11) for row in range(ROWS)
)
""" The bar behind the choice pointed at, on each row. """
SHARED: tuple[Strip, ...] = (BOX, TURN, ARROW, *MARKERS)

TAB: Strip = Strip(name="tab", first=0xE400, frames=1, x=4, y=-6, width=128, height=24)
""" Its last rows are empty: the game refuses a character that starts higher over its line than it is tall. """
FACE: Strip = Strip(name="face", first=0xE410, frames=TALK + 2 * len(LIFTS), x=5, y=8, width=46, height=46)
OPENING: Strip = Strip(name="opening", first=0xE420, frames=OPEN_TICKS, x=-10, y=-30, width=270, height=110, parts=2)
CLOSING: Strip = Strip(name="closing", first=0xE440, frames=CLOSE_TICKS, x=-10, y=-30, width=270, height=110, parts=2)
OWN: tuple[Strip, ...] = (TAB, FACE, OPENING, CLOSING)
""" Those each character of the lobby has a version of, in a font of their own. """

