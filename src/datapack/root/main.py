
# Imports
from stewbeet import Mem, write_function

from .load import write_load


# Top-level "switch:*" functions that don't belong to a deeper subsystem.
# (load / tick are handled by write_load_file / write_tick_file in src/link.py)
def main() -> None:
	ns: str = Mem.ctx.project_id

	# switch:none (no-op target)
	write_function(f"{ns}:none", """
# Function that does nothing
""")

	# switch:cut_clean (turn raw ores into ingots when dropped, custom items excepted)
	write_function(f"{ns}:cut_clean", f"""
tag @s add {ns}.cut_clean

scoreboard players set #success {ns}.data 0
execute store result score #count {ns}.data run data get entity @s Item.count

# Vanilla Items
execute if score #success {ns}.data matches 0 store success score #success {ns}.data if data entity @s Item{{id:"minecraft:raw_iron"}} unless data entity @s Item.components."minecraft:item_model" run data modify entity @s Item.id set value "minecraft:iron_ingot"
execute if score #success {ns}.data matches 0 store success score #success {ns}.data if data entity @s Item{{id:"minecraft:raw_gold"}} unless data entity @s Item.components."minecraft:item_model" run data modify entity @s Item.id set value "minecraft:gold_ingot"
execute if score #success {ns}.data matches 0 store success score #success {ns}.data if data entity @s Item{{id:"minecraft:raw_copper"}} unless data entity @s Item.components."minecraft:item_model" run data modify entity @s Item.id set value "minecraft:copper_ingot"
execute if score #success {ns}.data matches 0 store success score #success {ns}.data if data entity @s Item{{id:"minecraft:ancient_debris"}} unless data entity @s Item.components."minecraft:item_model" run data modify entity @s Item.id set value "minecraft:netherite_scrap"
execute if score #success {ns}.data matches 1 store result entity @s Item.count int 1 run scoreboard players get #count {ns}.data
""")

	# switch:auto_index (recursive: index the minigames list into indexed_minigames)
	write_function(f"{ns}:auto_index", f"""
# Copy the minigames list to a temporary storage and add an index
data modify storage {ns}:main temp set from storage {ns}:main minigames[0]
execute store result storage {ns}:main temp.index int 1 run scoreboard players get #index {ns}.data
scoreboard players add #index {ns}.data 1

# Copy name for differents langs
execute unless data storage {ns}:main temp.name_en run data modify storage {ns}:main temp.name_en set from storage {ns}:main temp.name_fr
execute unless data storage {ns}:main temp.name_jp run data modify storage {ns}:main temp.name_jp set from storage {ns}:main temp.name_fr

# Copy the temporary storage back to the new minigames list
data modify storage {ns}:main indexed_minigames append from storage {ns}:main temp

# Create the stats objectives for the minigame
function {ns}:stats/create_stats_stuff with storage {ns}:main temp

# Remove the first minigame from the list and continue
data remove storage {ns}:main minigames[0]
execute if data storage {ns}:main minigames[0] run function {ns}:auto_index
""")

	# switch:build_groups_games (recursive: map each voting group id to the list of its minigames)
	write_function(f"{ns}:build_groups_games", f"""
# Append the first minigame of the copy to its group list
$data modify storage {ns}:main groups_games.$(group) append from storage {ns}:temp copy[0]

# Remove it from the copy and continue
data remove storage {ns}:temp copy[0]
execute if data storage {ns}:temp copy[0] run function {ns}:build_groups_games with storage {ns}:temp copy[0]
""")

	# switch:second
	write_function(f"{ns}:second", f"""
# Timer (#clock_secs tracks the last wall-clock second we fired, see switch:tick)
scoreboard players set #tick {ns}.data 0
scoreboard players add #clock_secs {ns}.data 1
scoreboard players add #global_second {ns}.data 1
scoreboard players add #score {ns}.reconnect 1
scoreboard players operation @a {ns}.reconnect = #score {ns}.reconnect

# Others
execute if score #engine_state {ns}.data matches 3 run function {ns}:engine/signals/second
function {ns}:community/second
function {ns}:cosmetics/hats/second

# Last death timer & play time
scoreboard players add @a {ns}.last_death 1
scoreboard players add @a {ns}.play_time 1

# Second Right click reset
scoreboard players reset @a {ns}.second_right_click

# Stat display life
scoreboard players add @e[type=text_display,tag={ns}.stat_display] {ns}.data 1
kill @e[type=text_display,tag={ns}.stat_display,scores={{{ns}.data=60..}}]

# Kill items out of the map
execute if score #engine_state {ns}.data matches 3 as @e[type=item] at @s if block ~ ~-1 ~ barrier if block ~ ~-2 ~ #{ns}:out_of_map run kill @s
execute if score #engine_state {ns}.data matches 3 as @e[type=item] at @s if block ~ ~-1 ~ barrier if block ~ ~ ~ #{ns}:out_of_map run kill @s

# Tutorial 5 seconds loop (1/5 times)
scoreboard players operation #temp {ns}.data = #global_second {ns}.data
scoreboard players operation #temp {ns}.data %= #5 {ns}.data
execute if score #temp {ns}.data matches 0 as @a[team={ns}.tutorial] at @s run function {ns}:player/tutorial/second

# Lobby second
execute if score #players_in_lobby {ns}.data matches 1.. in minecraft:overworld positioned 0 69 0 run function {ns}:lobby/second

# Additional black hole for switch_space in {ns}:game
execute in {ns}:game positioned 0 100 0 if loaded ~ ~ ~ unless entity 20180612-2024-2025-2026-000000000003 run summon item_display ~ ~ ~ {{UUID:uuid("20180612-2024-2025-2026-000000000003"),item:{{id:"stone",count:1,components:{{"item_model":"{ns}:bg_black_hole"}}}},Tags:["{ns}.black_hole_lobby"],transformation:{{scale:[-300f,-200f,-300f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f]}},view_range:4.0f,width:300f,height:200f}}
""")

	write_load()

	# switch:tick (called by the tick function tag, registered in link.py)
	write_function(f"{ns}:tick", f"""
# Last death timer
scoreboard players operation #deaths {ns}.community += @a[scores={{{ns}.death=1..}}] {ns}.death
scoreboard players set @a[scores={{{ns}.death=1..}}] {ns}.last_death 0
scoreboard players set @a[scores={{{ns}.death=1..}}] {ns}.death 0

## Timer and tick related
scoreboard players add #tick {ns}.data 1
scoreboard players set #players_in_lobby {ns}.data 0
execute as @a[sort=random] at @s run function {ns}:player/tick

# Fire the per-second logic from the wall clock (lag resistant): fire once whenever another whole
# second of real time has elapsed (at most one catch-up second per tick). The 20-tick rule is only
# a safety fallback so nothing ever freezes if the /stopwatch command is unavailable.
execute store result score #now_secs {ns}.data run stopwatch query {ns}:game_clock 1

# The clock runs on while an empty server is paused: past a minute late, those seconds are skipped, not caught up
scoreboard players operation #late_secs {ns}.data = #now_secs {ns}.data
scoreboard players operation #late_secs {ns}.data -= #clock_secs {ns}.data
execute if score #late_secs {ns}.data matches 60.. run scoreboard players operation #clock_secs {ns}.data = #now_secs {ns}.data
execute if score #now_secs {ns}.data > #clock_secs {ns}.data run function {ns}:second
execute if score #tick {ns}.data matches 20.. run function {ns}:second

# Engine : games ticks, start, stop
execute if score #intro_active {ns}.data matches 1 run function {ns}:engine/launch_game/intro/tick
execute if score #engine_state {ns}.data matches 3 run function {ns}:engine/signals/tick
execute if score #ceremony_active {ns}.data matches 1 run function {ns}:prestige/ceremony/main
execute if score #engine_state {ns}.data matches 0 unless score #state {ns}.competitive matches 1.. unless score #ceremony_active {ns}.data matches 1 if entity @a[tag={ns}.prestige.pending] run function {ns}:prestige/ceremony/start
execute if score #engine_state {ns}.data matches 0 unless score #ceremony_active {ns}.data matches 1 if entity @a[tag=!detached] run function {ns}:engine/start
execute unless score #engine_state {ns}.data matches 0 unless entity @a[tag=!detached] run function {ns}:engine/stop
execute if score #state {ns}.competitive matches 1.. run function {ns}:competitive/tick

# Cut Clean support
execute if score #cut_clean {ns}.data matches 1 as @e[type=item,tag=!{ns}.cut_clean,nbt={{Age:2s}}] run function {ns}:cut_clean

# Kill players out of the map, including those riding a boat
execute if score #engine_state {ns}.data matches 3 as @a[tag=!detached,gamemode=!spectator,gamemode=!creative] at @s if block ~ ~-1 ~ barrier if block ~ ~-2 ~ #{ns}:out_of_map run function {ns}:player/kill_out_of_map
execute if score #engine_state {ns}.data matches 3 as @a[tag=!detached,gamemode=!spectator,gamemode=!creative] at @s if block ~ ~-1 ~ barrier if block ~ ~ ~ #{ns}:out_of_map run function {ns}:player/kill_out_of_map
execute if score #engine_state {ns}.data matches 3 as @e[type=#minecraft:boat] at @s if block ~ ~-1 ~ barrier if block ~ ~-2 ~ #{ns}:out_of_map on passengers if entity @s[type=player,tag=!detached,gamemode=!spectator,gamemode=!creative] run function {ns}:player/kill_out_of_map
execute if score #engine_state {ns}.data matches 3 as @e[type=#minecraft:boat] at @s if block ~ ~-1 ~ barrier if block ~ ~ ~ #{ns}:out_of_map on passengers if entity @s[type=player,tag=!detached,gamemode=!spectator,gamemode=!creative] run function {ns}:player/kill_out_of_map

# Right click reset
scoreboard players reset @a {ns}.right_click

# Spectral arrow fix in lobby
execute as @e[type=spectral_arrow,x=26,y=80,z=93,distance=..10,nbt=!{{pickup:0b}}] run data modify entity @s pickup set value 0b

# Lobby tick
execute in minecraft:overworld positioned 0 69 0 run function {ns}:lobby/tick

## Profiling
#execute as Stoupy51 run function {ns}:devtools/profiling/start
""")

