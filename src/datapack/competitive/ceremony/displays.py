""" NBT and selectors of the entities the stage is made of. """
# Imports
from stewbeet import Mem

# Constants
LIT: str = "brightness:{sky:15,block:15},view_range:8f"


# Functions
def stage_entity(part: str = "") -> str:
	""" Selector of the entities of the stage, or of one kind of them. """
	return f"@e[tag={Mem.ctx.project_id}.finale{f'.{part}' if part else ''}]"


def tags(part: str) -> str:
	""" Tags of an entity of the stage, for an NBT list. """
	ns: str = Mem.ctx.project_id
	return f'"{ns}.finale","{ns}.finale.{part}","global.ignore.kill"'


def body(part: str, more: str = "") -> str:
	""" NBT of the mannequin of the player $(name), for a macro. """
	return (
		f'Tags:[{tags(part)}{f",{more}" if more else ""}],profile:{{name:"$(name)"}},hide_description:true,immovable:true,NoGravity:true,'
		"Invulnerable:true,Silent:true"
	)


def block_pose(size: float) -> str:
	""" Transformation of a block of this size centred on its entity. """
	return f"transformation:{{translation:{floats(*[-size / 2] * 3)},scale:{floats(size, size, size)},left_rotation:{floats(0, 0, 0, 1)},right_rotation:{floats(0, 0, 0, 1)}}}"


def standing_pose(size: float) -> str:
	""" Transformation of a block of this size standing on its entity. """
	return f"transformation:{{translation:{floats(-size / 2, 0, -size / 2)},scale:{floats(size, size, size)},left_rotation:{floats(0, 0, 0, 1)},right_rotation:{floats(0, 0, 0, 1)}}}"


def text_pose(scale: float) -> str:
	return f"transformation:{{translation:{floats(0, 0, 0)},scale:{floats(scale, scale, scale)},left_rotation:{floats(0, 0, 0, 1)},right_rotation:{floats(0, 0, 0, 1)}}}"


def floats(*values: float) -> str:
	""" An NBT list of floats.

	>>> floats(1, 0.5)
	'[1f,0.5f]'
	"""
	return f"[{','.join(f'{round(value, 4):g}f' for value in values)}]"

