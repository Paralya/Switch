""" Curves that give a movement its acceleration and its braking, and the short straight lines a display follows them with. """
# Imports
from collections.abc import Callable

# Constants
type Curve = Callable[[float], float]
""" Part of the way done, from the part of the time gone by. """


# Functions
def ease_in(part: float) -> float:
	""" Faster and faster, as what falls. """
	return part ** 2


def ease_out(part: float) -> float:
	""" Fast at first, then slower and slower. """
	return 1 - (1 - part) ** 3


def ease_in_out(part: float) -> float:
	""" Slow, fast, then slow again. It stays at an end before and after its time.

	>>> [ease_in_out(part) for part in (-1, 0.25, 0.5, 2)]
	[0, 0.15625, 0.5, 1]
	"""
	part = min(max(part, 0), 1)
	return part * part * (3 - 2 * part)


def overshoot(part: float) -> float:
	""" Goes a tenth too far, then comes back.

	>>> [round(overshoot(part), 2) for part in (0, 0.5, 0.6, 1)]
	[0.0, 1.09, 1.1, 1.0]
	"""
	left: float = part - 1
	return 1 + 2.70158 * left ** 3 + 1.70158 * left ** 2


def steps(start: int, ticks: int, curve: Curve, every: int = 2) -> list[tuple[int, float]]:
	""" The ticks at which a display is sent further, each with the part of the way it has to reach `every` ticks later.

	>>> steps(10, 6, ease_in)
	[(10, 0.1111111111111111), (12, 0.4444444444444444), (14, 1.0)]
	"""
	count: int = max(round(ticks / every), 1)
	return [(start + every * index, curve((index + 1) / count)) for index in range(count)]


def tween(display: str, start: int, ticks: int, curve: Curve, pose: Callable[[float], str], every: int = 2) -> list[tuple[int, str]]:
	""" Timeline events that take a display through the poses of a movement.

	Args:
		display: Selector of a single one.
		pose:    NBT of its transformation, for the part of the way done.
	"""
	return [(at, f"data merge entity {display} {{start_interpolation:0,interpolation_duration:{every},{pose(part)}}}") for at, part in steps(start, ticks, curve, every)]

