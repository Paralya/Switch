""" The circle of the players around the object on sale, teammates side by side. """
# Imports
from stewbeet import Mem, write_function

from ..definitions import MAX_GROUPS
from ..texts import ATTACHED
from .definitions import INNER_RADIUS, RADIUS, SEATS, STAND


# Functions
def write_circle() -> None:
	""" Write auction/circle/gather, for everyone, and auction/circle/join, for a player who arrives while the others bid. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/circle"
	store: str = f"storage {ns}:competitive"
	write_function(f"{path}/gather", f"""
execute store result score #standing {ns}.competitive if entity {ATTACHED}
data modify {store} temp.radius set value {RADIUS}
function {path}/share
{chr(10).join(f"execute as @a[tag=!detached,scores={{{ns}.competitive.group={group}}}] run function {path}/stand" for group in range(1, MAX_GROUPS + 1))}
execute as {ATTACHED} unless score @s {ns}.competitive.group matches 1.. run function {path}/stand
""")
	write_function(f"{path}/share", f"""
# #around players share the circle, #spot being the rank of the next one
scoreboard players set #spot {ns}.competitive 0
scoreboard players operation #around {ns}.competitive = #standing {ns}.competitive
scoreboard players operation #around {ns}.competitive < #{SEATS} {ns}.data
scoreboard players operation #standing {ns}.competitive -= #around {ns}.competitive
""")
	write_function(f"{path}/stand", f"""
execute if score #spot {ns}.competitive = #around {ns}.competitive run data modify {store} temp.radius set value {INNER_RADIUS}
execute if score #spot {ns}.competitive = #around {ns}.competitive run function {path}/share
scoreboard players operation #angle {ns}.competitive = #spot {ns}.competitive
scoreboard players operation #angle {ns}.competitive *= #3600 {ns}.data
scoreboard players operation #angle {ns}.competitive /= #around {ns}.competitive
execute store result {store} temp.angle double 0.1 run scoreboard players get #angle {ns}.competitive
scoreboard players add #spot {ns}.competitive 1
function {path}/enter with {store} temp
""")
	write_function(f"{path}/join", f"""
data modify {store} temp.radius set value {RADIUS}
execute store result {store} temp.angle double 1 run random value 0..359
function {path}/enter with {store} temp
""")

	# Down to the floor, whose steps are at two heights along the circle
	x, y, z = STAND
	fall: str = "execute at @s if block ~ ~-1 ~ #minecraft:air run tp @s ~ ~-1 ~"
	write_function(f"{path}/enter", f"""
execute if entity @s[gamemode=spectator] run spectate
gamemode adventure @s
$execute in {ns}:game positioned {x} 101 {z} rotated $(angle) 0 positioned ^ ^ ^$(radius) run tp @s ~ ~ ~
{fall}
{fall}
execute at @s anchored eyes run tp @s ~ ~ ~ facing {x} {y + 0.5} {z}
""")

