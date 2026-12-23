""" Lights of the ceremony: the ones that show the map, and the searchlights that sweep the sky then meet above the group that comes out of the ice.

A searchlight is made of empty texts whose background is stretched into long quads, fanned out so that they overlap at the lamp and fade away from it.
They all point along the z axis of their entity, so that turning the entity aims them.
"""
# Imports
import math
from itertools import product

from stewbeet import Mem, write_function

from ..definitions import PALACE_Z
from .definitions import COLUMNS, FULL_ACTS, OPENING_END, ORIGIN, REVEAL_TICK, Act, Show
from .displays import LIT, floats, stage_entity, tags

# Constants
LIGHT_SPOTS: tuple[tuple[int, int, int], ...] = (
	*product((-4, 0, 4), range(105, 135, 2), (PALACE_Z - 30,)),
	*product((-14, 14), range(104, 136, 6), (PALACE_Z - 31,)),
	*product((-8, 8), range(108, 136, 6), (PALACE_Z - 29,)),
	*product((-9, 0, 9), (104,), (PALACE_Z - 27, PALACE_Z - 21)),
)
""" In front of the columns first, since a mannequin is drawn black where there is no light, then the facade and the square. """

LAMPS: tuple[tuple[float, float, float], ...] = (
	(-7.5, 101, PALACE_Z - 33.5), (8.5, 101, PALACE_Z - 33.5), (-9.5, 123, PALACE_Z - 36.5),
	(10.5, 123, PALACE_Z - 36.5), (-20.5, 126, PALACE_Z - 38.5), (21.5, 126, PALACE_Z - 38.5),
)
""" Where the searchlights stand: beside the podium, on the shoulders of the facade, and on the towers behind it. """

SWEEP_TICKS: int = 24
MEET_TICKS: int = 7
""" How long a searchlight takes to go from one place of the sky to another, and to reach the group. """

BEAM_LENGTH: float = 64
BEAM_WIDTH: float = 0.8
FAN: tuple[float, ...] = (-1.5, 0, 1.5)
""" Degrees between the quads of a beam. """

COLD_BEAM: int = 0x2C9CDCFF
ACCENTS: tuple[int, ...] = (0x40FFC846, 0x40DCEBFF, 0x40F0924F)
""" Colours of the beams, opacity first: under the ice, then by row of the group they show. """


# Functions
def write_lighting(path: str) -> None:
	""" Write the functions that set the lights up and turn the searchlights, run in the dimension of the map. """
	ns: str = Mem.ctx.project_id
	write_function(f"{path}/light", "\n".join(f"setblock {x} {y} {z} light[level=15] keep" for x, y, z in LIGHT_SPOTS))
	write_function(f"{path}/lamps", "\n".join(
		f'summon text_display {x} {y} {z} {{Tags:[{tags("beam")},"{ns}.finale.lamp_{lamp}"],teleport_duration:{SWEEP_TICKS},Rotation:[180f,-70f],{LIT},'
		f'width:0f,height:0f,background:{COLD_BEAM},text:" ",{quad_pose(math.radians(fan), math.radians(turn))}}}'
		for lamp, (x, y, z) in enumerate(LAMPS) for fan, turn in product(FAN, (0, 90, 180, 270))
	))
	for step in range(4):
		write_function(f"{path}/sweep_{step}", "\n".join(
			f"execute as {lamp_entity(lamp)} at @s run rotate @s facing {' '.join(floats_of(swept(lamp, step)))}" for lamp in range(len(LAMPS))
		))
	for act in FULL_ACTS:
		x, drop = COLUMNS[act.row]
		write_function(f"{path}/meet_{act.row}", f"""
execute as {stage_entity("beam")} run data modify entity @s teleport_duration set value {MEET_TICKS}
execute as {stage_entity("beam")} at @s run rotate @s facing {ORIGIN[0] + x} {ORIGIN[1] + drop + act.height + 9} {PALACE_Z - 34}
""")
		write_function(f"{path}/color_{act.row}", f"execute as {stage_entity('beam')} run data modify entity @s background set value {ACCENTS[act.row]}")
	write_function(f"{path}/cool", f"""
execute as {stage_entity("beam")} run data modify entity @s background set value {COLD_BEAM}
execute as {stage_entity("beam")} run data modify entity @s teleport_duration set value {SWEEP_TICKS}
""")


def lighting_events(show: Show, path: str) -> list[tuple[int, str]]:
	""" The searchlights sweep while the columns climb, meet as one stops, take the colour of its group, and dance for the winners. """
	here: str = f"execute in {Mem.ctx.project_id}:game run function {path}"
	events: list[tuple[int, str]] = sweeps(REVEAL_TICK, OPENING_END, here)
	for act in show.acts:
		events += [
			(act.start, f"{here}/cool"),
			*sweeps(act.start + 1, act.stop - MEET_TICKS, here),
			(act.stop, f"{here}/meet_{act.row}"),
			(act.burst, f"{here}/color_{act.row}"),
		]
	last: Act = show.acts[-1]
	return [*events, (last.burst + 40, f"execute as {stage_entity('beam')} run data modify entity @s teleport_duration set value {SWEEP_TICKS}"), *sweeps(last.burst + 41, last.end, here)]


def sweeps(start: int, end: int, here: str) -> list[tuple[int, str]]:
	return [(tick, f"{here}/sweep_{index % 4}") for index, tick in enumerate(range(start, end, SWEEP_TICKS))]


def swept(lamp: int, step: int) -> tuple[float, float, float]:
	""" The point of the sky a searchlight aims at, on a slow figure whose left and right halves mirror each other. """
	x, y, z = LAMPS[lamp]
	side: int = 1 if x > 0 else -1
	lean: float = math.radians((8, 30, 14, -16)[(step + lamp // 2) % 4])
	return x - side * 40 * math.sin(lean), y + 40 * math.cos(lean), z - 3


def lamp_entity(lamp: int) -> str:
	return f"@e[type=text_display,tag={Mem.ctx.project_id}.finale.lamp_{lamp}]"


def floats_of(point: tuple[float, float, float]) -> list[str]:
	return [f"{value:.2f}" for value in point]


def quad_pose(fan: float, turn: float) -> str:
	""" Transformation that lays the background of a text of one space along z, from the entity on.

	Args:
		fan:  Angle between the quad and the z axis, inside its plane.
		turn: Angle of its plane around the z axis.
	"""
	# Around z by `turn`, then onto z from y, then inside the plane of the quad by `fan`
	rotation = multiplied(multiplied((0, 0, math.sin(turn / 2), math.cos(turn / 2)), (math.sin(math.pi / 4), 0, 0, math.cos(math.pi / 4))), (0, 0, math.sin(fan / 2), math.cos(fan / 2)))
	shift: tuple[float, float, float] = rotated((-0.1 * BEAM_WIDTH, 0, 0), rotation)
	return (
		f"transformation:{{translation:{floats(*shift)},scale:{floats(8 * BEAM_WIDTH, 4 * BEAM_LENGTH, 1)},"
		f"left_rotation:{floats(*rotation)},right_rotation:{floats(0, 0, 0, 1)}}}"
	)


type Quaternion = tuple[float, float, float, float]


def multiplied(a: Quaternion, b: Quaternion) -> Quaternion:
	""" The rotation that turns by `b`, then by `a`. """
	return (
		a[3] * b[0] + a[0] * b[3] + a[1] * b[2] - a[2] * b[1],
		a[3] * b[1] - a[0] * b[2] + a[1] * b[3] + a[2] * b[0],
		a[3] * b[2] + a[0] * b[1] - a[1] * b[0] + a[2] * b[3],
		a[3] * b[3] - a[0] * b[0] - a[1] * b[1] - a[2] * b[2],
	)


def rotated(point: tuple[float, float, float], rotation: Quaternion) -> tuple[float, float, float]:
	x, y, z, _ = multiplied(multiplied(rotation, (*point, 0)), (-rotation[0], -rotation[1], -rotation[2], rotation[3]))
	return x, y, z

