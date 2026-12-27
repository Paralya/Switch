""" What the actors and the props of a scene do, tick after tick, in the timeline of the player who watches it.

A player is alone on a map, so each actor has a fixed id, by which the server finds it without searching among the entities.
"""
# Imports
from collections.abc import Iterator

from stewbeet import Mem, write_function

from ..definitions import STAY_TICKS
from .curve import Key, place
from .scene import Actor, Prop, Scene

# Constants
ENTER_TICK: int = 1
""" The actors come a tick after those of a player who left halfway are killed: they have the same ids. """
STAGE_ID: int = 0x5317C4
STAGE_RADIUS: int = 48
WINGS: int = 400
""" How far down an actor is sent, a tick before it is killed: a death puffs smoke where the players still see the body. """


# Functions
def perform(rank: int, scene: Scene) -> list[tuple[int, str]]:
	""" Events of a scene, whose commands are to run as and at the player who watches.

	Args:
		rank: Place of the scene in the cube, which the ids of its actors hold.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:welcome/scenes/{scene.id}"
	actors: tuple[Actor, ...] = scene.actors()
	x, y, z = scene.center
	strike: str = "\n".join(
		f"execute positioned {x} {y} {z} run kill @e[tag={ns}.welcome.{kind},distance=..{STAGE_RADIUS}]" for kind in ("actor", "prop")
	)
	write_function(path, "\n".join((*map(lay, scene.props), *(summon(actor, rank, index) for index, actor in enumerate(actors)))))
	return [
		(0, strike),
		(ENTER_TICK, f"function {ns}:utils/read_profile\nfunction {path} with storage {ns}:temp"),
		*(event for index, actor in enumerate(actors) for event in play(f"{STAGE_ID:x}-0-0-{rank:x}-{index:x}", actor)),
		(STAY_TICKS, strike),
	]


def play(name: str, actor: Actor) -> Iterator[tuple[int, str]]:
	""" Every position of an actor and what it does there, until it goes down into the wings. The scenes count from 1 on arrival. """
	before: str = ""
	for tick in range(1, STAY_TICKS + 1):
		moment: int = max(tick - 1, ENTER_TICK)
		if tick > actor.path[-1].tick:
			yield moment, f"execute as {name} at @s run tp @s ~ ~-{WINGS} ~"
			yield moment + 1, f"kill {name}"
			return

		here: str = " ".join(str(round(value, 3)) for value in place(actor.path, tick))
		if here != before:
			yield moment, f"tp {name} {here}"
		before = here
		for act in actor.acts:
			if act.tick <= tick <= max(act.tick, act.until):
				yield moment, "\n".join(f"execute as {name} at @s run {command}" for command in act.commands.strip().splitlines())


def lay(prop: Prop) -> str:
	""" The command that puts a prop on stage. An act can run it too, for one that appears during the scene. """
	ns: str = Mem.ctx.project_id
	look: str = f'Tags:["global.ignore.kill","{ns}.welcome.prop"],brightness:{{sky:{prop.light},block:0}},{prop.nbt}'
	return f"summon {prop.entity} {float(prop.x)} {float(prop.y)} {float(prop.z)} {{{look}}}"


def summon(actor: Actor, rank: int, index: int) -> str:
	""" The command that brings an actor on stage, a macro line taking `profile` for the one of the viewer. """
	ns: str = Mem.ctx.project_id
	first: Key = actor.path[0]
	tags: str = f'Tags:["global.ignore.kill","{ns}.welcome.actor"],UUID:[I;{STAGE_ID},0,{rank << 16},{index}]'
	# A death lasts 20 ticks, and an autosave during it logs an error: this one is at its last tick from the start
	body: str = "DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true," if actor.entity == "mannequin" else ""
	look: str = f"{tags},Rotation:[{first.yaw}f,{first.pitch}f],{body}{'profile:$(profile),' if actor.is_viewer else ''}{actor.nbt}"
	return f"{'$' if actor.is_viewer else ''}summon {actor.entity} {first.x} {first.y} {first.z} {{{look}}}"

