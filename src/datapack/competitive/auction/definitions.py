""" Prices, timings and places of an auction, read by its opening, its bids and its sale. """
# Imports
import itertools
import math

from ...utils.camera import Point
from ..definitions import PALACE_Z
from ..objects.definitions import AuctionObject

# Constants
EVERY: int = 3
""" Games that give points from an auction to the next one. """

START_BID: int = 5
RAISES: tuple[int, ...] = (1, 5, 10)
""" What each stack of Topaz in the hand of a player adds to the last bid. """

BID_TICKS: int = 400
""" Of an auction nobody bids at. """
LATE_TICKS: int = 160
LATE_FALL: int = 8
LATE_LEAST: int = 66
""" A bid leaves at least LATE_TICKS to the others, LATE_FALL fewer at each one, down to LATE_LEAST. """
CALLS: tuple[int, ...] = (60, 40, 20)
""" Ticks left at "going once", "going twice" and "going three times". """

STAND: Point = (-27.5, 102.15, PALACE_Z + 0.5)
""" Middle of the object on sale, over the gold block of the arena. """

RADIUS: int = 7
INNER_RADIUS: float = 4.8
SEATS: int = 32
""" Players of the circle around the object. The next ones stand on a smaller one, a step lower. """

SEAT_TICK: int = 6
SHOW_TICK: int = 26
SHOW_STEP: int = 6
""" When the first object comes out of its shrine, and how long before the next one. """

WHEEL_TICK: int = 64
WHEEL_DELAYS: tuple[int, ...] = (2, 2, 2, 2, 2, 3, 3, 4, 5, 6, 8, 10)
""" Ticks the light stays on each object, the last one being the one on sale. """

LEAVE_TICK: int = WHEEL_TICK + sum(WHEEL_DELAYS) + 12
FLIGHT_TICKS: int = 16
LAND_TICK: int = LEAVE_TICK + FLIGHT_TICKS
BIDS_TICK: int = LAND_TICK + 76
""" The object leaves its shrine, lands on the stand, then the players see it with their own eyes and bid. """

LIGHT_TICKS: tuple[int, ...] = (WHEEL_TICK, *(WHEEL_TICK + ticks for ticks in itertools.accumulate(WHEEL_DELAYS[:-1])))
""" When the light moves. """


# Functions
def shrine_middle(thing: AuctionObject) -> Point:
	return thing.shrine[0] + 0.5, 104, PALACE_Z + thing.shrine[1] + 0.5


def showcase(thing: AuctionObject, before: float = 2.3) -> Point:
	""" Where an object waits, some blocks before the middle of its shrine, on the way to the stand. """
	x, y, z = shrine_middle(thing)
	away: float = math.hypot(STAND[0] - x, STAND[2] - z)
	return round(x + before * (STAND[0] - x) / away, 3), y, round(z + before * (STAND[2] - z) / away, 3)

