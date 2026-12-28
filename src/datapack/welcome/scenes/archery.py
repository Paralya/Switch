""" The bows of the scenes, and their arrows, which are real ones: the game makes them fly, hit and stick. """
# Imports
from math import hypot, log

from stewbeet import Mem

from .curve import Key
from .items import hold
from .player import Place
from .scene import Act, Prop
from .stage import lay

# Constants
DRAW: dict[int, str] = {0: "drawn_bow_0", 13: "drawn_bow_1", 18: "drawn_bow"}
""" The looks of a bow that is being drawn, and the tick at which each of them comes. """


# Functions
def draw(tick: int) -> tuple[Act, ...]:
	""" Somebody starts to draw their bow. """
	return tuple(
		hold(tick + delay, f'crossbow[charged_projectiles=[{{id:"arrow"}}],item_model="{Mem.ctx.project_id}:welcome/{look}"]')
		for delay, look in DRAW.items()
	)


def loose(tick: int, archer: Key, goal: Place, sound: str) -> Act:
	""" Somebody lets their arrow go.

	Args:
		archer: Where they stand at that tick.
		sound:  Volume, then pitch, as `playsound` takes them.
	"""
	return Act(tick, f"""
item replace entity @s weapon.mainhand with bow
{lay(arrow((archer.x, archer.y + 1.5, archer.z), goal))}
playsound minecraft:entity.arrow.shoot ambient @a[distance=..64] ~ ~ ~ {sound}""")


def arrow(start: Place, goal: Place) -> Prop:
	""" An arrow that leaves a bow at full draw and flies through a place. The game moves it from there.

	It goes 3 blocks per tick, then loses 1% of its speed and 0.05 block of its height at each.

	>>> arrow((0, 0, 0), (0, 2, 15)).nbt
	'Motion:[0.000d,0.500d,2.958d],crit:1b,damage:0.1d,pickup:0b'
	"""
	x, y, z = (there - here for here, there in zip(start, goal, strict=True))
	fall: float = 0
	for _ in range(4):
		way: float = hypot(x, y + fall, z)
		fall = 5 * (log(1 - way / 300, 0.99) - way / 3)
	speed: str = ",".join(f"{3 * side / hypot(x, y + fall, z):.3f}d" for side in (x, y + fall, z))
	return Prop(*start, f"Motion:[{speed}],crit:1b,damage:0.1d,pickup:0b", entity="arrow")

