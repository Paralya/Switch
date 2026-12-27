""" Camera moves of the ceremony, flown by Cinemalya with one camera that every viewer watches from. """
# Imports
import math
from functools import partial

from ..utils.camera import Point, Shot
from .definitions import (
	IMPACT_TICK,
	IMPLODE_TICK,
	LIFT_HEIGHT,
	LOOK_SPAWN,
	LOOK_TOP,
	ORBIT_TICK,
	RETURN_TICK,
	REVEAL_TICK,
	SPAWN,
	lifted,
)


# Functions
def shots(half_width: float) -> tuple[Shot, ...]:
	""" The three moves, the last two far enough to hold a row of heroes that reaches `half_width` blocks on each side. """
	return (
		Shot(start=REVEAL_TICK - 6, end=ORBIT_TICK, move=withdraw, origin=SPAWN),
		Shot(start=ORBIT_TICK, end=IMPACT_TICK, move=partial(climb, half_width=half_width), origin=SPAWN),
		Shot(start=IMPLODE_TICK + 12, end=RETURN_TICK, move=partial(settle, half_width=half_width), origin=SPAWN),
	)


def withdraw(_tick: float, part: float) -> tuple[Point, Point]:
	""" From right above the kiosk, back over the amphitheatre until the whole lobby is in the picture, laid over its black hole. """
	eased: float = part * part * (3 - 2 * part)
	start, bend, end = (2, 12, -7), (12, 26, -28), (0, 49, -56)
	x, y, z = ((1 - eased) ** 2 * a + 2 * eased * (1 - eased) * b + eased**2 * c for a, b, c in zip(start, bend, end, strict=True))
	return (x, y, z), (0, LOOK_SPAWN, 0)


def climb(tick: float, part: float, half_width: float) -> tuple[Point, Point]:
	""" Around the heroes as they rise, from above the open roof down to their faces, which end in front of the black hole. """
	eased: float = 1 - (1 - part) ** 2
	turn: float = math.radians(-130 + 134 * eased)
	tilt: float = math.radians(62 - 44 * eased)
	radius: float = 7 - 3.4 * eased + half_width * (0.2 + 0.5 * eased)
	face: float = lifted(tick) + 1.4
	flat: float = radius * math.cos(tilt)
	return (flat * math.sin(turn), face + radius * math.sin(tilt), -flat * math.cos(turn)), (0, face, 0)


def settle(_tick: float, part: float, half_width: float) -> tuple[Point, Point]:
	""" Back from the badges, until the lobby and its black hole fill the picture behind them. """
	eased: float = 1 - (1 - part) ** 2
	return (eased, LIFT_HEIGHT + LOOK_TOP + 2.6 + 2.4 * eased, -5.5 - 5 * eased - 0.45 * half_width), (0, LIFT_HEIGHT + LOOK_TOP, 0)

