""" How the ceremony finds, places and poses what stands on its stage. """
# Imports
from collections.abc import Callable

from stewbeet import Mem

from ..utils.camera import Point
from ..utils.rotation import STILL, Quaternion
from .definitions import GROUPS, row


# Functions
def at_each_place(command: Callable[[int, float], str]) -> str:
	""" One line per hero of every possible group, run from their place in the row.

	Args:
		command: Ends the `execute` of a hero, from their slot, 1 for the first, and from how far east of the middle they stand.
	"""
	ns: str = Mem.ctx.project_id
	return "\n".join(
		f"execute if score #heroes {ns}.data matches {heroes} positioned ~{east:g} ~ ~ {command(slot, east)}"
		for heroes in GROUPS for slot, east in enumerate(row(heroes), start=1)
	)


def stage_entity(tag: str) -> str:
	""" Selector of the entities of the stage wearing a tag, from the spawn or the top of the climb. A `body` is the mannequin of a hero. """
	kind: str = "mannequin" if tag in {"body", "crowd"} else "item_display"
	return f"@e[type={kind},tag={Mem.ctx.project_id}.prestige.{tag},distance=..48]"


def hero_body(slot: int | str) -> str:
	""" Selector of the mannequin of one hero, whose slot is its score in <namespace>.data. """
	return stage_entity("body").replace("]", f",scores={{{Mem.ctx.project_id}.data={slot}}},limit=1]")


def viewers() -> str:
	return f"@a[tag={Mem.ctx.project_id}.prestige.seated]"


def sapphire_dust() -> str:
	""" Particle of the shards of a Sapphire. """
	return f'item{{item:{{id:"stone",components:{{"minecraft:item_model":"{Mem.ctx.project_id}:sapphire"}}}}}}'


def display_nbt(tags: str, model: str, scale: Point, rotation: str, translation: Point = (0, 0, 0), turned: Quaternion = STILL) -> str:
	""" NBT of an item display lit by itself. Its width and height keep a model larger than its entity from being culled.

	Args:
		tags: Separated by spaces, along with the one every entity of the stage wears.
	"""
	names: str = ",".join(f'"{Mem.ctx.project_id}.prestige.{tag}"' for tag in ("stage", *tags.split()))
	pose: str = f"translation:{floats(translation)},scale:{floats(scale)},left_rotation:{floats(turned)},right_rotation:[0f,0f,0f,1f]"
	return (
		f'{{Tags:[{names}],Rotation:[{rotation}],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{{sky:15,block:15}},'
		f'item:{{id:"stone",count:1,components:{{"minecraft:item_model":"{model}"}}}},transformation:{{{pose}}}}}'
	)


def ease(duration: int, scale: Point, translation: Point = (0, 0, 0), turned: Quaternion | None = None) -> str:
	""" NBT moving a display from its current pose to another over `duration` ticks. Without a rotation, it keeps the one it has. """
	rotation: str = f",left_rotation:{floats(turned)}" if turned else ""
	return f"{{start_interpolation:-1,interpolation_duration:{duration},transformation:{{scale:{floats(scale)},translation:{floats(translation)}{rotation}}}}}"


def share(index: int, step: float) -> float:
	""" A number from 0 to 1 that spreads evenly as the index goes up, for the things of a group not to move alike. """
	return (index * step + 0.17) % 1


def cube(side: float) -> Point:
	return (side, side, side)


def floats(values: tuple[float, ...]) -> str:
	""" An NBT list of floats.

	>>> floats((1, 0.5))
	'[1f,0.5f]'
	"""
	return f"[{','.join(f'{round(value, 4):g}f' for value in values)}]"

