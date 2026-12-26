""" The journey of a new player from their departure to the tutorial: the cube opens on six worlds, then SWITCH on the lobby.

Those who leave at the same tick share the cameras and the actors: the first one the server comes to brings them in for everybody.
"""
# Imports
import json
from math import cos, radians, sin

from stewbeet import Mem, write_function

from ...resource_pack.welcome.captions import MODE_SHEET, MODES, RULE_SHEET, RULES
from ...resource_pack.welcome.effects import BANDS_EFFECT
from ...resource_pack.welcome.journey import JOURNEY_EFFECT
from .definitions import BEAT_TICKS, CUBE_PITCH, CUT_TICKS, END_TICK, FADE_TICK, LAND_TICKS, OPEN_TICK, TAKE_TICK, WELCOME_TICK
from .moments import write_moments
from .scenes.curve import HOP_TICKS, Key, Waypoint, flight
from .scenes.main import SCENES
from .soundtrack import journey_sounds

# Constants
DEPARTURE: int = 1000
""" Score of a player who leaves. The ticks of the choice are below. """
CAMERA_LEAD: int = 4
""" Ticks a camera waits at its first place before the cut: a client has to know the entity it is about to watch from. """
TITLE_TICK: int = LAND_TICKS - 2
TITLE_TIMES: str = "4 66 6"
""" When the title of a map comes, then the ticks it takes to appear, to stay and to fade. """

LOBBY_FLIGHT: tuple[Waypoint, ...] = flight(
	Key(0, -14, 104, -38, -20, 24),
	Key(28, -9, 98, -32, -15, 22),
	Key(56, -2, 88, -22, -6, 18),
	Key(FADE_TICK - OPEN_TICK, 0.5, 76, -9, 0, 12),
	Key(FADE_TICK - OPEN_TICK + BEAT_TICKS + 1, 0.5, 75, -7, 0, 11),
)
""" Goes down on the lobby from the moment the letters open, toward the place where players spawn. """


# Functions
def write_journey() -> None:
	""" Write the functions run as and at one player, whose score counts the ticks since their departure. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:welcome/journey"
	home_tick: int = FADE_TICK + BEAT_TICKS

	write_function(f"{path}/tick", f"""
execute if score @s {ns}.welcome matches {DEPARTURE + END_TICK}.. run return run function {ns}:welcome/arrive
function {path}/moment
execute if score @s {ns}.welcome matches ..{DEPARTURE + home_tick - 1} at @s run function {path}/follow
""")

	# /follow: a teleport gives the player their own eyes back, and the client ignores a camera it has not received yet
	camera: str = f"@e[tag={ns}.welcome.camera,distance=..16,sort=nearest,limit=1]"
	write_function(f"{path}/follow", f"""
tp @s {camera}
execute at @s run spectate {camera} @s
""")

	write_moments(f"{path}/moment", DEPARTURE, [
		*departure(),
		*(event for rank in range(len(SCENES)) for event in visit(rank)),
		(CUT_TICKS[-1] - CAMERA_LEAD, once("fly_home", launch(LOBBY_FLIGHT, CAMERA_LEAD + LAND_TICKS))),
		(CUT_TICKS[-1], go_to(LOBBY_FLIGHT[0])),
		(WELCOME_TICK, f"""
title @s times 6 28 8
title @s subtitle {{"selector":"@s","color":"#4fd8ff"}}
title @s[scores={{{ns}.welcome.language=10}}] title {{"text":"Bienvenue","color":"#fbf8ed"}}
title @s[scores={{{ns}.welcome.language=11}}] title {{"text":"Welcome","color":"#fbf8ed"}}
"""),
		(home_tick, f"""
execute in minecraft:overworld unless score @s {ns}.id matches 1.. run tp @s -500 69.69 -500 0 0
execute in minecraft:overworld if score @s {ns}.id matches 1.. run tp @s 0 69.69 0 0 0
"""),
		*journey_sounds(),
	])


def departure() -> list[tuple[int, str]]:
	""" The player watches from a body in their place, whose look goes to the middle of the cube. """
	ns: str = Mem.ctx.project_id
	camera: str = f"@e[type=mannequin,tag={ns}.welcome.camera,distance=..1,limit=1]"
	x, y, z = 0, -sin(radians(CUBE_PITCH)), cos(radians(CUBE_PITCH))
	halfway: str = f"positioned ^ ^ ^-1 positioned ~{-x} ~{-y:.4f} ~{-z:.4f} facing entity @s feet run rotate @s ~ ~"
	return [
		# Lunar skips the first title it receives
		(0, f"""
title @s actionbar ""
title @s title ""
posteffect remove @s {ns}:{BANDS_EFFECT}
posteffect add @s {ns}:{JOURNEY_EFFECT}
gamemode spectator @s
"""),
		*((tick, f"execute as {camera} at @s {halfway}") for tick in range(1, 6)),
		(6, f"rotate {camera} 0 {CUBE_PITCH}"),
		(TAKE_TICK + 1, f"kill @e[type=item_display,tag={ns}.welcome.cube,distance=..2]"),
		(CUT_TICKS[0], f"function {ns}:welcome/choice/clear"),
	]


def visit(rank: int) -> list[tuple[int, str]]:
	""" Events of a world, from the launch of its camera to its title. """
	ns: str = Mem.ctx.project_id
	scene, cut = SCENES[rank], CUT_TICKS[rank]
	titles: str = "\n".join(
		f"title @s[scores={{{ns}.welcome.language={language}}}] {place} {sheet.component(captions[rank][index])}"
		for index, language in enumerate((10, 11))
		for place, sheet, captions in (("subtitle", RULE_SHEET, RULES), ("title", MODE_SHEET, MODES))
	)
	return [
		(cut - CAMERA_LEAD, once(f"fly_{scene.id}", launch(scene.camera, CAMERA_LEAD))),
		(cut, go_to(scene.camera[0]) + once(f"play_{scene.id}", f"function {ns}:welcome/scenes/{scene.id}/start")),
		(cut + TITLE_TICK, f"title @s times {TITLE_TIMES}\n{titles}"),
	]


def once(name: str, commands: str) -> str:
	""" Write `journey/<name>`, and give the lines that run it for the first player of a group only. """
	ns: str = Mem.ctx.project_id
	write_function(f"{ns}:welcome/journey/{name}", f"""
scoreboard players operation #welcome_{name} {ns}.data = #welcome_now {ns}.data
{commands}
""")
	return f"""
execute store result score #welcome_now {ns}.data run time query gametime
execute unless score #welcome_{name} {ns}.data = #welcome_now {ns}.data run function {ns}:welcome/journey/{name}
"""


def go_to(place: Waypoint) -> str:
	return f"execute in minecraft:overworld run tp @s {place.x} {place.y} {place.z} {place.yaw} {place.pitch}\n"


def launch(waypoints: tuple[Waypoint, ...], delay: int) -> str:
	""" The command that sends a camera along a flight, for every player who watches from it.

	Args:
		delay: Ticks it waits at its first place.
	"""
	path: str = ",".join(
		f"{{args:{json.dumps([place.x, place.y, place.z, place.yaw, place.pitch, *([place.ticks] if place.ticks else [])])}}}"
		for place in waypoints
	)
	tags: str = json.dumps(["global.ignore.kill", f"{Mem.ctx.project_id}.welcome.camera"])

	# One frame for each hop: twice as many would double the time the launch takes the server
	duration: int = sum(place.ticks for place in waypoints) - 1
	options: str = f'gamemode:"none",smoothing:{HOP_TICKS},delay:{delay},duration:{duration},tags:{tags}'
	return f"execute in minecraft:overworld run function #cinemalya:v1/launch_path {{with:{{{options},waypoints:[{path}]}}}}"

