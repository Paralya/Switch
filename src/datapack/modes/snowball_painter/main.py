
# Imports
from stewbeet import Mem, write_function

from ..emit import write_modes_calls, write_time_xp_bar
from .resources import COLORS


def write_mode():
	ns: str = Mem.ctx.project_id
	mode: str = "snowball_painter"
	path: str = f"{ns}:modes/{mode}"

	write_modes_calls(mode, targets={"joined": f"{ns}:modes/snowball_painter/death"})


	# Color ids follow the order of these blocks
	blocks: list[tuple[str, str]] = [
		(f"{name}_{suffix}", text_color) for suffix in ("wool", "concrete_powder", "terracotta") for name, text_color in COLORS.items()
	]

	# /color/actionbar
	write_function(f"{path}/color/actionbar", "\n".join(
		f'title @s[scores={{{ns}.temp.color={color_id}}}] actionbar {{"translate":"block.minecraft.{block}","color":"{text_color}"}}'
		for color_id, (block, text_color) in enumerate(blocks)
	) + "\n")

	# /color/find_block
	write_function(f"{path}/color/find_block", "\n".join(
		f'execute if score #new_color {ns}.data matches {color_id} run return run data modify storage {ns}:temp painter.block set value "{block}"'
		for color_id, (block, _) in enumerate(blocks)
	) + "\n")

	# /color/place (macro: block)
	write_function(f"{path}/color/place", f"""
$execute if block ~ ~ ~ $(block) run return 0
scoreboard players add @p[tag={ns}.temp] {ns}.temp.points 1
function {path}/color/remove_point_to_old_color
$setblock ~ ~ ~ $(block)
""")

	# /color/remove_point_to_old_color
	write_function(f"{path}/color/remove_point_to_old_color", "\n".join(
		f"execute if block ~ ~ ~ {block} run return run scoreboard players remove @p[scores={{{ns}.temp.color={color_id}}}] {ns}.temp.points 1"
		for color_id, (block, _) in enumerate(blocks)
	) + "\n")

	# /death
	write_function(f"{path}/death", f"""
gamemode spectator @s
execute unless score #process_end {ns}.data matches 1.. at @n[type=marker,tag={ns}.selected_map] run tp @s ~ ~ ~ ~ ~
effect clear @s
clear @s
""")

	# /define_color (the first player of a group chooses for all of them in a game a competitive session plays in groups)
	write_function(f"{path}/define_color", f"""
execute if score @s {ns}.temp.color matches 0.. run return 0
scoreboard players operation @s {ns}.temp.color = #position {ns}.data
scoreboard players add #position {ns}.data 1
execute if score #squads {ns}.competitive matches 1 run function {ns}:competitive/squads/copy {{objective:"{ns}.temp.color"}}
""")

	# /explode_marker
	explode = ["", "# Search the player corresponding with the score",
		f"execute at @a[tag=!detached] if score @s {ns}.temp.color = @p {ns}.temp.color run tag @p add {ns}.temp",
		"", "# Reach the wall: the marker is where the snowball was one tick before it burst, up to 2 blocks away",
		f"data modify storage {ns}:temp painter.motion set from entity @s data.motion",
		*(f"data modify storage {ns}:temp painter.{axis} set from storage {ns}:temp painter.motion[{i}]" for i, axis in enumerate("xyz")),
		f"scoreboard players set #steps {ns}.data 20",
		f"function {path}/impact/aim with storage {ns}:temp painter",
		"", "# Fill the area with the color (3x3x3)",
		f"scoreboard players operation #new_color {ns}.data = @s {ns}.temp.color", f"function {path}/color/find_block"]
	offsets: tuple[int, ...] = (1, 0, -1)
	explode += [
		f"execute at @s positioned ~{dx} ~{dy} ~{dz} if block ~ ~ ~ #{ns}:snowball_painter run function {path}/color/place with storage {ns}:temp painter"
		for dx in offsets for dy in offsets for dz in offsets
	]
	explode += ["", "# Remove the temp tag", f"tag @a[tag=!detached,tag={ns}.temp] remove {ns}.temp", "", "# Kill marker", "kill @s"]
	write_function(f"{path}/explode_marker", "\n".join(explode) + "\n")

	# /impact/aim (macro: x, y, z of the motion; the marker rides 0.25 block above the snowball)
	write_function(f"{path}/impact/aim", f"""
$execute positioned ~ ~-0.25 ~ facing ~$(x) ~$(y) ~$(z) run function {path}/impact/advance
""")

	# /impact/advance (the marker stays where it is when no paintable block is ahead, as after a hit on a player)
	write_function(f"{path}/impact/advance", f"""
execute if block ^ ^ ^0.1 #{ns}:snowball_painter run return run tp @s ~ ~ ~
scoreboard players remove #steps {ns}.data 1
execute if score #steps {ns}.data matches 1.. positioned ^ ^ ^0.1 run function {path}/impact/advance
""")

	# /impact/remember_motion
	write_function(f"{path}/impact/remember_motion", f"""
data modify storage {ns}:temp painter.motion set from entity @s Motion
execute on passengers run data modify entity @s data.motion set from storage {ns}:temp painter.motion
""")

	# /process_end
	write_function(f"{path}/process_end", f"""
scoreboard players add #process_end {ns}.data 1
function {ns}:modes/_common/process_end/grace

kill @e[type=marker,tag={ns}.marker]
kill @e[type=snowball,tag={ns}.marker]
function {ns}:modes/_common/process_end/winner_by_points
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run gamemode spectator @s
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {path}/death
execute if score #process_end {ns}.data matches 1 unless score #test_mode {ns}.data matches 1 run advancement grant @a[tag=!detached,scores={{{ns}.temp.points=51}}] only {ns}:visible/39
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /ride_marker_on_snowball
	write_function(f"{path}/ride_marker_on_snowball", f"""
# Summon marker and make it ride the player
tag @s add {ns}.temp
execute positioned ~ ~0.25 ~ summon marker run ride @s mount @e[tag={ns}.temp,limit=1,sort=nearest,distance=..1]
tag @s remove {ns}.temp

# Add the tag to the marker
tag @s add {ns}.marker

# Copy owner color ID to marker
execute on origin run scoreboard players operation #color {ns}.data = @s {ns}.temp.color
execute on passengers run scoreboard players operation @s {ns}.temp.color = #color {ns}.data
execute on passengers run tag @s add {ns}.marker
""")

	# /second
	write_function(f"{path}/second", f"""
scoreboard players add #snowball_painter_seconds {ns}.data 1

execute as @a[tag=!detached,gamemode=adventure] run function {path}/color/actionbar
""")

	# /start (translation ref rewritten)
	write_function(f"{path}/start", f"""
effect give @a[tag=!detached] saturation infinite 255 true
effect give @a[tag=!detached] resistance infinite 255 true
function {ns}:utils/set_dynamic_time

## Téléportation des joueurs
function {ns}:maps/choose_map_for {{id:"snowball_painter", maps:["snowball_painter"]}}

scoreboard players set #snowball_painter_seconds {ns}.data -1
scoreboard players set #snowball_painter_ticks {ns}.data 0
scoreboard players set #remaining_time {ns}.data 991
scoreboard players set #process_end {ns}.data 0
scoreboard objectives add {ns}.temp.color dummy
scoreboard objectives add {ns}.temp.points dummy {{"text":"Points","color":"red"}}
scoreboard objectives setdisplay sidebar {ns}.temp.points

## Order selection
scoreboard players set #position {ns}.data 0
execute as @a[tag=!detached,sort=random] run function {ns}:modes/snowball_painter/define_color
""")

	# /stop
	write_function(f"{path}/stop", f"""
scoreboard objectives remove {ns}.temp.color
scoreboard objectives remove {ns}.temp.points
""")

	# /tick
	write_function(f"{path}/tick", f"""
scoreboard players add #snowball_painter_ticks {ns}.data 1

## Global tick
# XP bar update
function {path}/xp_bar

# Give snowball every 4 ticks
execute if score #snowball_painter_seconds {ns}.data matches 0.. run scoreboard players operation #snowball_painter_ticks {ns}.data %= #4 {ns}.data
execute if score #snowball_painter_ticks {ns}.data matches 0 run clear @a[tag=!detached,gamemode=!spectator] snowball
execute if score #snowball_painter_ticks {ns}.data matches 0 run give @a[tag=!detached,gamemode=!spectator] snowball

# Make a marker ride snowballs that don't have one
execute as @e[type=snowball,tag=!{ns}.marker] at @s run function {path}/ride_marker_on_snowball
execute as @e[type=snowball,tag={ns}.marker] run function {path}/impact/remember_motion

# For each marker, check if they still have a vehicle
execute as @e[type=marker,tag={ns}.marker,predicate=!{ns}:has_vehicle,sort=random] at @s run function {path}/explode_marker

# Unknown death
function {ns}:utils/on_death_run_function {{function:"{path}/death"}}

## End game
scoreboard players remove #remaining_time {ns}.data 1
execute if score #remaining_time {ns}.data matches ..0 run function {path}/process_end
""")

	# /xp_bar
	write_time_xp_bar(f"{path}/xp_bar", 900)

