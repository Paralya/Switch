""" The audience of the ceremony: taken from the lobby or the end of a game, and set back down exactly where it was. """
# Imports
from stewbeet import Mem, write_function

from ...resource_pack.prestige.effects import BACK_EFFECT, OPENING_EFFECT, PULL_EFFECT, stage_effect_path
from .definitions import RANKS, REVEAL_TICK
from .shots import SHOTS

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

	# /seat
	first_view: str = " ".join(map(str, SHOTS[0].pose(REVEAL_TICK)))
	remembered: str = "\n".join(f"data modify storage {seat}.{key} set from entity @s {source}" for key, source in SEAT.items())
	write_function(f"{path}/seat", f"""
posteffect remove @s {ns}:{PULL_EFFECT}
function #cinemalya:v1/stop {{with:{{restore:true}}}}
ride @s dismount

execute store result storage {seat}.id int 1 run scoreboard players get @s {ns}.id
{remembered}
function {path}/keep_seat with storage {seat}

tag @s add {ns}.prestige.seated
attribute @s waypoint_receive_range base set 0
gamemode spectator @s
execute in minecraft:overworld run tp @s {first_view}
""")
	write_function(f"{path}/keep_seat", f"$data modify storage {ns}:prestige seats.i$(id) set from storage {seat}")

	# /title (macro: rank)
	write_function(f"{path}/title", f"""
posteffect remove @a[tag={ns}.prestige.seated] {ns}:{OPENING_EFFECT}
$posteffect add @a[tag={ns}.prestige.seated] {ns}:{stage_effect_path("$(rank)")}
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
	effects: list[str] = [PULL_EFFECT, OPENING_EFFECT, BACK_EFFECT, *(stage_effect_path(rank) for rank in RANKS)]
	write_function(f"{path}/remove_effects", "\n".join(f"posteffect remove @s {ns}:{effect}" for effect in effects))

