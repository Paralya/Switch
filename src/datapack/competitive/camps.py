""" The camps of the games played in a session: the members of a group are on the same side.

{ns}.competitive.camp holds the camp of a player, dealt when the first one asks for it in a game.
"""
# Imports
from stewbeet import Mem, write_function

from .definitions import SETTINGS

# Constants
CAMPS: range = range(1, 5)
""" Layers 4 Teams has the most. """

LARGEST_GROUP: int = max(next(setting.values for setting in SETTINGS if setting.key == "size"))


# Functions
def write_camps() -> None:
	write_equal()
	write_small()


def write_equal() -> None:
	""" Write camps/equal, which gives the player their camp, from 1, among `roles` camps of the same size, one player apart at most. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/camps"
	camp: str = f"{ns}.competitive.camp"
	present: str = f"{ns}.competitive.present"
	ours: str = f"@a[tag=!detached,predicate={ns}:competitive/same_group]"
	write_function(f"{path}/equal", f"""
$execute if score #dealt {ns}.competitive matches 0 run function {path}/deal_equal {{camps:$(roles)}}
scoreboard players operation #next_role {ns}.data = @s {camp}
""")
	write_function(f"{path}/begin", f"""
scoreboard players set #dealt {ns}.competitive 1
scoreboard players reset * {camp}
execute as @a[tag=!detached] run function {path}/count_present
execute store result score #present {ns}.competitive if entity @a[tag=!detached]
""")
	write_function(f"{path}/count_present", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
execute store result score @s {present} if entity {ours}
""")

	largest_first: str = "\n".join(
		f"execute as @a[tag=!detached,sort=random,scores={{{present}={size}}}] run function {path}/place_group"
		for size in range(LARGEST_GROUP, 0, -1)
	)
	write_function(f"{path}/deal_equal", f"""
function {path}/begin

# #free_<camp>: its seats, the first camps having the players left by an uneven division
$scoreboard players set #camps {ns}.competitive $(camps)
scoreboard players operation #left_over {ns}.competitive = #present {ns}.competitive
scoreboard players operation #left_over {ns}.competitive %= #camps {ns}.competitive
scoreboard players operation #present {ns}.competitive /= #camps {ns}.competitive
{chr(10).join(f"scoreboard players operation #free_{number} {ns}.competitive = #present {ns}.competitive" for number in CAMPS)}
{chr(10).join(f"execute if score #left_over {ns}.competitive matches {number}.. run scoreboard players add #free_{number} {ns}.competitive 1" for number in CAMPS[:-1])}
{chr(10).join(f"execute if score #camps {ns}.competitive matches ..{number - 1} run scoreboard players set #free_{number} {ns}.competitive -1" for number in CAMPS)}

# A group that no camp can hold whole gets 0, and its members take the seats left one by one
{largest_first}
execute as @a[tag=!detached,sort=random,scores={{{camp}=0}}] run function {path}/place_player
""")
	write_function(f"{path}/find_emptiest", f"""
scoreboard players set #free {ns}.competitive -1
{chr(10).join(f"scoreboard players operation #free {ns}.competitive > #free_{number} {ns}.competitive" for number in CAMPS)}
scoreboard players set #camp {ns}.competitive 0
{chr(10).join(f"execute if score #camp {ns}.competitive matches 0 if score #free_{number} {ns}.competitive = #free {ns}.competitive run scoreboard players set #camp {ns}.competitive {number}" for number in CAMPS)}
""")
	write_function(f"{path}/place_group", f"""
execute if score @s {camp} matches 0.. run return 0
function {path}/find_emptiest
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
execute if score @s {present} > #free {ns}.competitive run return run scoreboard players set {ours} {camp} 0
scoreboard players operation {ours} {camp} = #camp {ns}.competitive
{chr(10).join(f"execute if score #camp {ns}.competitive matches {number} run scoreboard players operation #free_{number} {ns}.competitive -= @s {present}" for number in CAMPS)}
""")
	write_function(f"{path}/place_player", f"""
function {path}/find_emptiest
scoreboard players operation @s {camp} = #camp {ns}.competitive
{chr(10).join(f"execute if score #camp {ns}.competitive matches {number} run scoreboard players remove #free_{number} {ns}.competitive 1" for number in CAMPS)}
""")


def write_small() -> None:
	""" Write camps/small, which gives 1 to one player out of `roles` and the next numbers in turn to the others.

	The small camp is whole groups as long as they fit, those that were in one the least often in the session first: {ns}.competitive.small counts it.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/camps"
	camp: str = f"{ns}.competitive.camp"
	small: str = f"{ns}.competitive.small"
	candidate: str = f"{ns}.competitive.candidate"
	ours: str = f"@a[tag=!detached,predicate={ns}:competitive/same_group]"
	write_function(f"{path}/small", f"""
$execute if score #dealt {ns}.competitive matches 0 run function {path}/deal_small {{share:$(roles)}}
execute if score @s {camp} matches 1 run return run scoreboard players set #next_role {ns}.data 1
scoreboard players add #other_role {ns}.competitive 1
$execute unless score #other_role {ns}.competitive matches 2..$(roles) run scoreboard players set #other_role {ns}.competitive 2
scoreboard players operation #next_role {ns}.data = #other_role {ns}.competitive
""")
	write_function(f"{path}/deal_small", f"""
function {path}/begin
scoreboard players set @a[tag=!detached] {camp} 2
scoreboard players add @a[tag=!detached] {small} 0

# #seats of the small camp, rounded up
$scoreboard players set #share {ns}.competitive $(share)
scoreboard players operation #seats {ns}.competitive = #present {ns}.competitive
scoreboard players operation #seats {ns}.competitive += #share {ns}.competitive
scoreboard players remove #seats {ns}.competitive 1
scoreboard players operation #seats {ns}.competitive /= #share {ns}.competitive
function {path}/seat_group
""")
	write_function(f"{path}/seat_group", f"""
execute as @a[tag=!detached,scores={{{camp}=2}}] if score @s {ns}.competitive.present <= #seats {ns}.competitive run tag @s add {candidate}
execute unless entity @a[tag={candidate}] run return run function {path}/seat_player
function {path}/keep_least_often
execute as @a[tag={candidate},sort=random,limit=1] run function {path}/seat_ours
tag @a remove {candidate}
execute if score #seats {ns}.competitive matches 1.. run function {path}/seat_group
""")
	write_function(f"{path}/seat_ours", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
scoreboard players operation #seats {ns}.competitive -= @s {ns}.competitive.present
scoreboard players set {ours} {camp} 1
scoreboard players add {ours} {small} 1
""")
	write_function(f"{path}/seat_player", f"""
tag @a[tag=!detached,scores={{{camp}=2}}] add {candidate}
execute unless entity @a[tag={candidate}] run return 0
function {path}/keep_least_often
execute as @a[tag={candidate},sort=random,limit=1] run function {path}/seat_alone
tag @a remove {candidate}
execute if score #seats {ns}.competitive matches 1.. run function {path}/seat_player
""")
	write_function(f"{path}/seat_alone", f"""
scoreboard players remove #seats {ns}.competitive 1
scoreboard players set @s {camp} 1
scoreboard players add @s {small} 1
""")
	write_function(f"{path}/keep_least_often", f"""
scoreboard players set #least {ns}.competitive 2147483647
scoreboard players operation #least {ns}.competitive < @a[tag={candidate}] {small}
execute as @a[tag={candidate}] unless score @s {small} = #least {ns}.competitive run tag @s remove {candidate}
""")

