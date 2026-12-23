""" NBT and selectors of what an auction shows in the arena. """
# Imports
from stewbeet import Mem

from ..ceremony.displays import floats

# Constants
LIT: str = "brightness:{sky:15,block:15},view_range:4f"


# Functions
def shown(part: str, more: str = "") -> str:
	""" Selector of one kind of the entities of the auction.

	Args:
		more: Selector arguments, each after a comma.
	"""
	return f"@e[tag={Mem.ctx.project_id}.auction.{part}{more}]"


def tags(*parts: str) -> str:
	""" Tags of an entity of the auction, spared by the mass kill of the engine. """
	ns: str = Mem.ctx.project_id
	return f'Tags:["{ns}.auction","global.ignore.kill",{",".join(f"\"{ns}.auction.{part}\"" for part in parts)}]'


def pose(scale: float, x: float = 0, y: float = 0, z: float = 0) -> str:
	""" Transformation of a display of this size, away from its entity by some blocks. """
	return f"transformation:{{translation:{floats(x, y, z)},scale:{floats(scale, scale, scale)},left_rotation:{floats(0, 0, 0, 1)},right_rotation:{floats(0, 0, 0, 1)}}}"


def moving(ticks: int, transformation: str) -> str:
	""" NBT that takes a display to a transformation. """
	return f"{{start_interpolation:0,interpolation_duration:{ticks},{transformation}}}"

