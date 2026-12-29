""" Where everything stands in the dialogue box of the lobby, and the characters that draw it.

The box is an action bar: every picture is a character of a font, drawn over the ones before it, and the text is written on top by the game.
Each piece brings the pen back to the left edge of the box, so that nothing moves when one of them comes or goes.
"""
# Imports
from dataclasses import dataclass
from enum import IntEnum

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

LOOP_TICKS: int = 160
CLOCK_TICKS: int = 64
""" The moves of the box at rest come back after a loop, and a start is told by its game time modulo the clock: both divide the day of the shaders. """
OPEN_TICKS: int = 12
CLOSE_TICKS: int = 10
TURN_TICKS: int = 16
""" How long the box opens, closes, and flashes when a page turns. """

STILL, BLINK, TALK = 0, 1, 2
""" Pictures of a face: at rest, eyes closed, mouth open. """
FACE_INSIDE: tuple[int, int] = (3, 43)
""" First pixel of a face inside its frame, and the one after the last, on both axes. """

MOTION_RED: int = 0xFD
MOTION_GREEN: int = 0x10

SPACES: dict[int, str] = {sign * 2 ** bit: chr(first + bit) for sign, first in ((1, 0xE001), (-1, 0xE011)) for bit in range(9)}
""" Characters that move the pen by a power of two, right then left. """


# Classes
class Motion(IntEnum):
	""" What the shader of the texts does with a picture, told by its colour. """
	REST = 0
	OPEN = 1
	TURN = 2
	CLOSE = 3
	NOD = 4
	BOB = 5
	NUDGE = 6

	def color(self, start: int = 0) -> str:
		""" The colour that asks for it.

		Args:
			start: Game time it started at, modulo CLOCK_TICKS.
		"""
		return f"#{MOTION_RED:02X}{MOTION_GREEN + self:02X}{start:02X}"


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

	def char(self, frame: int) -> str:
		return chr(self.first + frame)

	def text(self, frame: int) -> str:
		""" Characters that draw a picture and bring the pen back. """
		return move(self.x) + self.char(frame) + move(-self.x - self.width - 1)


# Functions
def move(pixels: int) -> str:
	sign: int = 1 if pixels >= 0 else -1
	return "".join(SPACES[sign * 2 ** bit] for bit in range(9) if abs(pixels) >> bit & 1)


# Strips
ARROW: Strip = Strip(name="arrow", first=0xE100, frames=1, x=BOX_WIDTH - 21, y=BOX_HEIGHT - 15, width=11, height=7)
BARS: tuple[Strip, ...] = tuple(
	Strip(name="bar", first=0xE110 + row, frames=1, x=TEXT_X - 4, y=TEXT_Y + ROW_HEIGHT * row - 2, width=188, height=11) for row in range(ROWS)
)
POINTS: tuple[Strip, ...] = tuple(
	Strip(name="point", first=0xE120 + row, frames=1, x=TEXT_X, y=TEXT_Y + ROW_HEIGHT * row, width=4, height=7) for row in range(ROWS)
)
""" The bar behind the choice pointed at and the point before it, on each row. """
SHARED: tuple[Strip, ...] = (ARROW, *BARS, *POINTS)

BOX: Strip = Strip(name="box", first=0xE200, frames=1, x=-3, y=-30, width=256, height=110)
""" The box with its character and its name, and room around it to twist when it opens: the game draws no character over 256 pixels. """
FACE: Strip = Strip(name="face", first=0xE210, frames=3, x=5, y=8, width=46, height=46)
OWN: tuple[Strip, ...] = (BOX, FACE)
""" Those each character of the lobby has a version of, in a font of their own. """

