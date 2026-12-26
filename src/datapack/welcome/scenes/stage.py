""" Functions that make the actors of a scene play.

Every position of every actor, tick after tick, sits in one list of the storage. The score of an actor is its place in that list.
Two players in the same scene therefore never share anything but the list, and an actor needs nobody to reach its end.
"""
# Imports
import json
from itertools import accumulate

from stewbeet import Mem, write_function

from ..definitions import LAND_TICKS, LEAVE_TICKS, LIVE_TICKS
from .curve import Key, place
from .scene import Actor, Prop, Scene

# Constants
STAGE_RADIUS: int = 48
WINGS: int = 400
""" How far down an actor is sent, a tick before it is killed: a death puffs smoke where the players still see the body. """


# Functions
def write_scene(scene: Scene) -> None:
	""" Write `<id>/start` and `<id>/tick`, which lets the actors of the scene play one more tick. """
	if sum(point.ticks for point in scene.camera) < LAND_TICKS + LIVE_TICKS + LEAVE_TICKS:
		raise ValueError(f"The camera of {scene.id} lands before the end of the scene, which would free the player")

	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:welcome/scenes/{scene.id}"
	actors: tuple[Actor, ...] = scene.actors()
	paths: list[list[str]] = [frames(actor.path) for actor in actors]
	starts: list[int] = list(accumulate((len(places) for places in paths[:-1]), initial=0))
	longest: int = max(map(len, paths)) + 1

	write_function(f"{path}/start", f"""
data modify storage {ns}:welcome frames.{scene.id} set value {json.dumps([frame for places in paths for frame in places], separators=(",", ":"))}
scoreboard players set #welcome_{scene.id} {ns}.data {longest}
execute unless score #welcome_actors {ns}.data matches {longest}.. run scoreboard players set #welcome_actors {ns}.data {longest}
execute in minecraft:overworld run function {path}/summon
""")
	x, y, z = scene.center
	strike: str = f"positioned {x} {y} {z} run kill @e[tag={ns}.welcome.prop,distance=..{STAGE_RADIUS}]"
	write_function(f"{path}/summon", "\n".join((
		f"execute {strike}", *(lay(prop) for prop in scene.props), *(summon(actor, start) for actor, start in zip(actors, starts, strict=True)),
	)))
	write_function(f"{path}/tick", f"""
scoreboard players remove #welcome_{scene.id} {ns}.data 1
execute in minecraft:overworld positioned {x} {y - WINGS} {z} run kill @e[tag={ns}.welcome.actor,distance=..{STAGE_RADIUS}]
execute in minecraft:overworld positioned {x} {y} {z} as @e[tag={ns}.welcome.actor,distance=..{STAGE_RADIUS}] at @s run function {path}/play
execute if score #welcome_{scene.id} {ns}.data matches 0 in minecraft:overworld {strike}
""")

	write_function(f"{path}/play", f"""
execute store result storage {ns}:welcome step.frame int 1 run scoreboard players add @s {ns}.data 1
function {path}/find with storage {ns}:welcome step
function {ns}:welcome/scenes/move with storage {ns}:welcome step
execute at @s run function {path}/act
""")
	write_function(f"{path}/find", f"$data modify storage {ns}:welcome step.at set from storage {ns}:welcome frames.{scene.id}[$(frame)]")
	write_acts(f"{path}/act", actors, starts)


def write_acts(path: str, actors: tuple[Actor, ...], starts: list[int]) -> None:
	""" Write the function that sends each actor to the lines of its own acts, so that nobody reads those of the others. """
	ns: str = Mem.ctx.project_id
	calls: list[str] = []
	for index, (actor, start) in enumerate(zip(actors, starts, strict=True)):
		if not actor.acts:
			continue
		calls.append(f"execute if score @s {ns}.data matches {start}..{start + actor.path[-1].tick} run return run function {path}/{index}")
		write_function(f"{path}/{index}", "\n".join(
			f"execute if score @s {ns}.data matches {start + act.tick}{f'..{start + act.until}' if act.until else ''} run {command}"
			for act in actor.acts for command in act.commands.strip().splitlines()
		))
	write_function(path, "\n".join(calls))


def lay(prop: Prop) -> str:
	""" The command that puts a prop on stage. An act can run it too, for one that appears during the scene. """
	ns: str = Mem.ctx.project_id
	look: str = f'Tags:["global.ignore.kill","{ns}.welcome.prop"],brightness:{{sky:{prop.light},block:0}},{prop.nbt}'
	return f"summon {prop.entity} {float(prop.x)} {float(prop.y)} {float(prop.z)} {{{look}}}"


def summon(actor: Actor, start: int) -> str:
	""" Commands that bring an actor on stage, run as the player.

	Args:
		start: Place of its first position in the list of the scene.
	"""
	ns: str = Mem.ctx.project_id
	first: Key = actor.path[0]
	newest: str = f"@e[tag={ns}.welcome.new,limit=1,distance=..1]"
	here: str = f"execute positioned {first.x} {first.y} {first.z}"
	tags: str = f'Tags:["global.ignore.kill","{ns}.welcome.actor","{ns}.welcome.new"]'
	# A death lasts 20 ticks, and an autosave during it logs an error: this one is at its last tick from the start
	body: str = "DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true," if actor.entity == "mannequin" else ""

	# A player head carries their skin over to the mannequin
	dress: str = f"""
{here} run item replace entity {newest} weapon.offhand with player_head
{here} run item modify entity {newest} weapon.offhand {{type:"minecraft:fill_player_head",entity:"this"}}
{here} as {newest} run data modify entity @s profile set from entity @s equipment.offhand.components."minecraft:profile"
{here} run item replace entity {newest} weapon.offhand with air""" if actor.is_viewer else ""

	return f"""
summon {actor.entity} {first.x} {first.y} {first.z} {{{tags},Rotation:[{first.yaw}f,{first.pitch}f],{body}{actor.nbt}}}
{here} run scoreboard players set {newest} {ns}.data {start}{dress}
{here} run tag {newest} remove {ns}.welcome.new"""


def frames(keys: tuple[Key, ...]) -> list[str]:
	""" Arguments of `tp` at each tick from the first key to the last one, then the fall into the wings.

	>>> frames((Key(0, 0, 64, 0), Key(2, 1, 64, 0)))
	['0.0 64.0 0.0 0.0 0.0', '0.5 64.0 0.0 0.0 0.0', '1.0 64.0 0.0 0.0 0.0', '~ ~-400 ~']
	"""
	return [" ".join(str(round(value, 3)) for value in place(keys, tick)) for tick in range(keys[-1].tick + 1)] + [f"~ ~-{WINGS} ~"]

