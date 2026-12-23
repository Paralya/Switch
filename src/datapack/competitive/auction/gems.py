""" The Topaz of the last bid: they leave the hand of the player, turn around the object, and vanish when another group bids more. """
# Imports
from stewbeet import Mem, write_function

from .definitions import STAND
from .displays import LIT, pose, shown, tags

# Constants
MOST_GEMS: int = 18
""" A bid shows one gem per Topaz, up to this many. """

TRAVEL_TICKS: int = 9
VANISH_TICKS: int = 5
TURN: int = 8
""" Degrees every other tick. """


# Functions
def write_gems() -> None:
	""" Write auction/gems/throw, as the player who bids, auction/gems/vanish, and auction/gems/tick. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/gems"
	age: str = f"{ns}.competitive.orb_age"

	# Each gem turns with its entity, at its own distance and height
	write_function(f"{path}/throw", "\n".join(
		f"execute if score #bid {ns}.competitive matches {index + 1}.. run summon item_display ~ ~1.3 ~ "
		f"{{{tags('gem')},Rotation:[{index * 137.5 % 360:.1f}f,0f],teleport_duration:{TRAVEL_TICKS},{LIT},"
		f'item:{{id:"minecraft:paper",components:{{"minecraft:item_model":"{ns}:topaz"}}}},{pose(0.36, x=1.15 + 0.12 * (index % 4), y=0.17 * (index % 7) - 0.5)}}}'
		for index in range(MOST_GEMS)
	))
	write_function(f"{path}/vanish", f"""
scoreboard players set {shown("gem")} {age} 0
execute as {shown("gem")} run data merge entity @s {{start_interpolation:0,interpolation_duration:{VANISH_TICKS},transformation:{{scale:[0f,0f,0f]}}}}
tag {shown("gem")} add {ns}.auction.gone
tag {shown("gone")} remove {ns}.auction.gem
""")
	write_function(f"{path}/tick", f"""
scoreboard players operation #turn {ns}.competitive = #beat {ns}.competitive
scoreboard players operation #turn {ns}.competitive %= #2 {ns}.data
execute as {shown("gem")} at @s run function {path}/step
scoreboard players add {shown("gone")} {age} 1
kill @e[tag={ns}.auction.gone,scores={{{age}={VANISH_TICKS + 1}..}}]
""")

	# A display moves to a place given at the tick after its summon at the earliest
	write_function(f"{path}/step", f"""
scoreboard players add @s {age} 1
execute if score @s {age} matches 1 run return run tp @s {" ".join(map(str, STAND))}
execute if score @s {age} matches ..{TRAVEL_TICKS} run return 0
execute if score @s {age} matches {TRAVEL_TICKS + 1} run return run data merge entity @s {{teleport_duration:2}}
execute if score #turn {ns}.competitive matches 0 run tp @s ~ ~ ~ ~-{TURN} ~
""")

