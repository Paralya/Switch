
# Imports
from stewbeet import Mem, write_function


def write_rating_time() -> None:
	""" The ratings: each build is shown to everyone in turn, then saved with a sign. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/build_battle"
	translations: str = f"{path}/translations"

	# /rating_time/as_at_marker
	write_function(f"{path}/rating_time/as_at_marker", f"""
# Add a temporary tag
tag @s add {ns}.marker_temp

# Save the build in the structure {ns}:temp
schedule function {path}/rating_time/save/place_1 10t

# Forceload the save zone
execute positioned -76 100 0 summon marker run function {path}/rating_time/summon_save_zone

# Increment the next save position
scoreboard players add #build_battle_save_z {ns}.data 39
execute if score #build_battle_save_z {ns}.data matches 273.. run scoreboard players remove #build_battle_save_x {ns}.data 39
execute if score #build_battle_save_z {ns}.data matches 273.. run scoreboard players set #build_battle_save_z {ns}.data 0

# Teleport every player to the current zone
spreadplayers ~24 ~24 0 10 under 128 false @a[tag=!detached]
""")

	# /rating_time/choose_player
	write_function(f"{path}/rating_time/choose_player", f"""
# Change the player state (1 = waiting, 2 = being rated or rated), and keep their name for the sign in case they leave
scoreboard players set @s {ns}.temp.to_rate 2
function {ns}:utils/read_profile
data modify storage {ns}:main build_battle_builder set from storage {ns}:temp profile.name

# Execute a function at the linked marker
scoreboard players operation #player_id {ns}.temp.id = @s {ns}.temp.id
execute as @e[tag={ns}.build_battle_marker,predicate={ns}:has_same_temp_id] at @s run function {path}/rating_time/as_at_marker

# Set remaining rating time and set everyone to half score
function {translations}/rating_time/choose_player
scoreboard players set #remaining_time {ns}.data 11
scoreboard players set @a[tag=!detached] {ns}.temp.rating_vote 6
""")

	# /rating_time/end_calculation
	write_function(f"{path}/rating_time/end_calculation", f"""
# Change game state & gamemode spectator
scoreboard players set #build_battle_state {ns}.data 3
execute as @a[tag=!detached] run gamemode spectator @s

# Get rank for each player
scoreboard objectives add {ns}.temp.rank dummy
scoreboard players set @a[scores={{{ns}.temp.id=0..}}] {ns}.temp.rank 1
scoreboard players add @a[scores={{{ns}.temp.id=0..}}] {ns}.temp.points 0
execute as @a[scores={{{ns}.temp.id=0..}}] at @a[scores={{{ns}.temp.id=0..}}] if score @s {ns}.temp.points < @p {ns}.temp.points run scoreboard players add @s {ns}.temp.rank 1

# Show 1st, 2nd, 3rd, and own rank
scoreboard objectives setdisplay sidebar {ns}.temp.points
function {translations}/rating_time/end_calculation

# Remove rank objective
execute as @a[scores={{{ns}.temp.rank=1}}] at @s run function {ns}:engine/add_win
scoreboard objectives remove {ns}.temp.rank

# Advancement
execute unless score #test_mode {ns}.data matches 1 run advancement grant @a[scores={{{ns}.temp.points=50..}}] only {ns}:visible/28
""")

	# /rating_time/find_player
	write_function(f"{path}/rating_time/find_player", f"""
# Players back in the lobby who built nothing have nothing to show
execute if score #build_battle_state {ns}.data matches 2 as @a[tag=detached,scores={{{ns}.temp.to_rate=1}}] run function {path}/rating_time/skip_empty_plot

# Execute as a random player that has not been rated yet
execute if score #build_battle_state {ns}.data matches 2 as @r[scores={{{ns}.temp.to_rate=1}}] run function {path}/rating_time/choose_player
""")

	# /rating_time/skip_empty_plot (as a player: their plot is the same as the air above it, on a ground without a hole)
	write_function(f"{path}/rating_time/skip_empty_plot", f"""
scoreboard players operation #player_id {ns}.temp.id = @s {ns}.temp.id
execute at @e[type=marker,tag={ns}.build_battle_marker,predicate={ns}:has_same_temp_id] positioned ~5 ~ ~5 if blocks ~ ~7 ~ ~37 ~21 ~37 ~ ~60 ~ all if blocks ~ ~22 ~ ~37 ~36 ~37 ~ ~60 ~ all if blocks ~ ~6 ~ ~36 ~6 ~37 ~1 ~6 ~ all unless entity @e[type=!player,type=!marker,type=!item,dx=37,dy=36,dz=37] run scoreboard players set @s {ns}.temp.to_rate 0
""")

	# /rating_time/macro_sign
	write_function(f"{path}/rating_time/macro_sign", """
$setblock ~19 ~30 ~19 cherry_sign{back_text:{color:"orange",has_glowing_text:true,messages:[{"text":""},{"text":"$(theme)"},{"text":"---------------"},{"text":"$(username)"}]},front_text:{color:"orange",has_glowing_text:true,messages:[{"text":""},{"text":"$(theme)"},{"text":"---------------"},{"text":"$(username)"}]},is_waxed:true}
""")

	# /rating_time/right_click
	write_function(f"{path}/rating_time/right_click", f"""
# Get slot
scoreboard players set #slot {ns}.data 0
execute store result score #slot {ns}.data run data get entity @s SelectedItemSlot

# Depending on slot, print message and playsound cat
function {translations}/rating_time/right_click
execute if score #slot {ns}.data matches 0 run playsound entity.cat.ambient ambient @s ~ ~ ~ 1 0.33
execute if score #slot {ns}.data matches 1 run playsound entity.cat.ambient ambient @s ~ ~ ~ 1 0.66
execute if score #slot {ns}.data matches 2 run playsound entity.cat.ambient ambient @s ~ ~ ~ 1 1.00
execute if score #slot {ns}.data matches 3 run playsound entity.cat.ambient ambient @s ~ ~ ~ 1 1.33
execute if score #slot {ns}.data matches 4 run playsound entity.cat.ambient ambient @s ~ ~ ~ 1 1.66
execute if score #slot {ns}.data matches 5 run playsound entity.cat.ambient ambient @s ~ ~ ~ 1 2.00

# Change vote
execute if score #slot {ns}.data matches 0 run scoreboard players set @s {ns}.temp.rating_vote 1
execute if score #slot {ns}.data matches 1 run scoreboard players set @s {ns}.temp.rating_vote 2
execute if score #slot {ns}.data matches 2 run scoreboard players set @s {ns}.temp.rating_vote 4
execute if score #slot {ns}.data matches 3 run scoreboard players set @s {ns}.temp.rating_vote 6
execute if score #slot {ns}.data matches 4 run scoreboard players set @s {ns}.temp.rating_vote 8
execute if score #slot {ns}.data matches 5 run scoreboard players set @s {ns}.temp.rating_vote 12
""")

	# /rating_time/save_build
	write_function(f"{path}/rating_time/save_build", f"""
# Save the temporary build at this position
place template {ns}:temp

# Add a sign with the player's name
setblock ~19 ~29 ~19 barrier
data modify storage {ns}:main input set value {{theme:"",username:""}}
data modify storage {ns}:main input.theme set from storage {ns}:main current_theme.en
data modify storage {ns}:main input.username set from storage {ns}:main build_battle_builder
function {path}/rating_time/macro_sign with storage {ns}:main input

# Check if the current build is the best so far
scoreboard players set #max {ns}.data 0
scoreboard players operation #max {ns}.data > @a[tag=!detached] {ns}.temp.points
scoreboard players set #best {ns}.data 0
execute if score #build_points {ns}.data >= #max {ns}.data run scoreboard players set #best {ns}.data 1

# If it is not the best, remove the marker
execute if score #best {ns}.data matches 0 run forceload remove ~-16 ~-16 ~48 ~48
execute if score #best {ns}.data matches 0 run kill @s

# Else, change marker tags
execute if score #best {ns}.data matches 1 run kill @e[type=marker,tag={ns}.build_battle.best]
execute if score #best {ns}.data matches 1 run data modify entity @s Tags set value ["{ns}.build_battle.best"]
""")

	# /rating_time/second
	write_function(f"{path}/rating_time/second", f"""
# Show Current theme
function {translations}/rating_time/second

# Avoid build changes during rating time
execute at @e[tag={ns}.marker_temp,limit=1] run place template {ns}:temp ~5 ~ ~5

## Rating
# Equipment
execute as @a[tag=!detached] run function {path}/rating_time/check_inventory

## Timer
# Decrease remaining time
scoreboard players remove #remaining_time {ns}.data 1

# XP Bar
function {path}/xp_bar_rating

# If the timer is equal to 0,
execute if score #remaining_time {ns}.data matches 0 run function {path}/rating_time/time_up
""")

	# /rating_time/check_inventory
	write_function(f"{path}/rating_time/check_inventory", f"""
execute store result score #count {ns}.data if items entity @s hotbar.* *
execute if score #count {ns}.data matches 6 unless items entity @s inventory.* * run return 0
function {path}/rating_time/set_inventory
""")

	# /rating_time/set_inventory
	write_function(f"{path}/rating_time/set_inventory", f"\nfunction {ns}:cosmetics/hats/clear_inventory" + """
item replace entity @s weapon.offhand with warped_fungus_on_a_stick[unbreakable={},item_model="minecraft:air",attribute_modifiers=[{id:"block_interaction_range",type:"block_interaction_range",amount:-1024,operation:"add_value",slot:"any",display:{type:"hidden"}}]]
item replace entity @s hotbar.0 with brown_concrete[item_name={"text":"Super Poop","color":"#8B4513"},attribute_modifiers=[{id:"block_interaction_range",type:"block_interaction_range",amount:-1024,operation:"add_value",slot:"any",display:{type:"hidden"}}]]
item replace entity @s hotbar.1 with red_concrete[item_name={"text":"Poop","color":"red"},attribute_modifiers=[{id:"block_interaction_range",type:"block_interaction_range",amount:-1024,operation:"add_value",slot:"any",display:{type:"hidden"}}]]
item replace entity @s hotbar.2 with green_concrete[item_name={"text":"OK","color":"dark_green"},attribute_modifiers=[{id:"block_interaction_range",type:"block_interaction_range",amount:-1024,operation:"add_value",slot:"any",display:{type:"hidden"}}]]
item replace entity @s hotbar.3 with lime_concrete[item_name={"text":"Good","color":"green"},attribute_modifiers=[{id:"block_interaction_range",type:"block_interaction_range",amount:-1024,operation:"add_value",slot:"any",display:{type:"hidden"}}]]
item replace entity @s hotbar.4 with magenta_concrete[item_name={"text":"Epic","color":"light_purple"},attribute_modifiers=[{id:"block_interaction_range",type:"block_interaction_range",amount:-1024,operation:"add_value",slot:"any",display:{type:"hidden"}}]]
item replace entity @s hotbar.5 with yellow_concrete[item_name={"text":"Legendary","color":"gold"},attribute_modifiers=[{id:"block_interaction_range",type:"block_interaction_range",amount:-1024,operation:"add_value",slot:"any",display:{type:"hidden"}}]]
""")

	# /rating_time/start
	write_function(f"{path}/rating_time/start", f"""
# Change game state, with two seconds left to end the game if no builder is there to be rated
scoreboard players set #build_battle_state {ns}.data 2
scoreboard players set #remaining_time {ns}.data 2
schedule function {path}/rating_time/find_player 1t replace
execute as @a[tag=!detached] at @s run playsound block.anvil.destroy ambient @s
execute as @a[tag=!detached] run function {ns}:cosmetics/hats/clear_inventory

# Tag every players to be able to rate their build
scoreboard players set @a[scores={{{ns}.temp.id=0..}}] {ns}.temp.to_rate 1

# Tellraw start + playsound
function {translations}/rating_time/start
""")

	# /rating_time/summon_save_zone
	write_function(f"{path}/rating_time/summon_save_zone", f"""
tag @s add {ns}.build_battle_save
execute store result entity @s Pos[0] double 1 run scoreboard players get #build_battle_save_x {ns}.data
execute store result entity @s Pos[2] double 1 run scoreboard players get #build_battle_save_z {ns}.data
execute at @s run forceload add ~-16 ~-16 ~48 ~48
""")

	# /rating_time/time_up
	write_function(f"{path}/rating_time/time_up", f"""
# Give its points to the build and save it
execute as @e[type=marker,tag={ns}.marker_temp] run function {path}/rating_time/give_points
execute as @e[type=marker,tag={ns}.build_battle_save,limit=1] at @s run function {path}/rating_time/save_build
tag @e[type=marker,tag={ns}.marker_temp] remove {ns}.marker_temp

# Rate the next build, which sets the remaining time again, or end the game
function {path}/rating_time/find_player
execute if score #remaining_time {ns}.data matches 0 run function {path}/process_end
""")

	# /rating_time/give_points (as the marker of a plot, which keeps the points of a builder who left)
	write_function(f"{path}/rating_time/give_points", f"""
scoreboard players operation #player_id {ns}.temp.id = @s {ns}.temp.id
scoreboard players set @s {ns}.temp.points 0
scoreboard players operation @s {ns}.temp.points += @a[tag=!detached,gamemode=!spectator,predicate=!{ns}:has_same_temp_id] {ns}.temp.rating_vote
scoreboard players operation #build_points {ns}.data = @s {ns}.temp.points
scoreboard players operation @a[predicate={ns}:has_same_temp_id] {ns}.temp.points = @s {ns}.temp.points
execute unless score #test_mode {ns}.data matches 1 if entity @a[tag=!detached,predicate=!{ns}:has_same_temp_id,scores={{{ns}.temp.rating_vote=12}}] run advancement grant @a[predicate={ns}:has_same_temp_id] only {ns}:visible/49
""")

	# /rating_time/save/place_1
	write_function(f"{path}/rating_time/save/place_1", f"""
execute at @e[tag={ns}.marker_temp,tag={ns}.build_battle_marker] run setblock ~ ~-2 ~ structure_block{{mode:"SAVE",name:"{ns}:temp",posX:5,posY:2,posZ:5,sizeX:38,sizeY:35,sizeZ:38,showboundingbox:0b,ignoreEntities:true}}

schedule function {path}/rating_time/save/place_2 1t
""")

	# /rating_time/save/place_2
	write_function(f"{path}/rating_time/save/place_2", f"""
execute at @e[tag={ns}.marker_temp,tag={ns}.build_battle_marker] run setblock ~ ~-1 ~ redstone_block

schedule function {path}/rating_time/save/remove 1s
""")

	# /rating_time/save/remove
	write_function(f"{path}/rating_time/save/remove", f"""
execute at @e[tag={ns}.marker_temp,tag={ns}.build_battle_marker] run fill ~ ~-2 ~ ~ ~-1 ~ air
""")

