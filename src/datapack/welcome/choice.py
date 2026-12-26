""" The choice of the language: a new player sits high over the lobby, turns the cube with their eyes and clicks on a side of it. """
# Imports
from math import cos, radians, sin, tan

from beet import Advancement
from stewbeet import Mem, set_json_encoder, write_function
from stouputils.typing import JsonDict

from ...resource_pack.welcome.captions import HINT, PICKED, WAITING, band_text
from ...resource_pack.welcome.cube import CUBE_MODEL, LIT_TICKS
from ...resource_pack.welcome.effects import BANDS_EFFECT, CLOSED_EFFECT, EFFECTS
from ..definitions.predicates import entity_properties
from ..utils.easing import ease_out, overshoot, tween
from ..utils.score import play, score_events
from .definitions import BUILD_TICKS, CUBE_AHEAD, CUBE_PITCH, CUBE_SIDE, HIT_TICK, PLACE_TICKS, TURNED_TICK
from .journey import DEPARTURE
from .moments import write_moments, write_search
from .scenes import cast
from .song import WAITING_LOOP
from .soundtrack import CHOICE_CUES, CLICK

# Constants
PATIENCE: int = 600
""" Ticks at most before the cube comes for a client that never says it has loaded the lobby. """
ANSWER_TICKS: int = 40
""" Ticks taken off that wait each time the client answers: fourteen answers in a row, and it has stopped freezing. """
CURTAIN_TICKS: int = 40
""" Ticks of black left once the client is ready, during which the end of the lobby and its sky appear. """
GAP_TICKS: int = 114
""" Ticks from one departure to the next: the actors of a group have left each map when the next group reaches it. """

SEAT_HEIGHT: int = 97
SEATS: tuple[tuple[int, int], ...] = tuple((x, z) for z in (-44, -47, -50) for x in (0, 3, -3, 6, -6, 9, -9, 12, -12, 15, -15))
""" Height and columns where the new players sit, one in each, behind the camera of the finale. """
FALL_HEIGHT: float = SEAT_HEIGHT + 0.5
RIDER_HEIGHT: float = 0.6
EYE_HEIGHT: float = 1.62
""" Over the feet of a player: what they sit on, then their eyes. """
HITBOX: float = 0.9
HIDDEN_BODY: str = 'DeathTime:19s,immovable:true,NoGravity:true,active_effects:[{id:"invisibility",duration:-1,show_particles:false}]'
""" NBT of a mannequin nobody sees, which leaves in the tick it is killed. """
CAST_PLACE: str = "0 97 -60"
LOBBY_CHUNKS: str = "-16 -64 15 -33"
""" Block coordinates `x1 z1 x2 z2` of the chunks with the seats, the cast and the start of the last flight. """

REST_YAW: float = -45
REST_LEAN: float = -8
""" Turn of the cube around the vertical, then toward the eyes of the player, that shows both languages and the top. """
LOOK_STEPS: int = 12
""" Degrees on each side up to which the cube follows the eyes. """
LOOK_TURN: float = 2.8
""" Degrees it turns for each of theirs. """
SIDE_STEP: int = 5
""" Degrees from which they look at a language. """
SIDES: dict[int, int] = {0: HIT_TICK, 10: LIT_TICKS[0], 11: LIT_TICKS[1]}
""" What a player looks at, as the value of the /lang trigger, and the `custom_model_data` of the cube that lights it. """


# Functions
def write_choice() -> None:
	""" Write the functions run as and at one player until their departure, whose score counts the ticks since the cube set off. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:welcome/choice"
	write_function(f"{ns}:load", f"""
scoreboard objectives add {ns}.welcome.look dummy
scoreboard objectives add {ns}.welcome.side dummy
""")

	# /start: detaching a player who is near the spawn flies them there. A client compiles an effect when it first draws it
	compiled: str = "\n".join(f"posteffect add @s {ns}:{effect}" for effect in EFFECTS)
	write_function(f"{path}/start", f"""
scoreboard players operation @s {ns}.reconnect = #score {ns}.reconnect
scoreboard players set @s {ns}.welcome -{PATIENCE}
scoreboard players set @s {ns}.welcome.language 0
scoreboard players set @s {ns}.welcome.side 0
scoreboard players reset @s {ns}.welcome.look

execute in minecraft:overworld run tp @s 0 320 0
function {ns}:player/trigger/detach/basic_stuff
function {ns}:welcome/remove_effects
{compiled}

effect give @s invisibility infinite 0 true
attribute @s movement_speed base set 0
attribute @s jump_strength base set 0
attribute @s waypoint_receive_range base set 0
execute in minecraft:overworld run function {path}/sit
""")
	take: str = "unless entity @a[distance=..2] run return run tp @s ~ ~ ~ 0 22"
	write_function(f"{path}/sit", "\n".join((
		*(f"execute positioned {x} {FALL_HEIGHT} {z} {take}" for x, z in SEATS),
		f"tp @s {SEATS[0][0]} {FALL_HEIGHT} {SEATS[0][1]} 0 22",
	)))

	# /tick: sneaking makes a player leave their seat
	is_lower: str = f"positioned ~ {FALL_HEIGHT} ~ unless entity @s[distance=..0.02]"
	write_function(f"{path}/tick", f"""
execute unless score @s {ns}.welcome.language matches 10.. run function {path}/hint
execute if score @s {ns}.welcome matches ..-{CURTAIN_TICKS + 1} {is_lower} run function {path}/fell
execute if score @s {ns}.welcome matches -{CURTAIN_TICKS} positioned ~ {SEAT_HEIGHT} ~ run function {path}/ready
execute if score @s {ns}.welcome matches ..-1 run return 0

execute if score @s {ns}.welcome matches 0 run function {path}/show
execute if score @s {ns}.welcome matches {WAITING_LOOP[1]}.. run scoreboard players set @s {ns}.welcome {WAITING_LOOP[0]}
execute positioned ~ {SEAT_HEIGHT} ~ unless entity @s[distance=..0.02] run ride @s mount {part("seat")}
function {path}/moment
execute if score @s {ns}.welcome.language matches 10.. run return run function {path}/wait
execute if score @s {ns}.welcome matches {HIT_TICK}.. run function {path}/look
""")
	write_moments(f"{path}/moment", 0, [*entrance(), *score_events("@s", list(CHOICE_CUES))])

	# /fell: a client that has loaded the lobby falls, and freezes a moment to compile the effects. Each answer shortens the wait
	write_function(f"{path}/fell", f"""
scoreboard players add @s {ns}.welcome {ANSWER_TICKS}
execute if score @s {ns}.welcome matches -{CURTAIN_TICKS}.. run return run scoreboard players set @s {ns}.welcome -{CURTAIN_TICKS}
tp @s ~ ~ ~
""")

	# /show: the clock of an effect starts again only after a frame without it
	write_function(f"{path}/show", f"""
posteffect remove @s {ns}:{CLOSED_EFFECT}
posteffect add @s {ns}:{BANDS_EFFECT}
""")

	# /hint: every tick, over the message with which the game says how to leave a seat
	write_function(f"{path}/hint", f"""
execute if score @s {ns}.welcome matches ..{HIT_TICK - 1} run return run title @s actionbar {band_text(None)}
execute if score @s {ns}.welcome.side matches 10 run return run title @s actionbar {band_text(PICKED[0])}
execute if score @s {ns}.welcome.side matches 11 run return run title @s actionbar {band_text(PICKED[1])}
title @s actionbar {band_text(HINT)}
""")

	write_place()
	write_look()
	write_click()


def part(name: str) -> str:
	""" Selector of what a new player has around them, run at them: their `seat`, their `hitbox` or their `cube`. """
	kind: str = "interaction" if name == "hitbox" else "item_display"
	return f"@e[type={kind},tag={Mem.ctx.project_id}.welcome.{name},distance=..2,limit=1]"


def write_place() -> None:
	""" Write what sets up the place of a player around them, takes it away, and does the same for the skins they will meet. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:welcome/choice"
	place: str = f"{ns}.welcome.place"

	# /ready: nobody else sees the cube, which is only drawn for eyes less than a block away from its entity
	def tags(name: str) -> str:
		return f'Tags:["global.ignore.kill","{place}","{ns}.welcome.{name}"]'
	item: str = f'item:{{id:"stone",count:1,components:{{item_model:"{ns}:{CUBE_MODEL}",custom_model_data:{{floats:[0f]}}}}}}'
	unseen: str = f"transformation:{{scale:[0f,0f,0f],{turned(0, 0)},right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}}"
	write_function(f"{path}/ready", f"""
function {ns}:welcome/remove_effects
posteffect add @s {ns}:{CLOSED_EFFECT}
attribute @s movement_speed base reset
kill @e[tag={place},distance=..2]
summon item_display ~ ~{RIDER_HEIGHT} ~ {{{tags("seat")}}}
summon interaction ~ ~{EYE_HEIGHT - HITBOX / 2} ~ {{{tags("hitbox")},width:{HITBOX}f,height:{HITBOX}f}}
summon item_display ~ ~{EYE_HEIGHT} ~ {{{tags("cube")},{item},view_range:0.002f,brightness:{{sky:15,block:15}},{unseen}}}
ride @s mount {part("seat")}
""")
	write_function(f"{path}/clear", f"kill @e[tag={place},distance=..2]")

	# /leave: the player will watch from a body with their height and their look, as a client goes slowly from one eye height to another
	write_function(f"{path}/leave", f"""
scoreboard players operation #welcome_left {ns}.data = #welcome_now {ns}.data
scoreboard players set @s {ns}.welcome {DEPARTURE - 1}
data modify storage {ns}:welcome watch.look set from entity @s Rotation
function {path}/watch with storage {ns}:welcome watch
""")
	write_function(f"{path}/watch", f"$summon mannequin ~ ~ ~ {{{tags('camera')},Rotation:$(look),{HIDDEN_BODY}}}")

	# /sweep: once a second, for everybody. A client downloads a skin when it first meets its mannequin: all of them wait here, unseen
	present: str = f"@e[type=mannequin,tag={ns}.welcome.cast,distance=..1]"
	choosing: str = f"entity @a[scores={{{ns}.welcome=..{DEPARTURE - 1}}}] in minecraft:overworld positioned {CAST_PLACE}"
	write_function(f"{path}/sweep", f"""
execute as @e[type=interaction,tag={ns}.welcome.hitbox] at @s unless entity @a[distance=..2] run kill @e[tag={place},distance=..2]
execute if {choosing} if loaded ~ ~ ~ unless entity {present} run function {path}/dress
execute unless {choosing} run kill {present}
""")
	regulars: list[cast.Regular] = [value for value in vars(cast).values() if isinstance(value, cast.Regular)]
	write_function(f"{path}/dress", "\n".join(
		f'summon mannequin ~ ~ ~ {{Tags:["global.ignore.kill","{ns}.welcome.cast"],{HIDDEN_BODY},{regular.profile}}}' for regular in regulars
	))


def write_look() -> None:
	""" Write `choice/look`, which turns the cube with the eyes of the player and lights the language they look at. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:welcome/choice"
	steps: range = range(-LOOK_STEPS, LOOK_STEPS + 1)

	def looks(first: int, last: int) -> str:
		left: float = -179.9 if first == steps[0] else first - 0.5
		right: float = 179.9 if last == steps[-1] else last + 0.5
		return f"if entity @s[y_rotation={left}..{right}]"

	write_search(f"{path}/look", steps, looks)
	for step in steps:
		side: int = 10 if step <= -SIDE_STEP else 11 if step >= SIDE_STEP else 0
		write_function(f"{path}/look/{step}", f"""
execute if score @s {ns}.welcome.look matches {step} run return 0
scoreboard players set @s {ns}.welcome.look {step}
{turn_cube(REST_YAW - LOOK_TURN * step, REST_LEAN, ticks=3)}
execute unless score @s {ns}.welcome.side matches {side} run function {path}/side/{side}
""")

	for side, lit in SIDES.items():
		pitch: float = {0: 0, 10: 1.5, 11: 1.8}[side]
		write_function(f"{path}/side/{side}", f"""
scoreboard players set @s {ns}.welcome.side {side}
{show_letters(lit)}
{play("@s", "block.note_block.hat", 0.5, pitch) if pitch else ""}
""")


def write_click() -> None:
	""" Write what follows a click: the answer, then the departure, at once or after the group ahead. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:welcome/choice"
	conditions: JsonDict = {"entity": entity_properties({"entity_tags": {"all_of": [f"{ns}.welcome.hitbox"]}})}
	Mem.ctx.data[ns].advancements["welcome/click"] = set_json_encoder(Advancement({
		"criteria": {
			"left": {"trigger": "minecraft:player_hurt_entity", "conditions": conditions},
			"right": {"trigger": "minecraft:player_interacted_with_entity", "conditions": conditions},
		},
		"requirements": [["left", "right"]],
		"rewards": {"function": f"{path}/click"},
	}))
	can_accept: str = f"if score @s {ns}.welcome.language matches 0 if score @s {ns}.welcome.side matches 10.."
	write_function(f"{path}/click", f"""
advancement revoke @s only {ns}:welcome/click
execute if score @s {ns}.welcome matches {HIT_TICK}..{DEPARTURE - 1} {can_accept} run function {path}/accept
""")

	# /accept: the face of the language turns right in front of the eyes. The departure has the sound of the click too
	write_function(f"{path}/accept", f"""
scoreboard players operation @s {ns}.welcome.language = @s {ns}.welcome.side
execute if score @s {ns}.welcome.language matches 10 run {turn_cube(0, CUBE_PITCH, TURNED_TICK)}
execute if score @s {ns}.welcome.language matches 11 run {turn_cube(-90, CUBE_PITCH, TURNED_TICK)}
function {path}/count
execute if score #welcome_wait {ns}.data matches 2..{GAP_TICKS - 1} run {play("@s", CLICK.sound, CLICK.volume, CLICK.pitch)}
""")

	# /wait: players who are ready at the same tick leave together, and share the actors of each map
	write_function(f"{path}/wait", f"""
function {path}/count
execute unless score #welcome_wait {ns}.data matches 1..{GAP_TICKS - 1} run return run function {path}/leave
execute if score @s {ns}.welcome.language matches 10 run return run function {path}/wait/10
function {path}/wait/11
""")
	write_function(f"{path}/count", f"""
execute store result score #welcome_now {ns}.data run time query gametime
scoreboard players operation #welcome_wait {ns}.data = #welcome_left {ns}.data
scoreboard players add #welcome_wait {ns}.data {GAP_TICKS}
scoreboard players operation #welcome_wait {ns}.data -= #welcome_now {ns}.data
""")
	is_left: str = f"execute if score #welcome_wait {ns}.data matches"
	for language, captions in zip((10, 11), WAITING, strict=True):
		last: int = len(captions) - 1
		write_function(f"{path}/wait/{language}", "\n".join(
			f"{is_left} {GAP_TICKS * (last - step) // last}.. run return run title @s actionbar {band_text(caption)}"
			for step, caption in enumerate(captions)
		))


def entrance() -> list[tuple[int, str]]:
	""" The cube comes from the middle of the lobby, spinning, then its letters turn over one after the other. """
	def pose(part_done: float) -> str:
		left: float = 1 - ease_out(part_done)
		away: float = CUBE_AHEAD * (1 + 13 * left)
		return (
			f"transformation:{{scale:[{CUBE_SIDE}f,{CUBE_SIDE}f,{CUBE_SIDE}f],"
			f"translation:[0f,{-away * tan(radians(CUBE_PITCH)):.4f}f,{away:.4f}f],"
			f"{turned(REST_YAW - 405 * (1 - overshoot(part_done)), REST_LEAN - 40 * left)}}}"
		)

	return [
		*tween(part("cube"), BUILD_TICKS[0], BUILD_TICKS[1] - BUILD_TICKS[0], lambda part_done: part_done, pose),
		*((tick, show_letters(tick)) for tick in range(PLACE_TICKS[0], HIT_TICK + 1)),
	]


def show_letters(tick: int) -> str:
	return f'data modify entity {part("cube")} item.components."minecraft:custom_model_data".floats[0] set value {tick}f'


def turn_cube(yaw: float, lean: float, ticks: int) -> str:
	turn: str = f"start_interpolation:0,interpolation_duration:{ticks},transformation:{{{turned(yaw, lean)}}}"
	return f"data merge entity {part('cube')} {{{turn}}}"


def turned(yaw: float, lean: float) -> str:
	""" Rotation of the cube around the vertical, then toward the eyes of a player who looks to the south, in degrees.

	>>> turned(-90, 0)
	'left_rotation:[0.0000f,-0.7071f,-0.0000f,0.7071f]'
	"""
	half_yaw, half_lean = radians(yaw) / 2, radians(lean) / 2
	x, y = sin(half_lean) * cos(half_yaw), cos(half_lean) * sin(half_yaw)
	z, w = sin(half_lean) * sin(half_yaw), cos(half_lean) * cos(half_yaw)
	return f"left_rotation:[{x:.4f}f,{y:.4f}f,{z:.4f}f,{w:.4f}f]"

