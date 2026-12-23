""" The two cameras of the opening: into the arena from the square, then around the stand where the object lands. """
# Imports
import math

from ...utils.camera import Point, Shot
from ...utils.easing import ease_in_out
from ..objects.definitions import AuctionObject
from .definitions import BIDS_TICK, FLIGHT_TICKS, LAND_TICK, LEAVE_TICK, SEAT_TICK, STAND, WHEEL_TICK, showcase

# Constants
ENTRANCE: Point = (17, 2.2, 0)
NEAR: Point = (6.8, 1.1, 0)
""" Offsets from the stand of the first camera, over the bridge then at the edge of the arena. """

CUT_TICK: int = LEAVE_TICK - 6
""" The second camera takes over as the light stops. """


# Functions
def between(start: Point, end: Point, part: float) -> Point:
	x, y, z = (there * part + here * (1 - part) for here, there in zip(start, end, strict=True))
	return x, y, z


def entrance_shot() -> Shot:
	def move(tick: float, _part: float) -> tuple[Point, Point]:
		""" Quick over the bridge, then a slow push while the light runs. """
		into: float = ease_in_out((tick - SEAT_TICK) / (WHEEL_TICK - SEAT_TICK))
		push: float = 1.2 * ease_in_out((tick - WHEEL_TICK) / (CUT_TICK - WHEEL_TICK))
		x, y, z = between(ENTRANCE, NEAR, into)
		return (x - push, y, z), (-9, 1.7, 0)
	return Shot(start=SEAT_TICK, end=CUT_TICK, move=move, origin=STAND)


def landing_shot(thing: AuctionObject) -> Shot:
	""" Facing the shrine, so that the object flies at the camera, then around it, from below so that the words fit above it. """
	x, y, z = (there - here for there, here in zip(showcase(thing), STAND, strict=True))
	bearing: float = math.atan2(z, x) + math.pi

	def move(tick: float, _part: float) -> tuple[Point, Point]:
		flown: float = ease_in_out((tick - LEAVE_TICK) / FLIGHT_TICKS)
		turned: float = ease_in_out((tick - CUT_TICK) / (BIDS_TICK - CUT_TICK))
		angle: float = bearing + math.radians(34 - 80 * turned)
		radius: float = 5.6 - 1.7 * ease_in_out((tick - LAND_TICK) / 40)
		aim: Point = between((x, y, z), (0, 1.5, 0), flown)
		return (radius * math.cos(angle), 0.75 - 0.5 * turned, radius * math.sin(angle)), aim
	return Shot(start=CUT_TICK, end=BIDS_TICK, move=move, origin=STAND)

