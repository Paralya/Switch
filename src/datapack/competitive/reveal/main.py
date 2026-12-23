""" The reveal of a vote on the big board: the votes fly to their game, then what the groups bought, one kind at a time, then the game that wins.

The score {ns}.competitive.tally of #<stage>_<slot> holds the votes of a game after each stage. A stage that changes nothing is skipped.
"""
# Imports
from stewbeet import Mem, write_function

from ...utils.timeline import timeline_start, write_timeline
from ..texts import ATTACHED
from ..vote import SLOTS
from .definitions import FULL, LONGEST_WAVES, OPENING_TICKS, SEAT_TICKS, STAGES
from .flight import LANES, TIPS, flight_tables, write_flight
from .rows import write_rows
from .shots import stages_shot
from .winner import write_winner

# Constants
LEAST_PEAK: int = 3
""" Votes that fill a bar when no game reaches them, so that a single vote looks small. """

UNFOLD_TICK: int = 24
""" When the first row opens. The next ones follow, 3 ticks apart. """


# Functions
def write_reveal() -> None:
	write_start()
	write_tick()
	write_rows()
	write_flight()
	write_winner()


def write_start() -> None:
	""" Write reveal/start, run once the winner is known. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal"
	competitive: str = f"{ns}.competitive"
	slots: range = range(1, SLOTS + 1)
	numbers: str = "\n".join(
		f"execute if data storage {ns}:main selections[{slot - 1}] run scoreboard players operation #peak {competitive} > #{stage}_{slot} {competitive}.tally"
		for slot in slots for stage in range(len(STAGES))
	)
	write_function(f"{path}/start", f"""
scoreboard players set #winner {competitive} 0
function {path}/find_winner with storage {ns}:competitive

# An advancement counts the votes of the winner, without the ones bought
{chr(10).join(f"execute if score #winner {competitive} matches {slot} run scoreboard players operation #max {ns}.data = #0_{slot} {competitive}.tally" for slot in slots)}

scoreboard players operation #tied {competitive} = #modulo_rand {ns}.data
scoreboard players set #peak {competitive} {LEAST_PEAK}
{numbers}

data modify storage {ns}:competitive flight set value {flight_tables()}
scoreboard players set #lanes {competitive} {len(LANES)}
scoreboard players set #longest {competitive} {LONGEST_WAVES}
scoreboard players set #tip_width {competitive} {FULL // TIPS}

function {ns}:competitive/board/clear
execute in {ns}:game run function {path}/rows/draw
execute in {ns}:game run function #cinemalya:v1/launch_path {{with:{stages_shot().cinemalya(tags=[f"{competitive}.board", f"{ns}.reveal.camera_1"])}}}
dialog clear {ATTACHED}
title {ATTACHED} actionbar ""
data modify storage {ns}:competitive immunities set value []
{chr(10).join(f"execute if score #immunity_{slot} {competitive} matches 1.. run function {path}/name_immunity {{slot:{slot}}}" for slot in slots)}
scoreboard players set #reveal {competitive} 1
scoreboard players set #camera {competitive} 1
scoreboard players set #stage {competitive} -1
scoreboard players set #reveal_draw_active {ns}.data 0
scoreboard players set #reveal_winner_active {ns}.data 0
{timeline_start("reveal_opening")}
""")
	write_function(f"{path}/name_immunity", f"""
$execute store result storage {ns}:competitive temp.group int 1 run scoreboard players get #immunity_$(slot) {competitive}
function {path}/name_immunity_group with storage {ns}:competitive temp
""")
	write_function(f"{path}/name_immunity_group", f"$data modify storage {ns}:competitive immunities append from storage {ns}:competitive groups.$(group)")
	write_function(f"{path}/find_winner", "\n".join(
		f"execute if data storage {ns}:main selections[{slot - 1}] run data modify storage {ns}:competitive temp.key set from storage {ns}:main selections[{slot - 1}].key\n"
		f'$execute if score #winner {competitive} matches 0 if data storage {ns}:competitive temp{{key:"$(last)"}} run scoreboard players set #winner {competitive} {slot}'
		for slot in slots
	))

	click: str = f"execute as {ATTACHED} at @s run playsound minecraft:block.iron_trapdoor.open ambient @s ~ ~ ~ 0.5"
	write_timeline("reveal_opening", f"{path}/opening", [
		(SEAT_TICKS, f"execute as {ATTACHED} run function {path}/seat\nexecute as {ATTACHED} at @s run playsound minecraft:item.elytra.flying ambient @s ~ ~ ~ 0.35 1.5"),
		*(
			(UNFOLD_TICK + 3 * (slot - 1), f"execute if data storage {ns}:main selections[{slot - 1}] run function {path}/opening/unfold {{slot:{slot},pitch:{0.9 + 0.1 * slot:.1f}}}")
			for slot in slots
		),
		(OPENING_TICKS, f"scoreboard players set #reveal_opening_active {ns}.data 0\nexecute as {ATTACHED} run stopsound @s ambient minecraft:item.elytra.flying\nfunction {path}/next"),
	])
	write_function(f"{path}/opening/unfold", f"$scoreboard players set #to_open_$(slot) {competitive} {FULL}\n${click} $(pitch)")
	write_function(f"{path}/seat", f"""
gamemode spectator @s
execute in {ns}:game run tp @s {" ".join(map(str, stages_shot().pose(SEAT_TICKS)))}
""")


def write_tick() -> None:
	""" Write reveal/tick, run until the game launches, and reveal/next, which goes to the next stage or to the end. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal"
	competitive: str = f"{ns}.competitive"
	cameras: str = "\n".join(
		f"execute if score #camera {competitive} matches {camera} as @a[tag=!detached,gamemode=spectator] run spectate @e[type=item_display,tag={ns}.reveal.camera_{camera},limit=1] @s"
		for camera in (1, 2)
	)
	write_function(f"{path}/tick", f"""
execute unless score #reveal {competitive} matches 1.. run return 0
{cameras}
execute unless score #reveal {competitive} matches 1 run return 0

function {path}/rows/calm
function {path}/rows/move
execute if score #reveal_opening_active {ns}.data matches 1 run return run function {path}/opening/tick
execute if score #reveal_draw_active {ns}.data matches 1 run return run execute in {ns}:game run function {path}/draw/tick
execute if score #reveal_winner_active {ns}.data matches 1 run return run execute in {ns}:game run function {path}/winner/tick
execute in {ns}:game run function {path}/flight/tick
""")
	write_function(f"{path}/next", f"""
scoreboard players add #stage {competitive} 1
{chr(10).join(f"execute if score #stage {competitive} matches {stage} run return run function {path}/stage_{stage}" for stage in range(len(STAGES)))}
execute if score #tied {competitive} matches 2.. run return run function {path}/draw/start
function {path}/winner/start
""")

