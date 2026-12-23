""" The alcoves of the shop, and the plates, words and items placed in them.

Lengths are in blocks as a buyer sees them: to the right of the middle of the alcove, up from the ground of the world, and deep behind the edge of its counter.
"""
# Imports
import math
from dataclasses import dataclass

from stewbeet import Mem

from ..ceremony.displays import floats
from ..definitions import PALACE_Z
from ..texts import dumps

# Constants
GLIDE_TICKS: int = 2
""" How long a display takes to reach the place it is moved to: a longer way is made of several moves, slower or faster. """
AISLE: float = PALACE_Z + 0.5
COUNTER_EDGE: float = 5.5
""" The middle of the aisle on the z axis, and how far from it both rows of counters start. """
COUNTER: float = 102
""" Top of the counters. """
PEDESTAL: float = 102.5
""" Top of the slab in the middle of each. """


# Classes
@dataclass(frozen=True, kw_only=True)
class Alcove:
	x: int
	""" Block at its middle. """
	side: int
	""" -1 north of the aisle, 1 south of it. """

	@property
	def yaw(self) -> int:
		""" Of what looks at the aisle. """
		return 0 if self.side < 0 else 180

	def at(self, right: float, up: float, deep: float) -> str:
		""" Coordinates of a place. """
		return f"{self.x + 0.5 - self.side * right:.3f} {up:.3f} {AISLE + self.side * (COUNTER_EDGE + deep):.3f}"

	def box(self, block: str, width: float, height: float, depth: float, *, up: float, deep: float, right: float = 0) -> str:
		""" Summons a block whose bottom has its middle there. """
		return Panel(alcove=self, up=up + height / 2, deep=deep - depth / 2, right=right).plate(block, width, height, thick=depth)

	def item(self, item: str, size: float, *, up: float, deep: float, right: float = 0, tags: str = "", more: str = "") -> str:
		""" Summons an item facing the aisle.

		Args:
			item: Its SNBT.
			more: NBT, each after a comma.
		"""
		return summon("item_display", self.at(right, up, deep), self.yaw + 180, tags, f"item:{item}{more},{flat_pose(size)}")


@dataclass(frozen=True, kw_only=True)
class Panel:
	""" A flat surface of an alcove. A place on it is to the right of its middle, up along it, then in front of it. """
	alcove: Alcove
	up: float
	deep: float
	right: float = 0
	lean: float = 0
	""" Degrees its top goes away from the buyer. """
	roll: float = 0
	""" Degrees it turns clockwise. """

	def at(self, right: float, up: float, front: float) -> str:
		lean, roll = math.radians(self.lean), math.radians(self.roll)
		along: float = up * math.cos(roll) - right * math.sin(roll)
		return self.alcove.at(
			self.right + right * math.cos(roll) + up * math.sin(roll),
			self.up + along * math.cos(lean) + front * math.sin(lean),
			self.deep + along * math.sin(lean) - front * math.cos(lean),
		)

	@property
	def rotation(self) -> str:
		lean, roll = -math.radians(self.lean) / 2, -math.radians(self.roll) / 2
		turned: tuple[float, ...] = (
			math.sin(lean) * math.cos(roll), -math.sin(lean) * math.sin(roll), math.cos(lean) * math.sin(roll), math.cos(lean) * math.cos(roll),
		)
		return f"left_rotation:{floats(*turned)},right_rotation:{floats(0, 0, 0, 1)}"

	def plate(self, block: str, width: float, height: float, *, right: float = 0, up: float = 0, front: float = 0, thick: float = 0.03, tags: str = "") -> str:
		""" Summons a thin block whose front face has its middle there. """
		lean, roll = math.radians(self.lean), math.radians(self.roll)
		x: float = -width / 2 * math.cos(roll) - height / 2 * math.sin(roll)
		y: float = -height / 2 * math.cos(roll) + width / 2 * math.sin(roll)
		corner: str = floats(x, y * math.cos(lean) - thick * math.sin(lean), -thick * math.cos(lean) - y * math.sin(lean))
		return summon("block_display", self.at(right, up, front), self.alcove.yaw, tags, (
			f'block_state:"minecraft:{block}",transformation:{{translation:{corner},scale:{floats(width, height, thick)},{self.rotation}}}'
		))

	def words(self, text: object, size: float, *, right: float = 0, up: float = 0, front: float = 0.02, tags: str = "", more: str = ",background:0,shadow:true") -> str:
		""" Summons a text whose bottom has its middle there.

		Args:
			text: A component, or its SNBT.
			more: NBT, each after a comma.
		"""
		return summon("text_display", self.at(right, up, front), self.alcove.yaw, tags, (
			f"line_width:2000,text:{text if isinstance(text, str) else dumps(text)}{more},"
			f"transformation:{{translation:{floats(0, 0, 0)},scale:{floats(size, size, size)},{self.rotation}}}"
		))


# Functions
def flat_pose(size: float | str) -> str:
	""" Transformation of a display that faces the way it is turned, whose size may be the one of a macro. """
	return f"transformation:{{translation:[0f,0f,0f],scale:[{size}f,{size}f,{size}f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}"


def summon(entity: str, place: str, yaw: float, tags: str, nbt: str) -> str:
	""" Command that summons an entity of the shop.

	Args:
		tags: Names under {ns}.competitive.stall, separated by spaces.
	"""
	return f"summon {entity} {place} {{{common_nbt(tags, yaw % 360)},{nbt}}}"


def common_nbt(tags: str, yaw: float | str) -> str:
	""" NBT of any display of the shop. """
	return f"Tags:[{tag_list(tags)}],Rotation:[{yaw}f,0f],brightness:{{sky:15,block:15}},view_range:3f,teleport_duration:{GLIDE_TICKS}"


def tag_list(tags: str) -> str:
	""" The tags of an entity of the shop, spared by the mass kill of the engine, for an NBT list. """
	stall: str = f"{Mem.ctx.project_id}.competitive.stall"
	return ",".join(f'"{tag}"' for tag in ("global.ignore.kill", stall, *(f"{stall}.{tag}" for tag in tags.split())))


def shown(tag: str, more: str = "") -> str:
	""" Selector of the entities of the shop that have a tag.

	Args:
		more: Selector arguments, each after a comma.
	"""
	return f"@e[tag={Mem.ctx.project_id}.competitive.stall.{tag}{more}]"

