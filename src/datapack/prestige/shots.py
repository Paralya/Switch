""" Camera moves of the ceremony, flown by Cinemalya with one camera that every viewer watches from.

A move gives where the camera is and what it looks at, as offsets from the spawn of the lobby.
"""
# Imports
import math
from collections.abc import Callable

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

type Move = Callable[[float, float], tuple[Point, Point]]

# Constants
KIOSK: Point = (0, LOOK_SPAWN, 0)

OVERHEAD_LEAN: float = 0.09
""" Blocks an overhead camera looks ahead of itself, per block of height: straight down, a camera has no top of the picture. """


# Functions
def first_shot(move: Move) -> Shot:
	""" The shot of an opening that the reveal shows. """
	return Shot(start=REVEAL_TICK - 6, end=ORBIT_TICK, move=move, origin=SPAWN)


def second_shot(move: Move) -> Shot:
	""" The shot of an opening that ends in the impact. """
	return Shot(start=ORBIT_TICK, end=IMPACT_TICK, move=move, origin=SPAWN)


def overhead(eye: Point, drop: float, turn: float) -> tuple[Point, Point]:
	""" A camera that looks down at what is `drop` blocks under it, the top of its picture `turn` degrees from the north toward the east. """
	lean: float = OVERHEAD_LEAN * drop
	return eye, (eye[0] + lean * math.sin(math.radians(turn)), eye[1] - drop, eye[2] - lean * math.cos(math.radians(turn)))


def around(radius: float, height: float, bearing: float, target: Point) -> tuple[Point, Point]:
	""" A camera `radius` blocks from the spawn, `bearing` degrees from the north toward the east. """
	return (radius * math.sin(math.radians(bearing)), height, -radius * math.cos(math.radians(bearing))), target


def withdraw(_tick: float, part: float) -> tuple[Point, Point]:
	""" From right above the kiosk, back over the amphitheatre until the whole lobby is in the picture, laid over its black hole. """
	eased: float = part * part * (3 - 2 * part)
	start, bend, end = (2, 12, -7), (12, 26, -28), (0, 49, -56)
	x, y, z = ((1 - eased) ** 2 * a + 2 * eased * (1 - eased) * b + eased**2 * c for a, b, c in zip(start, bend, end, strict=True))
	return (x, y, z), KIOSK


def climb(tick: float, part: float) -> tuple[Point, Point]:
	""" Around the hero as they rise, from above the open roof down to their face, which ends in front of the black hole. """
	eased: float = 1 - (1 - part) ** 2
	turn: float = math.radians(-130 + 134 * eased)
	tilt: float = math.radians(62 - 44 * eased)
	radius: float = 7 - 3.4 * eased
	face: float = lifted(tick) + 1.4
	flat: float = radius * math.cos(tilt)
	return (flat * math.sin(turn), face + radius * math.sin(tilt), -flat * math.cos(turn)), (0, face, 0)


def settle(_tick: float, part: float) -> tuple[Point, Point]:
	""" Back from the badge, until the lobby and its black hole fill the picture behind it. """
	eased: float = 1 - (1 - part) ** 2
	return (eased, LIFT_HEIGHT + LOOK_TOP + 2.6 + 2.4 * eased, -5.5 - 5 * eased), (0, LIFT_HEIGHT + LOOK_TOP, 0)


WITHDRAW: Shot = first_shot(withdraw)
CLIMB: Shot = second_shot(climb)
SETTLE: Shot = Shot(start=IMPLODE_TICK + 12, end=RETURN_TICK, move=settle, origin=SPAWN)
""" The badge, after every opening. """

