""" Camera moves of a show, flown by Cinemalya with one camera that every viewer watches from. """
# Imports
import json
import math
from collections.abc import Callable
from dataclasses import dataclass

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
	""" Where the camera is and what it looks at, as offsets from the origin, for a tick and the part of the shot already played. """
	origin: Point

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
		return [round(value, 2) for value in (*(origin + offset for origin, offset in zip(self.origin, eye, strict=True)), yaw, pitch)]

