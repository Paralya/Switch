""" Camera moves of the ceremony. The audience side is the south, where z grows. """
# Imports
import math
from collections.abc import Callable

from ...utils.camera import Point, Shot
from .definitions import COLUMNS, OPENING_END, ORIGIN, PARTY_DELAY, REVEAL_TICK, Act, Show

type Move = Callable[[float, float], tuple[Point, Point]]

# Constants
CHEST: float = 1.2
""" Blocks from the feet of a player to what the cameras aim at. """

CRACK_LEAD: int = 6
""" Ticks before the stop of a column at which the camera cuts to its group. """


# Functions
def make_shots(show: Show) -> list[Shot]:
	""" The opening, then for each act the climb and the group. """
	shots: list[Shot] = [Shot(start=REVEAL_TICK - 6, end=OPENING_END, move=approach, origin=ORIGIN)]
	for act in show.acts:
		cut: int = act.stop - CRACK_LEAD
		shots.append(Shot(start=act.start, end=cut, move=(look_up, overlook, ascend)[act.row](act), origin=ORIGIN))
		if act.row:
			shots.append(Shot(start=cut, end=act.end, move=circle(act), origin=ORIGIN))
		else:
			shots.append(Shot(start=cut, end=act.burst - 1, move=close_in(act), origin=ORIGIN))
			shots.append(Shot(start=act.burst - 1, end=act.burst + PARTY_DELAY, move=thrown_back(act), origin=ORIGIN))
			shots.append(Shot(start=act.burst + PARTY_DELAY, end=show.end, move=crane(act), origin=ORIGIN))
	return shots


def eased(part: float) -> float:
	return part * part * (3 - 2 * part)


def between(start: Point, end: Point, part: float) -> Point:
	x, y, z = (there * part + here * (1 - part) for here, there in zip(start, end, strict=True))
	return x, y, z


def approach(_tick: float, part: float) -> tuple[Point, Point]:
	""" From the crowd to the three blocks of ice, at the height of the eyes. """
	return between((0, 0.5, 27), (0, 1.6, 8.5), 1 - (1 - part) ** 2), (0, 1, 0)


def overlook(act: Act) -> Move:
	""" Two columns rising toward a camera that looks down on the square. """
	def move(tick: float, part: float) -> tuple[Point, Point]:
		top: float = act.lifted(round(tick))
		return between((-9, act.height + 9, 5), (4, act.height + 6, 9), eased(part)), (-2, top, 0)
	return move


def look_up(act: Act) -> Move:
	""" Around the last column as it leaves the roofs behind, from below at first, then level with its top. """
	def move(tick: float, part: float) -> tuple[Point, Point]:
		top: float = act.lifted(round(tick))
		turn: float = math.radians(-55 + 110 * eased(part))
		# A lone group starts from the stage, where 5 blocks lower is under the ground
		below: float = 5 * min(top / 8, 1)
		return (9 * math.sin(turn), top - below + 8 * part, 9 * math.cos(turn)), (0, top + CHEST, 0)
	return move


def ascend(act: Act) -> Move:
	""" In front of the three columns, rising more slowly than them. """
	def move(tick: float, part: float) -> tuple[Point, Point]:
		top: float = act.lifted(round(tick))
		return (-7 + 12 * eased(part), 0.6 + 0.55 * top, 12.5), (0, top + 0.4, 0)
	return move


def circle(act: Act) -> Move:
	""" Around the group on its column, slowly backing away. """
	x, drop = COLUMNS[act.row]
	top: float = act.height + drop + CHEST
	side: int = 1 if x > 0 else -1

	def move(_tick: float, part: float) -> tuple[Point, Point]:
		turn: float = math.radians(side * (48 - 62 * eased(part)))
		radius: float = 4.6 + 1.2 * part
		return (x + radius * math.sin(turn), top + 0.3 + 0.3 * part, radius * math.cos(turn)), (x, top + 0.35, 0)
	return move


def close_in(act: Act) -> Move:
	""" Toward the last block of ice, until nothing else is left on the screen. """
	def move(_tick: float, part: float) -> tuple[Point, Point]:
		return between((0, act.height + 0.4, 7.5), (0, act.height + CHEST + 0.2, 3.4), part), (0, act.height + CHEST, 0)
	return move


def thrown_back(act: Act) -> Move:
	""" Thrown back by the burst, then away until the three towers are in the picture. """
	def move(_tick: float, part: float) -> tuple[Point, Point]:
		thrown: float = 1 - (1 - min(part / 0.6, 1)) ** 3
		away: float = eased(max(part - 0.4, 0) / 0.6)
		near: Point = between((0, act.height + 1.6, 3.4), (-2, act.height + 1, 6.6), thrown)
		return between(near, (5, act.height + 3.5, 16), away), (0, act.height + 2.2 - 2 * away, 0)
	return move


def crane(act: Act) -> Move:
	""" From the crowd, among the waves that run through the square, up to the winners. """
	def move(_tick: float, part: float) -> tuple[Point, Point]:
		up: float = eased(min(max(part - 0.2, 0) / 0.5, 1))
		return between((2.5, -2.9, 14), (-0.8, act.height + 3, 8 - part), up), (0, 0.8 + (act.height + 0.7) * up, 0)
	return move

