""" The first login: when it starts, what stays true during it, how it ends, and the worlds it keeps loaded meanwhile. """
# Imports
from beet import Font
from stewbeet import Mem, write_function

from ...resource_pack.welcome.effects import EFFECTS, WAKE_EFFECT
from .choice import LOBBY_CHUNKS, PATIENCE, write_choice
from .definitions import CUT_TICKS, WAKE_TICKS, WORLDS
from .journey import DEPARTURE, write_journey
from .scenes.main import SCENES, write_scenes

# Constants
LINGER_TICKS: int = 140
""" Ticks the worlds stay loaded after the last player is gone, longer than any actor stays on stage. """
STRIP_TICKS: int = 2
""" Ticks between two strips of chunks. The game freezes until a forced chunk is loaded, and loads the two next to it meanwhile. """
NOTHING_FONT: str = "welcome/nothing"
""" Its space goes back by 4 pixels, the padding of a sidebar: a sidebar with that title and no line is 0 pixel wide. """


# Functions
def main() -> None:
	""" Write the first login: the choice of the language, then the journey through the cube. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:welcome"
	write_scenes()
	write_choice()
	write_journey()
	write_worlds()

	# The team of a new player has a sidebar of its own, which hides the one of the game in progress.
	# Nobody is halfway through the welcome after a load: a server that stops leaves its players at a tick their screen has forgotten
	Mem.ctx.assets.fonts[f"{ns}:{NOTHING_FONT}"] = Font({"providers": [{"type": "space", "advances": {" ": -4}}]})
	write_function(f"{ns}:load", f"""
scoreboard objectives add {ns}.welcome dummy
scoreboard objectives add {ns}.welcome.language dummy
scoreboard objectives add {ns}.welcome.sidebar dummy {{"text":" ","font":"{ns}:{NOTHING_FONT}"}}
scoreboard objectives setdisplay sidebar.team.aqua {ns}.welcome.sidebar
team add {ns}.welcome
team modify {ns}.welcome color aqua
team modify {ns}.welcome collisionRule never
team modify {ns}.welcome nametagVisibility never
team modify {ns}.welcome seeFriendlyInvisibles false
scoreboard players reset * {ns}.welcome
""")

	# /player: every tick as a player who has no language yet
	write_function(f"{path}/player", f"""
execute unless score @s {ns}.reconnect = #score {ns}.reconnect run scoreboard players reset @s {ns}.welcome
execute unless score @s {ns}.welcome matches -{PATIENCE}.. run return run function {path}/enter
scoreboard players set #welcome_open {ns}.data {LINGER_TICKS}
scoreboard players add @s {ns}.welcome 1

# A death takes the invisibility away
execute if score #tick {ns}.data matches 5 run effect give @s invisibility infinite 0 true
execute if score #tick {ns}.data matches 5 run stopsound @s music
execute unless score @s {ns}.welcome matches {DEPARTURE}..{DEPARTURE + CUT_TICKS[-1] - 1} run scoreboard players add #players_in_lobby {ns}.data 1

execute if score @s {ns}.welcome matches ..{DEPARTURE - 1} run return run function {path}/choice/tick
function {path}/journey/tick
""")

	# /enter: whoever comes back after their click goes on to the tutorial, without the journey they were cut from
	write_function(f"{path}/enter", f"""
execute if score @s {ns}.welcome.language matches 10..11 run return run function {path}/arrive
execute unless score #welcome_open {ns}.data matches 1.. run function {path}/open
tag @s add detached
tag @s remove {ns}.prestige.viewer
team join {ns}.welcome @s
function {path}/choice/start
""")

	# /arrive: the language comes from the value of the side they clicked, 10 or 11
	write_function(f"{path}/remove_effects", "\n".join(f"posteffect remove @s {ns}:{effect}" for effect in EFFECTS))
	write_function(f"{path}/arrive", f"""
scoreboard players operation @s {ns}.lang = @s {ns}.welcome.language
scoreboard players remove @s {ns}.lang 10
scoreboard players reset @s {ns}.welcome
scoreboard players reset @s {ns}.welcome.language

function #cinemalya:v1/stop {{with:{{restore:false}}}}
function {path}/choice/clear
function {path}/remove_effects
effect clear @s invisibility
function {ns}:utils/reset_attributes
function {ns}:player/trigger/reset
team leave @s
title @s actionbar ""
title @s reset
gamemode adventure @s

# The tutorial for a new player, the lobby for whoever has done it already
execute unless score @s {ns}.id matches 1.. run function {ns}:player/set_id
execute in minecraft:overworld unless entity @s[team={ns}.tutorial] run tp @s 0 69.69 0 0 0
scoreboard players operation @s {ns}.reconnect = #score {ns}.reconnect
function {ns}:player/joined

posteffect add @s {ns}:{WAKE_EFFECT}
schedule function {path}/awake {WAKE_TICKS}t append
""")
	write_function(f"{path}/awake", f"""
posteffect remove @a {ns}:{WAKE_EFFECT}
execute as @a[team={ns}.tutorial,scores={{{ns}.tutorial=0}}] at @s run function {ns}:player/tutorial/second
""")


def write_worlds() -> None:
	""" Write the functions for everybody, which keep the worlds loaded while somebody is on the way. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:welcome"
	forced: dict[str, str] = {world.map: scene.chunks for world, scene in zip(WORLDS, SCENES, strict=True)}
	strips: list[str] = [strip for chunks in forced.values() for strip in cut_strips(chunks)]

	write_function(f"{ns}:tick", f"execute if score #welcome_open {ns}.data matches 1.. run function {path}/tick")
	write_function(f"{path}/open", f"""
scoreboard players set #welcome_strip {ns}.data 0
execute in minecraft:overworld run forceload add {LOBBY_CHUNKS}
""")
	write_function(f"{path}/spread", "\n".join((
		*(f"execute if score #welcome_strip {ns}.data matches {rank * STRIP_TICKS} in minecraft:overworld run forceload add {strip}"
			for rank, strip in enumerate(strips)),
		f"scoreboard players add #welcome_strip {ns}.data 1",
	)))
	write_function(f"{path}/tick", f"""
scoreboard players remove #welcome_open {ns}.data 1
execute if score #welcome_strip {ns}.data matches ..{(len(strips) - 1) * STRIP_TICKS} run function {path}/spread
execute if score #welcome_actors {ns}.data matches 1.. run function {path}/scenes/tick
execute if score #tick {ns}.data matches 10 run function {path}/choice/sweep
execute if score #welcome_open {ns}.data matches ..0 run function {path}/close
""")

	# The rebuild of a map forces its chunks too, and calls /settle/<map> once it has released them
	released: str = "\n".join(f"execute unless score #rg_{name} {ns}.data matches 1.. run function {path}/settle/{name}" for name in forced)
	write_function(f"{path}/close", f"""
kill @e[tag={ns}.welcome.actor]
kill @e[tag={ns}.welcome.prop]
execute in minecraft:overworld run forceload remove {LOBBY_CHUNKS}
{released}
""")
	for name, chunks in forced.items():
		write_function(f"{path}/settle/{name}", f"""
execute if score #welcome_open {ns}.data matches 1.. in minecraft:overworld run return run forceload add {chunks}
execute in minecraft:overworld run forceload remove {chunks}
""")


def cut_strips(chunks: str) -> list[str]:
	""" Areas one chunk wide, from west to east, of an area whose first corner is that of a chunk.

	>>> cut_strips("1984 -6016 2010 -5889")
	['1984 -6016 1984 -5889', '2000 -6016 2000 -5889']
	"""
	west, north, east, south = map(int, chunks.split())
	return [f"{x} {north} {x} {south}" for x in range(west, east + 1, 16)]

