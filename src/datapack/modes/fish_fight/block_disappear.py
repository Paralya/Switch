""" The concrete placed in Fish Fight, which breaks by itself after a few seconds. """
# Imports
from stewbeet import Mem, write_function


def write_block_disappear() -> None:
	""" Write block_disappear/global_tick, which turns each concrete placed into a wool with a marker counting down on it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/fish_fight/block_disappear"

	write_function(f"{path}/global_tick", f"""
# Replace every wool to concrete
execute as @e[type=item,nbt={{Item:{{id:"minecraft:white_wool"}}}}] run data modify entity @s Item.id set value "minecraft:white_concrete"
execute as @e[type=item,nbt={{Item:{{id:"minecraft:blue_wool"}}}}] run data modify entity @s Item.id set value "minecraft:blue_concrete"
execute as @e[type=item,nbt={{Item:{{id:"minecraft:red_wool"}}}}] run data modify entity @s Item.id set value "minecraft:red_concrete"

# Replace every concrete to a command block (to spawn a marker)
execute as @a[tag=!detached,gamemode=!spectator,scores={{{ns}.temp.placed_white=1..}}] at @s run function {path}/detect_color {{color:"white"}}
execute as @a[tag=!detached,gamemode=!spectator,scores={{{ns}.temp.placed_blue=1..}}] at @s run function {path}/detect_color {{color:"blue"}}
execute as @a[tag=!detached,gamemode=!spectator,scores={{{ns}.temp.placed_red=1..}}] at @s run function {path}/detect_color {{color:"red"}}

# Remove blocks
execute as @e[tag={ns}.fish_fight_block] run function {path}/marker_tick
""")
	write_function(f"{path}/detect_color", f"""
# Replace every concrete to a command block (to spawn a marker)
$fill ~-10 ~-10 ~-10 ~10 ~10 ~10 command_block{{Command:"function {path}/replace_$(color)",auto:true}} replace $(color)_concrete
$scoreboard players reset @s {ns}.temp.placed_$(color)
""")

	for color in ("white", "blue", "red"):
		write_function(f"{path}/replace_{color}", f"""
setblock ~ ~ ~ minecraft:{color}_wool
execute summon marker run function {path}/on_new_marker
""")

	write_function(f"{path}/on_new_marker", f"""
tag @s add {ns}.fish_fight_block
scoreboard players set @s {ns}.data 100
""")
	write_function(f"{path}/marker_tick", f"""
scoreboard players remove @s {ns}.data 1
execute if score @s {ns}.data matches ..0 at @s run setblock ~ ~ ~ air destroy
execute if score @s {ns}.data matches ..0 at @s run kill @n[type=item,distance=..1]
execute if score @s {ns}.data matches ..0 run kill @s
""")

