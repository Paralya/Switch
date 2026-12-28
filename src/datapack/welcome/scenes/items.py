""" What the actors of a scene hold, throw and shoot. """
# Imports
from stewbeet import Mem

from .player import Place
from .scene import Act, Prop
from .stage import lay


# Functions
def hold(tick: int, item: str) -> Act:
	return Act(tick, f"item replace entity @s weapon.mainhand with {item}")


def shape(size: float, height: float = 0) -> str:
	still: str = "left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]"
	return f"transformation:{{translation:[0f,{height}f,0f],{still},scale:[{size}f,{size}f,{size}f]}}"


ARROW: str = """
item:{id:"arrow"},transformation:{translation:[0f,0f,0f],scale:[1.3f,1.3f,1.3f],\
left_rotation:{axis:[0f,1f,0f],angle:1.5708f},right_rotation:{axis:[0f,0f,1f],angle:0.7854f}},Rotation:[-51f,-10f]""".strip()
WIND_CHARGE: str = f'item:{{id:"wind_charge"}},billboard:"center",{shape(0.9)}'


def fly(tick: int, length: int, start: Place, end: Place, nbt: str) -> tuple[Act, Act]:
	""" An item that somebody shoots or throws, and that stays where it ends.

	Args:
		length: Ticks it takes.
	"""
	x, y, z = start
	flying: str = f"@e[type=item_display,tag={Mem.ctx.project_id}.welcome.prop,distance=..0.5]"
	return (
		Act(tick, lay(Prop(x, y, z, f"teleport_duration:{length},{nbt}", entity="item_display"))),
		Act(tick + 1, f"execute positioned {x} {y} {z} run tp {flying} {end[0]} {end[1]} {end[2]}"),
	)

