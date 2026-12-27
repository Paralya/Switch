""" The journey of a new player from their departure to the tutorial: the cube opens on six worlds, then SWITCH on the lobby.

The maps are on a loop, which a player can enter at any of them. Everything that happens on one is written in advance, tick by tick.
"""
# Imports
from math import cos, radians, sin

from stewbeet import Mem, write_function

from ...resource_pack.welcome.captions import MODE_SHEET, MODES, RULE_SHEET, RULES
from ...resource_pack.welcome.effects import BANDS_EFFECT
from ...resource_pack.welcome.journey import JOURNEY_EFFECT
from .definitions import (
	BEAT_TICKS,
	CLICK_TICKS,
	CUBE_PITCH,
	END_TICK,
	FADE_TICK,
	LAND_TICKS,
	LOBBY_TICK,
	OPEN_TICK,
	STAY_TICKS,
	TAKE_TICK,
	WELCOME_TICK,
)
from .moments import write_moments
from .scenes.curve import HOP_TICKS, Key, Waypoint, flight
from .scenes.main import SCENES
from .scenes.stage import perform
from .soundtrack import journey_sounds, world_sounds

# Constants
DEPARTURE: int = 1000
""" Score of a player who leaves. The ticks of the choice are below. """
TUTORIAL_TICK: int = FADE_TICK + BEAT_TICKS
""" The screen is black, and the player reaches the place where they start to play. """
LOOP_TICKS: int = STAY_TICKS * len(SCENES)
""" Ticks around the loop of the maps. A player reaches the map of a scene when their `welcome.place` is its rank times `STAY_TICKS`. """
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
	write_function(f"{ns}:load", f"scoreboard objectives add {ns}.welcome.place dummy")

	# /tick: with this rule off, a spectator does not load the void around the maps.
	# A new player is a lot of work for the server, so those who travelled at the same time land one after the other, on a black screen.
	write_function(f"{path}/tick", f"""
execute if score @s {ns}.welcome matches {DEPARTURE + END_TICK}.. run return run function {ns}:welcome/arrive
execute if score @s {ns}.welcome matches {DEPARTURE + TUTORIAL_TICK} if score #welcome_landed {ns}.data matches 1 run scoreboard players remove @s {ns}.welcome 1
gamerule minecraft:spectators_generate_chunks false
function {path}/moment
function {path}/travel
execute if score @s {ns}.welcome matches ..{DEPARTURE + TUTORIAL_TICK - 1} at @s run function {path}/watch
gamerule minecraft:spectators_generate_chunks true
""")

	# /watch: a client ignores a camera it has not received yet, so it is told every tick, which the server only does for a change.
	# Each change also cancels the position the client answers to the one before, and the server loads chunks around such an answer.
	write_function(f"{path}/watch", f"spectate\nspectate {camera()} @s")
	write_moments(f"{path}/moment", f"@s {ns}.welcome", DEPARTURE, [
		*departure(),
		*fly(LOBBY_FLIGHT, LOBBY_TICK, LAND_TICKS),
		(WELCOME_TICK, f"""
title @s times 6 28 8
title @s subtitle {{"selector":"@s","color":"#4fd8ff"}}
title @s[scores={{{ns}.welcome.language=10}}] title {{"text":"Bienvenue","color":"#fbf8ed"}}
title @s[scores={{{ns}.welcome.language=11}}] title {{"text":"Welcome","color":"#fbf8ed"}}
"""),
		(TUTORIAL_TICK, f"""
scoreboard players set #welcome_landed {ns}.data 1
{leave_camera()}
gamerule minecraft:spectators_generate_chunks true
execute in minecraft:overworld unless score @s {ns}.id matches 1.. run tp @s -500 69.69 -500 0 0
execute in minecraft:overworld if score @s {ns}.id matches 1.. run tp @s 0 69.69 0 0 0
"""),
		*journey_sounds(),
	])

	# /travel: the last notes of a map, and the end of its scene, come while the player is on the next one
	visits: list[tuple[int, int, str]] = [(rank, tick, commands) for rank in range(len(SCENES)) for tick, commands in visit(rank)]
	first, last = DEPARTURE + CLICK_TICKS, DEPARTURE + LOBBY_TICK - 1
	echo: int = max(tick for _, tick, _ in visits) - STAY_TICKS
	write_function(f"{path}/travel", f"""
scoreboard players add @s {ns}.welcome.place 1
execute if score @s {ns}.welcome.place matches {LOOP_TICKS}.. run scoreboard players set @s {ns}.welcome.place 0
execute if score @s {ns}.welcome matches {first}..{last} run function {path}/world
execute if score @s {ns}.welcome matches {first + STAY_TICKS}..{last + 1 + echo} run function {path}/echo
""")
	for name, is_echo in (("world", False), ("echo", True)):
		write_moments(f"{path}/{name}", f"@s {ns}.welcome.place", 0, [
			((rank * STAY_TICKS + tick) % LOOP_TICKS, commands) for rank, tick, commands in visits if (tick >= STAY_TICKS) == is_echo
		])


def departure() -> list[tuple[int, str]]:
	""" The player watches from a body in their place, whose look goes to the middle of the cube. """
	ns: str = Mem.ctx.project_id
	body: str = f"@e[type=mannequin,tag={ns}.welcome.camera,distance=..1,limit=1]"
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
		*((tick, f"execute as {body} at @s {halfway}") for tick in range(1, 6)),
		(6, f"rotate {body} 0 {CUBE_PITCH}"),
		(TAKE_TICK + 1, f"kill @e[type=item_display,tag={ns}.welcome.cube,distance=..2]"),
		(CLICK_TICKS, f"function {ns}:welcome/choice/clear"),
	]


def visit(rank: int) -> list[tuple[int, str]]:
	""" Events of a world, on ticks counted from the arrival on its map. Those from `STAY_TICKS` on come after the player has left it. """
	ns: str = Mem.ctx.project_id
	titles: str = "\n".join(
		f"title @s[scores={{{ns}.welcome.language={language}}}] {place} {sheet.component(captions[rank][index])}"
		for index, language in enumerate((10, 11))
		for place, sheet, captions in (("subtitle", RULE_SHEET, RULES), ("title", MODE_SHEET, MODES))
	)
	return [
		*fly(SCENES[rank].camera[:STAY_TICKS // HOP_TICKS], 0, 0),
		*perform(rank, SCENES[rank]),
		(TITLE_TICK, f"title @s times {TITLE_TIMES}\n{titles}"),
		*world_sounds(rank),
	]


def camera() -> str:
	""" Selector of what a player watches from, run at them. """
	return f"@e[tag={Mem.ctx.project_id}.welcome.camera,distance=..16,sort=nearest,limit=1]"


def leave_camera() -> str:
	return f"kill @e[type=item_display,tag={Mem.ctx.project_id}.welcome.camera,distance=..2]"


def fly(waypoints: tuple[Waypoint, ...], cut: int, delay: int) -> list[tuple[int, str]]:
	""" The player goes from their camera to a new one, which follows a flight. Those who reach it at the same tick share it.

	Args:
		cut:   Tick at which they reach its start.
		delay: Ticks it waits there.
	"""
	start: Waypoint = waypoints[0]
	tag: str = f"{Mem.ctx.project_id}.welcome.camera"
	nbt: str = f'Tags:["global.ignore.kill","{tag}"],Rotation:[{start.yaw}f,{start.pitch}f],teleport_duration:{HOP_TICKS}'
	here: str = f"execute in minecraft:overworld positioned {start.x} {start.y} {start.z}"
	return [
		(cut, f"""
{leave_camera()}
{here} unless entity @e[tag={tag},distance=..0.1] run summon item_display ~ ~ ~ {{{nbt}}}
{here} run tp @s ~ ~ ~ {start.yaw} {start.pitch}
"""),
		# The game rounds the angles it sends, except when `OnGround` changes
		*((cut + delay + hop * HOP_TICKS, f"data merge entity {camera()} {{Pos:[{to.x},{to.y},{to.z}],Rotation:[{to.yaw}f,{to.pitch}f],OnGround:{hop % 2}b}}")
			for hop, to in enumerate(waypoints[1:], 1)),
	]

