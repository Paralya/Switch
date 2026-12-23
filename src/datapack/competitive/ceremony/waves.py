""" Shock waves of the ceremony: rings of blocks that jump out of the square, away from the podium, while the crowd leaps for joy. """
# Imports
import math

from stewbeet import Mem, write_function

from ..definitions import PALACE_Z
from .definitions import PARTY_DELAY, Show
from .displays import LIT, floats, stage_entity, tags

# Constants
SQUARE: tuple[tuple[int, int], ...] = tuple((x, PALACE_Z + z) for z in range(-28, -20) for x in range(-10, 11) if abs(x) <= 6 or z < -22)
""" The blocks x and z of the square with nothing on them, up to the camera that watches the crowd. """

SQUARE_Y: int = 100

RINGS: dict[int, list[tuple[int, int]]] = {}
""" The same blocks by their distance from the podium. """
for block_x, block_z in SQUARE:
	RINGS.setdefault(round(math.hypot(block_x, block_z - PALACE_Z + 31)), []).append((block_x, block_z))

WAVES: tuple[int, ...] = (0, 14, 28, 42)
""" Ticks from the cut to the crowd at which each wave leaves. """

RISE_TICKS: int = 4
FALL_TICKS: int = 5
JUMP_TICKS: int = 5
""" Between two moves of the crowd, up then down. """


# Functions
def write_waves(path: str) -> None:
	""" Write the rings and the leaps, run in the dimension of the map. """
	for ring, places in RINGS.items():
		write_function(f"{path}/ring_{ring}", "\n".join(
			f'summon block_display {x + 0.5} {SQUARE_Y + 0.5} {z + 0.5} {{Tags:[{tags("wave")},"{ring_tag(ring)}"],{LIT},block_state:"gold_block",{raised_pose(0)}}}'
			for x, z in places
		))
	write_function(f"{path}/crowd_up", f"execute as {stage_entity('crowd')} at @s run tp @s ~ ~0.7 ~")
	write_function(f"{path}/crowd_down", f"execute as {stage_entity('crowd')} at @s run tp @s ~ ~-0.7 ~")


def wave_events(show: Show, path: str) -> list[tuple[int, str]]:
	party: int = show.acts[-1].burst + PARTY_DELAY
	here: str = f"execute in {Mem.ctx.project_id}:game run function {path}"
	events: list[tuple[int, str]] = []
	for delay in WAVES:
		for ring in RINGS:
			start: int = party + delay + ring
			ring_blocks: str = f"@e[type=block_display,tag={ring_tag(ring)}]"
			events += [
				(start, f"{here}/ring_{ring}"),
				(start + 1, f"execute as {ring_blocks} run data merge entity @s {{start_interpolation:-1,interpolation_duration:{RISE_TICKS},{raised_pose(0.7)}}}"),
				(start + 1 + RISE_TICKS, f"execute as {ring_blocks} run data merge entity @s {{start_interpolation:-1,interpolation_duration:{FALL_TICKS},{raised_pose(0)}}}"),
				(start + 2 + RISE_TICKS + FALL_TICKS, f"kill {ring_blocks}"),
			]
	leaps: range = range(party - 5, show.fade - 2 * JUMP_TICKS, 2 * JUMP_TICKS)
	return [*events, *((tick, f"{here}/crowd_up") for tick in leaps), *((tick + JUMP_TICKS, f"{here}/crowd_down") for tick in leaps)]


def raised_pose(height: float) -> str:
	return f"transformation:{{translation:{floats(-0.48, height - 0.48, -0.48)},scale:{floats(0.96, 0.96, 0.96)},left_rotation:{floats(0, 0, 0, 1)},right_rotation:{floats(0, 0, 0, 1)}}}"


def ring_tag(ring: int) -> str:
	return f"{Mem.ctx.project_id}.finale.ring_{ring}"

