""" The cameras of the reveal, as offsets from the middle of the board. The audience side is the south, where z grows. """
# Imports
import math

from ...utils.camera import Point, Shot
from ...utils.easing import ease_in_out
from ..definitions import BOARD_Z
from .definitions import CARD_TICKS, CENTER, MIDDLE, OPENING_TICKS, PULL_TICKS, SEAT_TICKS, STAGES_TICKS, WINNER_TICKS

# Constants
ORIGIN: Point = (CENTER, MIDDLE, BOARD_Z)


# Functions
def stages_shot() -> Shot:
	return Shot(start=SEAT_TICKS, end=OPENING_TICKS + STAGES_TICKS, move=fly_in, origin=ORIGIN)


def fly_in(tick: float, _part: float) -> tuple[Point, Point]:
	""" Over the central aisle toward the board, then a slow sway in front of it. """
	far: float = 1 - ease_in_out((tick - SEAT_TICKS) / (OPENING_TICKS - SEAT_TICKS))
	sway: float = max(tick - OPENING_TICKS, 0) / 55
	return (0.9 * math.sin(sway), -0.5 - 3.2 * far, 12.4 + 27 * far), (0.35 * math.sin(sway), -0.2 + 1.5 * far, 0)


def pull_back() -> str:
	""" Options of `#cinemalya:v1/launch_path`, for a macro that has the $(pos) and the $(rot) of the camera watched until then.

	It leaves that one without a cut, goes back until the rockets fit on both sides of the board, then drifts away.
	"""
	last: Shot = Shot(start=0, end=1, move=lambda tick, _part: ((0, -3.4 - 0.3 * tick, 19 + 2 * tick), (0, 0.6, 0)), origin=ORIGIN)
	drift: int = WINNER_TICKS + CARD_TICKS - PULL_TICKS
	waypoints: str = ",".join((
		"{pos:$(pos),rot:$(rot)}", f'{{args:{[*last.pose(0), PULL_TICKS]},ease:"ease_in_out"}}', f"{{args:{[*last.pose(1), drift]}}}",
	))
	return f'gamemode:"none",delay:{SEAT_TICKS},duration:{PULL_TICKS + drift - 1},waypoints:[{waypoints}]'

