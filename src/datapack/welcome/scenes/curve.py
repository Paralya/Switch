""" Smooth movements through a few places chosen by hand, for the camera and for the actors. """
# Imports
from bisect import bisect_right
from dataclasses import dataclass

# Constants
HOP_TICKS: int = 2
""" Length of the straight lines the camera follows a curve with. """


# Classes
@dataclass(frozen=True)
class Key:
	""" Where something is at a tick of the scene. """
	tick: int
	x: float
	y: float
	z: float
	yaw: float = 0
	pitch: float = 0

	@property
	def place(self) -> tuple[float, ...]:
		return self.x, self.y, self.z, self.yaw, self.pitch


@dataclass(frozen=True)
class Waypoint:
	""" A camera position of a scene, in the coordinates of the original map, in minecraft:overworld. """
	x: float
	y: float
	z: float
	yaw: float
	pitch: float
	ticks: int = 0
	""" Length of the hop that arrives here, 0 for the first one. """


# Functions
def flight(*keys: Key) -> tuple[Waypoint, ...]:
	""" Waypoints of a camera that goes through the keys without a jolt, the last tick being a multiple of `HOP_TICKS`. """
	return tuple(
		Waypoint(*(round(value, 2) for value in place(keys, tick)), ticks=HOP_TICKS if tick else 0)
		for tick in range(0, keys[-1].tick + 1, HOP_TICKS)
	)


def place(keys: tuple[Key, ...], tick: float) -> list[float]:
	""" Coordinates and rotation at a tick. The curve never goes past a key it then comes back to.

	>>> way = (Key(0, 0, 64, 0), Key(4, 4, 64, 0), Key(8, 4, 64, 8))
	>>> place(way, 2), place(way, 8)
	([2.5, 64.0, 0.0, 0.0, 0.0], [4.0, 64.0, 8.0, 0.0, 0.0])
	"""
	index: int = min(max(bisect_right([key.tick for key in keys], tick) - 1, 0), len(keys) - 2)
	length: int = keys[index + 1].tick - keys[index].tick
	part: float = (tick - keys[index].tick) / length
	return [
		(1 + 2 * part) * (1 - part) ** 2 * here + part * (1 - part) ** 2 * length * leave
		+ part * part * (3 - 2 * part) * there + part * part * (part - 1) * length * arrive
		for here, there, leave, arrive in zip(keys[index].place, keys[index + 1].place, speeds(keys, index), speeds(keys, index + 1), strict=True)
	]


def speeds(keys: tuple[Key, ...], index: int) -> list[float]:
	""" Speed on each axis when passing a key: between those of its two sides, and none where the movement turns back (Fritsch and Carlson). """
	sides: list[tuple[int, list[float]]] = [
		(after.tick - before.tick, [(there - here) / (after.tick - before.tick) for here, there in zip(before.place, after.place, strict=True)])
		for before, after in zip(keys[max(index - 1, 0):index + 1], keys[max(index, 1):index + 2], strict=False)
	]
	if len(sides) == 1:
		return sides[0][1]

	(before_ticks, before), (after_ticks, after) = sides
	near, far = before_ticks + 2 * after_ticks, 2 * before_ticks + after_ticks
	return [(near + far) / (near / left + far / right) if left * right > 0 else 0 for left, right in zip(before, after, strict=True)]

