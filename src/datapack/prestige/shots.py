""" Camera moves of the ceremony, flown by Cinemalya with one camera that every viewer watches from. """
# Imports
import json
import math
from collections.abc import Callable
from dataclasses import dataclass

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

type Point = tuple[float, float, float]

# Constants
CAMERA_LEAD: int = 5
""" Ticks a camera flies before its cut and after the next one: a client has to know the entity it is about to watch from. """

WAYPOINT_TICKS: int = 4


# Classes
@dataclass(frozen=True)
class Shot:
	""" One camera move, from the cut that shows it to the next one. """
	start: int
	end: int
	move: Callable[[float, float], tuple[Point, Point]]
	""" Where the camera is and what it looks at, as offsets from the spawn, for a tick and the part of the shot already played. """

	@property
	def launch_tick(self) -> int:
		return self.start - CAMERA_LEAD

	def cinemalya(self, tags: list[str]) -> str:
		""" Options of `#cinemalya:v1/launch_path`, for a camera that carries no player. """
		ticks: range = range(self.launch_tick, self.end + CAMERA_LEAD + WAYPOINT_TICKS, WAYPOINT_TICKS)
		waypoints: str = ",".join(f"{{args:{json.dumps([*self.pose(tick), WAYPOINT_TICKS])}}}" for tick in ticks)

		# This duration only sets how many points are sampled, and a full one would sample the end twice, which shifts the waypoints
		return f'{{gamemode:"none",duration:{ticks[-1] - ticks[0] - 1},tags:{json.dumps(tags)},waypoints:[{waypoints}]}}'

	def pose(self, tick: int) -> list[float]:
		""" World position, yaw and pitch of the camera. """
		eye, target = self.move(tick, min(max((tick - self.start) / (self.end - self.start), 0), 1))
		x, y, z = (there - here for here, there in zip(eye, target, strict=True))
		yaw: float = math.degrees(math.atan2(-x, z))
		pitch: float = -math.degrees(math.atan2(y, math.hypot(x, z)))
		return [round(value, 2) for value in (*(origin + offset for origin, offset in zip(SPAWN, eye, strict=True)), yaw, pitch)]


# Functions
def withdraw(_tick: float, part: float) -> tuple[Point, Point]:
	""" From right above the kiosk, back over the amphitheatre until the whole lobby is in the picture, laid over its black hole. """
	eased: float = part * part * (3 - 2 * part)
	start, bend, end = (2, 12, -7), (12, 26, -28), (0, 49, -56)
	x, y, z = ((1 - eased) ** 2 * a + 2 * eased * (1 - eased) * b + eased**2 * c for a, b, c in zip(start, bend, end, strict=True))
	return (x, y, z), (0, LOOK_SPAWN, 0)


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


SHOTS: tuple[Shot, ...] = (
	Shot(start=REVEAL_TICK - 6, end=ORBIT_TICK, move=withdraw),
	Shot(start=ORBIT_TICK, end=IMPACT_TICK, move=climb),
	Shot(start=IMPLODE_TICK + 12, end=RETURN_TICK, move=settle),
)

