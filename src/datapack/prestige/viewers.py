""" The audience of the ceremony: taken from the lobby or the end of a game, and set back down exactly where it was. """
# Imports
from stewbeet import Mem, write_function

from ...resource_pack.prestige.effects import BACK_EFFECT, PULL_EFFECT, opening_effect_path, stage_effect_path
from .definitions import GROUPS, RANKS

# Constants
SEAT: dict[str, str] = {
	"dimension": "Dimension", "gamemode": "playerGameType",
	"x": "Pos[0]", "y": "Pos[1]", "z": "Pos[2]", "yaw": "Rotation[0]", "pitch": "Rotation[1]",
}
""" What is remembered of a viewer, and where their data holds it. """


# Functions
def write_viewers() -> None:
	""" Write the functions run as one viewer. A `viewer` has a screen effect of the ceremony, a `seated` one is on the stage. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/ceremony/viewer"
	seat: str = f"{ns}:prestige seat"

	# /seat (everyone's before anyone is moved: a player takes those who watch through their eyes along to another dimension)
	remembered: str = "\n".join(f"data modify storage {seat}.{key} set from entity @s {source}" for key, source in SEAT.items())
	write_function(f"{path}/seat", f"""
function #cinemalya:v1/stop {{with:{{restore:true}}}}
ride @s dismount

execute store result storage {seat}.id int 1 run scoreboard players get @s {ns}.id
{remembered}
function {path}/keep_seat with storage {seat}

tag @s add {ns}.prestige.seated
attribute @s waypoint_receive_range base set 0
gamemode spectator @s
""")
	write_function(f"{path}/keep_seat", f"$data modify storage {ns}:prestige seats.i$(id) set from storage {seat}")

	# /opening and /title (macro: rank and count, the number of heroes)
	opening, stage = (effect("$(rank)", "$(count)") for effect in (opening_effect_path, stage_effect_path))
	write_function(f"{path}/opening", f"$posteffect add @a[tag={ns}.prestige.seated] {ns}:{opening}")
	write_function(f"{path}/title", f"""
$posteffect remove @a[tag={ns}.prestige.seated] {ns}:{opening}
$posteffect add @a[tag={ns}.prestige.seated] {ns}:{stage}
""")

	# /return
	gamemodes: str = "\n".join(
		f"execute if data storage {seat}{{gamemode:{number}}} run gamemode {gamemode} @s"
		for number, gamemode in enumerate(("survival", "creative", "adventure", "spectator"))
	)
	write_function(f"{path}/return", f"""
execute unless entity @s[tag={ns}.prestige.seated] run return fail
tag @s remove {ns}.prestige.seated
attribute @s waypoint_receive_range base reset
spectate

execute store result storage {seat}.id int 1 run scoreboard players get @s {ns}.id
function {path}/take_seat with storage {seat}
{gamemodes}
function {path}/teleport with storage {seat}
execute if entity @s[tag={ns}.jump_timing] run function {ns}:player/jump_timer/resume

function {path}/remove_effects
posteffect add @s {ns}:{BACK_EFFECT}
""")
	write_function(f"{path}/take_seat", f"""
$data modify storage {seat} set from storage {ns}:prestige seats.i$(id)
$data remove storage {ns}:prestige seats.i$(id)
""")
	write_function(f"{path}/teleport", "$execute in $(dimension) run tp @s $(x) $(y) $(z) $(yaw) $(pitch)")

	# /rejoin (from the next login of a viewer who left during a ceremony)
	write_function(f"{path}/rejoin", f"""
function {path}/leave
execute at @s run function {ns}:player/joined
""")

	# /leave (at the end, or as soon as a ceremony is cut short)
	write_function(f"{path}/leave", f"""
tag @s remove {ns}.prestige.viewer
tag @s remove {ns}.prestige.hero
function {path}/return
function {path}/remove_effects
""")

	# /remove_effects (of any ceremony, as a viewer may come back during another one)
	effects: list[str] = [
		PULL_EFFECT, BACK_EFFECT,
		*(effect(rank, heroes) for rank in RANKS for heroes in GROUPS for effect in (opening_effect_path, stage_effect_path)),
	]
	write_function(f"{path}/remove_effects", "\n".join(f"posteffect remove @s {ns}:{effect}" for effect in effects))

