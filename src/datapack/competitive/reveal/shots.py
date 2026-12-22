""" The two cameras of the reveal, as offsets from the middle of the board. The audience side is the south, where z grows. """
# Imports
import math

from ...utils.camera import Point, Shot
from ..definitions import BOARD_Z
from .definitions import CARD_TICKS, CENTER, CUT_TICK, MIDDLE, OPENING_TICKS, SEAT_TICKS, STAGES_TICKS, WINNER_TICKS

# Constants
ORIGIN: Point = (CENTER, MIDDLE, BOARD_Z)


# Functions
def stages_shot() -> Shot:
	return Shot(start=SEAT_TICKS, end=OPENING_TICKS + STAGES_TICKS, move=fly_in, origin=ORIGIN)


def final_shot() -> Shot:
	return Shot(start=CUT_TICK, end=WINNER_TICKS + CARD_TICKS, move=look_up, origin=ORIGIN)


def fly_in(tick: float, _part: float) -> tuple[Point, Point]:
	""" Over the central aisle toward the board, then a slow sway in front of it. """
	left: float = 1 - min(max((tick - SEAT_TICKS) / (OPENING_TICKS - SEAT_TICKS), 0), 1)
	far: float = left ** 3
	sway: float = (tick - OPENING_TICKS) / 55 * (1 - far)
	return (0.9 * math.sin(sway), -0.5 - 3.2 * far, 12.4 + 27 * far), (0.35 * math.sin(sway), -0.2 + 1.5 * far, 0)


def look_up(tick: float, _part: float) -> tuple[Point, Point]:
	""" From the foot of the podium, back until the rockets fit on both sides of the board. """
	left: float = 1 - min(max((tick - CUT_TICK) / 60, 0), 1)
	near: float = left ** 3
	return (0, -3.4 - 0.8 * near, 19 - 5.5 * near), (0, 0.6, 0)

