""" Stage of the ceremony: the podium of the map, whose three steps rise as columns of ice carrying the groups frozen on top of them.

The top of a column is made of displays that move smoothly, and hides the real blocks placed right below it as it goes.
"""
# Imports
import math

from stewbeet import Mem, write_function

from ..definitions import PALACE_Z, PODIUM_SPOTS
from .definitions import COLUMNS, CRACK_DELAYS, ORIGIN, RAMP, SHOWS, STEP_BLOCKS
from .displays import LIT, block_pose, body, floats, stage_entity, standing_pose, tags, text_pose
from .lighting import write_lighting
from .waves import write_waves

# Constants
ICE: str = "blue_ice"
SHELL: str = "packed_ice"

CAP_LAYERS: int = 2
SHARDS: int = 14

CRYSTALS: tuple[tuple[float, float, float], ...] = (
	(-1.25, 1.2, 0.9), (0.2, 1.3, 0.7), (1.3, 0.6, 1.0),
	(-0.6, 1.35, 1.3), (1.1, 1.25, 1.4), (-1.35, 0.1, 1.2),
	(0.7, 1.1, 1.7), (-1.1, 0.7, 1.9), (1.35, -0.5, 1.8),
)
""" Offsets x and z from the feet of a group and size of the crystals its ice grows, three more at each creak. """

TIER: float = 0.8
""" Height of the back row of a group of three or more, whom the front row would hide. """

NUMERAL_SCALES: tuple[int, ...] = (30, 19, 19)
""" Size of the number behind each group, 1 being the one of a sign's text. """

CROWD: tuple[tuple[int, int], ...] = tuple((side * x, PALACE_Z + z) for z in (-27, -25, -23) for x in (4, 6, 8, 10) for side in (-1, 1))
""" Where the players of the other groups stand on the square, the first ones of a longer list. """

ROCKETS: tuple[tuple[int, int, int], ...] = ((-14, 12, 16), (14, 14, 18), (-24, 20, 22), (24, 20, 20), (-7, 26, 14), (7, 26, 15))
""" Offsets x and y from the top of the winners' step of each firework, and how many ticks it flies. """


# Functions
def write_stage() -> None:
	""" Write the functions that set, move and clear the stage, run in the dimension of the map. """
	path: str = f"{Mem.ctx.project_id}:competitive/ceremony/stage"
	write_set(path)
	write_columns(path)
	write_burst(path)
	write_gilding(path)
	write_crystals(path)
	write_lighting(path)
	write_waves(path)

	# A mannequin would fall on its side for a second before it disappears, so that happens in the void
	top: int = SHOWS[3].acts[-1].height
	back, front = STEP_BLOCKS
	columns: str = "\n".join(f"fill {x - 1} {105 + drop} {back} {x + 1} {105 + drop + top - 1} {front} air" for x, drop in COLUMNS)
	write_function(f"{path}/clear", f"""
execute as {stage_entity()} at @s run tp @s ~ ~-500 ~
kill {stage_entity()}
{columns}
fill -15 104 {PALACE_Z - 32} 15 135 {PALACE_Z - 21} air replace light
scoreboard players set #finale_left {Mem.ctx.project_id}.data 0
scoreboard players set #gild_left {Mem.ctx.project_id}.data 0
""")


def write_set(path: str) -> None:
	""" Write what is there when the curtain rises. """
	ns: str = Mem.ctx.project_id
	write_function(f"{path}/prepare", f"function {path}/clear\nfunction {path}/light")

	member: str = f"{ns}:competitive crowd"
	crowd_lines: str = "\n".join(
		f"execute if data storage {member}[{index}] positioned {x + 0.5} 110 {z + 0.5} positioned over motion_blocking_no_leaves run function {path}/stand_crowd with storage {member}[{index}]"
		for index, (x, z) in enumerate(CROWD)
	)
	write_function(f"{path}/build", "\n".join((
		*(
			f"execute if data storage {ns}:competitive podium[{row}] positioned {ORIGIN[0] + x} {ORIGIN[1] + drop} {ORIGIN[2]} run function {path}/build_{row}"
			for row, (x, drop) in enumerate(COLUMNS)
		),
		crowd_lines,
		f"function {path}/lamps",
	)))
	write_function(f"{path}/stand_crowd", f'$summon mannequin ~ ~ ~ {{{body("crowd")},Rotation:[180f,-25f]}}')

	for row in range(len(COLUMNS)):
		column: str = f"{ns}.finale.column_{row}"
		rising: str = f'"{column}","{ns}.finale.climbing"'
		cap: list[str] = [
			f'summon block_display ~{x} ~{-layer - 0.5} ~{z} {{Tags:[{tags("cap")},{rising}],teleport_duration:2,{LIT},block_state:"{ICE}",{block_pose(1.01)}}}'
			for layer in range(CAP_LAYERS) for x in (-1, 0, 1) for z in (-1, 0, 1)
		]
		members: str = f"storage {ns}:competitive podium[{row}].members"
		write_function(f"{path}/build_{row}", "\n".join((
			*cap,
			f'summon text_display ~ ~-1.5 ~1.54 {{Tags:[{tags("count")},{rising}],teleport_duration:2,{LIT},background:0,shadow:true,text:"0",{text_pose(4.4)}}}',
			f"execute unless data {members}[1] run return run function {path}/stand_{row} with {members}[0]",
			f"execute if data {members}[2] run return run function {path}/build_tiers_{row}",
			*(f"execute positioned ~{x} ~ ~{z} run function {path}/stand_{row} with {members}[{index}]" for index, (x, z) in enumerate(PODIUM_SPOTS[:2])),
		)))
		write_function(f"{path}/build_tiers_{row}", "\n".join((
			*(
				f'summon block_display ~{x} ~{TIER - 0.5} ~{z} {{Tags:[{tags("cap")},{rising}],teleport_duration:2,{LIT},block_state:"{ICE}",{block_pose(1)}}}'
				for x in (-1, 0, 1) for z in (-1, 0)
			),
			*(
				f"execute if data {members}[{index}] positioned ~{x} ~{0 if z > 0 else TIER} ~{z} run function {path}/stand_{row} with {members}[{index}]"
				for index, (x, z) in enumerate(PODIUM_SPOTS)
			),
		)))
		shell: str = "\n".join(
			f'summon block_display ~ ~{height + 0.5} ~ {{Tags:[{tags("ice")},{rising}],teleport_duration:2,{LIT},block_state:"{SHELL}",{block_pose(1.04 - 0.02 * height)}}}'
			for height in (0, 1)
		)
		write_function(f"{path}/stand_{row}", f"$summon mannequin ~ ~ ~ {{{body('body', rising)},Rotation:[0f,0f]}}\n{shell}")


def write_columns(path: str) -> None:
	""" Write the climb: its speed grows then shrinks by #finale_push during RAMP ticks, which `Act.lifted` in `definitions.py` mirrors. """
	ns: str = Mem.ctx.project_id
	data: str = f"{ns}.data"
	climbing: str = f"@e[tag={ns}.finale.climbing]"
	write_function(f"{path}/tick", f"""
execute if score #finale_left {data} matches 1.. run function {path}/climb
execute if score #gild_left {data} matches 1.. run function {path}/gild
""")
	write_function(f"{path}/climb", f"""
scoreboard players remove #finale_left {data} 1
execute if score #finale_left {data} >= #finale_braked {data} run scoreboard players operation #finale_speed {data} += #finale_push {data}
execute unless score #finale_left {data} matches {RAMP}.. run scoreboard players operation #finale_speed {data} -= #finale_push {data}
execute store result storage {ns}:competitive finale.lift double 0.00001 run scoreboard players get #finale_speed {data}
function {path}/lift with storage {ns}:competitive finale

# The points of a column are those of its group once it stops: from + gain * ticks climbed / ticks of the climb
scoreboard players operation #finale_count {data} = #finale_climb {data}
scoreboard players operation #finale_count {data} -= #finale_left {data}
scoreboard players operation #finale_count {data} *= #finale_gain {data}
scoreboard players operation #finale_count {data} /= #finale_climb {data}
scoreboard players operation #finale_count {data} += #finale_from {data}
execute as @e[type=text_display,tag={ns}.finale.count,tag={ns}.finale.climbing] run data modify entity @s text set value {{score:{{name:"#finale_count",objective:"{data}"}},bold:true}}
execute at @e[type=text_display,tag={ns}.finale.count,tag={ns}.finale.climbing] run particle snowflake ~ ~-0.5 ~-1.5 1.7 0.4 1.7 0.02 5 force
""")
	write_function(f"{path}/lift", f"$execute as {climbing} at @s run tp @s ~ ~$(lift) ~")


def write_burst(path: str) -> None:
	""" Write what happens to a group when its ice breaks, run at the feet of its members. """
	ns: str = Mem.ctx.project_id
	for row, scale in enumerate(NUMERAL_SCALES):
		column: str = f"tag={ns}.finale.column_{row}"
		group: str = f"storage {ns}:competitive podium[{row}]"
		numeral: str = f"@e[type=text_display,tag={ns}.finale.numeral,{column}]"
		write_function(f"{path}/burst_{row}", f"""
execute as {stage_entity("ice")[:-1]},{column}] at @s run particle block{{block_state:"{SHELL}"}} ~ ~ ~ 0.4 0.4 0.4 0.2 60 force
kill {stage_entity("ice")[:-1]},{column}]
execute at {stage_entity("crystal")} run particle block{{block_state:"{SHELL}"}} ~ ~0.7 ~ 0.3 0.5 0.3 0.3 12 force
kill {stage_entity("crystal")}
execute as {stage_entity("cap")[:-1]},{column}] run data modify entity @s block_state set from {group}.bar
tag {stage_entity("body")[:-1]},{column}] add {ns}.finale.dancing
{name_lines(row)}
{shard_lines(row)}
execute unless data {group}.members[2] run function {path}/numeral_{row} with {group}
execute if data {group}.members[2] positioned ~ ~1.7 ~ run function {path}/numeral_{row} with {group}
particle snowflake ~ ~1 ~ 1.4 1 1.4 0.25 160 force

# The metal then runs down the column, one layer per tick
scoreboard players set #gild_left {ns}.data {SHOWS[3].acts[2 - row].height}
scoreboard players set #gild_floor {ns}.data {105 + COLUMNS[row][1]}
data modify storage {ns}:competitive finale.x set value {COLUMNS[row][0]}
data modify storage {ns}:competitive finale.bar set from {group}.bar
""")
		write_function(f"{path}/numeral_{row}", (
			f'$summon text_display ~ ~-0.2 ~-1.35 {{Tags:[{tags("numeral")},"{ns}.finale.column_{row}"],{LIT},width:12f,height:12f,background:0,shadow:true,'
			f'text:{{text:"$(place)",color:"$(color)",bold:true}},{text_pose(0.1)}}}'
		))

		# The tick after, since a display snaps to its first pose
		shards: str = f"@e[type=block_display,tag={ns}.finale.shard,{column}"
		write_function(f"{path}/scatter_{row}", "\n".join((
			f"execute as {numeral} run data merge entity @s {{start_interpolation:-1,interpolation_duration:7,{text_pose(scale * 1.15)}}}",
			*(
				f"execute as {shards},tag={ns}.finale.shard_{index}] run data merge entity @s {{start_interpolation:-1,interpolation_duration:18,{shard_pose(index)}}}"
				for index in range(SHARDS)
			),
		)))
		write_function(f"{path}/settle_{row}", f"""
execute as {numeral} run data merge entity @s {{start_interpolation:-1,interpolation_duration:6,{text_pose(scale)}}}
kill {shards}]
""")

	write_function(f"{path}/fireworks", "\n".join(
		f'summon firework_rocket {ORIGIN[0] + x} {ORIGIN[1] + y} {PALACE_Z - 24} {{LifeTime:{life},FireworksItem:{{id:"firework_rocket",count:1,components:{{"minecraft:fireworks":{{'
		f'explosions:[{{shape:"{shape}",colors:[I;16765514,16777215],fade_colors:[I;9422842],has_twinkle:true,has_trail:true}}]}}}}}}}}'
		for (x, y, life), shape in zip(ROCKETS, ("large_ball", "large_ball", "burst", "burst", "star", "star"), strict=True)
	))


def write_gilding(path: str) -> None:
	ns: str = Mem.ctx.project_id
	write_function(f"{path}/gild", f"""
scoreboard players remove #gild_left {ns}.data 1
scoreboard players operation #gild_y {ns}.data = #gild_floor {ns}.data
execute store result storage {ns}:competitive finale.y int 1 run scoreboard players operation #gild_y {ns}.data += #gild_left {ns}.data
function {path}/gild_layer with storage {ns}:competitive finale
""")
	write_function(f"{path}/gild_layer", """
$execute positioned $(x) $(y) -32 run fill ~-1 ~ ~-1 ~1 ~ ~1 $(bar)
$execute positioned $(x) $(y) -32 run particle wax_off ~0.5 ~0.5 ~0.5 1 0.3 1 2 14 force
""")


def write_crystals(path: str) -> None:
	""" Write the crystals that push out of the top of a column, run at the feet of its group, then their growth at the next tick. """
	ns: str = Mem.ctx.project_id
	each: int = len(CRYSTALS) // len(CRACK_DELAYS)
	for creak in range(len(CRACK_DELAYS)):
		grown: list[tuple[int, tuple[float, float, float]]] = list(enumerate(CRYSTALS))[creak * each:(creak + 1) * each]
		write_function(f"{path}/crystals_{creak}", "\n".join(
			f'summon block_display ~{x} ~ ~{z} {{Tags:[{tags("crystal")},"{ns}.finale.crystal_{index}"],Rotation:[{index * 47 % 90}f,0f],{LIT},block_state:"ice_crystal",{standing_pose(0.05)}}}'
			for index, (x, z, _) in grown
		))
		write_function(f"{path}/grow_{creak}", "\n".join(
			f"execute as @e[type=block_display,tag={ns}.finale.crystal_{index}] run data merge entity @s {{start_interpolation:-1,interpolation_duration:3,{standing_pose(size)}}}"
			for index, (_, _, size) in grown
		))


def name_lines(row: int) -> str:
	""" The names of a group on the front of its column, below its points. """
	ns: str = Mem.ctx.project_id
	return "\n".join(
		f"execute if data storage {ns}:competitive podium[{row}].members[{index}] run "
		f'summon text_display ~ ~{-1.95 - 0.32 * index:.2f} ~1.54 {{Tags:[{tags("name")}],{LIT},background:0,shadow:true,line_width:400,'
		f'text:{{nbt:"podium[{row}].members[{index}].name",storage:"{ns}:competitive",interpret:true}},{text_pose(1.2)}}}'
		for index in range(len(PODIUM_SPOTS))
	)


def shard_lines(row: int) -> str:
	ns: str = Mem.ctx.project_id
	return "\n".join(
		f'summon block_display ~ ~1 ~ {{Tags:[{tags("shard")},"{ns}.finale.column_{row}","{ns}.finale.shard_{index}"],{LIT},block_state:"{SHELL}",{block_pose(0.5)}}}'
		for index in range(SHARDS)
	)


def shard_pose(index: int) -> str:
	""" Where a shard flies: evenly spread around the group, turning and shrinking to nothing. """
	turn: float = math.radians(index * 137.5)
	reach: float = 4 + index % 4
	spin: tuple[float, float, float, float] = (math.sin(turn) * 0.8, math.cos(turn) * 0.6, 0.3, 0.2)
	return (
		f"transformation:{{translation:{floats(reach * math.sin(turn), 1.5 + index % 5 * 0.8, reach * math.cos(turn))},"
		f"scale:{floats(0, 0, 0)},left_rotation:{floats(*spin)},right_rotation:{floats(0, 0, 0, 1)}}}"
	)

