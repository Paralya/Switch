""" The map of a session: its copy in {ns}:game, the hour and the rules it needs, and how the players reach it. """
# Imports
from stewbeet import Mem, write_function

from .definitions import ARRIVAL, PALACE, PALACE_Z
from .texts import ATTACHED, dumps, tell

# Constants
ARRIVAL_FLOOR: str = f"0 100 {PALACE_Z + 11}"
""" A block of the ground, there as soon as the map is. """

FALL_Y: int = 95
""" Under every floor of the palace, but above the islets around it and the barriers of the border. """

ARRIVAL_AREA: str = f"0 {PALACE_Z + 11} 1 4 under 101 false"
CROWD_AREA: str = f"0 {PALACE_Z + 6} 1.5 5 under 101 false"
WIDE_AREA: str = f"0 {PALACE_Z + 4} 1.5 10 under 101 false"
""" spreadplayers arguments of the arrival: one player, up to 32 at once in full view of the board, up to 60. None lands on the furniture. """

LOADED_AREAS: tuple[str, ...] = tuple(
	f"{x} {PALACE_Z + z} {to_x} {PALACE_Z + to_z}" for x, z, to_x, to_z in ((-16, -48, 15, 15), (16, -16, 63, 15), (-48, -16, -17, 15))
)
""" forceload arguments of the square, the shop and the arena, whose displays stay loaded for the whole session. """


# Functions
def write_palace() -> None:
	write_copy()
	write_settling()
	write_arrival()


def write_copy() -> None:
	""" Write palace/copy, which makes the copy that is not there, or palace/missing when the original is not there either. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/palace"
	error: dict[str, object] = {"nbt": "ParalyaError", "storage": f"{ns}:main", "interpret": True}
	missing: tuple[str, str] = (
		f"La map de la session n'est pas là\nCollez sa schématique dans minecraft:overworld, en 0 101 {PALACE_Z}",
		f"The map of the session is missing\nPaste its schematic in minecraft:overworld, at 0 101 {PALACE_Z}",
	)
	write_function(f"{path}/missing", "\n".join(
		f"tellraw @s[scores={{{ns}.lang={score}}}] {dumps([error, f' {text}'])}" for score, text in enumerate(missing)
	))
	write_function(f"{path}/copy", f"""
execute in minecraft:overworld run forceload add 0 {PALACE_Z + 11}
execute store success score #copied {ns}.competitive in minecraft:overworld unless block {ARRIVAL_FLOOR} air
execute in minecraft:overworld run forceload remove 0 {PALACE_Z + 11}
execute if score #copied {ns}.competitive matches 0 run return run function {path}/missing
function {ns}:maps/survival/{PALACE}/regenerate
{tell("@s", ["La map de la session se construit\nRouvrez la session dans 40s"], ["The map of the session is being built\nOpen the session again in 40s"])}
""")

	# The end of a regeneration unloads the map, even under a session opened meanwhile
	write_function(f"{ns}:maps/survival/{PALACE}/regenerate", "\n".join(
		f"execute unless score #rg_{PALACE} {ns}.data matches 1.. if score #state {ns}.competitive matches 1.. in {ns}:game run forceload add {area}"
		for area in LOADED_AREAS
	))


def write_settling() -> None:
	""" Write palace/settle, since the end of a game leaves its hour and rules. """
	ns: str = Mem.ctx.project_id
	loaded: str = "\n".join(f"execute in {ns}:game run forceload add {area}" for area in LOADED_AREAS)
	write_function(f"{ns}:competitive/palace/settle", f"""
{loaded}
time of {ns}:game set 18000
execute in {ns}:game run gamerule minecraft:pvp false
execute in {ns}:game run gamerule minecraft:fall_damage false
execute in {ns}:game run gamerule minecraft:random_tick_speed 0
execute in {ns}:game run gamerule minecraft:send_command_feedback false
""")


def write_arrival() -> None:
	""" Write how one player reaches the map, how all of them do at once, and what the ones outside the session see. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive"
	outside: tuple[str, str] = (
		"Une session compétitive est en cours\nVous la regardez en spectateur\nUn organisateur peut vous y ajouter",
		"A competitive session is running\nYou are watching it as a spectator\nAn organizer can add you to it",
	)
	write_function(f"{path}/arrive", f"""
execute if entity @s[tag={ns}.competitive.viewer] run function {path}/ceremony/leave
execute if score #finale_active {ns}.data matches 1 run return run function {path}/ceremony/join
function #cinemalya:v1/stop {{with:{{restore:false}}}}
clear @s
effect clear @s
gamemode adventure @s
effect give @s saturation infinite 0 true
effect give @s resistance infinite 4 true
execute in {ns}:game run spawnpoint @s 0 101 {PALACE_Z + 11}
function {path}/to_arrival
execute if score #state {ns}.competitive matches 1 run function {path}/banners/propose
execute if score #engine_state {ns}.data matches 2 if score #voting_timer {ns}.data matches 1.. run function {ns}:engine/voting_time/message
execute if score #auction {ns}.competitive matches 1.. run function {path}/auction/join
""")
	write_function(f"{path}/to_arrival", f"""
execute in {ns}:game run tp @s {ARRIVAL} 180 0
execute in {ns}:game run spreadplayers {ARRIVAL_AREA} @s
execute at @s run tp @s ~ ~ ~ 180 0
""")
	# Placed one by one, two players could stand in each other
	write_function(f"{path}/gather", f"""
execute as {ATTACHED} run function {path}/arrive
execute in {ns}:game store success score #spread {ns}.competitive run spreadplayers {CROWD_AREA} {ATTACHED}
execute if score #spread {ns}.competitive matches 0 in {ns}:game run spreadplayers {WIDE_AREA} {ATTACHED}
execute as {ATTACHED} at @s run tp @s ~ ~ ~ 180 0
""")
	write_function(f"{path}/spectate", f"""
function {ns}:player/practice/disable
tag @s add detached
tag @s add {ns}.competitive.spectator
clear @s
gamemode spectator @s
execute in {ns}:game run tp @s {ARRIVAL} 180 0
tp @s @r[tag=!detached]
{tell("@s", [outside[0]], [outside[1]])}
""")

